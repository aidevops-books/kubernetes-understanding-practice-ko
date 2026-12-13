# FlowBoard 실습 판단 가이드

현재 수강 순서는 [21강 목차](README.md#수강-순서별-실습)를 사용합니다. 파일 이름의 번호는 원본 자료 ID이며 수강 순서가 아닙니다. 예를 들어 Gateway는 현재 18강·자료 ID ch12·파일 `k8s/18-gateway.yaml`, Job은 현재 20강·자료 ID ch18·파일 `k8s/15-jobs.yaml`입니다. 전체 대응은 [course-map.csv](course-map.csv)에 있습니다.

## 실행 환경과 Namespace

Docker Host 안에서 kind Node가 컨테이너로 실행되고, 각 Node 안에서 Pod의 컨테이너가 실행됩니다. PC·Node·Pod의 localhost는 서로 다릅니다. 사용자 요청은 브라우저 → Web 프록시 → API Service → API Pod → Redis Service → Redis Pod로 흐릅니다. Scheduler의 배치 판단과 kubelet의 실행 관리는 제어 경로이며 사용자 HTTP 요청이 매번 API Server를 경유하지 않습니다.

| 화면·환경 | 의미 |
|---|---|
| `lecture04-20261205` | 과거 영상의 실제 실행을 기록한 격리 Namespace |
| `flowboard` | 현재 수강생의 정상 서비스·요청·저장·복구 실습 |
| `flowboard-dev` | 자원 기본값·Quota·RBAC 정책 실습 |
| `flowboard-basics` | Redis 없는 기초 Pod 실험 |

과거 출력의 Namespace·UID·IP·시각을 현재 환경의 실행 결과로 바꾸어 읽지 않습니다. 현재 실행 명령은 `lessons/`와 이 문서를 사용합니다. 과거 화면의 축약 명령은 `HISTORICAL_COMMANDS.md`에 실제 실행 인수와 함께 제공합니다.

Node는 클러스터 범위의 자원입니다. Namespace 옵션 없이 조회하며, 영상에서 사용하는 전체 출력 옵션은 다음과 같습니다. 별도 kubeconfig를 사용하면 `--kubeconfig <자신의 파일>`을 함께 지정합니다.

```powershell
kubectl --context kind-flowboard get nodes -o `
  'custom-columns=NAME:.metadata.name,KUBELET:.status.nodeInfo.kubeletVersion,RUNTIME:.status.nodeInfo.containerRuntimeVersion'
```

코드 화면의 하단 설명은 현재 강조 행에 맞추어 바뀝니다. [강조 코드별 설명표](FIELD_CAPTIONS.md)에서 전체 YAML 경로와 설명을 대조할 수 있습니다. 정적 슬라이드는 공통 하단 문구를 생략하고 PPTX 노트와 코드 가이드에서 필드별 설명을 제공합니다.

## YAML 검증과 세 가지 포트

`--dry-run=client`는 클라이언트에서 요청을 준비하고 기본 구조를 확인합니다. `--dry-run=server`는 서버에 보내 API 검증·Admission 처리를 거치지만 객체를 저장하지 않습니다. 두 방식 모두 프로그램 정상 실행·통신·데이터 유지의 증거는 아닙니다.

| 항목 | 이 예제의 의미 |
|---|---|
| Service `port: 80` | 다른 Pod가 Service로 접속할 포트 |
| Service `targetPort: 3000` | 선택된 API Pod로 전달할 목적지 포트 |
| Pod `containerPort: 3000` | 컨테이너의 포트 선언·메타데이터 |
| `app.listen(PORT)` | 실제 프로세스가 연결을 받는 포트 |

containerPort를 바꾸는 것만으로 프로그램의 리슨 포트가 바뀌지 않습니다. Web의 상대 주소 `/api/count`는 브라우저가 연 Web 주소로 전송되고, Nginx가 `flowboard-api:80`으로 전달합니다. 브라우저가 클러스터 내부 Service DNS에 직접 접속하는 구조가 아닙니다.

## Gateway와 Ingress

[추가 구성 안내](addons/README.md)에 따라 Gateway API CRD와 지원 Controller를 준비합니다. 객체 생성과 실제 요청 성공은 별개입니다. Ingress 경로 매칭과 URL 재작성도 별개이며 Controller 규칙·Web·API 중 어디에서 404가 발생했는지 응답과 로그를 대조합니다.

| 조건 | 확인할 의미 |
|---|---|
| Gateway `Accepted` | Gateway 설정 수용 여부 |
| Gateway `Programmed` | 데이터 플레인 설정 반영 여부 |
| HTTPRoute 부모별 `Accepted` | 그 부모에 대한 Route 수용 여부 |
| HTTPRoute `ResolvedRefs` | backendRefs 등 참조 대상의 유효성 |
| 실제 HTTP 요청 | 사용자 진입점에서 기능이 동작하는지 |

각 조건은 `type`만 찾지 말고 `status: "True"`, `reason`, `observedGeneration`을 현재 리소스의 `metadata.generation`과 함께 확인합니다. 부모 Gateway가 여러 개라면 `parentRef`와 `controllerName`별로 읽습니다.

```powershell
kubectl --context kind-flowboard --namespace flowboard get gateway flowboard-gateway -o yaml
kubectl --context kind-flowboard --namespace flowboard get httproute flowboard-route -o yaml
curl.exe -i --max-time 5 http://127.0.0.1:18080/api/count
```

## ConfigMap·Secret과 주입 시점

`DB_PASSWORD: password123`은 실습용 예제이며 실제 비밀번호가 아닙니다. 실제 비밀번호·토큰·kubeconfig를 Git에 커밋하지 않습니다. Base64 인코딩은 암호화가 아니며 Secret 저장 시 암호화와 RBAC 등 접근 제어는 별도입니다. 이 API는 DB_PASSWORD를 사용한 Redis 인증을 구현하지 않습니다.

| 주입 방식 | 변경 반영 |
|---|---|
| 환경 변수 | 새 컨테이너 필요. Deployment rollout restart 등으로 교체 |
| 일반적인 볼륨 마운트 | kubelet 동기화·캐시 지연 후 파일 갱신 가능 |
| subPath 마운트 | 자동 갱신되지 않음 |
| 애플리케이션 내부 캐시 | 파일이 바뀌어도 별도 재로딩 필요 가능 |

## Probe와 공통 의존성

| Probe | 실패 시 동작 |
|---|---|
| startupProbe | 임계값을 넘으면 컨테이너 재시작. 성공 전 readiness/liveness 대기 |
| readinessProbe | 준비 상태 실패. 새 요청의 Service 대상 선택에 반영하며 재시작 사유 자체는 아님 |
| livenessProbe | 임계값을 넘으면 컨테이너 재시작 |

`redisClient.isReady`는 연결 상태이며 개별 명령의 성공을 보장하지 않습니다. 모든 API Pod가 같은 Redis에 의존하므로 Redis 장애 때 모두 Ready가 해제될 수 있습니다. 이미 열린 연결은 readiness 실패만으로 즉시 종료된다고 보장하지 않습니다. 외부 의존성을 liveness 조건에 넣으면 의존성 장애 중 API까지 반복 재시작할 수 있습니다.

## Redis·PVC·StatefulSet

| 구성 | 역할 |
|---|---|
| 메모리 | 실행 중 데이터 |
| RDB | 특정 시점의 데이터 스냅샷 |
| AOF | 변경 명령 기록 |
| PVC | 파일을 저장할 영속 공간 요청 |

PVC가 연결되어도 애플리케이션이 해당 마운트 경로에 기록하지 않으면 데이터는 유지되지 않습니다. `SAVE`는 동기식으로 저장하며 큰 데이터에서는 다른 요청 처리가 지연됩니다. 운영에서 `BGSAVE`를 사용할 때도 요청 접수와 저장 완료를 구분하고 `INFO persistence`의 진행 상태·마지막 저장 결과를 확인합니다. 복구·백업·복제는 각각 설계해야 합니다.

| 항목 | Deployment | StatefulSet |
|---|---|---|
| Pod 이름 | 교체 시 달라질 수 있음 | 서수 기반 이름 유지 |
| Pod UID | 교체 시 새 값 | 교체 시 새 값 |
| Pod별 PVC | 별도 설계 | volumeClaimTemplates 활용 |
| 생성 순서 | 일반적으로 병렬 관리 | 기본 OrderedReady는 순차 관리 |
| 데이터 복제·이전 | 별도 구현·작업 | 별도 구현·작업 |

Pod 교체 전후 UID가 달라졌는지와 저장 값이 같은지를 모두 확인합니다. Deployment Redis와 StatefulSet Redis는 다른 PVC를 사용하므로 전환 시 데이터가 자동 이전되지 않습니다. StatefulSet만으로 Redis 고가용성이 완성되지 않습니다.

## HPA와 롤백

CPU 사용률은 노드 전체가 아니라 Pod CPU 요청량을 기준으로 계산합니다. 이 예제의 API 컨테이너 requests는 250m이므로 70%는 175m입니다. 요청량이 100m인 별도 예라면 사용량 50m·70m·150m은 각각 50%·70%·150%입니다. 여러 컨테이너의 Resource 지표는 컨테이너별 requests와 Pod 합산 범위를 함께 확인합니다. CPU requests와 Metrics Server 등의 메트릭 제공 구성이 필요합니다. `<unknown>`은 확장 성공이 아닙니다. Deployment 롤백은 Pod 템플릿을 되돌리는 동작이며 외부 데이터·ConfigMap 내용·DB 스키마까지 자동 복원하지 않습니다.

## Job 완료와 업무 성공

`k8s/15-jobs.yaml`은 `set -eu`, `redis-cli -e`, 실패 처리와 값 검증을 사용합니다. Redis 조회 실패·키 누락·비숫자 값이면 성공 보고서를 출력하지 않고 실패합니다. 방문 횟수가 음수가 아닌 정수라는 실습의 업무 조건입니다. 재시도·중복 실행을 고려한 업무 멱등성은 별도 설계합니다. `concurrencyPolicy: Forbid`는 같은 CronJob의 일정 중복 실행을 제한하지만 모든 중복 처리나 정확히 한 번 실행을 보장하지 않습니다.

## NetworkPolicy와 종료 코드

143만으로 정책 차단을 확정하지 않습니다. `timeout 5`가 프로세스에 종료 신호를 보낸 결과일 수 있습니다. NetworkPolicy를 시행하는 CNI에서 같은 Redis의 정상 작동·정책 전 성공·정책 후 미허용 출발지 실패·허용 출발지 성공을 함께 비교합니다. 객체 생성만으로 시행을 확인할 수 없습니다.

`kubectl logs`의 Exit Code 0은 로그 조회 성공이며 로그에 적힌 애플리케이션의 성공을 뜻하지 않습니다. `redis_port_invalid`가 보이면 Pod의 컨테이너 종료 상태를 별도로 확인합니다. 137도 OOMKilled 사유와 메모리 조건을 함께 확인해야 합니다.

## 공식 참고 자료

- [Kubernetes ConfigMap](https://kubernetes.io/docs/concepts/configuration/configmap/)
- [Kubernetes Secret](https://kubernetes.io/docs/concepts/configuration/secret/)
- [Probe](https://kubernetes.io/docs/concepts/configuration/liveness-readiness-startup-probes/)
- [HPA](https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/)
- [Gateway API 상태 조건](https://gateway-api.sigs.k8s.io/api-types/gateway/)
- [Redis SAVE](https://redis.io/docs/latest/commands/save/)
- [Redis BGSAVE](https://redis.io/docs/latest/commands/bgsave/)
