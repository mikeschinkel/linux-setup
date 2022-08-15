#!/usr/bin/env bash

function apt_get_install {
  apt-get update \
    && apt-get install --yes \
      && jq \
      && git \
      && unzip \
      && make \
      && sharutils
}