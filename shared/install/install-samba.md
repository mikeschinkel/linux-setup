#!/usr/bin/env bash
# https://programmer.group/samba-configuration-shared-user-home-directory.html
# https://unix.stackexchange.com/questions/36853/how-do-i-define-a-samba-share-so-that-every-user-can-only-see-its-own-home
# https://www.freedesktop.org/software/systemd/man/systemd.net-naming-scheme.html
# http://zeroconf.org/
# https://wiki.debian.org/Avahi
# https://unix.stackexchange.com/questions/680371/debian-11-failed-to-resolve-local-names
# https://unix.stackexchange.com/questions/134483/why-is-my-ethernet-interface-called-enp0s10-instead-of-eth0
# https://github.com/systemd/systemd/blob/ccddd104fc95e0e769142af6e1fe1edec5be70a6/src/udev/udev-builtin-net_id.c#L29

function install_samba {

  ${SUDO} apt-get update \
    && ${SUDO} apt-get install --yes \
      samba \
      samba-client \
      samba-common \
    && ${SUDO} apt-get upgrade --yes \
      samba \
      samba-client \
      samba-common


  # /etc/samba/smb.conf
  # interfaces = enp2s0
  # bind interfaces only = yes
  # browseable = yes

  ${SUDO} smbpasswd -a mikeschinkel

  ${SUDO} systemctl enable smbd.service \
  && ${SUDO} systemctl enable nmbd.service \
  && ${SUDO} systemctl restart smbd.service \
  && ${SUDO} systemctl restart nmbd.service \
  && ${SUDO} systemctl status smbd.service \
  && ${SUDO} systemctl status nmbd.service

#  ${SUDO} mkdir -p /opt/samba/everyone
#  ${SUDO} groupadd everyone
#  ${SUDO} chgrp everyone /opt/samba/everyone
#  ${SUDO} chmod -R 770 /opt/samba/everyone
#  ${SUDO} usermod -a -G everyone mikeschinkel

  /usr/sbin/addgroup hpe
  /usr/sbin/usermod -a -G hpe mikeschinkel
  /usr/sbin/usermod -a -G hpe root
  mkdir -p /hpe
  chgrp hpe /hpe
  chmod 770 /hpe



}

#https://www.samba.org/samba/docs/current/man-html/smb.conf.5.html

[global]
netbios name = NETBIOS_NAME_GOES_HERE
security = user
dns proxy = no
[homes]
comment = Home Directories
browsable = yes
read only = no
writable = yes
valid users = <username> @<groupname> %S

#https://superuser.com/a/1541328/46038
#https://www.samba.org/samba/docs/current/man-html/vfs_fruit.8.html
min protocol = SMB2
vfs objects = catia fruit streams_xattr
fruit:metadata = stream
fruit:model = RackMac
fruit:posix_rename = yes
fruit:veto_appledouble = no
fruit:wipe_intentionally_left_blank_rfork = yes
fruit:delete_empty_adfiles = yes

[homes]
comment = Home Directories
browseable = yes
read only = no
writable = yes
create mask = 0775
directory mask = 0775
valid users = %S

# See https://docs.fedoraproject.org/en-US/quick-docs/samba/#sharing_a_directory_inside_home
[hpe]
comment = HPE directory
path = /hpe
browseable = yes
read only = no
writable = yes
public = yes
create mask = 0755
directory mask = 0755
valid users = @hpe
force group = +hpe


https://phoikoi.io/2018/05/15/samba-avahi-bonjour-mac-visible.html

https://superuser.com/a/349699/46038
defaults write /Library/Preferences/com.apple.AppleFileServer guestAccess -bool NO
${SUDO} defaults write /Library/Preferences/SystemConfiguration/com.apple.smb.server AllowGuestAccess -bool NO