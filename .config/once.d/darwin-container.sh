#!/bin/sh

container system kernel set --recommended

cat > /tmp/Containerfile << 'EOF'
FROM ubuntu:devel

ENV container container

RUN apt-get update && \
    apt-get install -y \
    dbus systemd openssh-server net-tools iproute2 iputils-ping curl wget vim-tiny man sudo && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*
EOF

container build -t local/ubuntu-machine:latest /tmp/

container machine create local/ubuntu-machine:latest --name ubuntu
