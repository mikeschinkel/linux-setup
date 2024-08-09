#!/usr/bin/env bash

function install_aws_cli {
  local dir="/tmp/awscliv2"
  local zip="${dir}.zip"

  curl \
    "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" \
    -o "${zip}"

  mkdir -p "${dir}"
  if ! pushd "${dir}" ; then
  	echo "Failed to create ${dir}"
  	exit 1
	fi
  unzip awscliv2.zip
  sudo ./aws/install
  if ! popd ; then
  	echo "Failed to pop dir"
	fi
  aws --version
}
