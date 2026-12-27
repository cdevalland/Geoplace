#!/bin/bash
# Construit, depuis Linux, la version Windows 64 bits de Géoplace (compilation croisée) :
# un seul Geoplace.exe, interface native de Windows (sans Qt à livrer), pour les Windows 64 bits.
#
#   diffusion/windows/construire-windows.sh
#
# Résultat, le fichier à diffuser : diffusion/sortie/Geoplace-windows.zip (le programme,
# les exemples et la licence ; à décompresser n'importe où, sans installation).
#
# Prérequis : ceux de la compilation sous Linux (COMPILATION.md : Lazarus, BGRABitmap installé
# dans Lazarus), plus les sources de Free Pascal, livrées avec Lazarus (paquet fpc-src,
# /usr/share/fpcsrc) et zip. Rien n'est téléchargé.
#
# Tout ce que le script prépare reste dans diffusion/outils/ (ignoré par git), construit une fois :
#   fpc-x86_64-win64/  le compilateur croisé Free Pascal vers Windows 64 bits (2 à 3 minutes) ;
#   lazarus-win64/     une copie de la configuration de Lazarus (~/.lazarus) et du paquet BGRABitmap,
#                      pour que les unités compilées pour Windows n'aillent pas dans ceux de
#                      l'utilisateur.
# Pour repartir de zéro (nouvelle version de Lazarus ou de BGRABitmap) : supprimer ces dossiers.
#
# Pourquoi 64 bits : tous les Windows actuels l'acceptent, et les calculs sont ceux de la version
# Linux. Jusqu'au 27/12/2026, le programme était en 32 bits ; ses réels de 80 bits rendaient l'arc c5
# de REFRACT.G2W « hors service », comme dans l'original, alors qu'il est tracé sous Linux.

set -euo pipefail
RACINE="$(cd "$(dirname "$0")/../.." && pwd)"
OUTILS="$RACINE/diffusion/outils"
SORTIE="$RACINE/diffusion/sortie"
FPC="$OUTILS/fpc-x86_64-win64"
CONF="$OUTILS/lazarus-win64"
LAZCONF="${LAZARUS_CONFIG:-$HOME/.lazarus}"
mkdir -p "$OUTILS" "$SORTIE"

# 1. compilateur croisé, depuis les sources de Free Pascal installées avec Lazarus
VERSION="$(fpc -iV)"
UNITES="$FPC/lib/fpc/$VERSION/units/x86_64-win64"
if [ ! -f "$UNITES/rtl/system.ppu" ]; then
  SRC="/usr/share/fpcsrc/$VERSION"
  [ -d "$SRC" ] || { echo "sources de Free Pascal $VERSION introuvables ($SRC) : installer le paquet fpc-src"; exit 1; }
  echo "construction du compilateur Free Pascal pour Windows 64 bits (2 à 3 minutes)"
  TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
  cp -r "$SRC" "$TMP/fpcsrc"
  make -C "$TMP/fpcsrc" crossall crossinstall CPU_TARGET=x86_64 OS_TARGET=win64 \
    INSTALL_PREFIX="$FPC" -j"$(nproc)" >"$OUTILS/fpc-x86_64-win64.log" 2>&1 \
    || { echo "échec, voir $OUTILS/fpc-x86_64-win64.log"; exit 1; }
fi
# même processeur que Linux : le compilateur installé suffit, seules les unités sont propres à Windows
PPC="$FPC/lib/fpc/$VERSION/ppcrossx64"
[ -x "$PPC" ] || PPC="$(fpc -PB)"
# configuration du compilateur : ses propres unités pour Windows (variable PPC_CONFIG_PATH)
mkdir -p "$FPC/etc"
printf -- '-Fu%s/lib/fpc/%s/units/$fpctarget/*\n' "$FPC" "$VERSION" > "$FPC/etc/fpc.cfg"

# 2. copie de la configuration de Lazarus et du paquet BGRABitmap
if [ ! -f "$CONF/packagefiles.xml" ]; then
  echo "copie de la configuration de Lazarus ($LAZCONF)"
  LPK="$(grep -o '[^"]*/bgrabitmappack\.lpk' "$LAZCONF/packagefiles.xml" | head -1)"
  [ -f "$LPK" ] || { echo "paquet BGRABitmap non installé dans Lazarus (voir COMPILATION.md)"; exit 1; }
  BGRA="$(dirname "$(dirname "$LPK")")"   # dossier qui contient bgrabitmap/
  mkdir -p "$CONF"
  cp "$LAZCONF"/*.xml "$CONF/"
  rsync -a --exclude 'lib/' "$BGRA/" "$CONF/BGRABitmap/"
  sed -i "s|$BGRA/|$CONF/BGRABitmap/|g" "$CONF/packagefiles.xml"
fi

# 3. compilation : le paquet BGRABitmap d'abord, seul (compilé en même temps que d'autres
#    paquets, ses unités se retrouvent incohérentes : « Can't find unit BGRAUnits »), puis le
#    programme, sans informations de débogage (-g- -Xs : 6 fois plus petit)
LAZ=(lazbuild --pcp="$CONF" --compiler="$PPC" --os=win64 --cpu=x86_64 --ws=win32)  # win32 : nom de l'interface, aussi en 64 bits
export PPC_CONFIG_PATH="$FPC/etc"
echo "compilation de BGRABitmap pour Windows"
"${LAZ[@]}" "$CONF/BGRABitmap/bgrabitmap/bgrabitmappack.lpk" >"$OUTILS/lazbuild-win64.log" 2>&1 \
  || { echo "échec, voir $OUTILS/lazbuild-win64.log"; exit 1; }
echo "compilation du programme pour Windows"
"${LAZ[@]}" --opt=-g- --opt=-Xs "$RACINE/src/Geoplace.lpi" >"$OUTILS/lazbuild-win64.log" 2>&1 \
  || { echo "échec, voir $OUTILS/lazbuild-win64.log"; exit 1; }

# 4. dossier à diffuser, puis zip
NOM=Geoplace
DOSSIER="$SORTIE/windows/$NOM"
rm -rf "$SORTIE/windows"; mkdir -p "$DOSSIER"
cp "$RACINE/bin/Geoplace.exe" "$DOSSIER/"
cp -r "$RACINE/exemples" "$DOSSIER/exemples"   # menu Fichier → Exemples
cp -r "$RACINE/interesp" "$DOSSIER/Interesp"   # menu Fichier → Jeu de recherches d'intersections
cp -r "$RACINE/aide" "$DOSSIER/aide"               # menu Aide (pages HTML)
cp "$RACINE/Licence_CeCILL_V2.1-fr.txt" "$DOSSIER/"
cp "$RACINE/diffusion/windows/LISEZMOI.txt" "$DOSSIER/"
( cd "$SORTIE/windows" && rm -f "$SORTIE/Geoplace-windows.zip" && zip -q -r -9 "$SORTIE/Geoplace-windows.zip" "$NOM" )
rm -rf "$SORTIE/windows"
echo
ls -l "$SORTIE/Geoplace-windows.zip"
