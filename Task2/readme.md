```bash

minikube start --memory=4096 --cpus=2

minikube addons enable metrics-server

# wait metrics
kubectl get pods -n kube-system 
kubectl top nodes

kubectl apply -f deployment.yaml
kubectl get deployments

kubectl apply -f service.yaml
kubectl get services
minikube service scaletestapp-service --url

kubectl apply -f hpa.yaml
kubectl get hpa
kubectl describe hpa scaletestapp-hpa

#Часть 2
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update

kubectl create namespace monitoring

helm install prometheus-operator prometheus-community/kube-prometheus-stack
helm install prometheus-adapter prometheus-community/prometheus-adapter -f values.yaml

kubectl apply -f servicemonitor.yaml
```

Первый
```
Normal   SuccessfulRescale             9m51s                horizontal-pod-autoscaler  New size: 2; reason: memory resource utilization (percentage of request) above target
Normal   SuccessfulRescale             5m51s (x2 over 58m)  horizontal-pod-autoscaler  New size: 3; reason: memory resource utilization (percentage of request) above target
```

Второй
```
  Normal   SuccessfulRescale             2m34s                 horizontal-pod-autoscaler  New size: 4; reason: pods metric http_requests_per_second above target
  Normal   SuccessfulRescale             2m19s                 horizontal-pod-autoscaler  New size: 7; reason: pods metric http_requests_per_second above target
```

