# 강의별 실습 파일 매핑표

왼쪽 강의 번호로 수업을 찾으세요. 파일명 앞 숫자는 실습 자료의 번호입니다. 13강에서는 12-redis-pvc.yaml을, 19강에서는 16-redis-statefulset.yaml을 엽니다.

| 강의 | 수업 및 실습 안내 | 영상에 나오는 파일 |
|---|---|---|
| 01강 | [쿠버네티스의 역할: 기존 운영과의 차이·선언적 관리](lessons/01-ch01.md) | 개념 학습 |
| 02강 | [쿠버네티스 구조 지도: 실행·제어·요청·저장의 연결](lessons/02-ch21.md) | 개념 학습 |
| 03강 | [사용자 요청과 쿠버네티스 제어 요청은 다른 길을 간다](lessons/03-ch02.md) | 실습 안내의 명령 사용 |
| 04강 | [관측의 기준 만들기: 내 PC·Node·Context·Namespace](lessons/04-ch03.md) | 실습 안내의 명령 사용 |
| 05강 | [프로세스가 떴다는 것과 요청을 받을 준비가 됐다는 것](lessons/05-ch05.md) | [`k8s/05-pod.yaml`](k8s/05-pod.yaml)<br>[`api/server.js`](api/server.js) |
| 06강 | [YAML 한 필드의 영향 범위: 부모·참조·서버 검증](lessons/06-ch08.md) | [`k8s/07-deployment.yaml`](k8s/07-deployment.yaml)<br>[`api/server.js`](api/server.js) |
| 07강 | [Pod를 지웠는데 왜 다시 생길까: 되살림과 새 생성](lessons/07-ch06.md) | [`k8s/07-deployment.yaml`](k8s/07-deployment.yaml) |
| 08강 | [이름은 같은데 연결되지 않는다: Label과 Selector의 계약](lessons/08-ch07.md) | [`k8s/09-service.yaml`](k8s/09-service.yaml) |
| 09강 | [Service의 port부터 app.listen까지 포트 연결 추적](lessons/09-ch10.md) | [`k8s/09-service.yaml`](k8s/09-service.yaml)<br>[`api/server.js`](api/server.js) |
| 10강 | [같은 404도 출처가 다르다: Ingress 규칙과 애플리케이션 경로](lessons/10-ch11.md) | [`k8s/10-ingress.yaml`](k8s/10-ingress.yaml)<br>[`web/default.conf.template`](web/default.conf.template) |
| 11강 | [ConfigMap 변경은 언제 process.env까지 도착할까?](lessons/11-ch13.md) | [`k8s/11-config.yaml`](k8s/11-config.yaml)<br>[`api/server.js`](api/server.js) |
| 12강 | [/ready의 코드 한 줄은 어떻게 트래픽 대상을 바꿀까?](lessons/12-ch14.md) | [`k8s/13-api-operational.yaml`](k8s/13-api-operational.yaml)<br>[`api/server.js`](api/server.js) |
| 13강 | [카운터는 어디에 남는가: Redis 명령에서 PVC까지](lessons/13-ch15.md) | [`k8s/12-redis-pvc.yaml`](k8s/12-redis-pvc.yaml)<br>[`api/server.js`](api/server.js) |
| 14강 | [복제본 확장·버전 교체·롤백은 각각 무엇을 바꿀까?](lessons/14-ch17.md) | [`k8s/14-hpa.yaml`](k8s/14-hpa.yaml) |
| 15강 | [새로운 변경 요청을 구조도로 설명하고 결과로 검증하기](lessons/15-ch20.md) | [`api/server.js`](api/server.js)<br>[`web/index.html`](web/index.html) |
| 16강 | [소스 파일을 바꿨는데 왜 실행 중인 코드는 그대로일까?](lessons/16-ch04.md) | [`api/Dockerfile`](api/Dockerfile)<br>[`web/Dockerfile`](web/Dockerfile) |
| 17강 | [브라우저의 /api/count는 누가 받아서 어디로 보낼까?](lessons/17-ch09.md) | [`k8s/10-web.yaml`](k8s/10-web.yaml)<br>[`web/default.conf.template`](web/default.conf.template)<br>[`web/index.html`](web/index.html) |
| 18강 | [Gateway와 HTTPRoute: 진입점·부모·백엔드의 연결](lessons/18-ch12.md) | [`k8s/18-gateway.yaml`](k8s/18-gateway.yaml) |
| 19강 | [StatefulSet의 고정된 이름은 데이터 복제를 뜻할까?](lessons/19-ch16.md) | [`k8s/16-redis-statefulset.yaml`](k8s/16-redis-statefulset.yaml) |
| 20강 | [Job이 끝났다는 것과 업무가 한 번 처리됐다는 것](lessons/20-ch18.md) | [`k8s/15-jobs.yaml`](k8s/15-jobs.yaml) |
| 21강 | [Namespace·RBAC·NetworkPolicy는 서로 다른 문을 잠근다](lessons/21-ch19.md) | [`k8s/17-namespace-guardrails.yaml`](k8s/17-namespace-guardrails.yaml)<br>[`k8s/17-network-policy.yaml`](k8s/17-network-policy.yaml) |
