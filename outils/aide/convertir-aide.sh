#!/bin/bash
# Conversion de l'aide WinHelp d'origine (reference-windows/*.hlp) en pages HTML (aide/).
#
#   HELPDECO=/chemin/helpdeco outils/aide/convertir-aide.sh
#
# À ne relancer que si le convertisseur change : les pages produites sont dans le dépôt.
# Prérequis :
#   - helpdeco (https://github.com/pmachapman/helpdeco, GPL 3), compilé à part :
#       git clone https://github.com/pmachapman/helpdeco
#       sed -i 's/long\* keytopic;/int32_t* keytopic;/' helpdeco/src/helpdeco.c
#       make -C helpdeco/gcc
#     Le sed corrige la lecture des mots-clés en 64 bits (sinon l'index alphabétique est faux,
#     voir outils/LISEZMOI.md).
#     Il ne sert qu'à décompiler les .hlp ; il n'est ni copié dans le dépôt ni livré.
#   - wmf2svg (paquet libwmf-bin sous Debian/Ubuntu) pour les images ;
#   - python3.
set -eu
RACINE="$(cd "$(dirname "$0")/../.." && pwd)"
HELPDECO="${HELPDECO:-helpdeco}"
command -v "$HELPDECO" >/dev/null || { echo "helpdeco introuvable (variable HELPDECO)"; exit 1; }
command -v wmf2svg >/dev/null || { echo "wmf2svg introuvable (paquet libwmf-bin)"; exit 1; }
TRAVAIL="$(mktemp -d)"
trap 'rm -rf "$TRAVAIL"' EXIT
mkdir -p "$RACINE/aide"
rm -rf "$RACINE/aide/commun"
cp -r "$RACINE/outils/aide/commun" "$RACINE/aide/commun"
for hlp in "$RACINE"/reference-windows/*.hlp; do
  nom="$(basename "$hlp" .hlp)"
  mkdir -p "$TRAVAIL/$nom"
  cp "$hlp" "$TRAVAIL/$nom/"
  # helpdeco extrait dans le dossier courant ; ses avertissements sur l'ordre de
  # feuilletage (« Browse start … not found ») sont sans effet sur le contenu
  (cd "$TRAVAIL/$nom" && "$HELPDECO" "$nom.hlp" -y >deco.log 2>&1) || true
  rm -f "$TRAVAIL/$nom/$nom.hlp"
  python3 -I "$RACINE/outils/aide/hlp2html.py" "$TRAVAIL/$nom" "$RACINE/aide/$nom"
done
