#!/usr/bin/env bash

function apt_get_install {

  sudo apt-get update \
    && apt-get install jq

}