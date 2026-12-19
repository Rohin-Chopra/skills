#!/usr/bin/env bash
# Create a new SwiftUI app from the template.
#
#   new-app.sh "My App" [parent-folder]      parent-folder defaults to the current folder
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=_common.sh
source "$HERE/_common.sh"

DISPLAY_NAME="${1:-}"; PARENT="${2:-.}"
[[ -n "$DISPLAY_NAME" ]] || die 'usage: new-app.sh "My App" [parent-folder]'
[[ "$DISPLAY_NAME" =~ ^[A-Za-z][A-Za-z0-9\ ]*$ ]] ||
  die "use plain letters, numbers and spaces, starting with a letter." \
      "The name under the icon can be anything: change INFOPLIST_KEY_CFBundleDisplayName in App.xcconfig afterwards."
find_xcode || die "Xcode is not installed." "Run doctor.sh for the next step."

# "my app" -> MyApp, a safe Swift module name
NAME="$(awk '{for (i = 1; i <= NF; i++) printf "%s%s", toupper(substr($i, 1, 1)), substr($i, 2)}' <<<"$DISPLAY_NAME")"
case "$NAME" in
  App|Swift|SwiftUI|UIKit|Foundation|Combine|SwiftData|Charts|MapKit|HealthKit|Testing)
    die "'$NAME' clashes with an Apple module. Pick another name, such as '$DISPLAY_NAME Diary'." ;;
esac
mkdir -p "$PARENT"
DEST="$(cd "$PARENT" && pwd)/$NAME"
[[ ! -e "$DEST" ]] || die "$DEST already exists."

cp -R "$HERE/../assets/template" "$DEST"
mv "$DEST/gitignore" "$DEST/.gitignore"
mv "$DEST/__NAME__" "$DEST/$NAME"

# Bundle IDs are unique across everyone using Apple's tools, so dev.<firstname>.<app>
# is often taken. A random prefix avoids that and keeps personal names out of the repo.
BUNDLE_ID="dev.a$(uuidgen | tr '[:upper:]' '[:lower:]' | cut -c1-8).$(tr '[:upper:]' '[:lower:]' <<<"$NAME")"
for f in project.yml App.xcconfig "$NAME/MainApp.swift" "$NAME/ContentView.swift"; do
  sed -i '' -e "s/__NAME__/$NAME/g" -e "s/__DISPLAY_NAME__/$DISPLAY_NAME/g" -e "s/__BUNDLE_ID__/$BUNDLE_ID/g" "$DEST/$f"
done

xcrun swift "$HERE/make-icon.swift" "${NAME:0:1}" 3B5BDB "$DEST/$NAME/Assets.xcassets/AppIcon.appiconset/icon.png" >/dev/null ||
  echo "warning: could not draw a starter icon; the app still works without one." >&2

echo "Created $DEST"
echo "  code       $NAME/   (any file added here is in the app, no project editing)"
echo "  project    project.yml"
echo "  settings   App.xcconfig"
echo "  bundle ID  $BUNDLE_ID   (keep it)"
