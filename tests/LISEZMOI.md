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

## À venir
- **Aller-retour lecture → écriture** : fichier réenregistré identique à l'original (au codage et aux octets NUL près).
- **Relevé des valeurs calculées** de chaque objet, comparé à 10⁻⁶ près.

Ces deux tests demandent une option cachée en ligne de commande dans le portage (`--resauver`, `--releve`).
