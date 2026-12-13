# 쿠버네티스, 한 번에 잡기 — FlowBoard 실습

이번 강의의 **핵심 15강 + 선택 심화 6강** 실습 저장소입니다. Web → API → Redis를 연결하고 배치·요청·저장·장애·복구를 확인합니다.

## Git으로 받기

```powershell
git clone https://github.com/aidevops-books/kubernetes-understanding-practice-ko.git
cd kubernetes-understanding-practice-ko/course
```

Git 없이 받으려면 **Code → Download ZIP**을 선택하고 압축을 푼 뒤 `course/` 폴더를 엽니다.

## 시작하기

Windows PowerShell 5.1 이상, Docker Linux 컨테이너 엔진, kind, kubectl을 준비합니다. 아래 명령은 `course/`에서 실행합니다.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/setup.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/service.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/verify.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/port-forward.ps1
```

마지막 터미널을 유지하고 http://127.0.0.1:18081 을 엽니다. 포트가 사용 중이면 `-Port 18082`를 지정합니다. 다른 터미널에서도 `course/`를 작업 위치로 사용합니다.

전체 YAML을 한 번에 적용하지 말고 [21강 실습 목차](course/README.md#수강-순서별-실습)의 시작 조건·명령·확인·복구 순서를 따릅니다. 정상 서비스는 `flowboard`, 개발 정책은 `flowboard-dev`, 기초 Pod 실험은 `flowboard-basics` Namespace를 사용합니다. PVC는 자동으로 삭제하지 않습니다.

## 자료 안내

| 경로 | 내용 |
|---|---|
| [course/README.md](course/README.md) | 준비물과 21강 실습 목차 |
| [course/lessons/](course/lessons/) | 수강 순서별 실행·관측·복구 |
| [course/course-map.csv](course/course-map.csv) | 수강 순서와 원본 자료 ID·파일 대응 |
| [course/api/](course/api/), [course/web/](course/web/) | 직접 빌드할 애플리케이션 소스 |
| [course/k8s/](course/k8s/) | 단계별 Kubernetes YAML |
| [course/addons/README.md](course/addons/README.md) | Ingress·Gateway·HPA·NetworkPolicy 추가 준비 |
| [companion/](companion/) | 기존 Mini CloudShop 실습 경로 |

현재 강의는 `course/`를 사용합니다. `companion/`은 기존 이용자의 파일 경로를 보존하며, 두 프로젝트의 이미지·Namespace·명령을 섞지 않습니다. 이번 강의의 이미지 소스는 `course/api/`, `course/web/`에 모두 포함되어 있습니다.

## 업데이트

```powershell
# 저장소 루트에서 실행
git status
git pull --ff-only
```

수정한 파일이 있다면 먼저 커밋하거나 별도로 보관한 뒤 업데이트합니다. 오류 제보에는 수강 순서·원본 자료 ID·도구 버전·명령·오류를 적고 kubeconfig, 비밀번호, 토큰은 포함하지 않습니다.

## 라이선스

Copyright © 2026 John Bae

- 실습 코드·명령·설정: [MIT](LICENSE)
- 설명 문서: [CC BY-NC-ND 4.0](LICENSE-docs). 문서의 코드·명령은 MIT 적용.
- 외부 이미지와 추가 구성 요소는 각 프로젝트 라이선스를 따릅니다.
## 복습·검증 자료

- [기술 판단 가이드](course/TECHNICAL_GUIDE.md): Gateway 조건·Secret·Probe·HPA·저장·종료 코드
- [재실습·장애 해결과 kubectl 명령](course/OPERATIONS_GUIDE.md)
- [화면에서 생략한 전체 명령 기록](course/HISTORICAL_COMMANDS.md)
- [Job 실패 전파 Before & After](course/JOB_FAILURE_COMPARISON.md)
- [Pod UID와 저장 값의 실제 비교](course/PERSISTENCE_COMPARISON.md)
- [상황 문제 모음](course/QUIZ_WORKBOOK.md)
- [정책 강의 내부 챕터](course/POLICY_CHAPTERS.md)
- [최종 성취도 체크리스트](course/FINAL_CHECKLIST.md) · [PDF](course/FINAL_CHECKLIST.pdf)
- [강조 코드별 화면 설명과 YAML 전체 경로](course/FIELD_CAPTIONS.md)

- [HPA 기본 70%와 별도 실험 60% 구분](course/HPA_EXPERIMENTS.md)
- [CronJob SAVE 오류 전파 실제 검증](course/SNAPSHOT_VERIFICATION.md)
