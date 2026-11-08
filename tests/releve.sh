#!/bin/bash
# Relevé des valeurs calculées des exemples (phase 9, tests de non-régression).
#
#   tests/releve.sh portage   [-f FILTRE] [-d :N] [-o DOSSIER] [-w]  : relevé du portage et comparaison
#       -w : version Windows du portage (bin/GeoplanGeospace.exe) sous wine, préfixe GEOPLACE_WINEPREFIX
#   tests/releve.sh reference [-f FILTRE] [-d :N]               : régénère tests/releve-reference/ (rarement)
#
# Pour chaque exemple, le relevé donne, objet par objet, le genre, l'état « hors service » et les
# réels calculés (tableau CR du moteur). Le portage l'écrit lui-même (variable GEOPLACE_RELEVE,
# unité src/appli/Releve.pas). La version Windows d'origine n'a pas cette fonction : le programme
# tests/releve/releveref.pas charge la figure dans sa DLL, sous wine, et lit ses valeurs en mémoire.
#
# Portage : chaque exemple est relevé deux fois, depuis exemples/cp1252 et depuis exemples/utf8,
# et comparé à la référence (tests/releve/compare.py, écart toléré 1e-6, relatif au-delà de 1).
# Résultats dans DOSSIER/resultats.tsv, écarts détaillés dans DOSSIER/<source>/<chemin>.ecarts.
#
# Référence : chaque exemple est relevé deux fois ; les valeurs qui changent (hasard) sont notées
# « * » et ne sont pas comparées. Il faut releveref.exe (compilateur croisé FPC i386-win32, voir tests/LISEZMOI.md),
# indiqué par la variable RELEVEREF, et wine (préfixe : variable GEOPLACE_WINEPREFIX si définie).
# Prérequis : Xvfb.

set -u
RACINE="$(cd "$(dirname "$0")/.." && pwd)"
MODE="${1:-}"; shift || true
FILTRE=""; ECRAN=":94"; DOSSIER="$RACINE/tests/sortie/releve"; WIN=0
while getopts "f:d:o:w" o; do case $o in f) FILTRE="$OPTARG";; d) ECRAN="$OPTARG";; o) DOSSIER="$OPTARG";; w) WIN=1;; esac; done
REF="$RACINE/tests/releve-reference"
case "$MODE" in
  portage) mkdir -p "$DOSSIER"; DOSSIER="$(cd "$DOSSIER" && pwd)"
    if [ $WIN = 1 ]; then
      [ -f "$RACINE/bin/GeoplanGeospace.exe" ] || { echo "bin/GeoplanGeospace.exe introuvable"; exit 1; }
      [ -n "${GEOPLACE_WINEPREFIX:-}" ] && export WINEPREFIX="$GEOPLACE_WINEPREFIX"
      export WINEDEBUG=-all
    fi;;
  reference)
    if [ ! -f "${RELEVEREF:-}" ]; then echo "RELEVEREF doit désigner releveref.exe"; exit 1; fi
    [ -n "${GEOPLACE_WINEPREFIX:-}" ] && export WINEPREFIX="$GEOPLACE_WINEPREFIX"
    export WINEDEBUG=-all;;
  *) echo "usage : $0 portage|reference [-f filtre] [-d :N] [-o dossier]"; exit 1;;
esac
export DISPLAY="$ECRAN"

XVFB=""; WM=""
if ! xdpyinfo -display "$ECRAN" >/dev/null 2>&1; then
  Xvfb "$ECRAN" -screen 0 1280x1024x24 -nolisten tcp >/dev/null 2>&1 &
  XVFB=$!; sleep 2
  # sans gestionnaire de fenêtres, le portage n'est pas maximisé : le cadre de la figure (1278 x 925
  # attendu) et donc les bornes des repères seraient faux
  if command -v metacity >/dev/null; then metacity --display="$ECRAN" >/dev/null 2>&1 & WM=$!; sleep 1
  else echo "attention : metacity absent, la fenêtre ne sera pas maximisée (cadre faux)"; fi
fi
fin_ecran() { [ -n "$WM" ] && kill "$WM" 2>/dev/null; [ -n "$XVFB" ] && kill "$XVFB" 2>/dev/null; }

windows() { echo "Z:$(echo "$1" | tr '/' '\\')"; }  # l'original cherche des '\' dans les chemins

if [ "$MODE" = reference ]; then
  SRC="$RACINE/exemples/cp1252"
  while IFS= read -r -d '' f; do
    rel="${f#$SRC/}"
    [ -n "$FILTRE" ] && [[ "$rel" != *"$FILTRE"* ]] && continue
    case "$f" in *.g3w|*.G3W) genre=espace;; *) genre=plan;; esac
    sortie="$REF/$rel.txt"; mkdir -p "$(dirname "$sortie")"; rm -f "$sortie"
    # deux relevés : les valeurs qui diffèrent dépendent du hasard et sont marquées « * »
    code=0
    for n in 1 2; do
      timeout 60 wine "$RELEVEREF" "$genre" "$(windows "$RACINE/reference-windows")" "$(windows "$f")" \
        "$(windows "$sortie.$n")" >/dev/null 2>&1 || { code=$?; wineserver -k 2>/dev/null; }
    done
    if [ -f "$sortie.1" ] && [ -f "$sortie.2" ]; then
      python3 "$RACINE/tests/releve/fusionne.py" "$sortie.1" "$sortie.2" "$sortie"
    fi
    rm -f "$sortie.1" "$sortie.2"
    printf '%-4s %s\n' "$code" "$rel"
  done < <(find "$SRC" -type f \( -iname '*.g2w' -o -iname '*.g3w' \) -print0 | sort -z)
  fin_ecran
  exit 0
fi

RES="$DOSSIER/resultats.tsv"
printf 'source\texemple\trésultat\tdétail\n' > "$RES"
for source in cp1252 utf8; do
  SRC="$RACINE/exemples/$source"
  while IFS= read -r -d '' f; do
    rel="${f#$SRC/}"
    [ -n "$FILTRE" ] && [[ "$rel" != *"$FILTRE"* ]] && continue
    sortie="$DOSSIER/$source/$rel.txt"
    mkdir -p "$(dirname "$sortie")"; rm -f "$sortie" "$sortie.ecarts"
    if [ $WIN = 1 ]; then
      ( cd "$RACINE" && GEOPLACE_INSTANCE_UNIQUE=0 GEOPLACE_RELEVE="$(windows "$sortie")" \
          timeout 60 wine bin/GeoplanGeospace.exe "$(windows "$f")" >/dev/null 2>&1 )
      code=$?; [ $code -eq 124 ] && wineserver -k 2>/dev/null
    else
      ( cd "$RACINE" && QT_QPA_PLATFORM=xcb XDG_CONFIG_HOME="$DOSSIER/.config" GEOPLACE_INSTANCE_UNIQUE=0 \
          GEOPLACE_RELEVE="$sortie" timeout 30 bin/GeoplanGeospace "$f" >/dev/null 2>&1 )
      code=$?
    fi
    if [ $code -ne 0 ] || [ ! -f "$sortie" ]; then
      r="echec"; d="code $code$([ $code -eq 124 ] && echo ' (délai dépassé)')"
    elif [ ! -f "$REF/$rel.txt" ]; then
      r="sans reference"; d=""
    else
      d="$(python3 "$RACINE/tests/releve/compare.py" "$REF/$rel.txt" "$sortie" "$sortie.ecarts")"
      case $? in 0) r="identique";; 1) r="ecarts";; *) r="echec";; esac
    fi
    printf '%s\t%s\t%s\t%s\n' "$source" "$rel" "$r" "$d" >> "$RES"
    printf '%-7s %-14s %s %s\n' "$source" "$r" "$rel" "$d"
  done < <(find "$SRC" -type f \( -iname '*.g2w' -o -iname '*.g3w' \) -print0 | sort -z)
done

fin_ecran
echo
for source in cp1252 utf8; do
  printf '%s :' "$source"
  for r in identique ecarts "sans reference" echec; do
    printf ' %s %s ;' "$(awk -F'\t' -v s="$source" -v r="$r" '$1==s && $3==r' "$RES" | wc -l)" "$r"
  done
  echo
done
echo "détails : $RES"
