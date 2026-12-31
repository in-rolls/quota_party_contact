#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
shasum -a 256 -c upstream/dataverse_v1/deposit.sha256
Rscript reproduction/inventory.R
Rscript reproduction/prepare.R
python3 reproduction/check.py
Rscript reproduction/contact.R
