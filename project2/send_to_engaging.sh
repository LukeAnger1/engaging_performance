#!/usr/bin/env bash

# This script is to compile and send to the repo so engaging can pull and run

set -e

make clean
make -B DEBUG=0 LOCAL=0

# Send the needed files to the repo
git add bin/gen_eframes -f
git add bin/ref-test -f
git commit -m "Send to engaging"

BRANCH=$(git rev-parse --abbrev-ref HEAD)

# Refuse to push to main
if [ "$BRANCH" = "main" ]; then
  echo "Error: refusing to push to main" >&2
  exit 1
fi

git push origin "$BRANCH"