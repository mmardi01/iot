#!/bin/bash
set -e

curl -sfL https://get.k3s.io | sh -s - server \
  --write-kubeconfig-mode 644 --node-ip=192.168.56.110 \
  --advertise-address=192.168.56.110 \
  --tls-san=192.168.56.110

# Share the join token with the worker through the synced /vagrant folder
sudo cat /var/lib/rancher/k3s/server/node-token > /vagrant/node-token

# # kubectl for vagrant user
# sudo mkdir -p /home/vagrant/.kube
# sudo cp /etc/rancher/k3s/k3s.yaml /home/vagrant/.kube/config
# sudo chown -R vagrant:vagrant /home/vagrant/.kube

# Make kubeconfig usable by referencing the server IP (optional but helpful)
sudo sed -i 's/127.0.0.1/192.168.56.110/g' /etc/rancher/k3s/k3s.yaml
