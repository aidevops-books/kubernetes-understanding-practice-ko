# 화면에서 사용한 전체 명령어

다음은 영상의 실제 실행 인수입니다. 당시 Namespace·Pod·Job 이름과 경로를 보존한 기록이며 현재 환경에서 그대로 실행하는 일괄 스크립트가 아닙니다. 현재 실습은 각 lessons 문서의 시작 조건과 명령을 사용합니다. 화면의 생략 기호 대신 아래 전체 인수를 대조할 수 있습니다.

## 01강 · ch01

## 02강 · ch21

## 03강 · ch02

### 노드의 실행 상태

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'get' 'nodes' '-o' 'wide'
```

### 제어 구성 요소의 실제 배치

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'get' 'pods' '-n' 'kube-system' '-o' 'wide'
```

## 04강 · ch03

### 현재 접속 대상

```powershell
& 'kubectl' 'config' 'current-context'
```

### 노드의 실행 환경

```powershell
& 'kubectl' '--kubeconfig' 'D:\SNW\MyProjects\EBook\production-kubernetes-master-manuscript-v1\tools\lecture\review\kubernetes04-flowboard-20261212\kubeconfig' '--context' 'kind-flowboard' 'get' 'nodes' '-o' 'custom-columns=NAME:.metadata.name,KUBELET:.status.nodeInfo.kubeletVersion,RUNTIME:.status.nodeInfo.containerRuntimeVersion'
```

## 05강 · ch05

### 단독 Pod의 애플리케이션 응답

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'flowboard-api' '--' 'node' '-e' '(async()=>{for(let i=0;i<30;i++){try{const r=await fetch(''http://127.0.0.1:3000/health'',{signal:AbortSignal.timeout(1000)});if(r.ok){console.log(JSON.stringify({status:r.status,body:await r.json()}));return;}}catch{}await new Promise(r=>setTimeout(r,500));}process.exit(2);})()'
```

## 06강 · ch08

### 저장하지 않는 서버 검증

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'apply' '--dry-run=server' '-f' 'k8s/07-deployment.yaml'
```

### 잘못된 포트 설정의 오류 기록

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'logs' 'lecture-bad-port'
```

## 07강 · ch06

### 단독 Pod 삭제 이후

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'get' 'pods' '-l' 'app=flowboard-api'
```

### 이름과 실제 소유 관계

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'get' 'pods' '-o' 'custom-columns=NAME:.metadata.name,OWNER:.metadata.ownerReferences[0].kind,UID:.metadata.uid'
```

### Deployment의 준비 상태 회복

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'rollout' 'status' 'deployment/flowboard-api' '--timeout=180s'
```

## 08강 · ch07

### 대상에 실제로 붙은 Label

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'get' 'pods' '--show-labels'
```

### Service의 실제 요청 대상

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'get' 'endpointslices' '-l' 'kubernetes.io/service-name=flowboard-api' '-o' 'custom-columns=NAME:.metadata.name,ADDRESSES:.endpoints[*].addresses,READY:.endpoints[*].conditions.ready'
```

## 09강 · ch10

### Service의 실제 요청 대상

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'get' 'endpointslices' '-l' 'kubernetes.io/service-name=flowboard-api' '-o' 'custom-columns=NAME:.metadata.name,ADDRESSES:.endpoints[*].addresses,READY:.endpoints[*].conditions.ready'
```

### Service 경로의 HTTP 응답

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'deployment/flowboard-api' '--' 'node' '-e' '(async()=>{for(let i=0;i<20;i++){try{const r=await fetch(''http://flowboard-api/health'',{signal:AbortSignal.timeout(3000)});if(r.status===200){console.log(JSON.stringify({status:r.status,body:await r.json()}));return;}}catch{}await new Promise(r=>setTimeout(r,500));}process.exit(2);})()'
```

## 10강 · ch11

### IngressClass와 구현체의 연결

```powershell
& 'kubectl' '--context' 'kind-flowboard' 'get' 'ingressclass'
```

### 루트 경로의 진입 결과

```powershell
& 'curl.exe' '-s' '-i' '--max-time' '5' 'http://127.0.0.1:18090/'
```

### 카운터 경로의 백엔드

```powershell
& 'curl.exe' '-s' '-i' '--max-time' '5' 'http://127.0.0.1:18090/api/count'
```

### 정확한 상태 확인 경로

```powershell
& 'curl.exe' '-s' '-i' '--max-time' '5' 'http://127.0.0.1:18090/health'
```

### 하위 경로가 선택하는 규칙

```powershell
& 'curl.exe' '-s' '-i' '--max-time' '5' 'http://127.0.0.1:18090/health/check'
```

## 11강 · ch13

### 주입된 Redis 연결 설정

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'deployment/flowboard-api' '--' 'node' '-e' 'console.log(JSON.stringify({REDIS_HOST:process.env.REDIS_HOST,REDIS_PORT:process.env.REDIS_PORT??''(default 6379)''}))'
```

### 설정 변경 전 기준값

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'deployment/flowboard-api' '--' 'node' '-e' 'console.log(JSON.stringify({LOG_LEVEL:process.env.LOG_LEVEL}))'
```

### 설정 변경 뒤 기존 프로세스

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'deployment/flowboard-api' '--' 'node' '-e' 'console.log(JSON.stringify({LOG_LEVEL:process.env.LOG_LEVEL}))'
```

### 교체한 컨테이너의 설정

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'deployment/flowboard-api' '--' 'node' '-e' 'console.log(JSON.stringify({LOG_LEVEL:process.env.LOG_LEVEL}))'
```

## 12강 · ch14

### 의존성 중단 시 준비 응답

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'deployment/flowboard-api' '--' 'node' '-e' '(async()=>{for(let i=0;i<20;i++){try{const r=await fetch(''http://localhost:3000/ready'',{signal:AbortSignal.timeout(3000)});if(r.status===503){console.log(JSON.stringify({status:r.status,body:await r.json()}));return;}}catch{}await new Promise(r=>setTimeout(r,500));}process.exit(2);})()'
```

### 준비 실패가 반영된 요청 대상

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'get' 'endpointslices' '-l' 'kubernetes.io/service-name=flowboard-api' '-o' 'json'
```

### 의존성 복구 후 준비 응답

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'deployment/flowboard-api' '--' 'node' '-e' '(async()=>{for(let i=0;i<20;i++){try{const r=await fetch(''http://flowboard-api/api/count'',{signal:AbortSignal.timeout(3000)});if(r.status===200){console.log(JSON.stringify({status:r.status,body:await r.json()}));return;}}catch{}await new Promise(r=>setTimeout(r,500));}process.exit(2);})()'
```

### 복구된 요청 대상 조건

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'get' 'endpointslices' '-l' 'kubernetes.io/service-name=flowboard-api' '-o' 'json'
```

## 13강 · ch15

### 교체 전 저장할 기준값

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'deployment/flowboard-redis' '--' 'redis-cli' 'SET' 'lecture-proof' 'persistent-value'
```

### 명시적인 디스크 기록

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'deployment/flowboard-redis' '--' 'redis-cli' 'SAVE'
```

### 교체 후 값 읽기

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'deployment/flowboard-redis' '--' 'redis-cli' 'GET' 'lecture-proof'
```

## 14강 · ch17

### 확장 뒤 준비된 복제본

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'get' 'deployment' 'flowboard-api' '-o' 'json'
```

### 실패한 버전 교체의 관측

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'rollout' 'status' 'deployment/flowboard-api' '--timeout=20s'
```

### 이전 템플릿으로의 복귀

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'rollout' 'status' 'deployment/flowboard-api' '--timeout=180s'
```

### 롤백 후 실제 기능 응답

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'deployment/flowboard-api' '--' 'node' '-e' '(async()=>{for(let i=0;i<20;i++){try{const r=await fetch(''http://flowboard-api/api/count'',{signal:AbortSignal.timeout(3000)});if(r.status===200){console.log(JSON.stringify({status:r.status,body:await r.json()}));return;}}catch{}await new Promise(r=>setTimeout(r,500));}process.exit(2);})()'
```

### 지표에 따른 자동 확장 결과

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'get' 'hpa' 'lecture04-hpa-demo' '-o' 'json'
```

## 15강 · ch20

### 잘못된 포트 설정의 오류 기록

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'logs' 'lecture-bad-port'
```

### 통합 경로의 실제 카운터

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'deployment/flowboard-api' '--' 'node' '-e' '(async()=>{for(let i=0;i<20;i++){try{const r=await fetch(''http://flowboard-api/api/count'',{signal:AbortSignal.timeout(3000)});if(r.status===200){console.log(JSON.stringify({status:r.status,body:await r.json()}));return;}}catch{}await new Promise(r=>setTimeout(r,500));}process.exit(2);})()'
```

## 16강 · ch04

### 애플리케이션 이미지 빌드

```powershell
& 'docker' 'build' '-t' 'flowboard-api:1.0' 'api'
```

### 로컬 노드에 이미지 준비

```powershell
& 'kind' 'load' 'docker-image' 'flowboard-api:1.0' 'flowboard-web:1.0' '--name' 'flowboard'
```

## 17강 · ch09

### Web 응답과 프록시의 연결

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'deployment/flowboard-api' '--' 'node' '-e' 'fetch(''http://flowboard-web/'').then(async r=>{const t=await r.text();console.log(JSON.stringify({status:r.status,html:t.includes(''<html'')}));if(!r.ok)process.exit(2)})'
```

## 18강 · ch12

### Gateway 명세의 서버 검증

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'apply' '--dry-run=server' '-f' 'k8s/18-gateway.yaml'
```

### Gateway의 실제 상태

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'get' 'gateway' 'flowboard-gateway'
```

### Route의 수용과 참조 조건

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'get' 'httproute' 'flowboard-route' '-o' 'json'
```

### Gateway를 거친 실제 업무 요청

```powershell
& 'curl.exe' '-s' '-i' '--max-time' '5' 'http://127.0.0.1:18090/api/count'
```

## 19강 · ch16

### StatefulSet 교체 전 식별자

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'get' 'pod' 'flowboard-redis-0' '-o' 'custom-columns=NAME:.metadata.name,UID:.metadata.uid'
```

### 새 서수 Pod의 저장된 값

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'flowboard-redis-0' '--' 'redis-cli' 'GET' 'stateful-proof'
```

### StatefulSet 교체 후 식별자

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'get' 'pod' 'flowboard-redis-0' '-o' 'custom-columns=NAME:.metadata.name,UID:.metadata.uid'
```

### 실제 생성된 저장 요구

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'get' 'pvc'
```

## 20강 · ch18

### 완료된 조회 작업의 결과

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'logs' 'job/visit-report'
```

### 수동 스냅샷 작업의 기록

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'logs' 'job/lecture04-snapshot'
```

### 실제 일정에서 생성된 Job

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'get' 'jobs' '-o' 'json'
```

### 일정 실행의 실제 작업 결과

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'logs' 'job/redis-snapshot-29950102'
```

## 21강 · ch19

### 개발 주체의 읽기 권한

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'flowboard-dev' 'auth' 'can-i' 'get' 'pods' '--as=system:serviceaccount:flowboard-dev:dev-viewer'
```

### 같은 주체의 삭제 권한

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'flowboard-dev' 'auth' 'can-i' 'delete' 'pods' '--as=system:serviceaccount:flowboard-dev:dev-viewer'
```

### 정책으로 주입된 자원 기본값

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'flowboard-dev' 'get' 'pod' 'lecture-defaults' '-o' 'json'
```

### 할당량을 넘는 생성 요청

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'flowboard-dev' 'apply' '-f' 'D:\SNW\MyProjects\EBook\production-kubernetes-master-manuscript-v1\editions\cloud-native-series\04-kubernetes-understanding-practice\KR\LECTURE\v1.6\practice-project\quota-reject-pod.yaml'
```

### 실행 중 메모리 종료 사유

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'get' 'pod' 'lecture-oom' '-o' 'json'
```

### 정책 적용 전 통신 기준

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'np-unlabeled' '--' 'timeout' '5' 'redis-cli' '-h' 'flowboard-redis' 'ping'
```

### 선택되지 않은 출발지의 통신

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'np-unlabeled' '--' 'timeout' '5' 'redis-cli' '-h' 'flowboard-redis' 'ping'
```

### 허용된 출발지의 통신

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'np-labeled' '--' 'timeout' '5' 'redis-cli' '-h' 'flowboard-redis' 'ping'
```

### 정책 아래 실제 API 경로

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'deployment/flowboard-api' '--' 'node' '-e' '(async()=>{for(let i=0;i<20;i++){try{const r=await fetch(''http://flowboard-api/api/count'',{signal:AbortSignal.timeout(3000)});if(r.status===200){console.log(JSON.stringify({status:r.status,body:await r.json()}));return;}}catch{}await new Promise(r=>setTimeout(r,500));}process.exit(2);})()'
```

### 정책 정리 이후의 통신

```powershell
& 'kubectl' '--context' 'kind-flowboard' '--namespace' 'lecture04-20261205' 'exec' 'np-unlabeled' '--' 'timeout' '5' 'redis-cli' '-h' 'flowboard-redis' 'ping'
```
