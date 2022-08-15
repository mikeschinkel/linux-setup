#!/usr/bin/env bash

function apt_get_install {
  sudo apt-get update \
    && sudo apt-get install --yes \
      && jq \
      && git \
      && unzip \
      && make \
      && sharutils
}