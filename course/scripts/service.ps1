param(
    [string]$Cluster = 'flowboard', [string]$Namespace = 'flowboard', [string]$Kubeconfig = '',
    [ValidateSet('Deployment','StatefulSet')][string]$RedisMode = 'Deployment'
)
. "$PSScriptRoot/common.ps1"
Initialize-Lab $Cluster $Namespace $Kubeconfig
# Do not run the introductory bare Pod beside the ready service workload.
$bare = Invoke-Kube -Command @('get','pod','flowboard-api','--ignore-not-found','-o','name')
if ($bare) { Invoke-Kube -Command @('delete','pod','flowboard-api','--wait=true') }
$other = if ($RedisMode -eq 'Deployment') { 'statefulset' } else { 'deployment' }
$exists = Invoke-Kube -Command @('get',$other,'flowboard-redis','--ignore-not-found','-o','name')
if ($exists) {
    Invoke-Kube -Command @('scale',"$other/flowboard-redis",'--replicas=0')
    $pods = @((Invoke-Kube -Command @('get','pods','-l','app=flowboard-redis','-o','json') | Out-String | ConvertFrom-Json).items)
    $ownerKind = if ($other -eq 'statefulset') { 'StatefulSet' } else { 'ReplicaSet' }
    foreach ($pod in $pods) {
        if (@($pod.metadata.ownerReferences | Where-Object { $_.kind -eq $ownerKind }).Count -gt 0) {
            Invoke-Kube -Command @('wait','--for=delete',('pod/'+$pod.metadata.name),'--timeout=120s')
        }
    }
}
Apply-Manifest 'k8s/11-config.yaml'
if ($RedisMode -eq 'Deployment') { Apply-Manifest 'k8s/12-redis-pvc.yaml' }
else { Apply-Manifest 'k8s/16-redis-statefulset.yaml' }
Wait-Workload ($RedisMode.ToLower() + '/flowboard-redis')
Apply-Manifest 'k8s/09-service.yaml'
Apply-Manifest 'k8s/13-api-operational.yaml'
Apply-Manifest 'k8s/10-web.yaml'
Wait-Workload 'deployment/flowboard-api'
Wait-Workload 'deployment/flowboard-web'
Invoke-Kube -Command @('get','pods,services,pvc')
Write-Host 'Service ready. Switching Redis models uses separate PVCs; data is not migrated.'
