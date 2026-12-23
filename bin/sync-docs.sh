#!/usr/bin/env bash
# gpg-expiry-diff (iron-go-notes): Work in progress — mostly for my own workflow.
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
