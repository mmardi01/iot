#!/bin/bash

set -e

SERVER_IP="192.168.56.110"


echo "Installing K3s on $SERVER_IP..."
curl -sfL https://get.k3s.io | INSTALL_K3S_EXEC="--node-ip=$SERVER_IP --write-kubeconfig-mode=644" sh

echo "Waiting for the node to be ready..."
until kubectl get nodes | grep " Ready"; do
  sleep 2
done
echo "Node is ready"

echo "Applying the files from /vagrant/confs/..."
kubectl apply -f /vagrant/confs/

echo "Waiting for the apps to start..."
kubectl rollout status deploy/app-one
kubectl rollout status deploy/app-two
kubectl rollout status deploy/app-three
