#!/usr/bin/env bash

function install_avahi {

  sudo apt-get update \
    && sudo apt-get install --yes \
      avahi-daemon \
      avahi-utils \
    && sudo apt-get upgrade --yes \
      avahi-daemon \
      avahi-utils \
    && sudo systemctl enable avahi-daemon.service \
    && sudo systemctl restart avahi-daemon.service

}
