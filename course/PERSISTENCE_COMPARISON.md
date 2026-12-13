# Pod 교체와 저장 값의 실제 비교

브라우저 장애·복구 시연과 별개로 수행한 저장 검증입니다. 같은 PVC와 저장 모델에서 교체 전 SAVE를 완료했고, 비교 사이 방문 카운터를 증가시키는 HTTP 요청은 보내지 않았습니다. Namespace는 flowboard입니다. 아래 UID와 값은 실제 실행 기록의 발췌입니다.

|모델|시점|Pod UID|저장 값|
|---|---|---|---|
|Deployment|before|eedd26ee-8eeb-48b9-b052-93616ba9c0c5|12|
|Deployment|after|5d9cacb3-fe1c-4162-8a1f-205db4add4ff|12|
|StatefulSet|before|253ae94a-c6f6-43bd-b3e8-d257dd0c2a98|4|
|StatefulSet|after|dea07735-1372-42c2-bfdb-5e799829a745|4|

교체 전후 UID가 다르고 저장 값이 유지된 것을 함께 확인합니다. 두 모델 사이 데이터 이전 실험이 아니며, 이 결과만으로 다른 저장 방식이나 백업·복제·고가용성까지 검증한 것은 아닙니다.