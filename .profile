# ~/.profile: executed by the command interpreter for login shells.
# This file is not read by bash(1), if ~/.bash_profile or ~/.bash_login
# exists.
# see /usr/share/doc/bash/examples/startup-files for examples.
# the files are located in the bash-doc package.

# the default umask is set in /etc/profile; for setting the umask
# for ssh logins, install and configure the libpam-umask package.
#umask 022

# if running bash
if [ -n "$BASH_VERSION" ]; then
    # include .bashrc if it exists
    if [ -f "$HOME/.bashrc" ]; then
        . "$HOME/.bashrc"
    fi
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/bin" ] ; then
    PATH="$HOME/bin:$PATH"
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/.local/bin" ] ; then
    PATH="$HOME/.local/bin:$PATH"
fi


set_my_prompt() {
  local host="\[\e[32m\]\u\[\e[36m\]@\[\e[32m\]\h"
  local dir="$(pwd)"
  if [ "/" == "${dir}" ] ; then
    dir=""
  else
    dir="$(echo "${dir}" | sed -e "s#^${HOME}##")"
    if [ "${dir}" != "$(pwd)" ] ; then
       dir="~${dir}"
    fi
  fi
  dir="\[\e[01m\]\[\e[36m\]${dir}\[\e[00m\]/"
  PS1="\n${host}\n${dir}\n\$ "
}

export PROMPT_COMMAND="set_my_prompt"

alias k="kubectl"
alias kc="kubectl create "
alias ka="kubectl apply"
alias kd="kubectl delete"

function maybe_chmod {
  local perms="$1"
  local path="$2"

  if [ "$(stat -c '%a' "${path}")" == "${perms}" ] ; then
    return
  fi
  sudo chmod "${perms}" "${path}"
}

function maybe_chmod {
  local perms="$1"
  local path="$2"
  if [ "$(stat -c '%a' "${path}")" == "${perms}" ] ; then
    return
  fi
  printf "Before: %s\n" "$(stat -c '%a %n' "${path}")"
  sudo chmod "${perms}" "${path}"
  printf "After: %s\n" "$(stat -c '%a' "${path}")"
}

maybe_chmod 700 .ssh

for f in .ssh/*; do
  if [[ "${f}" =~ \.pub$ ]]; then
    # For Public keys
    maybe_chmod 644 "${f}"
  else
    # For Private keys, config and authorized_keys
    maybe_chmod 600 "${f}"
  fi
done
