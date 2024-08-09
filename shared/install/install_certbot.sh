#!/usr/bin/env bash

function install_certbot {
  local domain="$1"
  local email="$2"

  ${SUDO} apt install --yes certbot

  certbot certonly \
    --standalone \
    --noninteractive \
    --domain "${domain}" \
    --preferred-challenges http \
    --agree-tos \
    --email "${email}" \
    --keep-until-expiring

}

install_certbot \
  containers.local \
  mike@newclarity.net

