#!/bin/sh
set -eu
dir=findings/f027_interviewer_patterns
shasum -a 256 -c upstream/dataverse_v1/deposit.sha256
umask 077
tmp=$(mktemp data/interviews.XXXXXXXX)
trap 'rm -f "$tmp"' EXIT
Rscript --vanilla "$dir/prepare.R" "$tmp"
python3 "$dir/patterns.py" "$tmp"
