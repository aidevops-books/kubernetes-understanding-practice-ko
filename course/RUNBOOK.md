# FlowBoard 실행 순서

[현재 21강 실습 목차](README.md#수강-순서별-실습)를 기준으로 실행합니다.

## 정상 상태

```powershell
scripts/setup.ps1
scripts/service.ps1
scripts/verify.ps1
```

## 장애·저장·심화

- 장애·복구: [12강](lessons/12-ch14.md), [15강](lessons/15-ch20.md)
- Deployment PVC 유지: [13강](lessons/13-ch15.md)
- StatefulSet PVC 유지: [19강](lessons/19-ch16.md)
- Job·CronJob: [20강](lessons/20-ch18.md)
- 권한·자원·통신 정책: [21강](lessons/21-ch19.md)

강의별 시작 조건과 복구 명령을 확인합니다. 원본 YAML을 파일 번호순으로 전부 적용하는 절차가 아닙니다.


## 개발 정책 Namespace

개발 정책 실습은 날짜가 없는 `flowboard-dev`를 사용합니다. 강좌의 YAML과 권한 주체 참조를 같은 Namespace로 맞춥니다.

```powershell
kubectl --context kind-flowboard apply -f k8s/17-namespace-guardrails.yaml
kubectl --context kind-flowboard --namespace flowboard-dev auth can-i get pods --as=system:serviceaccount:flowboard-dev:dev-viewer
kubectl --context kind-flowboard --namespace flowboard-dev auth can-i delete pods --as=system:serviceaccount:flowboard-dev:dev-viewer
```

기존 서비스 요청·저장·장애 실험의 기록에는 당시 격리 환경의 Namespace가 남아 있습니다. 실제 결과를 다른 Namespace의 결과로 치환하지 않습니다. 공유 환경에서는 자신의 Namespace와 YAML·명령·권한 주체를 함께 맞추어 실습합니다.
