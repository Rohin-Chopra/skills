#!/usr/bin/env bash
# Check what this Mac still needs before it can build iPhone apps.
# Read-only: installs nothing and changes nothing. Prints the next step for anything missing.
#
#   doctor.sh       exit 0 = ready for the simulator (phone items may still say TODO)
set -uo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=_common.sh
source "$HERE/_common.sh"

fail=0
ok()   { printf '  ok    %s\n' "$1"; }
todo() { printf '  TODO  %s\n' "$1"; shift; for l in "$@"; do printf '        -> %s\n' "$l"; done; }
bad()  { fail=1; printf '  FAIL  %s\n' "$1"; shift; for l in "$@"; do printf '        -> %s\n' "$l"; done; }

[[ "$(uname -s)" == Darwin ]] || die "this needs a Mac. Apple's iOS tools do not run on Windows or Linux."

free_gb="$(df -g "$HOME" | awk 'NR==2 {print $4}')"

echo "Needed for the simulator"
ok "macOS $(sw_vers -productVersion) ($(uname -m)), ${free_gb} GB free"
if command -v brew >/dev/null; then ok "Homebrew"
  if command -v xcodegen >/dev/null; then ok "XcodeGen"
  else bad "XcodeGen is not installed" "Run: brew install xcodegen"; fi
else
  bad "Homebrew is not installed" \
    "In the Terminal app, run the install command from https://brew.sh (it asks for the Mac password):" \
    "/bin/bash -c \"\$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\"" \
    "Then run the 'Next steps' lines it prints, and: brew install xcodegen"
fi
if ! find_xcode; then
  bad "Xcode is not installed" \
    "Install it from the App Store (free): open 'macappstore://apps.apple.com/app/id497799835'" \
    "If the App Store says your macOS is too old: update macOS, or get an older Xcode from https://developer.apple.com/download/all/"
  (( free_gb >= 50 )) || todo "Only ${free_gb} GB free" "Xcode and the iOS simulator want roughly 50 GB while installing. Free some space first."
  echo; echo "Fix the FAIL lines, then run this again."; exit 1
fi
ok "$(xcodebuild -version 2>/dev/null | head -1) at ${DEVELOPER_DIR%/Contents/Developer}"

major="$(xcodebuild -version 2>/dev/null | sed -nE 's/^Xcode ([0-9]+).*/\1/p')"
[[ -z "$major" || "$major" -ge 16 ]] || bad "Xcode $major is too old for the app template" "Update to Xcode 16 or newer."

if xcodebuild -checkFirstLaunchStatus >/dev/null 2>&1; then ok "Xcode first-launch setup done"
else bad "Xcode has not finished its first-launch setup" "Open Xcode once, accept the licence and let it install its components: open '${DEVELOPER_DIR%/Contents/Developer}'"; fi

runtime="$(xcrun simctl list runtimes available 2>/dev/null | sed -nE 's/^(iOS [0-9.]+).*/\1/p' | tail -1)"
if [[ -n "$runtime" ]]; then ok "$runtime platform"
else bad "The iOS platform is not installed" "Run: DEVELOPER_DIR='$DEVELOPER_DIR' xcodebuild -downloadPlatform iOS   (a multi-GB download)"; fi

echo "Needed for a real iPhone"
teams="$(defaults export com.apple.dt.Xcode - 2>/dev/null | py "$HERE/_teams.py" 2>/dev/null || true)"
if [[ -n "$teams" ]]; then
  while IFS='|' read -r id kind _; do ok "Xcode is signed in to an Apple team: $id ($kind)"; done <<<"$teams"
else
  todo "No Apple Account in Xcode" "Xcode > Settings > Accounts > + > Apple Account. A normal free account is enough."
fi

json="$(mktemp)"; trap 'rm -f "$json"' EXIT
phones=""
if xcrun devicectl list devices --json-output "$json" >/dev/null 2>&1; then phones="$(py "$HERE/_devices.py" "$json" 2>/dev/null || true)"; fi
if [[ -z "$phones" ]]; then
  todo "No iPhone found" "Plug it in with a cable, unlock it and tap Trust."
else
  while IFS='|' read -r _ name paired devmode state; do
    if [[ "$paired" == no ]]; then todo "$name: not paired" "Plug it in, unlock it and tap Trust."
    elif [[ "$devmode" == no ]]; then todo "$name: Developer Mode is off" "On the phone: Settings > Privacy & Security > Developer Mode, then restart it."
    elif [[ "$state" == unavailable ]]; then todo "$name: known, but not reachable now" "Plug it in, or put it on the same Wi-Fi, and unlock it."
    else ok "$name: paired"; fi
  done <<<"$phones"
fi

echo
if (( fail )); then echo "Fix the FAIL lines, then run this again."; exit 1; fi
echo "Ready to build."
