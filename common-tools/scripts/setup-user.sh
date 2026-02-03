#!/bin/bash
# Setup vscode user with proper permissions
# This script can be sourced in Containerfiles that don't use the base image

set -e

USERNAME="${1:-vscode}"
USER_UID="${2:-1000}"
USER_GID="${3:-1000}"

# Create group if it doesn't exist
if ! getent group "$USER_GID" >/dev/null 2>&1; then
    groupadd --gid "$USER_GID" "$USERNAME"
fi

# Create user if it doesn't exist
if ! id "$USERNAME" >/dev/null 2>&1; then
    useradd --uid "$USER_UID" --gid "$USER_GID" -m "$USERNAME"
fi

# Add to sudoers
echo "$USERNAME ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers.d/"$USERNAME"
chmod 0440 /etc/sudoers.d/"$USERNAME"

# Create workspace
mkdir -p /workspace
chown "$USERNAME":"$USERNAME" /workspace

echo "User $USERNAME created with UID $USER_UID"
