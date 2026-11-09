#!/bin/bash
# Construit l'AppImage Linux de Geoplan-Geospace : un seul fichier exécutable qui contient le
# programme, Qt6 et libQt6Pas, et fonctionne sans installation.
#
#   diffusion/linux/construire-appimage.sh [-n]
#     -n : ne pas recompiler, prendre bin/GeoplanGeospace tel quel
#
# Résultat, les deux fichiers à diffuser : diffusion/sortie/GeoplanGeospace-x86_64.AppImage et
# diffusion/sortie/integrer-geoplangeospace.sh (intégration facultative au menu du bureau)
#
# Outils : linuxdeploy et son greffon Qt (projet https://github.com/linuxdeploy), téléchargés une
# seule fois dans diffusion/outils/ (ignoré par git). linuxdeploy copie dans l'AppImage les
# bibliothèques dont dépend le programme et les greffons Qt utiles, sauf celles qui doivent venir
# du système (libc, pilotes OpenGL…), puis assemble le fichier.
#
# L'AppImage ne fonctionne que sur des systèmes dont la libc est au moins aussi récente que celle
# de la machine de construction (glibc 2.39 pour Ubuntu 24.04 / Linux Mint 22). Pour viser des
# systèmes plus anciens, construire sur un système plus ancien.

set -euo pipefail
RACINE="$(cd "$(dirname "$0")/../.." && pwd)"
LINUX="$RACINE/diffusion/linux"
OUTILS="$RACINE/diffusion/outils"
SORTIE="$RACINE/diffusion/sortie"
COMPILER=1
[ "${1:-}" = "-n" ] && COMPILER=0

# 1. outils (téléchargés une fois)
mkdir -p "$OUTILS"
telecharge() {  # $1 : projet/dépôt, $2 : fichier
  if [ ! -x "$OUTILS/$2" ]; then
    echo "téléchargement de $2"
    curl -fL --progress-bar -o "$OUTILS/$2.part" "https://github.com/$1/releases/download/continuous/$2"
    mv "$OUTILS/$2.part" "$OUTILS/$2"; chmod +x "$OUTILS/$2"
  fi
}
telecharge linuxdeploy/linuxdeploy linuxdeploy-x86_64.AppImage
telecharge linuxdeploy/linuxdeploy-plugin-qt linuxdeploy-plugin-qt-x86_64.AppImage

# 2. compilation
if [ $COMPILER = 1 ]; then
  echo "compilation"
  lazbuild --ws=qt6 "$RACINE/src/GeoplanGeospace.lpi" >/dev/null
fi
[ -x "$RACINE/bin/GeoplanGeospace" ] || { echo "bin/GeoplanGeospace introuvable"; exit 1; }

# 3. dossier de l'AppImage
APPDIR="$SORTIE/AppDir"
rm -rf "$APPDIR"; mkdir -p "$APPDIR/usr/share/icons/hicolor/32x32/apps" \
  "$APPDIR/usr/share/icons/hicolor/128x128/apps" "$APPDIR/usr/share/mime/packages"
cp "$LINUX/geoplangeospace.png" "$APPDIR/usr/share/icons/hicolor/32x32/apps/geoplangeospace.png"
cp "$LINUX/geoplangeospace-128.png" "$APPDIR/usr/share/icons/hicolor/128x128/apps/geoplangeospace.png"
cp "$LINUX/geoplangeospace-mime.xml" "$APPDIR/usr/share/mime/packages/geoplangeospace.xml"
# figures d'exemple (menu Fichier → Exemples du programme, qui les cherche dans ../share/geoplangeospace/exemples)
mkdir -p "$APPDIR/usr/share/geoplangeospace"
cp -r "$RACINE/exemples/utf8" "$APPDIR/usr/share/geoplangeospace/exemples"
chmod -R a-x+X "$APPDIR/usr/share/geoplangeospace/exemples"  # des figures, pas des programmes
# aide en HTML (menu Aide, cherchée dans ../share/geoplangeospace/aide)
cp -r "$RACINE/aide" "$APPDIR/usr/share/geoplangeospace/aide"
chmod -R a-x+X "$APPDIR/usr/share/geoplangeospace/aide"

# 4. assemblage
# QMAKE : le greffon Qt y trouve les dossiers de Qt6 (greffons, traductions).
# Pas de greffon Wayland : le portage passe par X11 (XWayland sur un bureau Wayland).
# APPIMAGE_EXTRACT_AND_RUN : les outils fonctionnent même sans FUSE.
# DEPLOY_PLATFORM_THEMES : greffon de thème GTK de Qt, pour les dialogues natifs du bureau (ouvrir,
# enregistrer) comme avec le Qt du système ; sans lui, Qt affiche ses propres dialogues, en anglais, lents
# et qui écrivent dans ~/.config/QtProject.conf.
cd "$SORTIE"
rm -f GeoplanGeospace-x86_64.AppImage
QMAKE="$(command -v qmake6 || command -v qmake)" \
APPIMAGE_EXTRACT_AND_RUN=1 \
DEPLOY_PLATFORM_THEMES=1 \
OUTPUT=GeoplanGeospace-x86_64.AppImage \
  "$OUTILS/linuxdeploy-x86_64.AppImage" --appdir "$APPDIR" \
    --executable "$RACINE/bin/GeoplanGeospace" \
    --desktop-file "$LINUX/geoplangeospace.desktop" \
    --icon-file "$LINUX/geoplangeospace.png" \
    --plugin qt --output appimage
cp "$LINUX/integrer-geoplangeospace.sh" "$SORTIE/"
echo
ls -l "$SORTIE"/GeoplanGeospace-x86_64.AppImage "$SORTIE"/integrer-geoplangeospace.sh
