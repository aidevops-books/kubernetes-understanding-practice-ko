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
