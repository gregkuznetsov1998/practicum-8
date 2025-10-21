minikube start --memory=4096 --cpus=2

minikube addons enable metrics-server

helm install prometheus-operator prometheus-community/kube-prometheus-stack

kubectl wait --for=condition=ready pod -l app.kubernetes.io/name=prometheus -n default --timeout=300s

kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
kubectl apply -f servicemonitor.yaml

helm install prometheus-adapter prometheus-community/prometheus-adapter -f values.yaml

kubectl wait --for=condition=ready pod -l app=prometheus-adapter --timeout=300s

kubectl apply -f hpa.yaml