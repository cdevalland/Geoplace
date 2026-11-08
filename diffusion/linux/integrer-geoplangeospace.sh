#!/bin/bash
# Intègre l'AppImage de Geoplan-Geospace au bureau (facultatif) : entrée dans le menu des
# applications, icône, et ouverture des figures .g2w / .g3w par double-clic.
# Pour l'utilisateur courant seulement, sans droits d'administrateur.
#
#   ./integrer-geoplangeospace.sh [CHEMIN/GeoplanGeospace-x86_64.AppImage]
#       copie l'AppImage dans ~/.local/share/geoplangeospace/ et l'intègre
#       (par défaut, l'AppImage cherchée à côté de ce script)
#   ./integrer-geoplangeospace.sh --retirer
#       retire tout ce que l'intégration a installé
#
# Pour mettre à jour le programme, relancer l'intégration avec la nouvelle AppImage.

set -euo pipefail
DONNEES="${XDG_DATA_HOME:-$HOME/.local/share}"
DOSSIER="$DONNEES/geoplangeospace"
APPIMAGE="$DOSSIER/GeoplanGeospace.AppImage"
DESKTOP="$DONNEES/applications/geoplangeospace.desktop"
MIME="$DONNEES/mime/packages/geoplangeospace.xml"
ICONES="$DONNEES/icons/hicolor"

actualise() {  # bases du menu, des types de fichiers et des icônes (outils facultatifs)
  command -v update-mime-database >/dev/null && update-mime-database "$DONNEES/mime" || true
  command -v update-desktop-database >/dev/null && update-desktop-database "$DONNEES/applications" || true
  command -v gtk-update-icon-cache >/dev/null && gtk-update-icon-cache -q -t "$ICONES" 2>/dev/null || true
}

if [ "${1:-}" = "--retirer" ]; then
  rm -f "$DESKTOP" "$MIME" "$ICONES/32x32/apps/geoplangeospace.png" "$ICONES/128x128/apps/geoplangeospace.png"
  rm -rf "$DOSSIER"
  LISTE="${XDG_CONFIG_HOME:-$HOME/.config}/mimeapps.list"  # programme par défaut des figures
  [ -f "$LISTE" ] && sed -i '/geoplangeospace\.desktop/d' "$LISTE"
  actualise
  echo "Geoplan-Geospace retiré du menu et des associations de fichiers."
  exit 0
fi

SOURCE="${1:-$(dirname "$0")/GeoplanGeospace-x86_64.AppImage}"
[ -f "$SOURCE" ] || { echo "AppImage introuvable : $SOURCE"; echo "usage : $0 [CHEMIN/GeoplanGeospace-x86_64.AppImage] | --retirer"; exit 1; }
SOURCE="$(cd "$(dirname "$SOURCE")" && pwd)/$(basename "$SOURCE")"

# 1. l'AppImage, à un endroit fixe (l'entrée de menu y renvoie)
mkdir -p "$DOSSIER"
[ "$SOURCE" != "$APPIMAGE" ] && cp -f "$SOURCE" "$APPIMAGE"
chmod +x "$APPIMAGE"

# 2. icônes, types de fichiers et entrée de menu, lus dans l'AppImage
#    (--appimage-extract fonctionne sans FUSE)
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
( cd "$TMP" && "$APPIMAGE" --appimage-extract 'usr/share/*' >/dev/null && "$APPIMAGE" --appimage-extract '*.desktop' >/dev/null )
mkdir -p "$ICONES/32x32/apps" "$ICONES/128x128/apps" "$(dirname "$MIME")" "$(dirname "$DESKTOP")"
cp "$TMP/squashfs-root/usr/share/icons/hicolor/32x32/apps/geoplangeospace.png" "$ICONES/32x32/apps/"
cp "$TMP/squashfs-root/usr/share/icons/hicolor/128x128/apps/geoplangeospace.png" "$ICONES/128x128/apps/"
cp "$TMP/squashfs-root/usr/share/mime/packages/geoplangeospace.xml" "$MIME"
sed "s|^Exec=.*|Exec=\"$APPIMAGE\" %f|; s|^TryExec=.*||" "$TMP/squashfs-root/geoplangeospace.desktop" > "$DESKTOP"

# 3. bases du bureau, puis Geoplan-Geospace comme programme par défaut pour ses figures
actualise
if command -v xdg-mime >/dev/null; then
  xdg-mime default geoplangeospace.desktop application/x-geoplan application/x-geospace
fi
echo "Geoplan-Geospace est dans le menu des applications (rubrique Éducation)."
echo "Les figures .g2w et .g3w s'ouvrent par double-clic."
echo "Pour tout retirer : $0 --retirer"
