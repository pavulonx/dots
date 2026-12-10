#!/bin/sh

set -eu

case "$#:${1-}" in
  0:|1:check) set -- rsync --dry-run ;;
  1:apply) set -- sudo rsync ;;
  *)
    printf 'Usage: %s [check | apply]\n' "$0" >&2
    exit 2
    ;;
esac

script_path=$(realpath "$0")
script_dir=$(dirname "$script_path")

exec "$@" --recursive --checksum --itemize-changes --keep-dirlinks \
  -- "$script_dir/root/" /
