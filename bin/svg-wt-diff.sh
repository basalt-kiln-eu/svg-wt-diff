#!/bin/sh
set -eu
printf -- '--- a/worktrees\n+++ b/worktrees\n'
while IFS= read -r path; do
  case "$path" in
    *svg*) printf -- '-%s\n' "$path" ;;
    *) printf ' %s\n' "$path" ;;
  esac
done