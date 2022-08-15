#!/usr/bin/env bash

function install_samba {
  local password="$1"

  apt-get update \
    && apt-get install --yes \
      samba \
      samba-client \
      samba-common \
    && apt-get upgrade --yes \
      samba \
      samba-client \
      samba-common

  marker="~~~MARKER~~~"
  if_name="$(ip --json addr show | jq -r '.[]|select(.link_type=="ether")|.ifname'|head -n 1)"

  sed -i -E 's/;\s*(bind interfaces only = yes)/\1/' /etc/samba/smb.conf
  sed -i -E "s/;\s*((interfaces =).+$)/\2 ${if_name}/" /etc/samba/smb.conf
  sed -i -E "/\[global\]/a security = user\nbrowseable = yes\n${marker}" /etc/samba/smb.conf
  sed -i -E "/${marker}/a fruit:delete_empty_adfiles = yes" /etc/samba/smb.conf
  sed -i -E "/${marker}/a fruit:wipe_intentionally_left_blank_rfork = yes" /etc/samba/smb.conf
  sed -i -E "/${marker}/a fruit:veto_appledouble = no" /etc/samba/smb.conf
  sed -i -E "/${marker}/a fruit:posix_rename = yes" /etc/samba/smb.conf
  sed -i -E "/${marker}/a fruit:model = RackMac" /etc/samba/smb.conf
  sed -i -E "/${marker}/a fruit:metadata = stream" /etc/samba/smb.conf
  sed -i -E "/${marker}/a vfs objects = catia fruit streams_xattr" /etc/samba/smb.conf
  sed -i -E "/${marker}/a min protocol = SMB2" /etc/samba/smb.conf
  sed -i -E "/${marker}/d" /etc/samba/smb.conf
  sed -i -E 's/(mask =) 0700/\1 0755/' /etc/samba/smb.conf
  sed -i -E "0,/\s*read only = yes/s//read only = no\nwritable = yes/" /etc/samba/smb.conf

  (echo "${password}"; echo "${password}") | smbpasswd -s -a mikeschinkel

  systemctl enable smbd.service \
    && systemctl enable nmbd.service

  systemctl restart smbd.service \
    && systemctl restart nmbd.service \
    && systemctl restart avahi-daemon

  systemctl status smbd.service \
    && systemctl status nmbd.service

}
