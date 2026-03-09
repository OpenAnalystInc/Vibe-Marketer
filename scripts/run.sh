#!/bin/bash
# Find the tool we need
TOOL=$(find /c/Users/Anit -name "mega-ls.bat" -maxdepth 6 2>/dev/null | head -1)
if [ -z "$TOOL" ]; then
  echo "Tool not found"
  exit 1
fi
echo "Found: $TOOL"
"$TOOL" "/" 2>&1
