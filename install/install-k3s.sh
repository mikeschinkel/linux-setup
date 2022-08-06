#!/usr/bin/env bash

function install_k3s {
  # Install k3s
  # See https://youtu.be/O3s3YoPesKs?t=120
  curl -sfL https://get.k3s.io | sh -

  # Given permissions to k3s.yaml
  # See: https://blog.mphomphego.co.za/blog/2021/04/19/note-to-self-error-loading-config-file-k3s.yaml.html
  sudo chmod 644 /etc/rancher/k3s/k3s.yaml

  # Make it easier to type
  {
    echo
    echo 'alias k="kubectl"'
    echo 'alias kc="kubectl create "'
    echo 'alias ka="kubectl apply"'
    echo 'alias kd="kubectl delete"'
  } > ~/.profile

  kubectl get nodes

}