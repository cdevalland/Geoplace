#!/bin/bash
# Vérifie les exemples du skill (dossier skill/) : chaque bloc de phrases et chaque figure modèle est
# ouvert par Géoplace en mode vérification (GEOPLACE_VERIFIER, voir skill/SKILL.md).
#
#   tests/skill.sh [-o DOSSIER]      (tests/sortie/skill par défaut ; environ 15 secondes)
#
# Résultats dans DOSSIER : une figure, un rapport .txt et une image -image.jpg par bloc. Sans écran.
# (Une image du même nom que la figure en deviendrait le fond.)
# PROG=programme : en essayer un autre (essai-macos.sh ; sous macOS, des fenêtres s'ouvrent un instant).
set -u
RACINE="$(cd "$(dirname "$0")/.." && pwd)"; DOSSIER="$RACINE/tests/sortie/skill"
while getopts "o:" o; do case $o in o) DOSSIER="$OPTARG";; *) exit 1;; esac; done
mkdir -p "$DOSSIER"; DOSSIER="$(cd "$DOSSIER" && pwd)"
PROG="${PROG:-$RACINE/bin/Geoplace}"; export RACINE DOSSIER PROG
rm -f "${DOSSIER:?}"/bloc-*
python3 - "$RACINE/skill" "$DOSSIER" <<'PY'
import glob, os, re, sys
source, dossier = sys.argv[1:]
ENTETE = {'geoplan': ('g2w', "Figure Géoplan\nNuméro de version: 2\n\nPosition de Roxy: Xmin: -8, Xmax: 8, Ymax: 6\n\n"),
          'geospace': ('g3w', "Figure Géospace\nNuméro de version: 1\n\nUxyz par rapport à la petite dimension de la fenêtre: 0.1\n"
                              "Rotations de Rxyz: verticale: -20 horizontale: 25 frontale: 0\n\n")}
for md in sorted(glob.glob(source + '/*.md')):
    texte = open(md, encoding='utf-8').read(); socle = {}; nom = os.path.basename(md)[:-3]
    for m in re.finditer(r'^```(geoplan|geospace)( \w+)?\n(.*?)^```$', texte, re.M | re.S):
        genre, role, corps = m[1], (m[2] or '').strip(), m[3]
        if role == 'extrait': continue
        ext, entete = ENTETE[genre]
        if role == 'socle': socle[genre] = corps
        if role != 'figure':
            corps = entete + (socle.get(genre, '') if role != 'socle' else '') + corps + "Fin de la figure\n"
        ligne = texte.count('\n', 0, m.start()) + 1
        open(f'{dossier}/bloc-{nom}-L{ligne:03}.{ext}', 'w', encoding='utf-8').write(corps)
PY
un() {
  b="${1%.*}"; d="$(mktemp -d)"
  XDG_CONFIG_HOME="$d" QT_QPA_PLATFORM=offscreen GEOPLACE_VERIFIER="$b.txt" GEOPLACE_IMAGE="$b-image.jpg" \
    perl -e 'alarm shift; exec @ARGV' 30 "$PROG" "$1" >/dev/null 2>&1
  code=$?; rm -r "${d:?}"
  if [ $code = 0 ] && ! grep -q "n'existent pas" "$b.txt"; then echo "ok	$(basename "$1")"
  else echo "ERREUR $code	$(basename "$1")	$(sed -n '2,4p' "$b.txt" 2>/dev/null | tr '\n' ' ')"; fi
}
export -f un
find "$DOSSIER" -name 'bloc-*.g[23]w' | sort | tr '\n' '\0' | xargs -0 -n 1 -P "${PARALLELE:-8}" bash -c 'un "$0"' | sort > "$DOSSIER/resultats.tsv"
grep -v '^ok' "$DOSSIER/resultats.tsv"
bons=$(grep -c '^ok' "$DOSSIER/resultats.tsv"); total=$(grep -c . "$DOSSIER/resultats.tsv")
echo "$bons blocs corrects sur $total"; [ "$bons" = "$total" ]
