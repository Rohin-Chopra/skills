#!/usr/bin/env bash
# Build the app and open it in the iPhone simulator. No Apple Account needed.
#
#   run-sim.sh <app-folder> [--sim "iPhone 17"] [--screenshot out.png]
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=_common.sh
source "$HERE/_common.sh"

APP_DIR="${1:-}"; SIM=""; SHOT=""
[[ -n "$APP_DIR" ]] || die "usage: run-sim.sh <app-folder> [--sim name] [--screenshot out.png]"
shift
while [[ $# -gt 0 ]]; do
  [[ $# -ge 2 ]] || die "$1 needs a value"
  case "$1" in
    --sim) SIM="$2" ;;
    --screenshot) SHOT="$2"; [[ "$SHOT" == /* ]] || SHOT="$PWD/$SHOT" ;;
    *) die "unknown option: $1" ;;
  esac
  shift 2
done
require_xcode
enter_app "$APP_DIR"

# The named simulator, else one that is already open, else a plain iPhone on the newest iOS.
pick="$(xcrun simctl list devices available -j | py -c '
import json, re, sys
want, best = sys.argv[1], None
for runtime, devices in json.load(sys.stdin)["devices"].items():
    m = re.search(r"\.iOS-([\d-]+)$", runtime)
    if not m: continue
    version = [int(n) for n in m[1].split("-")]
    for d in devices:
        if want and d["name"] != want or not want and not d["name"].startswith("iPhone"): continue
        rank = (d["state"] == "Booted", version, bool(re.fullmatch(r"iPhone \d+", d["name"])))
        if best is None or rank > best[0]: best = (rank, d["udid"], d["name"])
if best: print(best[1] + "|" + best[2])
' "$SIM")"
[[ -n "$pick" ]] || die "no matching iPhone simulator." "See them with: xcrun simctl list devices available" "Install the platform with: xcodebuild -downloadPlatform iOS"
UDID="${pick%%|*}"

build build/sim.log -destination "platform=iOS Simulator,id=$UDID"
APP="build/DerivedData/Build/Products/Debug-iphonesimulator/$NAME.app"
BUNDLE_ID="$(plutil -extract CFBundleIdentifier raw "$APP/Info.plist")"

xcrun simctl bootstatus "$UDID" -b >/dev/null
# Xcode 27 replaced the Simulator app with Device Hub.
for viewer in "$DEVELOPER_DIR/Applications/Simulator.app" "$DEVELOPER_DIR/../Applications/DeviceHub.app"; do
  if [[ -d "$viewer" ]]; then open "$viewer" || true; break; fi
done
xcrun simctl install "$UDID" "$APP"
xcrun simctl launch --terminate-running-process "$UDID" "$BUNDLE_ID" >/dev/null
echo "Running in the simulator: ${pick#*|}"
if [[ -n "$SHOT" ]]; then
  sleep 3
  xcrun simctl io "$UDID" screenshot "$SHOT" >/dev/null 2>&1
  echo "Screenshot: $SHOT"
fi
