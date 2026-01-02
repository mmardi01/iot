#!/bin/bash
set -e

SERVER_IP="192.168.56.110"
TOKEN_FILE="/vagrant/node-token"

while [ ! -f "$TOKEN_FILE" ]; do
  echo "Waiting for server token..."
  sleep 2
done

TOKEN=$(cat "$TOKEN_FILE")

curl -sfL https://get.k3s.io | K3S_URL="https://${SERVER_IP}:6443" K3S_TOKEN="$TOKEN" sh -
