#!/bin/bash
set -e

SERVER_IP="192.168.56.110"
TOKEN_FILE="/vagrant/node-token"

if ! grep -q "net.ifnames=0" /etc/default/grub; then
  sudo sed -i 's/^GRUB_CMDLINE_LINUX=""/GRUB_CMDLINE_LINUX="net.ifnames=0 biosdevname=0"/' /etc/default/grub
  sudo update-grub
fi

while [ ! -f "$TOKEN_FILE" ]; do
  echo "Waiting for server token..."
  sleep 2
done

TOKEN=$(cat "$TOKEN_FILE")

curl -sfL https://get.k3s.io | K3S_URL="https://${SERVER_IP}:6443" K3S_TOKEN="$TOKEN" sh  -s - --node-ip=192.168.56.111