#!/usr/bin/env bash

function install_avahi {

  ${SUDO} apt-get update \
    && ${SUDO} apt-get install --yes \
      avahi-daemon \
      avahi-utils \
    && ${SUDO} apt-get upgrade --yes \
      avahi-daemon \
      avahi-utils \
    && ${SUDO} systemctl enable avahi-daemon.service \
    && ${SUDO} systemctl restart avahi-daemon.service

}
