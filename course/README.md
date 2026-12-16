# 쿠버네티스, 한 번에 잡기 — FlowBoard 실습 소스

현재 v1.6 강좌의 **핵심 15강 + 선택 심화 6강** 순서에 맞춘 프로젝트입니다. Web → API → Redis를 연결하고 실행·제어·통신·저장·복구를 확인합니다.

[강의별 실습 파일 매핑표](course-map.md) · [CSV 다운로드](course-map.csv)

## 시작하기

Windows PowerShell 5.1 이상, Docker의 Linux 컨테이너 엔진, kind, kubectl을 준비합니다. 압축을 풀고 프로젝트 루트에서 실행합니다. 설치된 도구와 Node 버전은 `kubectl --context kind-flowboard get nodes -o wide`로 확인합니다. 기본 Node 이미지는 설치된 kind 버전에 따르며 필요하면 setup의 `-NodeImage`로 직접 지정합니다.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/setup.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/service.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/verify.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/port-forward.ps1
```

마지막 명령을 유지한 채 http://127.0.0.1:18081 을 엽니다. 포트 사용 중이면 `-Port 18082`를 지정합니다. 정상 검사는 실제 API 상태와 Web → API → Redis 응답을 조회하며 방문 횟수를 증가시킵니다.

기존 클러스터를 사용할 때 이미지를 다시 만들 필요가 없다면 setup에 `-SkipBuild`를 지정합니다. 별도 kubeconfig를 쓰는 경우 모든 스크립트에 `-Kubeconfig <파일>`을 동일하게 전달합니다. `-Cluster flowboard-user01`로 개인용 kind 클러스터를 만들 수 있습니다. 스크립트는 flowboard 또는 flowboard-* 이름의 클러스터와 Namespace만 대상으로 삼으며 전역 current-context를 전환하지 않습니다. 새 클러스터 생성은 kind 자체의 kubeconfig 등록 동작을 따릅니다.

## 폴더와 상태

- `api/`, `web/`: 영상에서 설명하는 실제 애플리케이션과 Dockerfile.
- `k8s/`: 영상의 원본 파일명·내용·들여쓰기를 보존한 단계별 선언. 번호순 일괄 적용하지 않습니다.
- `lessons/`: 현재 **수강 순서 01~21**의 시작 조건·명령·확인·복구.
- `scripts/`: 준비·정상 서비스·관측·포트 포워딩.
- `course-map.json`, `course-map.csv`: 수강 순서 ↔ 원본 자료 ID ↔ 실습 파일.
- `addons/README.md`: Ingress·Gateway·HPA·NetworkPolicy의 추가 준비.
- 루트의 장애 YAML: 이미지 오류·스케줄링·OOM 등 명시적으로 선택해 실행하는 예제. 정상 서비스 구성에는 적용하지 않습니다.

기본 서비스 Namespace는 `flowboard`, 개발 정책은 `flowboard-dev`, 기초 Pod 실험은 `flowboard-basics`입니다. 과거 영상의 실제 실행 결과에는 당시 격리 Namespace·UID·IP·시각이 남아 있습니다. 해당 기록을 새 환경의 실행 결과로 치환하지 않습니다. 학습할 설정과 동작은 강의별 대응표로 대조합니다.

`service.ps1`의 Redis 기본 모델은 Deployment입니다. `-RedisMode StatefulSet`은 다른 모델을 0개로 줄인 뒤 별도 PVC의 StatefulSet을 준비합니다. 두 모델 사이 데이터는 자동 이전하지 않으며 PVC는 자동 삭제하지 않습니다. 19강 안내에서 비교 조건을 먼저 확인합니다.

## 수강 순서별 실습

파일명의 과거 번호와 소스 주석의 Chapter 표기는 원본 예제의 식별자이며 현재 수강 순서와 다릅니다. 아래 순서로 학습합니다.

|수강 순서|자료 ID|실습 안내|
|---|---|---|
|01|ch01|[쿠버네티스의 역할: 기존 운영과의 차이·선언적 관리](lessons/01-ch01.md)|
|02|ch21|[쿠버네티스 구조 지도: 실행·제어·요청·저장의 연결](lessons/02-ch21.md)|
|03|ch02|[사용자 요청과 쿠버네티스 제어 요청은 다른 길을 간다](lessons/03-ch02.md)|
|04|ch03|[관측의 기준 만들기: 내 PC·Node·Context·Namespace](lessons/04-ch03.md)|
|05|ch05|[프로세스가 떴다는 것과 요청을 받을 준비가 됐다는 것](lessons/05-ch05.md)|
|06|ch08|[YAML 한 필드의 영향 범위: 부모·참조·서버 검증](lessons/06-ch08.md)|
|07|ch06|[Pod를 지웠는데 왜 다시 생길까: 되살림과 새 생성](lessons/07-ch06.md)|
|08|ch07|[이름은 같은데 연결되지 않는다: Label과 Selector의 계약](lessons/08-ch07.md)|
|09|ch10|[Service의 port부터 app.listen까지 포트 연결 추적](lessons/09-ch10.md)|
|10|ch11|[같은 404도 출처가 다르다: Ingress 규칙과 애플리케이션 경로](lessons/10-ch11.md)|
|11|ch13|[ConfigMap 변경은 언제 process.env까지 도착할까?](lessons/11-ch13.md)|
|12|ch14|[/ready의 코드 한 줄은 어떻게 트래픽 대상을 바꿀까?](lessons/12-ch14.md)|
|13|ch15|[카운터는 어디에 남는가: Redis 명령에서 PVC까지](lessons/13-ch15.md)|
|14|ch17|[복제본 확장·버전 교체·롤백은 각각 무엇을 바꿀까?](lessons/14-ch17.md)|
|15|ch20|[새로운 변경 요청을 구조도로 설명하고 결과로 검증하기](lessons/15-ch20.md)|
|16|ch04|[소스 파일을 바꿨는데 왜 실행 중인 코드는 그대로일까?](lessons/16-ch04.md)|
|17|ch09|[브라우저의 /api/count는 누가 받아서 어디로 보낼까?](lessons/17-ch09.md)|
|18|ch12|[Gateway와 HTTPRoute: 진입점·부모·백엔드의 연결](lessons/18-ch12.md)|
|19|ch16|[StatefulSet의 고정된 이름은 데이터 복제를 뜻할까?](lessons/19-ch16.md)|
|20|ch18|[Job이 끝났다는 것과 업무가 한 번 처리됐다는 것](lessons/20-ch18.md)|
|21|ch19|[Namespace·RBAC·NetworkPolicy는 서로 다른 문을 잠근다](lessons/21-ch19.md)|

## 결과를 읽는 기준

Pod Running, Ready, Service Endpoint, HTTP 응답, 저장 데이터는 각각 확인합니다. 예상 실패가 나오는 실습은 해당 강의에 이유와 복구 명령을 적었습니다. NetworkPolicy는 객체 생성만으로 시행을 확인하지 않습니다. 실습 후 복구 명령을 실행하고 verify로 정상 응답을 확인합니다. Namespace·PVC·클러스터 전체 삭제는 자동 실행하지 않습니다.

## 복습·검증 자료

- [GitHub 실습 저장소](https://github.com/aidevops-books/kubernetes-understanding-practice-ko/tree/main/course)
- [기술 판단 가이드](TECHNICAL_GUIDE.md)
- [재실습·장애 확인과 kubectl 명령](OPERATIONS_GUIDE.md)
- [화면에서 생략한 전체 명령 기록](HISTORICAL_COMMANDS.md)
- [Job 실패 전파 비교](JOB_FAILURE_COMPARISON.md)
- [상황 문제 모음](QUIZ_WORKBOOK.md)
- [최종 성취도 체크리스트](FINAL_CHECKLIST.md) · [PDF](FINAL_CHECKLIST.pdf)

- [Pod UID와 저장 값 실제 비교](PERSISTENCE_COMPARISON.md)

- [정책 강의 내부 챕터](POLICY_CHAPTERS.md)

- [강조 코드별 화면 설명](FIELD_CAPTIONS.md)

- [HPA 70%·60% 실험 구분과 사용률 계산](HPA_EXPERIMENTS.md)

- [CronJob SAVE 오류 전파 실제 검증](SNAPSHOT_VERIFICATION.md)
