#!/bin/bash
# Installs Zephon from its disk image as a person does, and starts it, or uses it for pictures if there
# is a folder for them: mac.sh DISK_IMAGE VERSION [FOLDER_FOR_PICTURES]
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
disk=$(mktemp -d)
hdiutil attach -quiet -nobrowse -readonly -mountpoint "$disk" "$1"
[ "$(readlink "$disk/Applications")" = /Applications ]
cp -R "$disk/Zephon.app" /Applications/
hdiutil detach -quiet "$disk"
inside=/Applications/Zephon.app/Contents
codesign --verify --deep --strict /Applications/Zephon.app
plutil -lint "$inside/Info.plist"
[ "$("$inside/MacOS/Zephon" --version)" = "Zephon $2" ]
# Everything that is to run on the oldest system it is meant for.
for program in "$inside/MacOS/Zephon" "$inside"/Helpers/* "$inside/Resources/python/bin/python3"; do
  oldest=$(vtool -show-build "$program" | awk '/minos|^ *version/ { print $2; exit }')
  echo "$program: macOS $oldest"
  [ "${oldest%%.*}" -le 13 ]
  # Nothing that only the computer has on which it was built.
  if otool -L "$program" | tail -n +2 | grep -v -E '^\s+(/usr/lib/|/System/|@)'; then exit 1; fi
done
bash "$here/helpers.sh" "$inside/Helpers" "$inside/Resources/python/bin/python3"
du -sk /Applications/Zephon.app
wc -c "$1" "$inside/MacOS/Zephon"

if [ -n "${3-}" ]; then exec bash "$here/../screen/mac.sh" /Applications/Zephon.app "$3"; fi
# It opens, and what its window needs is there.
open /Applications/Zephon.app --stderr "$RUNNER_TEMP/stderr.txt"
sleep 8
pgrep -x Zephon || { cat "$RUNNER_TEMP/stderr.txt"; ls ~/Library/Logs/DiagnosticReports; exit 1; }
[ -f ~/Library/Application\ Support/Zephon/library.db ]
osascript -e 'quit app "Zephon"'
sleep 3
! pgrep -x Zephon
