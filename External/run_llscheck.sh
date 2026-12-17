#!/usr/bin/env bash
# Build + audit + statement comparison. Local Lean only: it calls no paid service.
source ~/.elan/env
cd ~/workspace/llscheck/lls-grh
LOG=~/workspace/llscheck/status.log
echo "START $(date -Is)" > "$LOG"
lake build LLS.Nonresidue > ~/workspace/llscheck/build.log 2>&1
echo "BUILD_EXIT $? $(date -Is)" >> "$LOG"
lake env lean BridgeCheck.lean > ~/workspace/llscheck/bridge.log 2>&1
echo "BRIDGE_EXIT $? $(date -Is)" >> "$LOG"
echo "DONE $(date -Is)" >> "$LOG"
