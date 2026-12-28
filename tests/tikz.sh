#!/bin/bash
# Essai de l'export TikZ des figures du plan et de l'espace : chaque figure d'exemple est exportée en .tex et en
# .jpg, le .tex est inséré dans un document LaTeX et compilé, puis une planche met côte à côte
# l'image de Géoplace et celle de LaTeX.
#
#   tests/tikz.sh [-f FILTRE] [-t plan|espace] [-d :N] [-o DOSSIER] [-m MOTEUR]
#
# FILTRE : morceau du chemin ; -t : un seul des deux types de figures ; :N : écran virtuel (:94 par défaut, lancé s'il n'existe pas) ;
# DOSSIER : tests/sortie/tikz par défaut ; MOTEUR : pdflatex (par défaut) ou lualatex.
# Résultats dans DOSSIER/resultats.tsv, planches dans DOSSIER/<figure>.png.
# Prérequis : Xvfb, metacity, ImageMagick, pdftoppm et TeX Live (cherché aussi dans /usr/local/texlive).

set -u
RACINE="$(cd "$(dirname "$0")/.." && pwd)"
FILTRE=""; ECRAN=":94"; DOSSIER="$RACINE/tests/sortie/tikz"; MOTEUR=pdflatex; PARALLELE=6; FIGURES="*.g[23]w"
while getopts "f:t:d:o:m:" o; do case $o in f) FILTRE="$OPTARG";; t) case $OPTARG in plan) FIGURES="*.g2w";; espace) FIGURES="*.g3w";; *) exit 1;; esac;; d) ECRAN="$OPTARG";; o) DOSSIER="$OPTARG";; m) MOTEUR="$OPTARG";; *) exit 1;; esac; done
if ! command -v "$MOTEUR" >/dev/null; then
  TL="$(ls -d /usr/local/texlive/20*/bin/* 2>/dev/null | tail -1)"; PATH="$TL:$PATH"
fi
command -v "$MOTEUR" >/dev/null || { echo "$MOTEUR introuvable"; exit 1; }
mkdir -p "$DOSSIER/.config"; DOSSIER="$(cd "$DOSSIER" && pwd)"
export DISPLAY="$ECRAN" XDG_CONFIG_HOME="$DOSSIER/.config" GEOPLACE_INSTANCE_UNIQUE=0 RACINE DOSSIER MOTEUR PATH

XVFB=""; WM=""
if ! xdpyinfo >/dev/null 2>&1; then
  Xvfb "$ECRAN" -screen 0 1280x1024x24 -nolisten tcp >/dev/null 2>&1 & XVFB=$!; sleep 2
  metacity --display="$ECRAN" >/dev/null 2>&1 & WM=$!; sleep 1
fi
trap '[ -n "$WM" ] && kill "$WM" 2>/dev/null; [ -n "$XVFB" ] && kill "$XVFB" 2>/dev/null' EXIT

une_figure() {
  f="$1"; nom="$(echo "${f%.*}" | tr '/ ' '__')"; d="$DOSSIER/$nom"; mkdir -p "$d"; etat=ok
  rm -f "$d/figure.tex" "$d/figure.jpg"
  GEOPLACE_IMAGE="$d/figure.tex|$d/figure.jpg" timeout 60 "$RACINE/bin/Geoplace" "$RACINE/$f" >"$d/export.log" 2>&1 || etat=export
  if [ "$etat" = ok ]; then
    printf '%s\n' '\documentclass{article}' '\usepackage[T1]{fontenc}' '\usepackage[utf8]{inputenc}' \
      '\usepackage[french]{babel}' '\usepackage{tikz}' '\usepackage[active,tightpage]{preview}' \
      '\begin{document}\begin{preview}' '\input{figure}' '\end{preview}\end{document}' > "$d/essai.tex"
    if (cd "$d" && timeout 100 "$MOTEUR" -interaction=nonstopmode -halt-on-error essai.tex >latex.txt 2>&1); then
      pdftoppm -r 130 -png -singlefile "$d/essai.pdf" "$d/essai"
      convert \( "$d/figure.jpg" -resize 800x700 -bordercolor red -border 2 \) \( "$d/essai.png" -resize 800x700 -bordercolor blue -border 2 \) \
        -background white +append "$DOSSIER/$nom.png"
    else etat=latex; fi
  fi
  printf '%s\t%s\n' "$etat" "$f"
}
export -f une_figure
cd "$RACINE" && find exemples interesp -iname "$FIGURES" | grep -F -- "$FILTRE" | sort |
  xargs -d '\n' -P "$PARALLELE" -I{} bash -c 'une_figure "$1"' _ {} | tee "$DOSSIER/resultats.tsv"
echo "$(grep -c '^ok' "$DOSSIER/resultats.tsv") figures sur $(wc -l < "$DOSSIER/resultats.tsv") exportées et compilées"
