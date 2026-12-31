#!/bin/bash
# Construit, sous macOS, l'application Geoplace.app (interface native Cocoa) et son archive zip.
#
#   diffusion/macos/construire-macos.sh
#
# Prérequis : Free Pascal (brew install fpc), git, les outils de développement d'Apple.
# Lazarus et BGRABitmap sont téléchargés une fois dans diffusion/outils/ (ignoré par git), aux
# versions utilisées sous Linux et Windows ; rien n'est installé dans le système.
# Résultat : diffusion/sortie/Geoplace-macos-<processeur>.zip
#
# L'application a une signature locale (« ad hoc »), exigée par les puces Apple, mais elle n'est pas
# notariée : au premier lancement, il faut l'autoriser dans Réglages, Confidentialité et sécurité.

set -euo pipefail
RACINE="$(cd "$(dirname "$0")/../.." && pwd)"
OUTILS="$RACINE/diffusion/outils"
SORTIE="$RACINE/diffusion/sortie"
LAZ="$OUTILS/lazarus-macos"
BGRA="$OUTILS/bgrabitmap-macos"
CONF="$OUTILS/config-macos"
LAZARUS_VERSION=lazarus_4_8
BGRA_VERSION="${BGRA_VERSION:-v11.6.8}"
mkdir -p "$OUTILS" "$SORTIE" "$CONF"

# 1. outils
[ -d "$LAZ" ] || git clone -q --depth 1 -b "$LAZARUS_VERSION" https://github.com/fpc/Lazarus.git "$LAZ"
[ -d "$BGRA" ] || git clone -q --depth 1 -b "$BGRA_VERSION" https://github.com/bgrabitmap/bgrabitmap.git "$BGRA"
if [ ! -x "$LAZ/lazbuild" ]; then
  echo "compilation de lazbuild"
  make -C "$LAZ" lazbuild LCL_PLATFORM=nogui >"$OUTILS/lazbuild-macos.log" 2>&1 \
    || { tail -40 "$OUTILS/lazbuild-macos.log"; exit 1; }
fi

# 2. programme
LB=("$LAZ/lazbuild" --lazarusdir="$LAZ" --pcp="$CONF" --compiler="$(command -v fpc)" --ws=cocoa)
"${LB[@]}" --add-package-link "$BGRA/bgrabitmap/bgrabitmappack.lpk"
echo "compilation du programme"
"${LB[@]}" "$RACINE/src/Geoplace.lpi" >"$OUTILS/geoplace-macos.log" 2>&1 \
  || { grep -nE 'Error|Fatal|ld:|Undefined' "$OUTILS/geoplace-macos.log" | head -60; tail -30 "$OUTILS/geoplace-macos.log"; exit 1; }

# 3. application
APP="$SORTIE/Geoplace.app"
rm -rf "$APP"; mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp "$RACINE/bin/Geoplace" "$APP/Contents/MacOS/Geoplace"
strip -S -x "$APP/Contents/MacOS/Geoplace" || true
cp -R "$RACINE/exemples" "$APP/Contents/Resources/exemples"
cp -R "$RACINE/interesp" "$APP/Contents/Resources/Interesp"
cp -R "$RACINE/aide" "$APP/Contents/Resources/aide"
cp "$RACINE/Licence_CeCILL_V2.1-fr.txt" "$APP/Contents/Resources/"
ICONES="$(mktemp -d)/geoplace.iconset"; mkdir "$ICONES"
# images fournies telles quelles ; pas de 512 ni de 1024 points, le logo n'en fait que 256
for i in 16x16:-16 16x16@2x:-32 32x32:-32 32x32@2x:-64 128x128:-128 128x128@2x: 256x256:; do
  cp "$RACINE/diffusion/linux/geoplace${i#*:}.png" "$ICONES/icon_${i%%:*}.png"
done
iconutil -c icns -o "$APP/Contents/Resources/geoplace.icns" "$ICONES"
VERSION="$(sed -n "s/.*VersionGeoplace='\([0-9.]*\)'.*/\1/p" "$RACINE/src/appli/GfenPrin.pas")"
# pas de NSPrincipalClass : la LCL crée alors sa propre classe (TCocoaApplication) ; avec
# NSApplication, le programme s'arrête au lancement
cat > "$APP/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleName</key><string>Géoplace</string>
  <key>CFBundleDisplayName</key><string>Géoplace</string>
  <key>CFBundleExecutable</key><string>Geoplace</string>
  <key>CFBundleIdentifier</key><string>xyz.cmath.geoplace</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleIconFile</key><string>geoplace</string>
  <key>CFBundleShortVersionString</key><string>$VERSION</string>
  <key>CFBundleVersion</key><string>$VERSION</string>
  <key>NSHighResolutionCapable</key><true/>
  <key>CFBundleDocumentTypes</key><array><dict>
    <key>CFBundleTypeName</key><string>Figure Géoplace</string>
    <key>CFBundleTypeRole</key><string>Editor</string>
    <key>CFBundleTypeExtensions</key><array><string>g2w</string><string>g3w</string></array>
  </dict></array>
</dict></plist>
PLIST
codesign --force --deep --sign - "$APP"
codesign --verify --deep --strict "$APP"
ZIP="$SORTIE/Geoplace-macos-$(uname -m).zip"
rm -f "$ZIP"; ditto -c -k --keepParent "$APP" "$ZIP"
ls -l "$ZIP"
