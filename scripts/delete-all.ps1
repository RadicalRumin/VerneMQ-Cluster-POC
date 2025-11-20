kubectl delete statefulset vernemq -n default
kubectl delete service vernemq -n default
kubectl delete service vernemq-headless -n default
kubectl delete configmap vernemq-config -n default
kubectl delete rolebinding vernemq -n default
kubectl delete role vernemq -n default
kubectl delete serviceaccount vernemq -n default
kubectl delete deployment haproxy -n default
kubectl delete service haproxy-lb -n default
kubectl delete configmap haproxy-config -n default
kubectl delete pvc -l app=vernemq -n default

kubectl delete all --all -n observability
kubectl delete namespace observability
