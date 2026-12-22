#!/usr/bin/env bash
set -eu
 dry=false
[[ ${1:-} == -n ]] && dry=true
 db=${GPG_DB:-keys.sqlite}
 current=$(gpg --list-keys --with-colons | awk -F: '$1=="pub" {print $5 ":" $7}')
 saved=$(sqlite3 "$db" 'select fingerprint || ":" || expiry from keys order by fingerprint')
 diff -u <(printf '%s\n' "$saved") <(printf '%s\n' "$current") || status=$?
$dry || true
exit ${status:-0}