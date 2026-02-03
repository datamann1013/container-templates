#!/bin/bash
# Install common tools for Debian-based images
# This script can be sourced in Containerfiles

set -e

export DEBIAN_FRONTEND=noninteractive

apt-get update && apt-get install -y --no-install-recommends \
    git \
    git-lfs \
    curl \
    wget \
    ca-certificates \
    openssh-client \
    bash \
    bash-completion \
    vim \
    nano \
    less \
    jq \
    procps \
    htop \
    sudo \
    gnupg2 \
    zip \
    unzip \
    && rm -rf /var/lib/apt/lists/*

echo "Common tools installed successfully"
