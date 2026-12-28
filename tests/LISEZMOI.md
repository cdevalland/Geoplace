# Tests de non-régression

Décision du projet : « à l'identique » signifie **calculs et comportement identiques**. Les images servent au **contrôle visuel**, sans seuil bloquant, puisque les polices et le tracé des pointillés diffèrent forcément.

## Captures d'écran (référence wine / portage)

| Fichier | Rôle |
|---|---|
| `captures.sh` | ouvre chaque exemple dans un écran virtuel (Xvfb 1280×1024), figure en plein écran, et capture l'écran |
| `galerie.py` | compare référence et portage, écrit `sortie/galerie.html` (côte à côte, image de différence, taux) |
| `reference/` | **captures de référence** de la version Windows d'origine (wine, `exemples/` convertis en CP1252), versionnées |
| `sortie/` | captures du portage, différences, galerie : **non versionné**, régénéré à chaque fois |

```bash
tests/captures.sh portage          # environ 15 s par exemple
python3 tests/galerie.py           # puis ouvrir tests/sortie/galerie.html
```

Pour une partie seulement des exemples : `tests/captures.sh portage -f Exemple1Plan`.

Pour garder une série de captures à part (comparer deux versions) : `-o` choisit le dossier, et `galerie.py` le prend en argument (la galerie s'écrit à côté, `galerie-<dossier>.html`) :

```bash
tests/captures.sh portage -o tests/sortie/phase8
python3 tests/galerie.py tests/sortie/phase8
```

Le portage est lancé avec des préférences isolées (`<dossier>/.config`, rien n'est écrit dans `~/.config`) et sans instance unique (`GEOPLACE_INSTANCE_UNIQUE=0`) : un Geoplace ouvert par ailleurs ne gêne pas les captures. La fenêtre est agrandie (`GEOPLACE_AGRANDIE=1`), comme pour la référence : sans cela, le portage reprend la taille de la fenêtre enregistrée, ou 80 % de l'écran au premier lancement. Le relevé et l'aller-retour (`GEOPLACE_RELEVE`, `GEOPLACE_RESAUVER`) agrandissent aussi la fenêtre d'office. Le fichier `<dossier>/haut-figure` indique à `galerie.py` où commence la figure (83 pixels avec les onglets, 107 avec l'ancien MDI).

Le portage dessine avec anticrénelage (traits lissés) ; l'original non. Les traits obliques fins comptent donc comme des écarts, même quand la figure est la même. Pour comparer sans lissage :

```bash
GEOPLACE_ANTICRENELAGE=0 tests/captures.sh portage
```

### Régénérer les références (rarement)
Il faut un préfixe wine où la version d'origine affiche sa fenêtre, par exemple une **copie** de `~/.wine` contenant les préférences Geoplace (`Langue`, `MultiLancement`) :

```bash
cp -a ~/.wine /tmp/wine-geoplace
GEOPLACE_WINEPREFIX=/tmp/wine-geoplace tests/captures.sh reference
```

Deux pièges de la version d'origine :
- **le chemin du fichier doit être au format Windows** (`Z:\home\…`) : elle cherche des `\` et boucle indéfiniment sur un chemin en `/` ;
- **elle ne lit que du CP1252** : les scripts lui donnent chaque figure convertie à la volée (`iconv`, fonction `en_cp1252` de `tests/figures.sh`). Les figures du dépôt sont toutes en UTF-8 ; convertie ainsi, chacune redonne à l'octet près le fichier CP1252 d'origine (aux octets NUL de fin près).

### Lecture du fichier `etat.tsv`
Pour chaque exemple, `etat.tsv` liste les fenêtres apparues en plus de la fenêtre principale. Ce sont généralement des boîtes d'erreur, par exemple « Range check error » côté portage : à examiner en priorité.

## Aller-retour lecture → écriture

`allerretour.sh` ouvre chaque exemple avec le portage et le réenregistre aussitôt, sans rien toucher, puis compare le fichier obtenu à l'exemple lui-même (le portage enregistre en UTF-8). Les figures sont celles de `exemples/` et de `interesp/`. Chacune est ouverte deux fois : telle quelle, en UTF-8, et convertie en CP1252, comme les fichiers des utilisateurs de la version d'origine.

```bash
tests/allerretour.sh                  # environ 15 min pour les 420 ouvertures
tests/allerretour.sh -f Exemple1Plan  # une partie seulement
```

Options : `-f FILTRE` (morceau du chemin), `-d :N` (écran virtuel, `:94` par défaut, lancé s'il n'existe pas), `-o DOSSIER` (`tests/sortie/allerretour` par défaut). Résultats dans `DOSSIER/resultats.tsv`, fichiers réenregistrés et diffs dans `DOSSIER/cp1252/` et `DOSSIER/utf8/`.

Le réenregistrement passe par la variable d'environnement `GEOPLACE_RESAUVER=fichier` : la figure ouverte au lancement est enregistrée sous ce nom, puis le programme s'arrête (code 0 si l'enregistrement a réussi).

Un fichier **différent** n'est pas forcément un défaut : la version d'origine, elle aussi, réécrit certaines lignes en enregistrant. Différences normales :
- `Fin de la figure` ajouté, lignes vides, numéro de version mis à jour ;
- ancien paragraphe « Paramètres de copie ajustée » remplacé par « Préférences pour l'impression ou la copie ajustée » ;
- lignes longues (`Options interdites`, `Paramètres pour Cm…`) coupées autrement, sans perte ;
- objets, commandes et affichages réordonnés ;
- `(unité de longueur …)` retiré quand la valeur n'en dépend pas ;
- positions d'affichage ramenées dans la fenêtre (au moins (2,1), au plus la largeur de la fenêtre moins 20 : dépend de la taille de l'écran de test) ;
- paramètre libre ramené dans son intervalle (1.5707963268 > π/2 devient 1.57079632679).

Résultat au 08/11/2026 : 55 identiques, 153 différents (réécritures ci-dessus), 1 échec attendu, pour chaque codage ; chaque fichier CP1252 donne exactement le même fichier que sa version UTF-8.

Attendu : `Pick.g2w` (« Phrase incorrecte », déjà dans la version d'origine).

## Relevé des valeurs calculées

`releve.sh portage` relève, pour chaque exemple et pour chaque objet de la figure, le genre, l'état « hors service » et tous les réels calculés par le moteur (tableau `CR` : coordonnées, coefficients, valeurs…), puis les compare à ceux de la version d'origine, versionnés dans `releve-reference/`.

```bash
tests/releve.sh portage                  # environ 15 min pour les 420 ouvertures
tests/releve.sh portage -f Exemple1Plan  # une partie seulement
```

Options : `-f`, `-d`, `-o` comme pour l'aller-retour (`tests/sortie/releve` par défaut). `-w` relève la version Windows du portage (`bin/Geoplace.exe`, voir `diffusion/windows/construire-windows.sh`) sous wine, dans le préfixe `GEOPLACE_WINEPREFIX` s'il est défini (un préfixe neuf convient). Sous wine, le cadre est de 1278×931 : les bornes des repères diffèrent donc toutes de la référence, en plus des restes de mémoire ; les autres réels doivent être identiques (vérifié le 09/11/2026). Résultats dans `DOSSIER/resultats.tsv`, écarts objet par objet dans `DOSSIER/<source>/<chemin>.txt.ecarts`.

Comparaison (`releve/compare.py`) :
- deux réels sont égaux si leur écart ne dépasse pas 10⁻⁶ (relatif au-delà de 1) ;
- les réels d'un objet hors service dans les deux versions ne sont pas comparés : le moteur les laisse quelconques ;
- un réel noté `*` dans la référence dépend du hasard et n'est pas comparé ;
- le **cadre** de la figure (zone en pixels) doit être le même : les bornes des repères en dépendent. Le portage maximisé dans l'écran virtuel 1280×1024 a un cadre de 1278×925, et la référence est calculée avec ce cadre. Si l'interface du portage change de hauteur, la comparaison signale un « cadre de la figure » différent : il faut alors régénérer la référence avec le nouveau cadre. La maximisation demande un gestionnaire de fenêtres : `releve.sh` lance `metacity` avec l'écran virtuel qu'il crée (sur un écran existant, il en faut déjà un).

Le portage écrit son relevé lui-même : variable d'environnement `GEOPLACE_RELEVE=fichier` (unité `src/appli/Releve.pas`), la figure ouverte au lancement est relevée, puis le programme s'arrête.

### Régénérer la référence (rarement)
La version d'origine ne sait pas écrire ce relevé. Le petit programme Windows `releve/releveref.pas` charge la figure dans `geoplan.dll` ou `Geospace.dll` (`reference-windows/`), par la fonction qu'utilise `Geoplace.exe` (`creeFigureGPPourFenetreExterne`), puis lit les valeurs dans la mémoire de la DLL. Les DLL n'exportent aucune fonction pour cela : l'adresse de la table des figures et la place des champs ont été relevées dans leur code compilé (désassemblage de `GPValeurScalaireDouble` et de `CR1`). Elles sont écrites dans `releveref.pas` et ne valent que pour ces DLL.

Il faut un compilateur FPC pour Windows 32 bits. Le compilateur croisé se construit à partir des sources de FPC installées avec Lazarus (`/usr/share/fpcsrc`), sans rien télécharger :

```bash
cp -r /usr/share/fpcsrc/3.2.2 /tmp/fpcsrc && cd /tmp/fpcsrc
make crossall crossinstall CPU_TARGET=i386 OS_TARGET=win32 INSTALL_PREFIX=/tmp/fpc-win32
/tmp/fpc-win32/lib/fpc/3.2.2/ppcross386 -Twin32 -Fu'/tmp/fpc-win32/lib/fpc/3.2.2/units/i386-win32/*' \
  -FE/tmp/fpc-win32 /chemin/vers/Geoplace/tests/releve/releveref.pas
```

Puis, avec wine :

```bash
RELEVEREF=/tmp/fpc-win32/releveref.exe tests/releve.sh reference
```

Chaque figure de `exemples/` et de `interesp/`, convertie en CP1252, est relevée deux fois ; les valeurs qui changent d'une fois à l'autre (objets aléatoires) sont notées `*` (`releve/fusionne.py`). Avant chaque relevé, la figure est dessinée une fois et les messages de la DLL sont traités pendant 1,5 s, comme dans l'exécutable d'origine. Environ 1 h.

### Résultats
Au 08/11/2026, pour chaque codage : **201 exemples identiques**, 7 avec écarts, 1 échec attendu (`Pick.g2w`, « Phrase incorrecte » comme dans l'original). Les relevés CP1252 et UTF-8 du portage étaient identiques : depuis le 12/11/2026, le portage n'est plus relevé que sur les figures en UTF-8 (la lecture du CP1252 reste vérifiée par l'aller-retour).

Écarts restants :
- `REFRACT.G2W` : l'arc `c5` est hors service dans l'original, valide dans le portage. Son extrémité est exactement à l'opposé de l'origine sur le cercle, et `anglePourArc` calcule `arccos(-1)` à l'arrondi près. L'original calcule en précision étendue (80 bits) et obtient un peu moins de -1 : `arccos` échoue. Le portage, en double précision (64 bits), obtient -1 et trace l'arc. Même cause pour `c6` (angle 1,2·10⁻⁶ ° contre 0). Différence de précision du processeur, non corrigée.
- `LATITUDE.G3W` : les réels des segments désignés par leurs extrémités (« Segment [oA] », `oE`, `b5b7`, `b6b7`) valent 0 dans l'original, « 4 0 88 … » dans le portage. Le moteur ne calcule pas ces réels : il y recopie le tableau `coef` du bloc d'analyse de la ligne, alloué par `new` sans mise à zéro, donc ce qui reste en mémoire de la ligne précédente. Le dessin d'un tel segment n'utilise que ses extrémités : aucun effet visible. Les deux gestionnaires de mémoire (Delphi, FPC) redonnent en général le même bloc d'une ligne à l'autre, d'où les mêmes restes dans 200 exemples ; ici seulement ils divergent (de même pour le segment `[IJ]` de `Interesp/Intersections classiques/Situation13.g3w` : 3 dans l'original, 0 dans le portage). Mettre le bloc à zéro a été essayé : LATITUDE devient identique, mais 47 autres exemples, où l'original garde ces restes, ne le sont plus. Non corrigé.
- Réels de travail, sans effet sur la figure : dernier point calculé d'une courbe (`CBEPARAM` C, `KosCinEspace` L), dernière valeur d'une fonction (`SurfaceRevolution` f), mémoire des commandes (`VILLARC` Cm5, `VitreDurer_Espace` Cm0 et Cm1, qui partagent la case d'objets hors service tirés au hasard).

Défaut du portage trouvé par le relevé et corrigé : les champs `nuModele`, `nuFonction`, `numCauseHS` et `numeroAimant` des objets prédéfinis (repère, axes…) n'étaient jamais initialisés (`gpfrigo`, `gefrigo`). Sous Delphi, une figure neuve était toujours remplie de zéros ; avec FPC, selon la mémoire réutilisée, un faux numéro de modèle provoquait une « Range check error » à l'ouverture (`ProgLin`, `CubEau2.g3w`, `PaysageSinusoidal`).


## À venir

## Export TikZ

```
tests/tikz.sh -t plan          # environ 1 min pour les 71 figures du plan
tests/tikz.sh -t espace        # environ 2 min pour les 196 figures de l'espace
tests/tikz.sh -f Exemple1Plan  # une partie seulement
```

Chaque figure est exportée en `.tex` et en `.jpg`, le `.tex` est compilé dans un document LaTeX en français, et une planche `DOSSIER/<figure>.png` met côte à côte l'image de Géoplace (cadre rouge) et celle de LaTeX (cadre bleu). Options : `-f`, `-d`, `-o` comme ci-dessus (`tests/sortie/tikz` par défaut), `-m lualatex` pour changer de moteur. TeX Live est nécessaire. Les parties peuvent être lancées en même temps, avec des dossiers différents. La taille de la fenêtre, donc du dessin, peut varier un peu d'un lancement à l'autre.

L'export passe par la variable d'environnement `GEOPLACE_IMAGE=fichier` (ou plusieurs, séparés par `|`) : la figure ouverte au lancement est enregistrée comme par « Enregistrer une image », puis le programme s'arrête.

## Exemples du skill

`tests/skill.sh` fait vérifier par Géoplace chaque bloc de phrases et chaque figure modèle du dossier `skill/` (environ 15 secondes, sans écran). À relancer après toute modification de ces fichiers ou de la lecture du texte des figures.

Il utilise le mode vérification du programme (unité `Verification`) : `GEOPLACE_VERIFIER=rapport.txt` écrit les messages d'erreur dans un rapport au lieu d'ouvrir une fenêtre, puis arrête le programme.
