#!/bin/sh
set -eu
cd "$(dirname "$0")"
./reproduction/run.sh
python3 reproduction/counts.py
shasum -a 256 -c reproduction/external.sha256
for dir in findings/f*/; do
  echo "$dir"
  if test -f "${dir}check.py"; then python3 "${dir}check.py"; fi
  if test -f "${dir}check.R"; then Rscript "${dir}check.R"; fi
done
