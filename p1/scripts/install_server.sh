#!/bin/bash

set -e

TOKEN_FILE="/vagrant/server-token"
SERVER_IP="192.168.56.110"

if [  -f "$TOKEN_FILE" ]; then
    rm  -f "$TOKEN_FILE"
fi

curl -sfL https://get.k3s.io | INSTALL_K3S_EXEC="--node-ip=$SERVER_IP --write-kubeconfig-mode=644" sh

cp /var/lib/rancher/k3s/server/node-token "$TOKEN_FILE"