#!/usr/bin/env bash
set -eu
dest="${HOME:?HOME must be set}/.pi-docker"
if [ -e "$dest" ] || [ -L "$dest" ]; then
  printf 'Stop: %s already exists; nothing was moved.\n' "$dest" >&2
  exit 1
fi
chmod 700 ./data
mv -T -- ./data "$dest"
