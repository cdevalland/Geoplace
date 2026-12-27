# Outils du portage

| Fichier | Rôle | Phase |
|---|---|---|
| `convertir_utf8.py` | Conversion des sources Delphi CP1252/CP850 en UTF-8 | 3 |
| `dfm_binaire_vers_texte.pas` | Conversion d'une fiche `.dfm` binaire en `.dfm` texte | 4 |
| `verifier_proprietes_fiches.pas` | Liste, par la RTTI de la LCL, les propriétés et les classes d'une fiche inconnues de la LCL | 4 |
| `inventaire_api_windows.py` | Inventaire statique des identifiants de l'API Windows non fournis par la LCL | 5 |

## Compilation des outils Pascal

Les fichiers compilés vont dans un dossier hors du dépôt (ici `/tmp/outils`) :

```bash
L=/usr/share/lazarus/4.8.0
fpc -FU/tmp/outils -FE/tmp/outils outils/dfm_binaire_vers_texte.pas
fpc -Mobjfpc -Fu$L/lcl/units/x86_64-linux -Fu$L/lcl/units/x86_64-linux/nogui \
    -Fu$L/components/lazutils/lib/x86_64-linux -FU/tmp/outils -FE/tmp/outils \
    outils/verifier_proprietes_fiches.pas
```

## Usage

```bash
python3 outils/convertir_utf8.py [--verifier] fichier.pas ...
python3 outils/inventaire_api_windows.py /usr/share/fpcsrc/3.2.2 /usr/share/lazarus/4.8.0 src/*/*.pas > inventaire.tsv
/tmp/outils/dfm_binaire_vers_texte entree.dfm sortie.dfm
/tmp/outils/verifier_proprietes_fiches src/*/*.lfm
```

`verifier_proprietes_fiches` signale aussi des propriétés « définies » que la RTTI ne voit pas, et qui sont normales : `Lines.Strings`, `Items.Strings`, `Glyph.Data`, `Bitmap` des `TImageList`, `Data`/`Items.Data` des `TTreeView`, et `Left`/`Top` des composants non visuels.

## Aide HTML (`outils/aide/`)

`convertir-aide.sh` convertit l'aide WinHelp d'origine (`reference-windows/*.hlp`) en pages HTML dans `aide/` : il décompile chaque fichier avec [helpdeco](https://github.com/pmachapman/helpdeco) (GPL 3, compilé à part, ni copié ni livré), puis `hlp2html.py` écrit une page par sujet, `index.html` (sommaire), `motscles.html` (index alphabétique), `contextes.txt` (numéro d'aide du programme → page) et les images (WMF → SVG par `wmf2svg`, paquet `libwmf-bin`). `commun/` contient la feuille de style et le script des bulles, copiés dans `aide/commun/`. Les pages produites sont dans le dépôt : ne relancer que si le convertisseur change, et remettre ensuite les ajouts faits à la main dans `aide/Geoplan/` et `aide/Geospace/` pour les curseurs (`curseur.html` et les liens vers cette page).

```bash
git clone https://github.com/pmachapman/helpdeco /tmp/helpdeco
sed -i 's/long\* keytopic;/int32_t* keytopic;/' /tmp/helpdeco/src/helpdeco.c
make -C /tmp/helpdeco/gcc
HELPDECO=/tmp/helpdeco/gcc/helpdeco outils/aide/convertir-aide.sh
```

Le `sed` corrige un défaut de helpdeco sur les systèmes 64 bits : il lit la table des mots-clés (`|KWDATA`, adresses de sujets sur 4 octets) dans un tableau de `long`, qui font 8 octets sous Linux 64 bits. Sans ce correctif, les mots-clés sont rattachés aux mauvais sujets : l'index alphabétique renvoie vers des pages sans rapport, et quelques pages ne retrouvent pas leur nom d'origine.
