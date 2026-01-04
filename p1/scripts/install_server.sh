#!/bin/bash
set -e

if ! grep -q "net.ifnames=0" /etc/default/grub; then
  sudo sed -i 's/^GRUB_CMDLINE_LINUX=""/GRUB_CMDLINE_LINUX="net.ifnames=0 biosdevname=0"/' /etc/default/grub
  sudo update-grub
fi



curl -sfL https://get.k3s.io | sh -s - server \
  --write-kubeconfig-mode 644 --node-ip=192.168.56.110 \
  --advertise-address=192.168.56.110 \
  --tls-san=192.168.56.110

# Share the join token with the worker through the synced /vagrant folder
sudo cat /var/lib/rancher/k3s/server/node-token > /vagrant/node-token

# Make kubeconfig usable by referencing the server IP (optional but helpful)
sudo sed -i 's/127.0.0.1/192.168.56.110/g' /etc/rancher/k3s/k3s.yaml
