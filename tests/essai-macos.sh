#!/bin/bash
# Essai de l'application macOS (diffusion/sortie/Geoplace.app) : lancement avec une figure du plan et
# une de l'espace, puis avec des figures à curseurs (un curseur est tiré à la souris), captures d'écran,
# réenregistrement des figures à curseurs, export TikZ (par le menu et le presse-papiers pour deux figures,
# en fichier .tex pour toutes), icône, image de fond,
# mode vérification (tous les exemples du skill : skill.sh), puis relevé des valeurs calculées de tous les exemples, comparé
# à la référence (voir releve.sh ; les figures à curseurs, que l'original ne lit pas, n'en ont pas). Résultats dans tests/sortie/macos/.
set -u
RACINE="$(cd "$(dirname "$0")/.." && pwd)"
PROG="$RACINE/diffusion/sortie/Geoplace.app/Contents/MacOS/Geoplace"
D="$RACINE/tests/sortie/macos"; mkdir -p "$D"
export GEOPLACE_INSTANCE_UNIQUE=0
delai() { perl -e 'alarm shift; exec @ARGV' "$@"; }

sw_vers; system_profiler SPDisplaysDataType | grep -i resolution
n=0; rate=0
for f in "exemples/Plan/Exemple1Plan/MILIEUX.G2W" "exemples/Espace/BasesEspace/CUBE2.G3W" \
  "exemples/Plan/Curseurs/Parabole.g2w" "exemples/Espace/Curseurs/PatronCube.g3w"; do
  n=$((n+1))
  "$PROG" "$RACINE/$f" >"$D/lancement$n.log" 2>&1 & p=$!
  sleep 8; screencapture -x "$D/capture$n.png"
  case "$f" in *Curseurs*)  # premier curseur : barre de 300 pixels, de x = 119 environ, sur l'écran 1024 x 768 de GitHub
    # y = 199 : dans le bouton sous macOS 15 (190 à 201) et sous macOS 26 (196 à 207)
    zone=100,170,820,480; screencapture -x -R$zone "$D/avant.png"
    swift "$RACINE/tests/tire-macos.swift" 209 199 359 199 || echo "souris simulée impossible"
    sleep 1; screencapture -x -C "$D/capture$n-tire.png"; screencapture -x -R$zone "$D/apres.png"
    if cmp -s "$D/avant.png" "$D/apres.png"; then echo "$f : curseur tiré, SANS EFFET"; rate=1
    else echo "$f : curseur tiré, la figure change"; fi;; esac
  if kill -0 $p 2>/dev/null; then echo "$f : lancé"; kill $p; else rate=1; wait $p; echo "$f : ARRÊTÉ, code $?"; cat "$D/lancement$n.log"; fi
done

# figures à curseurs : réenregistrées sans rien changer, elles doivent rester identiques
for f in "$RACINE"/exemples/*/Curseurs/*; do
  b="$(basename "$f")"
  GEOPLACE_RESAUVER="$D/$b" delai 30 "$PROG" "$f" >/dev/null 2>&1
  if cmp -s <(tr -d '\r' <"$f") <(tr -d '\r' <"$D/$b"); then echo "$b : réenregistrée à l'identique"
  else rate=1; echo "$b : ÉCART"; diff <(tr -d '\r' <"$f") <(tr -d '\r' <"$D/$b") | head; fi
done

# export TikZ par le menu Editer : options, code, bouton « Copier le code », presse-papiers
n=0
for f in "exemples/Plan/Exemple1Plan/MILIEUX.G2W" "exemples/Espace/BasesEspace/CUBE2.G3W"; do
  n=$((n+1)); printf vide | pbcopy
  "$PROG" "$RACINE/$f" >"$D/tikz$n.log" 2>&1 & p=$!
  sleep 6
  # la commande ouvre une fenêtre modale : osascript peut attendre sa fermeture, d'où l'arrière-plan
  delai 25 osascript -e "tell application \"System Events\" to tell (first process whose unix id is $p)" -e 'set frontmost to true' \
    -e 'click (first menu item of menu 1 of menu bar item "Editer" of menu bar 1 whose name contains "TikZ")' -e 'end tell' >"$D/tikz$n-menu.log" 2>&1 & m=$!
  sleep 5; screencapture -x "$D/tikz$n-options.png"
  delai 10 osascript -e 'tell application "System Events" to key code 36' >>"$D/tikz$n-menu.log" 2>&1  # Entrée : OK
  sleep 3; screencapture -x "$D/tikz$n-code.png"
  # clic sur « Copier le code », en bas à droite de la fenêtre (Entrée reste dans la zone de texte sous macOS)
  c="$(delai 10 osascript -e "tell application \"System Events\" to tell (first process whose unix id is $p) to tell (first window whose name contains \"Code TikZ\")" \
    -e 'set {x, y} to position' -e 'set {l, h} to size' -e 'return ((x + l - 161) as text) & " " & ((y + h - 21) as text)' -e 'end tell' 2>>"$D/tikz$n-menu.log")"
  echo "bouton : $c" >>"$D/tikz$n-menu.log"
  [ -n "$c" ] && swift "$RACINE/tests/tire-macos.swift" $c $c
  sleep 2; screencapture -x "$D/tikz$n-copie.png"; pbpaste >"$D/tikz$n-presse-papiers.tex"
  if grep -q 'begin{tikzpicture}' "$D/tikz$n-presse-papiers.tex"; then echo "$f : code TikZ copié ($(wc -l <"$D/tikz$n-presse-papiers.tex") lignes)"
  else rate=1; echo "$f : code TikZ NON COPIÉ"; cat "$D/tikz$n-menu.log"; fi
  kill $p $m 2>/dev/null
done

# icône : images contenues dans l'application, icône donnée par le système, fenêtre du Finder
APP="$RACINE/diffusion/sortie/Geoplace.app"; mkdir -p "$D/icone"
iconutil -c iconset -o "$D/icone/geoplace.iconset" "$APP/Contents/Resources/geoplace.icns"
n=$(ls "$D/icone/geoplace.iconset" | grep -c png); echo "icône : $n images"; [ "$n" -ge 7 ] || { rate=1; echo "icône : ECHEC, 7 images attendues"; }
swift - "$APP" "$D/icone/systeme.png" <<'SWIFT' || { rate=1; echo "icône : ECHEC, non lue par le système"; }
import AppKit
let i = NSWorkspace.shared.icon(forFile: CommandLine.arguments[1])
var r = NSRect(x: 0, y: 0, width: 256, height: 256)
let c = i.cgImage(forProposedRect: &r, context: nil, hints: nil)!
try NSBitmapImageRep(cgImage: c).representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: CommandLine.arguments[2]))
SWIFT
open -R "$APP"; sleep 5; screencapture -x "$D/icone/finder.png"

# image de fond du plan : un carré orange de 200 pixels, attendu à l'écran et dans l'image enregistrée
mkdir -p "$D/fond"
couleurs() {  # nombre de pixels orange d'une image
  sips -s format bmp "$1" --out "$D/fond/lu.bmp" >/dev/null 2>&1
  python3 - "$D/fond/lu.bmp" <<'PY'
import struct, sys
b = open(sys.argv[1], 'rb').read()
debut, = struct.unpack_from('<I', b, 10); l, h = struct.unpack_from('<ii', b, 18); o = struct.unpack_from('<H', b, 28)[0] // 8
pas = (l * o + 3) // 4 * 4; n = 0
for y in range(abs(h)):
    for x in range(l):
        i = debut + y * pas + x * o  # bleu, vert, rouge
        n += b[i] < 90 and 100 < b[i + 1] < 190 and b[i + 2] > 215
print(f'{l} x {abs(h)}, {n} pixels orange'); sys.exit(not 25000 < n < 45000)
PY
}
python3 - "$D/fond/fond.bmp" <<'PY'
import struct, sys
n = 200; p = bytes((0, 140, 255)) * n * n
open(sys.argv[1], 'wb').write(b'BM' + struct.pack('<IIIIiiHHIIiiII', 54 + len(p), 0, 54, 40, n, n, 1, 24, 0, len(p), 2835, 2835, 0, 0) + p)
PY
sips -s format jpeg "$D/fond/fond.bmp" --out "$D/fond/figure.jpg" >/dev/null
printf 'Figure Géoplan\nNuméro de version: 2\n\nPosition de Roxy: Xmin: -8, Xmax: 8, Ymax: 8\n\nA point libre\n   Objet libre A, paramètres: 1, 2\n\nFin de la figure\n' >"$D/fond/figure.g2w"
GEOPLACE_IMAGE="$D/fond/enregistree.jpg" delai 30 "$PROG" "$D/fond/figure.g2w" >"$D/fond/journal.txt" 2>&1
"$PROG" "$D/fond/figure.g2w" >>"$D/fond/journal.txt" 2>&1 & p=$!
sleep 6; screencapture -x "$D/fond/ecran.png"; kill $p
for i in enregistree.jpg ecran.png; do
  if c="$(couleurs "$D/fond/$i")"; then echo "image de fond, $i : $c"; else rate=1; echo "image de fond, $i : ECHEC, $c"; fi
done

# mode vérification, comme dans skill/SKILL.md : chemins relatifs au dossier de lancement
V="$D/verif"; mkdir -p "$V"
printf 'Figure Géoplan\nA point libre\nB point libre\nI milieu du segment [AB]\nFin de la figure\n' >"$V/bonne.g2w"
printf 'Figure Géoplan\nA point libre\nZorglub [AB]\nFin de la figure\n' >"$V/fausse.g2w"
for cas in "0 bonne.g2w" "1 fausse.g2w" "2 absente.g2w"; do
  set -- $cas; debut=$(date +%s)
  (cd "$V" && GEOPLACE_VERIFIER="rapport-$2.txt" GEOPLACE_IMAGE="apercu-$2.jpg|code-$2.tex" delai 30 "$PROG" "$2" >"$2.log" 2>&1); c=$?
  echo "vérification de $2 : code $c (attendu $1), $(($(date +%s)-debut)) s, $(head -1 "$V/rapport-$2.txt")"
  [ $c = "$1" ] || { rate=1; cat "$V/$2.log" "$V/rapport-$2.txt"; }
done
for i in apercu-bonne.g2w.jpg code-bonne.g2w.tex; do [ -s "$V/$i" ] || { rate=1; echo "vérification, $i : ECHEC, absent"; }; done
echo "exemples du skill :"; PROG="$PROG" PARALLELE=3 "$RACINE/tests/skill.sh" -o "$D/skill" || rate=1

. "$RACINE/tests/figures.sh"
tikz() {  # une figure, exportée en fichier .tex
  local s; s="$D/tex/$(relatif "$1").tex"; mkdir -p "$(dirname "$s")"
  if GEOPLACE_IMAGE="$s" delai 30 "$PROG" "$1" >"$s.log" 2>&1 && grep -q 'end{tikzpicture}' "$s"; then rm "$s.log"; echo ok
  else echo "ECHEC $(relatif "$1") : $(head -c 300 "$s.log" | tr '\n' ' ')"; fi
}
releve() {  # une figure ; affiche : résultat, figure, détail
  local rel s c d r; rel="$(relatif "$1")"; s="$D/releve/$rel.txt"; mkdir -p "$(dirname "$s")"
  GEOPLACE_RELEVE="$s" delai 20 "$PROG" "$1" >"$s.log" 2>&1; c=$?
  if [ $c -ne 0 ] || [ ! -f "$s" ]; then r=echec; d="code $c $(head -c 300 "$s.log" | tr '\n\t' '  ')"
  elif [ ! -f "$RACINE/tests/releve-reference/$rel.txt" ]; then r="sans reference"; d=""
  else d="$(python3 "$RACINE/tests/releve/compare.py" "$RACINE/tests/releve-reference/$rel.txt" "$s" "$s.ecarts")"
    case $? in 0) r=identique;; 1) r=ecarts;; *) r=echec;; esac; fi
  printf '%s\t%s\t%s\n' "$r" "$rel" "$d"
}
export -f releve relatif delai tikz; export RACINE PROG D
RES="$D/resultats.tsv"
# les relevés sont indépendants : trois à la fois ; inutile de tous les faire si le premier échoue
releve "$RACINE/exemples/Plan/Exemple1Plan/MILIEUX.G2W" >"$RES"
if grep -q '^echec' "$RES"; then echo "relevé impossible"; cat "$RES"; exit 1; fi
figures | xargs -0 -n 1 -P 3 bash -c 'releve "$0"' >"$RES"
cut -f1 "$RES" | sort | uniq -c
grep -v '^identique' "$RES" | sort | head -60
echo "export TikZ en fichier :"
figures | xargs -0 -n 1 -P 3 bash -c 'tikz "$0"' | sort | uniq -c | tee "$D/tex.txt"
if grep -q ECHEC "$D/tex.txt"; then rate=1; fi
exit $rate
