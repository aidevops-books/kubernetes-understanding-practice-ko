# 강조 코드별 화면 설명

현재 강조 행의 전체 YAML 경로와 리소스 종류를 기준으로 표시하는 설명입니다. 같은 파일이라도 강조 행이 바뀌면 설명이 바뀝니다. 해석이 모호한 행은 설명을 표시하지 않습니다. 정적 슬라이드는 하단의 공통 설명을 생략하고, PPTX 노트와 아래 표에 필드별 설명을 제공합니다.

|수강 순서|자료 ID|원본 파일·행|YAML 경로|화면 설명|
|---|---|---|---|---|
|05|ch05|05-pod.yaml:4|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|05|ch05|05-pod.yaml:5|kind|이 문서가 생성할 리소스 종류는 Pod입니다.|
|05|ch05|05-pod.yaml:6|metadata|리소스 자체의 식별 정보를 묶습니다.|
|05|ch05|05-pod.yaml:7|metadata.name|Pod 리소스 이름은 flowboard-api입니다.|
|05|ch05|05-pod.yaml:10|spec|Pod에 원하는 동작을 선언하는 본문입니다.|
|05|ch05|05-pod.yaml:13|spec.containers.[].image|컨테이너는 flowboard-api:1.0 이미지를 실행합니다.|
|05|ch05|05-pod.yaml:14|spec.containers.[].imagePullPolicy|노드에 이미지가 있으면 재사용하고, 없으면 가져옵니다.|
|05|ch05|05-pod.yaml:16|spec.containers.[].ports.[].containerPort|컨테이너 포트 3000 선언이며 실제 리슨은 앱이 결정합니다.|
|06|ch08|07-deployment.yaml:2|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|06|ch08|07-deployment.yaml:3|kind|이 문서가 생성할 리소스 종류는 Deployment입니다.|
|06|ch08|07-deployment.yaml:4|metadata|리소스 자체의 식별 정보를 묶습니다.|
|06|ch08|07-deployment.yaml:9|spec.replicas|유지하려는 Pod 수는 3개입니다.|
|06|ch08|07-deployment.yaml:10|spec.selector|Deployment이 관리할 Pod의 선택 조건입니다.|
|06|ch08|07-deployment.yaml:11|spec.selector.matchLabels|Deployment의 Pod 선택 조건을 키와 값으로 지정합니다.|
|06|ch08|07-deployment.yaml:13|spec.template|새 Pod를 만들 때 사용할 명세입니다.|
|06|ch08|07-deployment.yaml:14|spec.template.metadata|새 Pod에 붙일 식별 정보입니다.|
|06|ch08|07-deployment.yaml:19|spec.template.spec.containers.[].name|Pod 내부의 컨테이너 이름은 api입니다.|
|06|ch08|07-deployment.yaml:20|spec.template.spec.containers.[].image|컨테이너는 flowboard-api:1.0 이미지를 실행합니다.|
|06|ch08|07-deployment.yaml:21|spec.template.spec.containers.[].imagePullPolicy|노드에 이미지가 있으면 재사용하고, 없으면 가져옵니다.|
|06|ch08|07-deployment.yaml:23|spec.template.spec.containers.[].ports.[].containerPort|컨테이너 포트 3000 선언이며 실제 리슨은 앱이 결정합니다.|
|07|ch06|07-deployment.yaml:2|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|07|ch06|07-deployment.yaml:3|kind|이 문서가 생성할 리소스 종류는 Deployment입니다.|
|07|ch06|07-deployment.yaml:4|metadata|리소스 자체의 식별 정보를 묶습니다.|
|07|ch06|07-deployment.yaml:9|spec.replicas|유지하려는 Pod 수는 3개입니다.|
|07|ch06|07-deployment.yaml:10|spec.selector|Deployment이 관리할 Pod의 선택 조건입니다.|
|07|ch06|07-deployment.yaml:11|spec.selector.matchLabels|Deployment의 Pod 선택 조건을 키와 값으로 지정합니다.|
|07|ch06|07-deployment.yaml:13|spec.template|새 Pod를 만들 때 사용할 명세입니다.|
|07|ch06|07-deployment.yaml:14|spec.template.metadata|새 Pod에 붙일 식별 정보입니다.|
|07|ch06|07-deployment.yaml:19|spec.template.spec.containers.[].name|Pod 내부의 컨테이너 이름은 api입니다.|
|07|ch06|07-deployment.yaml:20|spec.template.spec.containers.[].image|컨테이너는 flowboard-api:1.0 이미지를 실행합니다.|
|07|ch06|07-deployment.yaml:21|spec.template.spec.containers.[].imagePullPolicy|노드에 이미지가 있으면 재사용하고, 없으면 가져옵니다.|
|07|ch06|07-deployment.yaml:23|spec.template.spec.containers.[].ports.[].containerPort|컨테이너 포트 3000 선언이며 실제 리슨은 앱이 결정합니다.|
|08|ch07|09-service.yaml:2|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|08|ch07|09-service.yaml:3|kind|이 문서가 생성할 리소스 종류는 Service입니다.|
|08|ch07|09-service.yaml:8|spec.selector|Service가 전달할 Pod를 레이블 조건으로 선택합니다.|
|08|ch07|09-service.yaml:10|spec.ports|Service 포트와 Pod의 대상 포트를 연결하는 목록입니다.|
|08|ch07|09-service.yaml:11|spec.ports.[].port|Service가 요청을 받는 포트는 80입니다.|
|08|ch07|09-service.yaml:12|spec.ports.[].targetPort|Service 요청을 Pod의 3000번 포트로 전달합니다.|
|09|ch10|09-service.yaml:2|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|09|ch10|09-service.yaml:3|kind|이 문서가 생성할 리소스 종류는 Service입니다.|
|09|ch10|09-service.yaml:8|spec.selector|Service가 전달할 Pod를 레이블 조건으로 선택합니다.|
|09|ch10|09-service.yaml:10|spec.ports|Service 포트와 Pod의 대상 포트를 연결하는 목록입니다.|
|09|ch10|09-service.yaml:11|spec.ports.[].port|Service가 요청을 받는 포트는 80입니다.|
|09|ch10|09-service.yaml:12|spec.ports.[].targetPort|Service 요청을 Pod의 3000번 포트로 전달합니다.|
|10|ch11|10-ingress.yaml:2|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|10|ch11|10-ingress.yaml:3|kind|이 문서가 생성할 리소스 종류는 Ingress입니다.|
|10|ch11|10-ingress.yaml:4|metadata|리소스 자체의 식별 정보를 묶습니다.|
|10|ch11|10-ingress.yaml:11|spec.rules.[].http.paths.[].path|요청 경로 /api의 매칭 조건입니다.|
|10|ch11|10-ingress.yaml:15|spec.rules.[].http.paths.[].backend.service.name|요청을 전달할 Service는 flowboard-api입니다.|
|10|ch11|10-ingress.yaml:18|spec.rules.[].http.paths.[].path|요청 경로 /health의 매칭 조건입니다.|
|10|ch11|10-ingress.yaml:22|spec.rules.[].http.paths.[].backend.service.name|요청을 전달할 Service는 flowboard-api입니다.|
|10|ch11|10-ingress.yaml:25|spec.rules.[].http.paths.[].path|요청 경로 /의 매칭 조건입니다.|
|10|ch11|10-ingress.yaml:29|spec.rules.[].http.paths.[].backend.service.name|요청을 전달할 Service는 flowboard-web입니다.|
|11|ch13|11-config.yaml:2|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|11|ch13|11-config.yaml:3|kind|이 문서가 생성할 리소스 종류는 ConfigMap입니다.|
|11|ch13|11-config.yaml:4|metadata|리소스 자체의 식별 정보를 묶습니다.|
|11|ch13|11-config.yaml:10|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|11|ch13|11-config.yaml:11|kind|이 문서가 생성할 리소스 종류는 Secret입니다.|
|12|ch14|13-api-operational.yaml:38|spec.template.spec.containers.[].livenessProbe|실패 임계값을 넘으면 컨테이너 재시작을 요청합니다.|
|12|ch14|13-api-operational.yaml:39|spec.template.spec.containers.[].livenessProbe.httpGet|경로와 포트를 지정해 HTTP Probe를 수행합니다.|
|12|ch14|13-api-operational.yaml:40|spec.template.spec.containers.[].livenessProbe.httpGet.path|Probe의 HTTP 검사 경로는 /health입니다.|
|12|ch14|13-api-operational.yaml:46|spec.template.spec.containers.[].readinessProbe.httpGet.port|Probe가 컨테이너의 3000번 포트에 요청합니다.|
|13|ch15|12-redis-pvc.yaml:2|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|13|ch15|12-redis-pvc.yaml:3|kind|이 문서가 생성할 리소스 종류는 PersistentVolumeClaim입니다.|
|13|ch15|12-redis-pvc.yaml:13|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|13|ch15|12-redis-pvc.yaml:18|spec.replicas|유지하려는 Pod 수는 1개입니다.|
|13|ch15|12-redis-pvc.yaml:19|spec.selector|Deployment이 관리할 Pod의 선택 조건입니다.|
|13|ch15|12-redis-pvc.yaml:20|spec.selector.matchLabels|Deployment의 Pod 선택 조건을 키와 값으로 지정합니다.|
|13|ch15|12-redis-pvc.yaml:22|spec.template|새 Pod를 만들 때 사용할 명세입니다.|
|13|ch15|12-redis-pvc.yaml:23|spec.template.metadata|새 Pod에 붙일 식별 정보입니다.|
|13|ch15|12-redis-pvc.yaml:29|spec.template.spec.containers.[].image|컨테이너는 redis:7-alpine 이미지를 실행합니다.|
|13|ch15|12-redis-pvc.yaml:30|spec.template.spec.containers.[].volumeMounts|컨테이너 경로와 Pod 볼륨을 연결합니다.|
|13|ch15|12-redis-pvc.yaml:32|spec.template.spec.containers.[].volumeMounts.[].mountPath|컨테이너의 /data 경로에 볼륨을 연결합니다.|
|13|ch15|12-redis-pvc.yaml:38|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|13|ch15|12-redis-pvc.yaml:39|kind|이 문서가 생성할 리소스 종류는 Service입니다.|
|13|ch15|12-redis-pvc.yaml:40|metadata|리소스 자체의 식별 정보를 묶습니다.|
|13|ch15|12-redis-pvc.yaml:43|spec.selector|Service가 전달할 Pod를 레이블 조건으로 선택합니다.|
|13|ch15|12-redis-pvc.yaml:46|spec.ports.[].port|Service가 요청을 받는 포트는 6379입니다.|
|13|ch15|12-redis-pvc.yaml:47|spec.ports.[].targetPort|Service 요청을 Pod의 6379번 포트로 전달합니다.|
|14|ch17|14-hpa.yaml:2|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|14|ch17|14-hpa.yaml:3|kind|이 문서가 생성할 리소스 종류는 HorizontalPodAutoscaler입니다.|
|14|ch17|14-hpa.yaml:4|metadata|리소스 자체의 식별 정보를 묶습니다.|
|14|ch17|14-hpa.yaml:5|metadata.name|HorizontalPodAutoscaler 리소스 이름은 flowboard-api입니다.|
|17|ch09|10-web.yaml:2|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|17|ch09|10-web.yaml:7|spec.replicas|유지하려는 Pod 수는 2개입니다.|
|17|ch09|10-web.yaml:8|spec.selector|Deployment이 관리할 Pod의 선택 조건입니다.|
|17|ch09|10-web.yaml:9|spec.selector.matchLabels|Deployment의 Pod 선택 조건을 키와 값으로 지정합니다.|
|17|ch09|10-web.yaml:11|spec.template|새 Pod를 만들 때 사용할 명세입니다.|
|17|ch09|10-web.yaml:12|spec.template.metadata|새 Pod에 붙일 식별 정보입니다.|
|17|ch09|10-web.yaml:13|spec.template.metadata.labels|새로 생성할 Pod에 붙이는 레이블입니다.|
|17|ch09|10-web.yaml:18|spec.template.spec.containers.[].image|컨테이너는 flowboard-web:1.0 이미지를 실행합니다.|
|17|ch09|10-web.yaml:19|spec.template.spec.containers.[].imagePullPolicy|노드에 이미지가 있으면 재사용하고, 없으면 가져옵니다.|
|17|ch09|10-web.yaml:21|spec.template.spec.containers.[].env.[].name|컨테이너에 주입할 환경 변수 이름은 API_UPSTREAM입니다.|
|17|ch09|10-web.yaml:23|spec.template.spec.containers.[].ports|컨테이너가 사용하는 포트 정보 목록입니다.|
|17|ch09|10-web.yaml:24|spec.template.spec.containers.[].ports.[].containerPort|컨테이너 포트 80 선언이며 실제 리슨은 앱이 결정합니다.|
|17|ch09|10-web.yaml:28|metadata|리소스 자체의 식별 정보를 묶습니다.|
|17|ch09|10-web.yaml:31|spec.selector|Service가 전달할 Pod를 레이블 조건으로 선택합니다.|
|17|ch09|10-web.yaml:34|spec.ports.[].port|Service가 요청을 받는 포트는 80입니다.|
|17|ch09|10-web.yaml:35|spec.ports.[].targetPort|Service 요청을 Pod의 80번 포트로 전달합니다.|
|18|ch12|18-gateway.yaml:3|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|18|ch12|18-gateway.yaml:4|kind|이 문서가 생성할 리소스 종류는 Gateway입니다.|
|18|ch12|18-gateway.yaml:5|metadata|리소스 자체의 식별 정보를 묶습니다.|
|18|ch12|18-gateway.yaml:6|metadata.name|Gateway 리소스 이름은 flowboard-gateway입니다.|
|18|ch12|18-gateway.yaml:7|spec|Gateway에 원하는 동작을 선언하는 본문입니다.|
|18|ch12|18-gateway.yaml:12|spec.listeners.[].port|Gateway 리스너가 사용할 포트는 8000입니다.|
|18|ch12|18-gateway.yaml:18|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|18|ch12|18-gateway.yaml:19|kind|이 문서가 생성할 리소스 종류는 HTTPRoute입니다.|
|18|ch12|18-gateway.yaml:20|metadata|리소스 자체의 식별 정보를 묶습니다.|
|18|ch12|18-gateway.yaml:23|spec.parentRefs|이 Route를 연결할 부모 Gateway의 목록입니다.|
|18|ch12|18-gateway.yaml:30|spec.rules.[].backendRefs|요청을 전달할 백엔드 Service의 목록입니다.|
|18|ch12|18-gateway.yaml:37|spec.rules.[].backendRefs|요청을 전달할 백엔드 Service의 목록입니다.|
|18|ch12|18-gateway.yaml:39|spec.rules.[].backendRefs.[].port|백엔드 Service의 80번 포트를 참조합니다.|
|19|ch16|16-redis-statefulset.yaml:3|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|19|ch16|16-redis-statefulset.yaml:4|kind|이 문서가 생성할 리소스 종류는 Service입니다.|
|19|ch16|16-redis-statefulset.yaml:5|metadata|리소스 자체의 식별 정보를 묶습니다.|
|19|ch16|16-redis-statefulset.yaml:8|spec.selector|Service가 전달할 Pod를 레이블 조건으로 선택합니다.|
|19|ch16|16-redis-statefulset.yaml:10|spec.ports|Service 포트와 Pod의 대상 포트를 연결하는 목록입니다.|
|19|ch16|16-redis-statefulset.yaml:11|spec.ports.[].port|Service가 요청을 받는 포트는 6379입니다.|
|19|ch16|16-redis-statefulset.yaml:12|spec.ports.[].targetPort|Service 요청을 Pod의 6379번 포트로 전달합니다.|
|19|ch16|16-redis-statefulset.yaml:15|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|19|ch16|16-redis-statefulset.yaml:21|spec.selector|Service가 전달할 Pod를 레이블 조건으로 선택합니다.|
|19|ch16|16-redis-statefulset.yaml:24|spec.ports.[].port|Service가 요청을 받는 포트는 6379입니다.|
|19|ch16|16-redis-statefulset.yaml:25|spec.ports.[].targetPort|Service 요청을 Pod의 6379번 포트로 전달합니다.|
|19|ch16|16-redis-statefulset.yaml:33|spec.replicas|유지하려는 Pod 수는 1개입니다.|
|19|ch16|16-redis-statefulset.yaml:34|spec.selector|StatefulSet이 관리할 Pod의 선택 조건입니다.|
|19|ch16|16-redis-statefulset.yaml:35|spec.selector.matchLabels|StatefulSet의 Pod 선택 조건을 키와 값으로 지정합니다.|
|19|ch16|16-redis-statefulset.yaml:37|spec.template|새 Pod를 만들 때 사용할 명세입니다.|
|19|ch16|16-redis-statefulset.yaml:38|spec.template.metadata|새 Pod에 붙일 식별 정보입니다.|
|19|ch16|16-redis-statefulset.yaml:39|spec.template.metadata.labels|새로 생성할 Pod에 붙이는 레이블입니다.|
|19|ch16|16-redis-statefulset.yaml:44|spec.template.spec.containers.[].image|컨테이너는 redis:7-alpine 이미지를 실행합니다.|
|19|ch16|16-redis-statefulset.yaml:47|spec.template.spec.containers.[].ports.[].containerPort|컨테이너 포트 6379 선언이며 실제 리슨은 앱이 결정합니다.|
|19|ch16|16-redis-statefulset.yaml:48|spec.template.spec.containers.[].readinessProbe|요청 처리 준비를 검사하며 실패 시 Service 대상에 반영합니다.|
|19|ch16|16-redis-statefulset.yaml:52|spec.template.spec.containers.[].volumeMounts|컨테이너 경로와 Pod 볼륨을 연결합니다.|
|19|ch16|16-redis-statefulset.yaml:54|spec.template.spec.containers.[].volumeMounts.[].mountPath|컨테이너의 /data 경로에 볼륨을 연결합니다.|
|20|ch18|15-jobs.yaml:3|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|20|ch18|15-jobs.yaml:4|kind|이 문서가 생성할 리소스 종류는 Job입니다.|
|20|ch18|15-jobs.yaml:5|metadata|리소스 자체의 식별 정보를 묶습니다.|
|20|ch18|15-jobs.yaml:6|metadata.name|Job 리소스 이름은 visit-report입니다.|
|20|ch18|15-jobs.yaml:7|spec|Job에 원하는 동작을 선언하는 본문입니다.|
|20|ch18|15-jobs.yaml:11|spec.template|새 Pod를 만들 때 사용할 명세입니다.|
|20|ch18|15-jobs.yaml:12|spec.template.metadata|새 Pod에 붙일 식별 정보입니다.|
|20|ch18|15-jobs.yaml:13|spec.template.metadata.labels|새로 생성할 Pod에 붙이는 레이블입니다.|
|20|ch18|15-jobs.yaml:15|spec.template.spec|Job에 원하는 동작을 선언하는 본문입니다.|
|20|ch18|15-jobs.yaml:17|spec.template.spec.containers|이 Pod에서 실행할 컨테이너 목록입니다.|
|20|ch18|15-jobs.yaml:18|spec.template.spec.containers.[].name|Pod 내부의 컨테이너 이름은 report입니다.|
|20|ch18|15-jobs.yaml:19|spec.template.spec.containers.[].image|컨테이너는 redis:7-alpine 이미지를 실행합니다.|
|20|ch18|15-jobs.yaml:35|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|20|ch18|15-jobs.yaml:36|kind|이 문서가 생성할 리소스 종류는 CronJob입니다.|
|20|ch18|15-jobs.yaml:37|metadata|리소스 자체의 식별 정보를 묶습니다.|
|20|ch18|15-jobs.yaml:38|metadata.name|CronJob 리소스 이름은 redis-snapshot입니다.|
|20|ch18|15-jobs.yaml:39|spec|CronJob에 원하는 동작을 선언하는 본문입니다.|
|20|ch18|15-jobs.yaml:46|spec.jobTemplate.spec|CronJob에 원하는 동작을 선언하는 본문입니다.|
|20|ch18|15-jobs.yaml:48|spec.jobTemplate.spec.template|새 Pod를 만들 때 사용할 명세입니다.|
|20|ch18|15-jobs.yaml:49|spec.jobTemplate.spec.template.metadata|새 Pod에 붙일 식별 정보입니다.|
|20|ch18|15-jobs.yaml:50|spec.jobTemplate.spec.template.metadata.labels|새로 생성할 Pod에 붙이는 레이블입니다.|
|20|ch18|15-jobs.yaml:52|spec.jobTemplate.spec.template.spec|CronJob에 원하는 동작을 선언하는 본문입니다.|
|20|ch18|15-jobs.yaml:54|spec.jobTemplate.spec.template.spec.containers|이 Pod에서 실행할 컨테이너 목록입니다.|
|20|ch18|15-jobs.yaml:55|spec.jobTemplate.spec.template.spec.containers.[].name|Pod 내부의 컨테이너 이름은 snapshot입니다.|
|20|ch18|15-jobs.yaml:56|spec.jobTemplate.spec.template.spec.containers.[].image|컨테이너는 redis:7-alpine 이미지를 실행합니다.|
|21|ch19|17-namespace-guardrails.yaml:2|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|21|ch19|17-namespace-guardrails.yaml:3|kind|이 문서가 생성할 리소스 종류는 Namespace입니다.|
|21|ch19|17-namespace-guardrails.yaml:4|metadata|리소스 자체의 식별 정보를 묶습니다.|
|21|ch19|17-namespace-guardrails.yaml:5|metadata.name|Namespace 리소스 이름은 flowboard-dev입니다.|
|21|ch19|17-namespace-guardrails.yaml:9|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|21|ch19|17-namespace-guardrails.yaml:10|kind|이 문서가 생성할 리소스 종류는 ResourceQuota입니다.|
|21|ch19|17-namespace-guardrails.yaml:11|metadata|리소스 자체의 식별 정보를 묶습니다.|
|21|ch19|17-namespace-guardrails.yaml:13|metadata.namespace|이 항목이 속한 Namespace는 flowboard-dev입니다.|
|21|ch19|17-namespace-guardrails.yaml:23|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|21|ch19|17-namespace-guardrails.yaml:24|kind|이 문서가 생성할 리소스 종류는 LimitRange입니다.|
|21|ch19|17-namespace-guardrails.yaml:25|metadata|리소스 자체의 식별 정보를 묶습니다.|
|21|ch19|17-namespace-guardrails.yaml:26|metadata.name|LimitRange 리소스 이름은 dev-defaults입니다.|
|21|ch19|17-namespace-guardrails.yaml:27|metadata.namespace|이 항목이 속한 Namespace는 flowboard-dev입니다.|
|21|ch19|17-namespace-guardrails.yaml:29|spec.limits|LimitRange의 리소스 제한과 기본값을 정의합니다.|
|21|ch19|17-namespace-guardrails.yaml:38|apiVersion|ServiceAccount에 적용할 Kubernetes API 버전입니다.|
|21|ch19|17-namespace-guardrails.yaml:39|kind|이 문서가 생성할 리소스 종류는 ServiceAccount입니다.|
|21|ch19|17-namespace-guardrails.yaml:42|metadata.namespace|이 항목이 속한 Namespace는 flowboard-dev입니다.|
|21|ch19|17-namespace-guardrails.yaml:48|metadata.namespace|이 항목이 속한 Namespace는 flowboard-dev입니다.|
|21|ch19|17-namespace-guardrails.yaml:54|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|21|ch19|17-namespace-guardrails.yaml:58|metadata.namespace|이 항목이 속한 Namespace는 flowboard-dev입니다.|
|21|ch19|17-namespace-guardrails.yaml:62|subjects.[].namespace|이 항목이 속한 Namespace는 flowboard-dev입니다.|
|21|ch19|17-namespace-guardrails.yaml:63|roleRef|RoleBinding이 참조할 권한 정의의 종류와 이름입니다.|
|21|ch19|17-namespace-guardrails.yaml:65|roleRef.kind|권한을 참조할 리소스 종류는 Role입니다.|
|21|ch19|17-namespace-guardrails.yaml:66|roleRef.name|권한 규칙을 가져올 Role은 pod-reader입니다.|
|21|ch19|17-network-policy.yaml:2|apiVersion|이 리소스에 적용할 Kubernetes API 그룹과 버전입니다.|
|21|ch19|17-network-policy.yaml:3|kind|이 문서가 생성할 리소스 종류는 NetworkPolicy입니다.|
|21|ch19|17-network-policy.yaml:8|spec.podSelector.matchLabels|NetworkPolicy의 Pod 선택 조건을 키와 값으로 지정합니다.|
|21|ch19|17-network-policy.yaml:18|spec.ingress.[].from.[].podSelector.matchLabels|NetworkPolicy의 Pod 선택 조건을 키와 값으로 지정합니다.|
|21|ch19|17-network-policy.yaml:22|spec.ingress.[].ports.[].port|이 통신 규칙의 목적지 포트는 6379입니다.|
