# !/bin/bash

set -e

k3d cluster create  iot     

echo "Waiting for the node to be ready..."
until kubectl get nodes | grep " Ready"; do
  sleep 2
done

kubectl create namespace argocd

kubectl create namespace dev

# set up argocd in our cluster in argocd namespace
kubectl apply -n argocd --server-side --force-conflicts  -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

kubectl wait --for=condition=available deployment --all -n argocd --timeout=300s

kubectl apply -f "../confs/application.yaml"

PASSWORD=$(kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d)

echo "Argo CD login"
echo "  user:     admin"
echo "  password: $PASSWORD"