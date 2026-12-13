param(
    [string]$Cluster = 'flowboard', [string]$Namespace = 'flowboard',
    [string]$Kubeconfig = '', [string]$NodeImage = '', [switch]$SkipBuild
)
. "$PSScriptRoot/common.ps1"
Initialize-Lab $Cluster $Namespace $Kubeconfig
foreach ($program in @('docker','kind','kubectl')) { Get-Command $program -ErrorAction Stop | Out-Null }
Invoke-External -Program docker -Command @('info','--format','{{.ServerVersion}}')
$clusters = @(& kind get clusters)
if ($LASTEXITCODE -ne 0) { throw 'Cannot list kind clusters.' }
if ($clusters -notcontains $Cluster) {
    $parameters = @('create','cluster','--name',$Cluster,'--config',(Join-Path $script:ProjectRoot 'kind.yaml'))
    if ($NodeImage) { $parameters += @('--image',$NodeImage) }
    if ($Kubeconfig) { $parameters += @('--kubeconfig',$Kubeconfig) }
    Invoke-External -Program kind -Command $parameters
}
Invoke-Kube -Command @('wait','--for=condition=Ready','nodes','--all','--timeout=180s')
if (-not $SkipBuild) {
    Invoke-External -Program docker -Command @('build','-t','flowboard-api:1.0',(Join-Path $script:ProjectRoot 'api'))
    Invoke-External -Program docker -Command @('build','-t','flowboard-web:1.0',(Join-Path $script:ProjectRoot 'web'))
}
& docker image inspect redis:7-alpine *> $null
if ($LASTEXITCODE -ne 0) { Invoke-External -Program docker -Command @('pull','redis:7-alpine') }
# Export the host platform explicitly. Multi-platform Docker stores can retain
# manifests whose other-platform blobs were never downloaded.
$architecture = & docker info --format '{{.Architecture}}'
if ($LASTEXITCODE -ne 0) { throw 'Cannot determine Docker architecture.' }
$platform = switch ($architecture.Trim()) {
    'x86_64' { 'linux/amd64' }; 'amd64' { 'linux/amd64' }
    'aarch64' { 'linux/arm64' }; 'arm64' { 'linux/arm64' }
    default { throw "Unsupported Docker architecture: $architecture" }
}
$cache = Join-Path $script:ProjectRoot '.local/images'
New-Item -ItemType Directory -Path $cache -Force | Out-Null
foreach ($image in @('flowboard-api:1.0','flowboard-web:1.0','redis:7-alpine')) {
    $archive = Join-Path $cache (($image -replace '[:/]','-')+'.tar')
    Invoke-External -Program docker -Command @('image','save','--platform',$platform,'-o',$archive,$image)
    Invoke-External -Program kind -Command @('load','image-archive',$archive,'--name',$Cluster)
}
$definition = @{apiVersion='v1';kind='Namespace';metadata=@{name=$Namespace;labels=@{'app.kubernetes.io/part-of'='flowboard'}}} | ConvertTo-Json -Depth 5
Invoke-Kube -Command @('apply','-f','-') -InputText $definition
Invoke-Kube -Command @('get','nodes','-o','wide')
Write-Host 'Setup complete. Next: scripts/service.ps1, then scripts/verify.ps1.'
