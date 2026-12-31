#!/bin/bash
# Construit l'AppImage Linux de Géoplace : un seul fichier exécutable qui contient le
# programme, Qt6 et libQt6Pas, et fonctionne sans installation.
#
#   diffusion/linux/construire-appimage.sh [-n]
#     -n : ne pas recompiler, prendre bin/Geoplace tel quel
#
# Résultat, les deux fichiers à diffuser : diffusion/sortie/Geoplace-x86_64.AppImage et
# diffusion/sortie/integrer-geoplace.sh (intégration facultative au menu du bureau)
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
  lazbuild --ws=qt6 "$RACINE/src/Geoplace.lpi" >/dev/null
fi
[ -x "$RACINE/bin/Geoplace" ] || { echo "bin/Geoplace introuvable"; exit 1; }

# 3. dossier de l'AppImage
APPDIR="$SORTIE/AppDir"
rm -rf "$APPDIR"; mkdir -p "$APPDIR/usr/share/mime/packages"
for t in 16 24 32 48 64 128 256; do  # icônes (diffusion/fabriquer-icones.py) ; geoplace.png fait 256 points
  mkdir -p "$APPDIR/usr/share/icons/hicolor/${t}x$t/apps"
  source="$LINUX/geoplace-$t.png"; [ $t = 256 ] && source="$LINUX/geoplace.png"
  cp "$source" "$APPDIR/usr/share/icons/hicolor/${t}x$t/apps/geoplace.png"
done
# image du fichier AppImage lui-même : 256 points (sinon linuxdeploy y met celle de 64)
cp "$LINUX/geoplace.png" "$APPDIR/.DirIcon"
cp "$LINUX/geoplace-mime.xml" "$APPDIR/usr/share/mime/packages/geoplace.xml"
# figures d'exemple (menu Fichier → Exemples du programme, qui les cherche dans ../share/geoplace/exemples)
mkdir -p "$APPDIR/usr/share/geoplace"
cp -r "$RACINE/exemples" "$APPDIR/usr/share/geoplace/exemples"
chmod -R a-x+X "$APPDIR/usr/share/geoplace/exemples"  # des figures, pas des programmes
# situations d'Interesp (menu Fichier → Jeu de recherches d'intersections, ../share/geoplace/Interesp)
cp -r "$RACINE/interesp" "$APPDIR/usr/share/geoplace/Interesp"
chmod -R a-x+X "$APPDIR/usr/share/geoplace/Interesp"
# aide en HTML (menu Aide, cherchée dans ../share/geoplace/aide)
cp -r "$RACINE/aide" "$APPDIR/usr/share/geoplace/aide"
chmod -R a-x+X "$APPDIR/usr/share/geoplace/aide"

# 4. assemblage
# QMAKE : le greffon Qt y trouve les dossiers de Qt6 (greffons, traductions).
# Pas de greffon Wayland : le portage passe par X11 (XWayland sur un bureau Wayland).
# APPIMAGE_EXTRACT_AND_RUN : les outils fonctionnent même sans FUSE.
# DEPLOY_PLATFORM_THEMES : greffon de thème GTK de Qt, pour les dialogues natifs du bureau (ouvrir,
# enregistrer) comme avec le Qt du système ; sans lui, Qt affiche ses propres dialogues, en anglais, lents
# et qui écrivent dans ~/.config/QtProject.conf.
# EXTRA_PLATFORM_PLUGINS : affichage sans écran, pour vérifier une figure sans ouvrir de fenêtre
# (QT_QPA_PLATFORM=offscreen, voir skill/SKILL.md).
cd "$SORTIE"
rm -f Geoplace-x86_64.AppImage
QMAKE="$(command -v qmake6 || command -v qmake)" \
APPIMAGE_EXTRACT_AND_RUN=1 \
DEPLOY_PLATFORM_THEMES=1 \
EXTRA_PLATFORM_PLUGINS=libqoffscreen.so \
OUTPUT=Geoplace-x86_64.AppImage \
  "$OUTILS/linuxdeploy-x86_64.AppImage" --appdir "$APPDIR" \
    --executable "$RACINE/bin/Geoplace" \
    --desktop-file "$LINUX/geoplace.desktop" \
    --icon-file "$LINUX/geoplace.png" \
    --plugin qt --output appimage
cp "$LINUX/integrer-geoplace.sh" "$SORTIE/"
echo
ls -l "$SORTIE"/Geoplace-x86_64.AppImage "$SORTIE"/integrer-geoplace.sh
