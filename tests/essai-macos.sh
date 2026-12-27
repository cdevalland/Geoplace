#!/bin/bash
# Essai de l'application macOS (diffusion/sortie/Geoplace.app) : lancement avec une figure du plan et
# une de l'espace, captures d'écran, puis relevé des valeurs calculées de tous les exemples, comparé
# à la référence (voir releve.sh). Résultats dans tests/sortie/macos/.
set -u
RACINE="$(cd "$(dirname "$0")/.." && pwd)"
PROG="$RACINE/diffusion/sortie/Geoplace.app/Contents/MacOS/Geoplace"
D="$RACINE/tests/sortie/macos"; mkdir -p "$D"
export GEOPLACE_INSTANCE_UNIQUE=0
delai() { perl -e 'alarm shift; exec @ARGV' "$@"; }

sw_vers; system_profiler SPDisplaysDataType | grep -i resolution
n=0; rate=0
for f in "exemples/Plan/Exemple1Plan/MILIEUX.G2W" "exemples/Espace/BasesEspace/CUBE2.G3W"; do
  n=$((n+1))
  "$PROG" "$RACINE/$f" >"$D/lancement$n.log" 2>&1 & p=$!
  sleep 8; screencapture -x "$D/capture$n.png"
  if kill -0 $p 2>/dev/null; then echo "$f : lancé"; kill $p; else rate=1; wait $p; echo "$f : ARRÊTÉ, code $?"; cat "$D/lancement$n.log"; fi
done

. "$RACINE/tests/figures.sh"
releve() {  # une figure ; affiche : résultat, figure, détail
  local rel s c d r; rel="$(relatif "$1")"; s="$D/releve/$rel.txt"; mkdir -p "$(dirname "$s")"
  GEOPLACE_RELEVE="$s" delai 20 "$PROG" "$1" >"$s.log" 2>&1; c=$?
  if [ $c -ne 0 ] || [ ! -f "$s" ]; then r=echec; d="code $c $(head -c 300 "$s.log" | tr '\n\t' '  ')"
  else d="$(python3 "$RACINE/tests/releve/compare.py" "$RACINE/tests/releve-reference/$rel.txt" "$s" "$s.ecarts")"
    case $? in 0) r=identique;; 1) r=ecarts;; *) r=echec;; esac; fi
  printf '%s\t%s\t%s\n' "$r" "$rel" "$d"
}
export -f releve relatif delai; export RACINE PROG D
RES="$D/resultats.tsv"
# les relevés sont indépendants : trois à la fois ; inutile de tous les faire si le premier échoue
releve "$RACINE/exemples/Plan/Exemple1Plan/MILIEUX.G2W" >"$RES"
if grep -q '^echec' "$RES"; then echo "relevé impossible"; cat "$RES"; exit 1; fi
figures | xargs -0 -n 1 -P 3 bash -c 'releve "$0"' >"$RES"
cut -f1 "$RES" | sort | uniq -c
grep -v '^identique' "$RES" | sort | head -60
exit $rate
