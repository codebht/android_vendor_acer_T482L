#!/bin/bash
# Run from the source root after: source build/envsetup.sh && lunch lineage_t482l-userdebug
# Removes from restore-stock.mk any file the build already installs itself.
F=vendor/acer/t482l/restore-stock.mk
for i in $(seq 1 15); do
  m nothing > /tmp/nothing.log 2>&1
  T=$(grep -oP "overriding commands for target \`\K[^']+" /tmp/nothing.log | sed 's#.*/vendor/#vendor/#' | sort -u)
  [ -z "$T" ] && { echo "clean after $((i-1)) rounds"; tail -3 /tmp/nothing.log; exit 0; }
  for t in $T; do
    echo "pruning $t"
    sed -i "\#proprietary/${t}:#d" $F
  done
done
echo "still colliding, see /tmp/nothing.log"
