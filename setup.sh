#!/bin/sh
sudo dnf config-manager --add-repo https://download.docker.com/linux/rhel/docker-ce.repo
sudo dnf -y install epel-release
sudo dnf -y install screen docker-ce
sudo systemctl restart docker
sudo usermod -aG docker opc
echo "RELOGIN TO ENABLE DOCKER GROUP"
