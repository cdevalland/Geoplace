# Fonctions communes aux scripts de test (à inclure avec « . », après avoir défini RACINE).
#
# Les figures testées sont les exemples (exemples/) et les situations d'Interesp (interesp/),
# toutes en UTF-8. Le chemin relatif d'une figure, qui nomme ses relevés et ses captures, est
# celui de exemples/, ou « Interesp/… » pour une situation d'Interesp.
#
# La version d'origine (reference-windows/) ne lit que du CP1252 : les figures lui sont données
# converties à la volée (en_cp1252). Convertie ainsi, chacune redonne à l'octet près le fichier
# CP1252 d'origine, aux octets NUL de fin près (vérifié le 12/11/2026 sur les 263 figures).

# figures : liste des figures, séparées par NUL, triées
figures() {
  find "$RACINE/exemples" "$RACINE/interesp" -type f \( -iname '*.g2w' -o -iname '*.g3w' \) -print0 | sort -z
}

# relatif FIGURE : chemin relatif de la figure
relatif() {
  case "$1" in
    "$RACINE/interesp/"*) echo "Interesp/${1#$RACINE/interesp/}";;
    *) echo "${1#$RACINE/exemples/}";;
  esac
}

# en_cp1252 FIGURE DOSSIER : copie de la figure convertie en CP1252 dans DOSSIER (même nom de
# fichier) ; affiche le chemin de la copie
en_cp1252() {
  local copie="$2/$(basename "$1")"
  iconv -f UTF-8 -t CP1252 "$1" > "$copie" && echo "$copie"
}
