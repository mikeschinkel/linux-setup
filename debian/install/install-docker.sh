#!/usr/bin/env bash

function install_docker {

  apt install --yes \
    apt-transport-https \
    ca-certificates \
    curl \
    gnupg \
    lsb-release

  curl -fssl https://download.docker.com/linux/debian/gpg \
    | gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg

  printf \
    "deb [arch=%s signed-by=%s] %s %s stable" \
    "$(dpkg --print-architecture)" \
    "/usr/share/keyrings/docker-archive-keyring.gpg" \
    "https://download.docker.com/linux/debian" \
    "$(lsb_release -cs)" \
      | tee /etc/apt/sources.list.d/docker.list > /dev/null

  apt-get update
  apt-get install --yes \
    docker-ce \
    docker-ce-cli \
    containerd.io \
    docker-compose-plugin

  docker version
  systemctl status docker
  systemctl enable docker
  systemctl start docker
  docker run hello-world
  /sbin/usermod -aG docker mikeschinkel

}
