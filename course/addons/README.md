# 심화 실습의 추가 구성 요소

정상 Web·API·Redis 구성에는 이 폴더의 Controller를 적용할 필요가 없습니다. 아래 기능은 각각 선행 구성이 있어야 합니다. 기존 공용 클러스터의 Controller·CNI를 실습 스크립트가 교체하지 않습니다.

## Ingress와 Gateway

제공한 `traefik.yaml`은 Traefik과 IngressClass·GatewayClass를 함께 선언합니다. Gateway API 표준 CRD를 먼저 설치해야 전체 파일을 적용할 수 있습니다. 파일 헤더의 요구 버전과 사용하는 클러스터의 API 지원을 확인합니다.

```powershell
kubectl --context kind-flowboard get crd gateways.gateway.networking.k8s.io httproutes.gateway.networking.k8s.io gatewayclasses.gateway.networking.k8s.io
kubectl --context kind-flowboard apply -f addons/traefik.yaml
kubectl --context kind-flowboard --namespace traefik rollout status deployment/traefik --timeout=180s
kubectl --context kind-flowboard get ingressclass,gatewayclass
```

CRD가 없으면 첫 명령부터 실패합니다. Controller를 적용하기 전에 해당 API를 설치합니다. `traefik.yaml`의 `Service` 이름과 포트를 확인하고 별도 터미널에서 진입점을 엽니다.

CRD 설치 파일은 [Gateway API 공식 설치 안내](https://gateway-api.sigs.k8s.io/guides/getting-started/introduction/)에서 Standard 채널의 해당 버전 `standard-install.yaml`을 내려받습니다. 이 실습의 `traefik.yaml` 헤더가 요구하는 CRD 버전과 Controller 호환성을 대조한 뒤, 내려받은 파일의 실제 경로를 지정합니다. 이미 CRD가 있는 공유 환경에서는 무조건 덮어쓰지 않습니다.

```powershell
# standard-install.yaml을 프로젝트 루트에 내려받았을 때
kubectl --context kind-flowboard apply --server-side -f standard-install.yaml
kubectl --context kind-flowboard wait --for=condition=Established crd/gateways.gateway.networking.k8s.io crd/httproutes.gateway.networking.k8s.io crd/gatewayclasses.gateway.networking.k8s.io --timeout=120s
kubectl --context kind-flowboard apply -f addons/traefik.yaml
kubectl --context kind-flowboard --namespace traefik rollout status deployment/traefik --timeout=180s
```

```powershell
kubectl --context kind-flowboard --namespace traefik port-forward service/traefik 18080:80 --address=127.0.0.1
```

10강 또는 18강의 선언을 적용한 뒤 http://127.0.0.1:18080 과 http://127.0.0.1:18080/api/count 를 확인합니다. Gateway의 listener는 Controller 컨테이너의 8000, 이 Service의 공개 포트는 80입니다. Ingress와 Gateway는 대체 경로 실험이므로 하나씩 적용·정리하여 어떤 규칙이 응답했는지 구분합니다. HTTPRoute Accepted·ResolvedRefs 및 Gateway Programmed 조건도 함께 확인합니다.

Gateway의 Accepted·Programmed, HTTPRoute의 부모별 Accepted·ResolvedRefs는 각각의 조건입니다. `status: "True"`와 `observedGeneration`이 현재 generation을 반영하는지 읽고, 실제 외부 HTTP 요청을 따로 확인합니다. 자세한 의미는 [기술 판단 가이드](../TECHNICAL_GUIDE.md)에 있습니다.

## HPA

```powershell
kubectl --context kind-flowboard get apiservice v1beta1.metrics.k8s.io
kubectl --context kind-flowboard --namespace flowboard top pods
```

metrics-server를 별도로 준비하고 실제 지표가 조회되는지 확인합니다. 지표가 없는 상태의 HPA `<unknown>`은 확장 성공이 아닙니다. 제공한 `14-hpa.yaml`과 운영 API Deployment의 CPU requests를 함께 읽습니다. `14-hpa-demo.yaml`은 독립적인 지표 실험용이며 정상 서비스 구성에 일괄 적용하지 않습니다.

## NetworkPolicy

Policy 시행을 지원하는 CNI가 필요합니다. 리소스 생성 성공만으로 시행 여부를 알 수 없습니다. 21강의 같은 출발지·같은 Redis 주소·같은 PING 명령을 사용해 정책 전후를 비교합니다. 미허용 출발지도 계속 PONG이면 차단 성공으로 기록하지 않습니다.

클러스터 전체의 CNI 변경은 기존 워크로드 통신에 영향을 줄 수 있으므로, 별도 실습용 클러스터를 구성하고 해당 CNI의 설치 절차를 따릅니다. 이 소스의 기본 setup은 CNI·Controller를 자동 교체하지 않습니다.
