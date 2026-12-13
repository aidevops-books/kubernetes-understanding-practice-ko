param([string]$Cluster = 'flowboard', [string]$Namespace = 'flowboard', [string]$Kubeconfig = '', [int]$Port = 18081)
. "$PSScriptRoot/common.ps1"
Initialize-Lab $Cluster $Namespace $Kubeconfig
if ($Port -lt 1024 -or $Port -gt 65535) { throw 'Choose a local port between 1024 and 65535.' }
Write-Host "Open http://127.0.0.1:$Port . Press Ctrl+C to stop the forward."
Invoke-Kube -Command @('port-forward','service/flowboard-web',"${Port}:80",'--address=127.0.0.1')
