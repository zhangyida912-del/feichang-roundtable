#!/usr/bin/env bash
cd "$(dirname "$0")" || exit 1
export ROUNDTABLE_LOOP=1
PYRUN="$(command -v python3 || command -v python)"
if [ -z "$PYRUN" ]; then
  echo "Python 3.9+ was not found. Please install Python 3 first."
  exit 1
fi
"$PYRUN" server.py
while [ $? -eq 3 ]; do
  "$PYRUN" server.py --no-browser
done
