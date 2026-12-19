# shellcheck shell=bash
# Sourced by the other scripts. Finds Xcode and Homebrew without needing sudo.

# A fresh Homebrew install is not on PATH until the shell is reopened.
for brew_bin in /opt/homebrew/bin /usr/local/bin; do
  [[ ! -x "$brew_bin/brew" || ":$PATH:" == *":$brew_bin:"* ]] || PATH="$brew_bin:$PATH"
done

die() { printf 'error: %s\n' "$1" >&2; shift; for l in "$@"; do printf '  %s\n' "$l" >&2; done; exit 1; }

# The "selected" developer directory is often the Command Line Tools, even when
# Xcode is installed. Setting DEVELOPER_DIR fixes that for our own commands, so
# nobody has to run `sudo xcode-select -s`.
find_xcode() {
  local dir app
  dir="$(xcode-select -p 2>/dev/null || true)"
  if [[ -x "$dir/usr/bin/xcodebuild" ]]; then export DEVELOPER_DIR="$dir"; return 0; fi
  for app in /Applications/Xcode.app /Applications/Xcode*.app "$HOME"/Applications/Xcode*.app; do
    if [[ -x "$app/Contents/Developer/usr/bin/xcodebuild" ]]; then
      export DEVELOPER_DIR="$app/Contents/Developer"; return 0
    fi
  done
  return 1
}

require_xcode() {
  find_xcode || die "Xcode is not installed." "Run doctor.sh for the next step."
  xcodebuild -checkFirstLaunchStatus >/dev/null 2>&1 ||
    die "Xcode has not finished its first-launch setup." "Open Xcode once, accept the licence, let it install, then retry."
}

# Xcode bundles Python 3. -I keeps it from importing files in the current folder.
py() { xcrun python3 -I "$@"; }

# cd into the app folder, set NAME from project.yml and regenerate the Xcode project.
enter_app() {
  cd "$1" 2>/dev/null || die "no such folder: $1"
  [[ -f project.yml ]] || die "no project.yml in $PWD" "Create an app with new-app.sh first."
  command -v xcodegen >/dev/null || die "XcodeGen is not installed." "Run: brew install xcodegen"
  NAME="$(sed -nE 's/^name: *([A-Za-z0-9_]+).*/\1/p' project.yml)"
  xcodegen generate --quiet
}

# build <log> <xcodebuild args...>: quiet on success, only the errors on failure.
build() {
  local log="$1"; shift
  mkdir -p build
  echo "Building $NAME (the first build is the slowest)..."
  if ! xcodebuild build -project "$NAME.xcodeproj" -scheme "$NAME" -configuration Debug \
      -derivedDataPath build/DerivedData "$@" >"$log" 2>&1; then
    echo "Build failed. Full log: $PWD/$log" >&2
    grep -E '(error:|Developer Mode|not trusted)' "$log" | sort -u | head -30 >&2 || tail -30 "$log" >&2
    exit 1
  fi
}
