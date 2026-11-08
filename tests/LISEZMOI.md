# Tests de non-régression

Décision du projet : « à l'identique » signifie **calculs et comportement identiques**. Les images servent au **contrôle visuel**, sans seuil bloquant, puisque les polices et le tracé des pointillés diffèrent forcément.

## Captures d'écran (référence wine / portage)

| Fichier | Rôle |
|---|---|
| `captures.sh` | ouvre chaque exemple dans un écran virtuel (Xvfb 1280×1024), figure en plein écran, et capture l'écran |
| `galerie.py` | compare référence et portage, écrit `sortie/galerie.html` (côte à côte, image de différence, taux) |
| `reference/` | **captures de référence** de la version Windows d'origine (wine, `exemples/cp1252/`), versionnées |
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

Le portage est lancé avec des préférences isolées (`<dossier>/.config`, rien n'est écrit dans `~/.config`) et sans instance unique (`GEOPLACE_INSTANCE_UNIQUE=0`) : un Geoplace ouvert par ailleurs ne gêne pas les captures. Le fichier `<dossier>/haut-figure` indique à `galerie.py` où commence la figure (83 pixels avec les onglets, 107 avec l'ancien MDI).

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
- **elle lit du CP1252**, donc les exemples de `exemples/cp1252/`.

### Lecture du fichier `etat.tsv`
Pour chaque exemple, `etat.tsv` liste les fenêtres apparues en plus de la fenêtre principale. Ce sont généralement des boîtes d'erreur, par exemple « Range check error » côté portage : à examiner en priorité.

## Aller-retour lecture → écriture

`allerretour.sh` ouvre chaque exemple avec le portage et le réenregistre aussitôt, sans rien toucher, puis compare le fichier obtenu à l'exemple de `exemples/utf8/` (le portage enregistre en UTF-8). Chaque exemple est ouvert deux fois : depuis `exemples/cp1252/` (fichiers des utilisateurs de la version d'origine) et depuis `exemples/utf8/`.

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

## À venir
- **Relevé des valeurs calculées** de chaque objet, comparé à 10⁻⁶ près (option cachée `--releve` à ajouter).
