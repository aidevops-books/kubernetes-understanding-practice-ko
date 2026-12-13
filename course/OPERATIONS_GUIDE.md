# FlowBoard 재실습과 장애 확인

명령은 프로젝트 루트 PowerShell에서 실행합니다. Context는 `kind-flowboard`, Namespace는 `flowboard`입니다. 별도 kubeconfig를 사용하면 모든 스크립트에 같은 `-Kubeconfig <파일>`을 전달하고 kubectl에도 `--kubeconfig <파일>`을 지정합니다.

## 정상 상태로 복귀

```powershell
scripts/service.ps1
scripts/verify.ps1
```

service의 기본 Redis 모델은 Deployment이며, StatefulSet 실험 후에는 다른 Redis 모델을 0으로 줄입니다. PVC는 유지하며 두 모델의 데이터는 자동 이전되지 않습니다. 이 명령이 NetworkPolicy·잘못된 이미지·모든 보조 실험까지 자동 정리하는 것은 아닙니다. 먼저 해당 강의의 복구 명령으로 원인을 되돌립니다.

```powershell
kubectl --context kind-flowboard --namespace flowboard delete networkpolicy redis-allow-clients --ignore-not-found
kubectl --context kind-flowboard --namespace flowboard delete pod np-unlabeled np-labeled --ignore-not-found
kubectl --context kind-flowboard --namespace flowboard delete ingress flowboard-ingress --ignore-not-found
kubectl --context kind-flowboard --namespace flowboard delete httproute flowboard-route --ignore-not-found
kubectl --context kind-flowboard --namespace flowboard delete gateway flowboard-gateway --ignore-not-found
kubectl --context kind-flowboard --namespace flowboard delete hpa flowboard-api --ignore-not-found
scripts/service.ps1
scripts/verify.ps1
```

실제 HPA 이름은 `get hpa`로 먼저 확인합니다. 이 정리는 실습으로 만든 해당 이름에만 적용합니다. 실행 중인 port-forward는 해당 터미널에서 Ctrl+C로 종료합니다. 완료한 Job은 같은 이름으로 다시 만들 수 없으므로 실행이 끝났는지 확인한 뒤 해당 Job만 지우거나 새 이름으로 만듭니다. CronJob을 지워도 이미 만든 Job까지 모두 제거되는 것은 아닙니다. 재실습을 위해 PVC·Namespace·클러스터를 통째로 삭제할 필요는 없습니다.

## kubectl 확인 순서

```powershell
kubectl config get-contexts
kubectl --context kind-flowboard get nodes -o wide
kubectl --context kind-flowboard --namespace flowboard get pods -o wide
kubectl --context kind-flowboard --namespace flowboard get deployments,statefulsets,services,pvc
kubectl --context kind-flowboard --namespace flowboard get endpointslices -l kubernetes.io/service-name=flowboard-api -o yaml
kubectl --context kind-flowboard --namespace flowboard describe deployment flowboard-api
kubectl --context kind-flowboard --namespace flowboard logs deployment/flowboard-api --tail=50
kubectl --context kind-flowboard --namespace flowboard get events --sort-by=.metadata.creationTimestamp
kubectl --context kind-flowboard --namespace flowboard exec deployment/flowboard-api -- printenv REDIS_HOST REDIS_PORT
scripts/verify.ps1
```

| 증상 | 우선 확인 |
|---|---|
| API 서버 접속 거절 | Docker·kind Node 컨테이너 실행과 kubeconfig 서버 주소 |
| ImagePullBackOff | 이미지 태그·kind 로드·Pod 실제 이미지·pullPolicy |
| Pending | describe의 스케줄링 이유·requests·PVC |
| Running이지만 Ready 아님 | readiness 응답·Redis Endpoint·연결 설정 |
| 404 | 사용자 진입점·Ingress/Route 조건·Web/앱의 응답 출처 |
| 502/504·접속 실패 | Service Endpoint와 선택된 Pod Ready·포트 |
| ConfigMap을 바꿔도 값 유지 | 환경 변수 주입 시점과 새 Pod 여부 |
| PVC Bound인데 값 소실 | RDB/AOF 설정·실제 마운트 경로·저장 완료·다른 PVC 전환 여부 |
| Job Complete인데 내용 이상 | 마지막 명령만 성공했는지·업무 값 검증·로그 |
| NetworkPolicy 후 양쪽 모두 PONG | CNI 시행 여부·선택 Label·정책 Namespace |

로그 공유 전 비밀번호·토큰·연결 문자열·kubeconfig를 제거합니다. 오류 객체 전체를 외부 응답에 반환하거나 로그에 기록하지 않습니다.
