#!/usr/bin/env bash
# Compile tile-windows.applescript to ~/Scripts/tile-windows.scpt.
# Re-run after pulling changes. The Shortcut runs the compiled copy, so it
# doesn't need access to wherever this repo is cloned.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
dest="$HOME/Scripts/tile-windows.scpt"
mkdir -p "$HOME/Scripts"
osacompile -o "$dest" "$here/tile-windows.applescript"
echo "Compiled to $dest"
echo "Test it: osascript \"$dest\""
