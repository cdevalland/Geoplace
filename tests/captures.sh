#!/bin/bash
# Captures d'écran des exemples, pour les tests de non-régression (phase 9).
#
#   tests/captures.sh reference  : version Windows d'origine sous wine, exemples/ convertis en CP1252
#                                  (elle ne lit que ce codage, voir tests/figures.sh) -> tests/reference/
#   tests/captures.sh portage    : version Lazarus (bin/Geoplace), exemples/ -> tests/sortie/portage/
#   options : -f FILTRE (sous-chaîne du chemin de l'exemple), -l LISTE (fichier : un exemple par ligne,
#             met à jour leurs lignes dans etat.tsv), -d DISPLAY (défaut :97 / :98),
#             -o DOSSIER (portage : dossier des captures, défaut tests/sortie/portage)
#
# Portage : préférences isolées dans DOSSIER/.config (rien n'est écrit dans ~/.config) et instance
# unique désactivée (une instance de Geoplace ouverte par ailleurs ne reçoit pas les exemples).
# Le fichier DOSSIER/haut-figure indique à galerie.py où commence la figure dans les captures.
#
# Chaque exemple est ouvert seul dans un écran virtuel Xvfb 1280x1024, la figure en plein écran,
# puis l'écran entier est capturé. Le fichier etat.tsv note, pour chaque exemple, les fenêtres
# supplémentaires apparues (boîtes d'erreur…).
#
# Prérequis : Xvfb, metacity, xdotool, ImageMagick (import), wine (référence).
# Référence : WINEPREFIX doit contenir les préférences Geoplace (Langue, MultiLancement) ;
# par défaut, un préfixe de test est cherché dans la variable GEOPLACE_WINEPREFIX.

set -u
RACINE="$(cd "$(dirname "$0")/.." && pwd)"
MODE="${1:-}"; shift || true
FILTRE=""; ECRAN=""; LISTE=""; DOSSIER=""
while getopts "f:d:l:o:" o; do case $o in f) FILTRE="$OPTARG";; d) ECRAN="$OPTARG";; l) LISTE="$OPTARG";; o) DOSSIER="$OPTARG";; esac; done

case "$MODE" in
  reference) SOURCE="$RACINE/exemples"; SORTIE="$RACINE/tests/reference"; ECRAN="${ECRAN:-:98}";;
  portage)   SOURCE="$RACINE/exemples";   SORTIE="${DOSSIER:-$RACINE/tests/sortie/portage}"; ECRAN="${ECRAN:-:97}";;
  *) echo "usage : $0 reference|portage [-f filtre] [-d :N]"; exit 1;;
esac
mkdir -p "$SORTIE"
SORTIE="$(cd "$SORTIE" && pwd)"
# Haut de la zone de figure dans les captures du portage (onglets depuis la phase 8 : sous la barre
# d'outils ; 107 avec l'ancienne fenêtre MDI)
[ "$MODE" = portage ] && echo 83 > "$SORTIE/haut-figure"
export DISPLAY="$ECRAN" WINEDEBUG=-all
[ -n "${GEOPLACE_WINEPREFIX:-}" ] && export WINEPREFIX="$GEOPLACE_WINEPREFIX"

# Écran virtuel et gestionnaire de fenêtres
if ! xdpyinfo -display "$ECRAN" >/dev/null 2>&1; then
  Xvfb "$ECRAN" -screen 0 1280x1024x24 -nolisten tcp >/dev/null 2>&1 &
  sleep 2
  metacity --replace >/dev/null 2>&1 &
  sleep 1
fi

ETAT="$SORTIE/etat.tsv"
if [ -n "$LISTE" ] && [ -f "$ETAT" ]; then
  awk -F'\t' 'NR==FNR{l[$0]=1;next} !($1 in l)' "$LISTE" "$ETAT" > "$ETAT.tmp"; mv "$ETAT.tmp" "$ETAT"
else
  printf 'exemple\tfenêtres supplémentaires\n' > "$ETAT"
fi

autres_fenetres() {
  for w in $(xdotool search --onlyvisible --name '.' 2>/dev/null); do
    n=$(xdotool getwindowname "$w" 2>/dev/null)
    case "$n" in metacity|Geoplan-Geospace*|Géoplace*|Geoplace|"Geo - Wine desktop"|GeoplanGeospace|Geoplangeospace|"") ;; *) printf '%s; ' "$n";; esac
  done
}

capture_reference() {  # $1 = chemin du fichier, $2 = image
  local w="Z:$(echo "$1" | tr '/' '\\')"   # chemin Windows : l'original cherche des '\'
  ( timeout 40 wine explorer /desktop=Geo,1280x1024 "$RACINE/reference-windows/GeoplanGeospace.exe" "$w" >/dev/null 2>&1 & )
  sleep 14
  import -window root "$2"
  autres_fenetres
  wineserver -k; sleep 1
}

capture_portage() {
  cd "$RACINE"
  QT_QPA_PLATFORM=xcb XDG_CONFIG_HOME="$SORTIE/.config" GEOPLACE_INSTANCE_UNIQUE=0 GEOPLACE_AGRANDIE=1 \
    timeout 40 bin/Geoplace "$1" >/dev/null 2>&1 &
  local PID=$!   # arrêt par PID : un « pkill » par nom risquerait de viser d'autres instances
  sleep 7
  local W
  W=$(xdotool search --onlyvisible --name '^Géoplace( - \[.*\])?$' 2>/dev/null | head -1)
  if [ -n "$W" ]; then
    xdotool windowsize "$W" 1280 1024; xdotool windowmove "$W" 0 0; sleep 3
  fi
  import -window root "$2"
  autres_fenetres
  kill "$PID" 2>/dev/null; wait "$PID" 2>/dev/null; sleep 1
}

. "$RACINE/tests/figures.sh"
CP="$(mktemp -d)"
n=0
while IFS= read -r -d '' f; do
  rel="${f#$SOURCE/}"
  [ -n "$FILTRE" ] && [[ "$rel" != *"$FILTRE"* ]] && continue
  [ -n "$LISTE" ] && ! grep -q -x -F "$rel" "$LISTE" && continue
  img="$SORTIE/$(echo "$rel" | sed 's|/|__|g').png"
  n=$((n+1)); printf '%3d %s\n' "$n" "$rel"
  if [ "$MODE" = reference ]; then f="$(en_cp1252 "$f" "$CP")"; extra=$(capture_reference "$f" "$img"); rm -f "$f"; else extra=$(capture_portage "$f" "$img"); fi
  printf '%s\t%s\n' "$rel" "$extra" >> "$ETAT"
done < <(find "$SOURCE" -type f \( -iname '*.g2w' -o -iname '*.g3w' \) -print0 | sort -z)
rmdir "$CP"
echo "$n captures dans $SORTIE"
