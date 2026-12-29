#!/bin/bash

set -e

REMOTE_SSH_URL=user@home.arpa
REMOTE_REPO_DIR=/home/git
REMOTE_GIT_USER=git

GIT_REMOTE_URL=git@home.arpa
GIT_WEB_URL="http://home.arpa/cgit"

base_name="${PWD##*/}"
remote_dir_name="$base_name.git"
remote_dir="$REMOTE_REPO_DIR/$remote_dir_name"
remote_url="$GIT_REMOTE_URL:$remote_dir_name"

if [[ ! -d ".git/" ]]; then
    echo "Not a git repository"
    exit 1
fi

if ssh -q "$REMOTE_SSH_URL" test -d "$remote_dir"; then
    echo "Remote dir already exists"
    exit 1
fi

echo "Creating $remote_dir_name"

ssh -t "$REMOTE_SSH_URL" \
    "sudo -u '$REMOTE_GIT_USER' \
        sh -c 'mkdir \"$remote_dir\" &&
        git init --bare \"$remote_dir\"'"

echo "Repository was create. Adding remote..."
git remote add remote $remote_url

echo "Done! View at $GIT_WEB_URL/$remote_dir_name"

