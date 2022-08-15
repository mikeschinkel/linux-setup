#!/usr/bin/env bash

function install_docker {
   sudo apt-get install ca-certificates curl gnupg lsb-release --yes \
     && curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
       | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg \
     && printf \
        "deb [arch=%s signed-by=%s] %s %s stable" \
        "$(dpkg --print-architecture)" \
        "/usr/share/keyrings/docker-archive-keyring.gpg" \
        "https://download.docker.com/linux/ubuntu" \
        "$(lsb_release -cs)" \
       | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null \
     && sudo apt-get update \
     && sudo apt-get install docker-ce docker-ce-cli containerd.io docker-compose-plugin --yes \
     && sudo apt-get remove bridge-utils dns-root-data dnsmasq-base ubuntu-fan --yes \
     && sudo docker run hello-world
}
