#!/bin/sh
set -eu
cd "$(dirname "$0")"
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-2}"
python3 prepare.py
lean --version
lake build Audit CheckBoth
lake env lean -DwarningAsError=true Audit.lean
lake env lean -DwarningAsError=true CheckBoth.lean
LEAN_NUM_THREADS=2 lake env leanchecker -v Conjectures Axes Solution Audit CheckBoth
