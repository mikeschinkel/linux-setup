#!/usr/bin/env bash

function apt_get_install {
  ${SUDO} apt-get update \
    && ${SUDO} apt-get install --yes \
      jq \
      git \
      unzip \
      make \
      sharutils \
      resolvconf
}
