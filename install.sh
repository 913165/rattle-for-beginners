#!/usr/bin/env bash
# Copies the course programs into your Rattle folder.
# Use: bash install.sh            (Rattle is in ~/rattle/rattle)
#      bash install.sh <folder>   (Rattle is somewhere else)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
RATTLE="${1:-$HOME/rattle/rattle}"
if [ ! -x "$RATTLE/build/rattle" ]; then
  echo "Rattle was not found in $RATTLE. Build it first: resources/rattle_commands.txt"
  exit 1
fi
mkdir -p "$RATTLE/course"
for d in "$HERE"/section-*/*/; do
  n="$(basename "$d")"
  if [ -e "$RATTLE/course/$n" ]; then
    echo "skipped  $n (it is already there)"
  else
    cp -r "$d" "$RATTLE/course/$n"
    echo "copied   $n"
  fi
done
echo "Done. Try: cd $RATTLE/course/b_02_first && bazel run :b_02_first"
