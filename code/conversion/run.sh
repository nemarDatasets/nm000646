#!/usr/bin/env bash
# Re-run the BIDS conversion of figshare_29979727 from an upstream data directory (converter commit ef0f536838).
# usage: bash code/conversion/run.sh <deposit root> <upstream data dir> <new output dir> [work dir]
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at the upstream data directory supplied on the command line.
# Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
ROOT=$(cd "$1" && pwd); SOURCE=$2; OUT=$3; WORK=${4:-$(mktemp -d)}
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id figshare_29979727 --source "$SOURCE" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/figshare_29979727.json" --commit ef0f536838
