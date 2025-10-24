#!/usr/bin/env bash
# git-token-setup.sh

read -p "Enter your GitHub username: " GH_USER
read -sp "Enter your GitHub token: " GH_TOKEN
echo

git config --global credential.helper store

echo "https://$GH_USER:$GH_TOKEN@github.com" > ~/.git-credentials

echo "Git token stored for $GH_USER"

