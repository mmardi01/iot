#!/bin/bash

set -e

SERVER_IP="192.168.56.111"
TOKEN_FILE="/vagrant/server-token

while [ ! -f "$TOKEN_FILE" ]; do
  echo "Waiting for server token..."
  sleep 2
done

TOKEN=$(cat "$TOKEN_FILE")

curl -sfL https://get.k3s.io |  INSTALL_K3S_EXEC="--node-ip=$SERVER_IP" K3S_URL=https://192.168.56.110:6443 K3S_TOKEN="$TOKEN"  sh
