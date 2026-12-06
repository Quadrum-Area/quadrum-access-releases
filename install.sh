#!/bin/bash
# Instalează ultima versiune Quadrum Access din Quadrum-Area/quadrum-access-releases în /Applications, fără marcajul de carantină pe care îl
# pune browserul. Așa macOS nu mai cere „Open Anyway” (aplicația nu e încă notarizată de Apple).
#   curl -fsSL https://raw.githubusercontent.com/Quadrum-Area/quadrum-access-releases/main/install.sh | bash
# Opțional: INSTALL_DIR (implicit /Applications), NO_OPEN=1 (nu deschide aplicația după instalare).
set -euo pipefail
REPO=Quadrum-Area/quadrum-access-releases
APP='Quadrum Access'
BUNDLE_ID=ro.quadrum.access
dest_dir="${INSTALL_DIR:-/Applications}"
base="https://github.com/$REPO/releases/latest/download"

fail() { echo "Eroare: $*" >&2; exit 1; }
plist() { /usr/libexec/PlistBuddy -c "Print :$1" "$2"; }
fetch() { curl -fsSL --proto '=https' --retry 2 "$@"; }

[[ $(uname -s) == Darwin ]] || fail "$APP se instalează doar pe macOS."
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

(( $(sw_vers -productVersion | cut -d. -f1) >= 15 )) || fail "$APP cere macOS 15 sau mai nou."

echo "Descarc $APP din $REPO…"
fetch "$base/latest.json" -o "$work/latest.json" 2>/dev/null || fail "Nu am putut citi ultimul release din $REPO (încă nu există unul publicat sau nu e conexiune)."
version="$(plutil -extract version raw -o - "$work/latest.json")"
url="$(plutil -extract url raw -o - "$work/latest.json")"
sha256="$(plutil -extract sha256 raw -o - "$work/latest.json")"
[[ $url == "https://github.com/$REPO/releases/download/"* ]] || fail "Adresă neașteptată în latest.json: $url"
fetch "$url" -o "$work/app.zip"
[[ "$(shasum -a 256 "$work/app.zip" | cut -d' ' -f1)" == "$sha256" ]] || fail "Arhiva descărcată nu corespunde cu latest.json."
mkdir "$work/x"
ditto -x -k "$work/app.zip" "$work/x"
app="$work/x/$APP.app"
[[ -d $app ]] || fail "Arhiva nu conține $APP.app."
[[ "$(plist CFBundleIdentifier "$app/Contents/Info.plist")" == "$BUNDLE_ID" ]] || fail "Arhiva conține altă aplicație."
[[ "$(plist CFBundleShortVersionString "$app/Contents/Info.plist")" == "$version" ]] || fail "Versiunea din arhivă nu e $version."
codesign --verify --deep --strict "$app" 2>/dev/null || fail "Semnătura de cod a aplicației nu e validă."
xattr -dr com.apple.quarantine "$app" 2>/dev/null || true

target="$dest_dir/$APP.app"
sudo=()
[[ -w $dest_dir && ( ! -e $target || -w $target ) ]] || { echo "Este nevoie de parola de administrator pentru $dest_dir."; sudo=(sudo); }

# Închide aplicația dacă rulează din locul în care o instalăm.
if pgrep -f "^$target/Contents/MacOS/" >/dev/null; then
  echo "Închid $APP…"
  osascript -e "tell application id \"$BUNDLE_ID\" to quit" >/dev/null 2>&1 || true
  for _ in {1..20}; do pgrep -f "^$target/Contents/MacOS/" >/dev/null || break; sleep 0.5; done
  pkill -f "^$target/Contents/MacOS/" 2>/dev/null || true
fi

# Copia nouă intră lângă cea veche și o înlocuiește abia după ce s-a copiat complet.
staging="$dest_dir/.$APP.app.install"
"${sudo[@]+"${sudo[@]}"}" rm -rf "$staging"
"${sudo[@]+"${sudo[@]}"}" ditto "$app" "$staging"
"${sudo[@]+"${sudo[@]}"}" rm -rf "$target"
"${sudo[@]+"${sudo[@]}"}" mv "$staging" "$target"
echo "$APP $version e instalat în $target."
[[ ${NO_OPEN:-0} == 1 ]] || open "$target"
