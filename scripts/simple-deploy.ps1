kubectl apply -f k8s\vernemq-configmap.yaml -n default
kubectl apply -f k8s\vernemq-service.yaml -n default

kubectl apply -f k8s\vernemq-statefulset.yaml -n default

kubectl apply -f k8s\haproxy-configmap.yaml -n default
kubectl apply -f k8s\haproxy-deployment.yaml -n default

kubectl apply -f k8s\observability\namespace.yaml 

kubectl apply -f k8s\observability\prometheus-configmap.yaml -n observability
kubectl apply -f k8s\observability\prometheus-deployment.yaml -n observability

kubectl apply -f k8s\observability\loki-configmap.yaml -n observability
kubectl apply -f k8s\observability\loki-deployment.yaml -n observability

kubectl apply -f k8s\observability\alloy-configmap.yaml -n observability
kubectl apply -f k8s\observability\alloy-daemonset.yaml -n observability

kubectl apply -f k8s\observability\grafana-configmap.yaml -n observability
kubectl apply -f k8s\observability\grafana-deployment.yaml -n observability