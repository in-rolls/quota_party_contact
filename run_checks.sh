#!/bin/sh
set -eu
cd "$(dirname "$0")"
./reproduction/run.sh
shasum -a 256 -c reproduction/external.sha256
export R_LIBS="$PWD/data/lib${R_LIBS:+:$R_LIBS}"
for dir in findings/f*/; do
  echo "$dir"
  if test -f "${dir}check.py"; then python3 "${dir}check.py"; fi
  if test -f "${dir}check.R"; then Rscript --vanilla "${dir}check.R"; fi
done
