#!/usr/bin/env bash

function install_aws_cli() {
  local dir="/tmp/awscliv2"
  local zip="${dir}.zip"

  curl \
    "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" \
    -o "${zip}"

  mkdir -p "${dir}"
  pushd "${dir}" || echo "Failed to create ${dir}"
  unzip awscliv2.zip
  sudo ./aws/install
  popd
  aws --version

}
