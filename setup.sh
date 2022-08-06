#!/usr/bin/env bash

set -eo pipefail

source install/apt-get-install.sh && apt_get_install
source install/install-aws-cli.sh && install_aws_cli
source install/install-docker.sh  && install_docker
source install/install-k3s.sh     && install_k3s
