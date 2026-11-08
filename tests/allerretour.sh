#!/bin/bash
# Aller-retour lecture -> écriture des exemples (phase 9, tests de non-régression).
#
#   tests/allerretour.sh [-f FILTRE] [-d :N] [-o DOSSIER]
#
# Chaque exemple est ouvert par la version Lazarus (bin/GeoplanGeospace) puis aussitôt réenregistré
# sans rien toucher (variable d'environnement GEOPLACE_RESAUVER, voir GfenPrin.ResauveEtQuitte).
# On le fait deux fois : depuis l'original en CP1252 (exemples/cp1252, les fichiers des
# utilisateurs) et depuis sa version UTF-8 (exemples/utf8). Le portage enregistre en UTF-8 ;
# le fichier attendu est donc l'exemple de exemples/utf8.
#
# Résultat par fichier, dans DOSSIER/resultats.tsv :
#   identique      octet pour octet
#   fins de ligne  identique aux fins de ligne près (CRLF / LF)
#   different      N lignes différentes (diff dans DOSSIER/<source>/<chemin>.diff)
#   echec          le programme n'a pas pu enregistrer (code de sortie, ou délai dépassé)
#
# Préférences isolées dans DOSSIER/.config ; instance unique désactivée.
# Prérequis : Xvfb (le programme a besoin d'un écran, même s'il n'affiche rien d'utile).

set -u
RACINE="$(cd "$(dirname "$0")/.." && pwd)"
FILTRE=""; ECRAN=":94"; DOSSIER="$RACINE/tests/sortie/allerretour"
while getopts "f:d:o:" o; do case $o in f) FILTRE="$OPTARG";; d) ECRAN="$OPTARG";; o) DOSSIER="$OPTARG";; esac; done
mkdir -p "$DOSSIER"; DOSSIER="$(cd "$DOSSIER" && pwd)"
export DISPLAY="$ECRAN"

XVFB=""
if ! xdpyinfo -display "$ECRAN" >/dev/null 2>&1; then
  Xvfb "$ECRAN" -screen 0 1280x1024x24 -nolisten tcp >/dev/null 2>&1 &
  XVFB=$!; sleep 2
fi

RES="$DOSSIER/resultats.tsv"
printf 'source\texemple\trésultat\tdétail\n' > "$RES"
declare -A total

for source in cp1252 utf8; do
  SRC="$RACINE/exemples/$source"
  while IFS= read -r -d '' f; do
    rel="${f#$SRC/}"
    [ -n "$FILTRE" ] && [[ "$rel" != *"$FILTRE"* ]] && continue
    attendu="$RACINE/exemples/utf8/$rel"
    sortie="$DOSSIER/$source/$rel"
    mkdir -p "$(dirname "$sortie")"; rm -f "$sortie" "$sortie.diff"
    ( cd "$RACINE" && QT_QPA_PLATFORM=xcb XDG_CONFIG_HOME="$DOSSIER/.config" GEOPLACE_INSTANCE_UNIQUE=0 \
        GEOPLACE_RESAUVER="$sortie" timeout 30 bin/GeoplanGeospace "$f" >/dev/null 2>&1 )
    code=$?
    if [ $code -ne 0 ] || [ ! -f "$sortie" ]; then
      r="echec"; d="code $code$([ $code -eq 124 ] && echo ' (délai dépassé)')"
    elif [ ! -f "$attendu" ]; then
      r="echec"; d="pas d'exemple UTF-8 à comparer"
    elif cmp -s <(tr -d '\0' < "$attendu") "$sortie"; then
      r="identique"; d=""
    elif cmp -s <(tr -d '\0\r' < "$attendu") <(tr -d '\r' < "$sortie"); then
      r="fins de ligne"; d=""
    else
      diff <(tr -d '\0\r' < "$attendu") <(tr -d '\r' < "$sortie") > "$sortie.diff"
      r="different"; d="$(grep -c '^[<>]' "$sortie.diff") lignes"
    fi
    total[$source,$r]=$(( ${total[$source,$r]:-0} + 1 ))
    printf '%s\t%s\t%s\t%s\n' "$source" "$rel" "$r" "$d" >> "$RES"
    printf '%-7s %-14s %s %s\n' "$source" "$r" "$rel" "$d"
  done < <(find "$SRC" -type f \( -iname '*.g2w' -o -iname '*.g3w' \) -print0 | sort -z)
done

[ -n "$XVFB" ] && kill "$XVFB" 2>/dev/null
echo
for source in cp1252 utf8; do
  printf '%s :' "$source"
  for r in identique "fins de ligne" different echec; do printf ' %s %s ;' "${total[$source,$r]:-0}" "$r"; done
  echo
done
echo "détails : $RES"
