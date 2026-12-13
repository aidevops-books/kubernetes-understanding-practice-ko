Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$script:ProjectRoot = Split-Path -Parent $PSScriptRoot

function Initialize-Lab {
    param([string]$Cluster, [string]$Namespace, [string]$Kubeconfig)
    if ($Cluster -notmatch '^flowboard(?:-[a-z0-9][a-z0-9-]*)?$') { throw 'Use a dedicated flowboard or flowboard-* kind cluster.' }
    if ($Namespace -notmatch '^flowboard(?:-[a-z0-9][a-z0-9-]*)?$') { throw 'Use a dedicated flowboard or flowboard-* namespace.' }
    $script:LabContext = 'kind-' + $Cluster
    $script:LabNamespace = $Namespace
    $script:ConfigArguments = @()
    if ($Kubeconfig) { $script:ConfigArguments = @('--kubeconfig', (Resolve-Path -LiteralPath $Kubeconfig).Path) }
}

function Invoke-External {
    param([string]$Program, [string[]]$Command, [int]$ExpectedExit = 0)
    & $Program @Command
    if ($LASTEXITCODE -ne $ExpectedExit) { throw "$Program failed: exit $LASTEXITCODE; expected $ExpectedExit" }
}

function Invoke-Kube {
    param([string[]]$Command, [int]$ExpectedExit = 0, [string]$TargetNamespace = $script:LabNamespace, [string]$InputText)
    $parameters = @($script:ConfigArguments) + @('--context', $script:LabContext, '--namespace', $TargetNamespace) + $Command
    if ($PSBoundParameters.ContainsKey('InputText')) { $InputText | & kubectl @parameters }
    else { & kubectl @parameters }
    if ($LASTEXITCODE -ne $ExpectedExit) { throw "kubectl failed: exit $LASTEXITCODE; expected $ExpectedExit; command: $($Command -join ' ')" }
}

function Apply-Manifest {
    param([string]$File, [string]$TargetNamespace = $script:LabNamespace)
    $source = Join-Path $script:ProjectRoot $File
    Invoke-Kube -Command @('apply', '-f', $source) -TargetNamespace $TargetNamespace
}

function Wait-Workload {
    param([string]$Resource)
    Invoke-Kube -Command @('rollout', 'status', $Resource, '--timeout=180s')
}
