param([string]$Cluster = 'flowboard', [string]$Namespace = 'flowboard', [string]$Kubeconfig = '', [switch]$ExpectUnavailable)
. "$PSScriptRoot/common.ps1"
Initialize-Lab $Cluster $Namespace $Kubeconfig
$probe = @'
(async()=>{
  const unavailable=process.env.EXPECT_UNAVAILABLE==='true';
  let results={},matched=false;
  for(let attempt=0;attempt<30;attempt++){
    for(const path of ['/health','/ready','/api/count']){
      const response=await fetch('http://127.0.0.1:3000'+path,{signal:AbortSignal.timeout(5000)});
      results[path]={status:response.status,body:await response.json()};
    }
    matched=results['/health'].status===200&&(unavailable
      ?results['/ready'].status===503&&results['/api/count'].status===503
      :results['/ready'].status===200&&results['/api/count'].status===200&&Number.isInteger(results['/api/count'].body.count));
    if(matched)break;
    await new Promise(resolve=>setTimeout(resolve,500));
  }
  console.log(JSON.stringify(results));
  if(!matched)process.exit(4);
})().catch(()=>{console.error('probe_failed');process.exit(5)});
'@
$expected = if ($ExpectUnavailable) { 'true' } else { 'false' }
Invoke-Kube -Command @('exec','-i','deployment/flowboard-api','--','env',"EXPECT_UNAVAILABLE=$expected",'node') -InputText $probe
if (-not $ExpectUnavailable) {
    $raw = Invoke-Kube -Command @('exec','deployment/flowboard-web','--','wget','-qO-','http://127.0.0.1/api/count')
    $result = $raw | Out-String | ConvertFrom-Json
    if ($result.count -isnot [long] -and $result.count -isnot [int]) { throw 'Web/API/Redis response has no integer count.' }
    Write-Output ('Web -> API -> Redis: ' + ($result | ConvertTo-Json -Compress))
    Invoke-Kube -Command @('get','endpointslices','-l','kubernetes.io/service-name=flowboard-api')
}
