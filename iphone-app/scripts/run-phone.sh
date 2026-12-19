#!/usr/bin/env bash
# Build, sign, install and open the app on a real iPhone.
#
#   run-phone.sh <app-folder> [--device <name or UDID>] [--team <TEAM_ID>]
#
# The team is saved to Local.xcconfig (gitignored) the first time.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=_common.sh
source "$HERE/_common.sh"

APP_DIR="${1:-}"; WANT=""; TEAM=""
[[ -n "$APP_DIR" ]] || die "usage: run-phone.sh <app-folder> [--device name-or-UDID] [--team TEAM_ID]"
shift
while [[ $# -gt 0 ]]; do
  [[ $# -ge 2 ]] || die "$1 needs a value"
  case "$1" in
    --device) WANT="$2" ;;
    --team) TEAM="$2" ;;
    *) die "unknown option: $1" ;;
  esac
  shift 2
done
require_xcode
enter_app "$APP_DIR"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT

# 1. Which phone?
xcrun devicectl list devices --json-output "$tmp/devices.json" >/dev/null 2>&1 || die "could not list devices. Xcode 15 or newer is needed."
phones="$(py "$HERE/_devices.py" "$tmp/devices.json")"
[[ -n "$phones" ]] || die "no iPhone found." "Plug it in with a cable, unlock it and tap Trust."
if [[ -n "$WANT" ]]; then
  phones="$(awk -F'|' -v w="$WANT" '$1 == w || $2 == w' <<<"$phones")"
  [[ -n "$phones" ]] || die "no iPhone called '$WANT'."
else
  # Phones paired in the past stay listed, so ignore those that are out of reach.
  near="$(awk -F'|' '$5 != "unavailable"' <<<"$phones")"
  [[ -z "$near" ]] || phones="$near"
fi
if [[ "$(wc -l <<<"$phones")" -gt 1 ]]; then
  echo "error: more than one iPhone. Choose one with --device:" >&2
  awk -F'|' '{print "  " $2 "  (" $1 ")"}' <<<"$phones" >&2
  exit 1
fi
IFS='|' read -r UDID PHONE PAIRED DEVMODE STATE <<<"$phones"
[[ "$PAIRED" != no ]] || die "$PHONE is not paired with this Mac." "Plug it in, unlock it and tap Trust."
[[ "$DEVMODE" != no ]] || die "Developer Mode is off on $PHONE." "On the phone: Settings > Privacy & Security > Developer Mode, turn it on and restart."
[[ "$STATE" != unavailable ]] || die "$PHONE is not reachable." "Plug it in with a cable and unlock it."

# 2. Which Apple team signs it?
if [[ -z "$TEAM" && -f Local.xcconfig ]]; then TEAM="$(sed -nE 's/^DEVELOPMENT_TEAM *= *([A-Z0-9]+).*/\1/p' Local.xcconfig)"; fi
if [[ -z "$TEAM" ]]; then
  teams="$(defaults export com.apple.dt.Xcode - 2>/dev/null | py "$HERE/_teams.py")"
  [[ -n "$teams" ]] || die "Xcode is not signed in to an Apple Account." "Xcode > Settings > Accounts > + > Apple Account. A free one is enough."
  if [[ "$(wc -l <<<"$teams")" -gt 1 ]]; then
    echo "error: more than one Apple team. Choose one with --team:" >&2
    awk -F'|' '{print "  " $1 "  " $3 " (" $2 ")"}' <<<"$teams" >&2
    exit 1
  fi
  TEAM="${teams%%|*}"
fi
[[ "$TEAM" =~ ^[A-Z0-9]{10}$ ]] || die "'$TEAM' is not a team ID (10 letters and digits)."
touch Local.xcconfig
{ grep -v '^DEVELOPMENT_TEAM' Local.xcconfig || true; echo "DEVELOPMENT_TEAM = $TEAM"; } >"$tmp/local"
cat "$tmp/local" >Local.xcconfig

# 3. Build for this exact phone. The two provisioning flags let Xcode create the
#    certificate and register the phone, which a generic device build would not do.
build build/phone.log -destination "platform=iOS,id=$UDID" -destination-timeout 60 \
  -allowProvisioningUpdates -allowProvisioningDeviceRegistration
APP="build/DerivedData/Build/Products/Debug-iphoneos/$NAME.app"
BUNDLE_ID="$(plutil -extract CFBundleIdentifier raw "$APP/Info.plist")"

# 4. Install and open.
echo "Installing on $PHONE..."
xcrun devicectl device install app --device "$UDID" "$APP" >"$tmp/install" 2>&1 ||
  { cat "$tmp/install" >&2; die "install failed." "Keep the phone unlocked and connected, then retry."; }
echo "Installed."
if xcrun devicectl device process launch --terminate-existing --device "$UDID" "$BUNDLE_ID" >"$tmp/launch" 2>&1; then
  echo "Opened on $PHONE."
elif grep -qiE 'trust|security|invalid code signature' "$tmp/launch"; then
  echo "One step left: the app is installed, but the phone does not trust you as its developer yet."
  echo "  On the phone: Settings > General > VPN & Device Management > your Apple Account > Trust."
  echo "  Then tap the app icon. This is only needed the first time."
elif grep -qi 'locked' "$tmp/launch"; then
  echo "The phone is locked. Unlock it and tap the app icon."
else
  cat "$tmp/launch" >&2
  echo "The app is installed but could not be opened from here. Tap its icon on the phone."
fi
