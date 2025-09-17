#!/usr/bin/env bash
set -euo pipefail
if [ ! -d .git ]; then
  git init
  git branch -M main
fi
mkdir -p docs projects runbooks
echo "Repo bootstrapped. Copy .env.example to .env and fill values."
