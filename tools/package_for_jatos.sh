#!/usr/bin/env bash

set -euo pipefail

# Always work relative to the script location
cd "$(dirname "$(realpath "$0")")"

# Experiment name (parent folder)
EXP=$(basename "$(realpath ..)")
echo "Experiment name: $EXP"

# Create timestamp
TS=$(date +"%Y%m%d-%H%M%S")

# Output directory
OUTDIR="$(realpath ..)/packaged"
mkdir -p "$OUTDIR"

# Create temp directory
TMPDIR=$(mktemp -d -t experiment_XXXXXX)
echo "Temp directory: $TMPDIR"

# Automatically clean up on exit
trap 'rm -rf "$TMPDIR"' EXIT

# Create folder structure
mkdir -p "$TMPDIR/$EXP/stimuli"
mkdir -p "$TMPDIR/$EXP/core"
mkdir -p "$TMPDIR/$EXP/css"

# Make .jas custom and generate new UUIDs
python3 - "$EXP" "$TMPDIR" <<'PYTHON'
import json
import uuid
import sys
import os

exp = sys.argv[1]
tmpdir = sys.argv[2]

# Load original template
with open("../misc/ffk.jas", "r", encoding="utf-8-sig") as f:
    obj = json.load(f)

# Set experiment name
obj["data"]["dirName"] = exp
obj["data"]["title"] = exp

# Generate new study UUID
obj["data"]["uuid"] = str(uuid.uuid4())

# Generate new component UUIDs
for component in obj["data"].get("components", []):
    component["uuid"] = str(uuid.uuid4())

# Generate new batch UUIDs
for batch in obj["data"].get("batches", []):
    batch["uuid"] = str(uuid.uuid4())

# Print new study UUID
print("Study UUID:", obj["data"]["uuid"])

# Save modified .jas
with open(os.path.join(tmpdir, exp + ".jas"),
          "w", encoding="utf-8") as f:
    json.dump(obj, f, indent=2, ensure_ascii=False)

PYTHON

# Copy required files
cp "../start-experiment.html" "$TMPDIR/$EXP/"
cp "../config.js" "$TMPDIR/$EXP/"

# Copy optional files
if [ -f "../consent.pdf" ]; then
    cp "../consent.pdf" "$TMPDIR/$EXP/"
fi

if [ -f "../instructions.pdf" ]; then
    cp "../instructions.pdf" "$TMPDIR/$EXP/"
fi

# Copy directories
cp -r "../stimuli/." "$TMPDIR/$EXP/stimuli/"
cp -r "../core/." "$TMPDIR/$EXP/core/"
cp -r "../css/." "$TMPDIR/$EXP/css/"

# Create JATOS package
ZIPNAME="$EXP-$TS.jzip"
JZIPFILE="$OUTDIR/$ZIPNAME"

(
    cd "$TMPDIR"
    zip -q -r "$JZIPFILE" "$EXP" "$EXP.jas"
)

echo
echo "========================="
echo "DONE"
echo "Archive created:"
echo "$JZIPFILE"
echo "========================="