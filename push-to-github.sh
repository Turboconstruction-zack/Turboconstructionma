#!/bin/bash
# Push Turbo Construction site to GitHub (run after adding SSH key — see GITHUB_SETUP.md)
set -e
cd "$(dirname "$0")"

REMOTE="git@github-turboconstruction:Turboconstruction-zack/Turboconstructionma.git"

echo "Pushing to $REMOTE ..."
GIT_SSH_COMMAND="ssh -i $HOME/.ssh/turbo_construction_github -o IdentitiesOnly=yes" \
  git push -u origin main

echo "Done: https://github.com/Turboconstruction-zack/Turboconstructionma"
