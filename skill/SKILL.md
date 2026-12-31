---
name: geoplace-figure
description: Créer ou modifier une figure Géoplace (géométrie dynamique du plan et de l'espace, courbes, curseurs, solides, sections, lieux), fichiers .g2w et .g3w de Geoplan-Geospace, en écrivant directement le texte de la figure en français. À utiliser quand on demande une figure Géoplace, Geoplan ou Geospace, ou une figure interactive de maths à ouvrir dans ce logiciel.
---

# Créer une figure Géoplace

[Géoplace](https://github.com/cdevalland/Geoplace) est un logiciel libre de géométrie dynamique, portage de Geoplan-Geospace. Une figure est un simple fichier texte : une phrase française par objet, dans l'ordre de construction. Il n'y a ni code ni conversion, écrire le texte suffit.

- figure du **plan** : extension `.g2w`, première ligne `Figure Géoplan` ;
- figure de l'**espace** : extension `.g3w`, première ligne `Figure Géospace`.

## Fichiers à lire

| Besoin | Fichier |
| --- | --- |
| Phrases du plan (toujours, pour une figure du plan) | [phrases-plan.md](https://raw.githubusercontent.com/cdevalland/Geoplace/main/skill/phrases-plan.md) |
| Phrases de l'espace (toujours, pour une figure de l'espace) | [phrases-espace.md](https://raw.githubusercontent.com/cdevalland/Geoplace/main/skill/phrases-espace.md) |
| Huit figures complètes à adapter | [modeles.md](https://raw.githubusercontent.com/cdevalland/Geoplace/main/skill/modeles.md) |

**Ne jamais inventer une phrase.** Géoplace ne reconnaît que des phrases exactes, au mot, à l'accent et à la parenthèse près. Si une construction n'est pas dans la liste, la décomposer en constructions qui y sont.

## Démarche

1. Fixer l'idée : « l'élève déplace … et constate que … ». Choisir plan ou espace.
2. Partir du modèle le plus proche et écrire le texte.
3. Le vérifier avec Géoplace s'il est installé (voir « Vérifier »), corriger, regarder l'image.
4. Livrer le fichier `.g2w` ou `.g3w`, encodé en UTF-8. Sans fichier possible, donner le texte à coller : dans Géoplace, nouvelle figure du plan ou de l'espace, *Editer → Editer texte figure*, remplacer tout le texte, puis *Exécuter*.
5. Dire à l'utilisateur ce qu'il peut déplacer, les touches prévues, et ce qui n'a pas été vérifié.

## Structure du texte

```geoplan figure
Figure Géoplan
Numéro de version: 2

Position de Roxy: Xmin: -6, Xmax: 6, Ymax: 6
Objet dessinable Roxy, particularités: gris foncé, dessiné, avec marques numériques

A point libre
   Objet libre A, paramètres: -3, 1
B point libre
   Objet libre B, paramètres: 3, 2
Segment [AB]
   Objet dessinable [AB], particularités: bleu, trait épais
I milieu du segment [AB]
   Objet dessinable I, particularités: rouge, marque épaisse

Commentaire
Texte libre pour l'élève ou l'enseignant.
Fin de la figure
```

```geospace figure
Figure Géospace
Numéro de version: 1

Uxyz par rapport à la petite dimension de la fenêtre: 0.13
Rotations de Rxyz: verticale: -20 horizontale: 25 frontale: 0

A point de coordonnées (2,0,0) dans le repère Rxyz
B point de coordonnées (0,2,0) dans le repère Rxyz
C point de coordonnées (0,0,2) dans le repère Rxyz
T polyèdre convexe de sommets oABC
   Dessin de T: bleu, opaque
Parties cachées en pointillé

Commentaire
Texte libre.
Fin de la figure
```

Différences à ne pas confondre :

| | Plan | Espace |
| --- | --- | --- |
| Style d'un objet | `Objet dessinable A, particularités: rouge` | `Dessin de A: rouge` |
| Point libre | `A point libre` | `A point libre dans l'espace` |
| Projeté orthogonal | `… sur (AB)` | `… sur la droite (AB)` ou `… sur le plan ABC` |
| Image par une transformation nommée | `B image de A par la transformation t` | `B image du point A par la transformation t` |
| Affichage de longueur | `(unité de longueur Uoxy)` | `(unité Uxyz)` |
| Coordonnées d'un point | `xA abscisse de A (repère Roxy)` | `xA abscisse du point A (repère Rxyz)` |

## Règles

**Ordre.** Un objet est créé avant d'être utilisé. La ligne `Objet libre` et la ligne de style suivent l'objet.

**Noms.**
- 4 caractères au plus, le premier étant une lettre sans accent ; majuscules et minuscules comptent.
- Le plus sûr : une lettre, puis éventuellement `'` ou `"`, puis un ou deux chiffres : `A`, `M1`, `B'`, `d2`. C'est obligatoire pour les points, les droites, les segments nommés et les vecteurs. Les variables et les fonctions acceptent des lettres : `long`, `aire`.
- Une suite a un nom d'une seule lettre, autre que `n`.
- Un nom ne contient jamais celui d'une fonction : `cos`, `sin`, `tan`, `min`, `max`, `abs`, `exp`, `ln`, `int`, `pi`, `et`, `ou`, `non`, `vec`, `rac`, `bar`, `dist`, `norm`… Donc ni `mint`, ni `pic`.
- Deux objets ont des noms différents, même de genres différents. Recréer un point sous le même nom remplace le premier, **sans message**.
- `ABC point libre` crée trois points : un nom par ligne de création.

**Nombres et formules.**
- Point décimal, jamais de virgule : `2.5`.
- `2a+1`, `a*b`, `x^2`, `sqrt(x)`, `abs(x)`, `pi`, `a/b`, `n!`, `cnp(n,p)`, `int(x)` (partie entière), `ln`, `exp`, `min(a,b)`, `max(a,b)`.
- Les fonctions trigonométriques sont en **radians** : `cos(a*pi/180)` si `a` est en degrés.
- `AB` désigne la distance de A à B ; `vec(A,B)` le vecteur ; `&` le produit scalaire.
- Condition : `µ(a>1 et a<3)` vaut 1 si elle est vraie, 0 sinon. `1/µ(condition)` rend l'objet inexistant, donc invisible, quand elle est fausse.
- Dans une formule, 80 caractères au plus : passer par des variables intermédiaires.

**Lignes.**
- 250 octets au plus par ligne, 32 Ko et environ 230 objets par figure.
- Apostrophes droites `'`, jamais `’`.
- Une ligne qui commence par `%` est une remarque, à éviter dans la version livrée.

**Cadrage du plan.** `Position de Roxy` rend toujours visible le carré de côté Xmax − Xmin, centré en x, dont le haut est à Ymax. Prendre Ymax ≈ (Xmax − Xmin)/2 pour centrer, un peu plus s'il y a des affichages ou des curseurs, qui couvrent le haut. Les unités sont égales sur les deux axes.

**Image de fond (plan seulement).** Une image JPEG de même nom que la figure, extension `.jpg` en minuscules, placée dans le même dossier, est dessinée au centre, à sa taille en pixels. Elle est cachée dès que la figure a une zone des affichages (texte, valeur ou curseur). Le fichier `.g2w` seul ne la contient pas : livrer les deux.

**Cadrage de l'espace.** `Uxyz … : 0.13` est la taille de l'unité par rapport à la fenêtre : prendre environ 0.6 divisé par la taille du solide. La figure est centrée sur l'origine ; `Paramètres de position de Rxyz: 0.5, 0.7` la descend.

## Styles

Plusieurs particularités se séparent par des virgules.

- Couleurs : `noir`, `gris`, `gris foncé`, `rouge`, `rouge foncé`, `rose`, `rose foncé`, `bleu`, `bleu foncé`, `ciel`, `ciel foncé`, `vert`, `vert foncé`, `jaune`, `jaune foncé`, `blanc`, `couleur RVB(255,128,0)`.
- Traits : `trait épais`, `tireté`. Courbes : `points liés`.
- Points : `marque épaisse`, `marque non dessinée`, `nom non dessiné`, `nom au-dessus`, `nom au-dessous`, `nom à gauche`, `nom à droite`.
- Surfaces du plan : `rempli avec la couleur du bord`, `hachures diagonales`, `hachures horizontales`, `hachures verticales`, `hachures croisées`. Pas de transparence : créer la surface remplie avant ce qui doit rester visible dessus.
- Solides et polygones de l'espace : `opaque` (cache ce qui est derrière), avec `Parties cachées en pointillé`.
- Tout objet : `non dessiné` pour cacher les objets de construction.

## Textes à l'écran

Les textes, valeurs et curseurs sont dans une bande en haut de la fenêtre, dont on fixe la hauteur en pixels ; ils n'apparaissent pas sur la figure elle-même.

```geoplan extrait
Hauteur de la zone des affichages: 50
A0 affichage du texte: Longueur du côté : $rval(AB,2)$n cm
   Position de l'affichage A0: (10,4)
```

- Compter 20 pixels par ligne de texte, 22 par curseur ; 8 pixels environ par caractère en largeur.
- `val(expression,2)` affiche une valeur avec 2 décimales.
- Écriture mathématique entre antislashs : `\sqrt(2)/2\`, `\vec(A,B)\`, `\hat(ABC)\`.
- Couleurs : `$r` rouge, `$k` bleu, `$v` vert, `$n` noir ; styles : `$g` gras, `$i` italique, `$m` normal. Ils valent pour toute la suite de la ligne.
- Le commentaire (touche F3) reçoit l'énoncé, la réponse et les explications plus longues.

## Concevoir pour la classe

- Une figure porte une idée. Un à trois objets déplaçables, d'un style commun (par exemple bleu, `marque épaisse`).
- Écrire la consigne à l'écran : quoi déplacer, quoi observer, quelle touche.
- Curseur pour un paramètre (coefficient, nombre de côtés) ; point libre sur une ligne pour une grandeur qui se voit.
- Révéler la réponse avec une touche : objets `non dessiné`, puis `dessin en bloc` ou `dessin par étapes`.
- Même couleur pour un objet et sa valeur affichée.
- Cacher les objets de construction.
- Penser aux positions extrêmes : points confondus ou alignés, `a = 0`. Un objet impossible disparaît, le texte doit rester juste.
- Recalculer soi-même toute valeur ou propriété annoncée.

## Vérifier

Géoplace, à partir de la version 2026.12.29, vérifie une figure sans intervention et écrit un rapport. Il faut pour cela pouvoir lancer des programmes sur l'ordinateur de l'utilisateur ; sinon, passer à « Sans Géoplace », à la fin de cette partie.

### Trouver Géoplace

Géoplace fonctionne sans installation : l'utilisateur l'a rangé où il voulait. Chercher dans cet ordre, et s'arrêter dès qu'il est trouvé :

1. le chemin donné par l'utilisateur, ou déjà utilisé dans la conversation ;
2. les endroits habituels, avec la commande ci-dessous ;
3. sinon, **demander à l'utilisateur** où se trouve Géoplace, ou s'il veut le [télécharger](https://github.com/cdevalland/Geoplace/releases/latest). Ne pas fouiller tout le disque, ne rien télécharger sans son accord.

S'il y en a plusieurs, prendre le plus récent. Dire à l'utilisateur lequel a été utilisé.

```sh
# Linux : le premier chemin est celui du menu des applications (integrer-geoplace.sh)
ls ~/.local/share/geoplace/Geoplace.AppImage 2>/dev/null
find . ~/Téléchargements ~/Downloads ~/Bureau ~/Desktop ~/Documents ~/Applications -maxdepth 3 -iname 'Geoplace*.AppImage' 2>/dev/null
```

```sh
# macOS
ls -d /Applications/Geoplace.app ~/Applications/Geoplace.app ~/Downloads/Geoplace.app ~/Desktop/Geoplace.app 2>/dev/null
```

```sh
# macOS (Terminal), Géoplace étant dans le dossier Applications ; sa fenêtre s'ouvre un instant
GEOPLACE_VERIFIER=rapport.txt GEOPLACE_IMAGE=apercu.jpg /Applications/Geoplace.app/Contents/MacOS/Geoplace figure.g2w
```

```powershell
# Windows (PowerShell)
$dossiers = ".", "$HOME\Downloads", [Environment]::GetFolderPath("Desktop"), [Environment]::GetFolderPath("MyDocuments")
Get-ChildItem $dossiers -Filter Geoplace.exe -Recurse -Depth 3 -ErrorAction SilentlyContinue | Select-Object FullName, LastWriteTime
```

### Lancer la vérification

Remplacer le chemin de la première ligne par celui qui a été trouvé.

```sh
# Linux ; QT_QPA_PLATFORM=offscreen évite d'ouvrir une fenêtre
geoplace="$HOME/.local/share/geoplace/Geoplace.AppImage"
QT_QPA_PLATFORM=offscreen GEOPLACE_VERIFIER=rapport.txt GEOPLACE_IMAGE=apercu.jpg "$geoplace" figure.g2w
```

```sh
# macOS (Terminal) ; la fenêtre de Géoplace s'ouvre un instant
geoplace="/Applications/Geoplace.app/Contents/MacOS/Geoplace"
GEOPLACE_VERIFIER=rapport.txt GEOPLACE_IMAGE=apercu.jpg "$geoplace" figure.g2w
```

```powershell
# Windows (PowerShell)
$geoplace = "$HOME\Downloads\Geoplace\Geoplace.exe"
$env:GEOPLACE_VERIFIER="rapport.txt"; $env:GEOPLACE_IMAGE="apercu.jpg"
$p = Start-Process -Wait -PassThru $geoplace figure.g2w
$p.ExitCode   # code de résultat, expliqué ci-dessous
```

Le programme s'arrête seul en une ou deux secondes ; prévoir une limite de 30 s. S'il ouvre une fenêtre et y reste, la version est trop ancienne.

- **Ne pas donner à l'image le nom de la figure** : dans le plan, `figure.jpg` placé à côté de `figure.g2w` en devient l'image de fond.
- Code 0 : correcte ; 1 : à corriger ; 2 : fichier illisible ; 3 : erreur du programme (souvent une formule trop longue).
- Le rapport donne la première ligne refusée et la cause. Corriger, puis relancer : il n'y a qu'une erreur par passage.
- Pour une figure correcte, il donne les coordonnées et les valeurs calculées : les comparer à ce qui est attendu. Lire aussi « Objets qui n'existent pas dans cette position » et « hors du cadre ».
- Regarder l'image : cadrage, noms qui se chevauchent, textes coupés. Elle montre la position de départ ; changer un `Objet libre` pour en essayer d'autres.
- `GEOPLACE_IMAGE="apercu.jpg|figure.tex"` produit aussi le code TikZ (`.svg` et `.emf` sont possibles).

**Sans Géoplace** : relire chaque ligne en la comparant à la liste des phrases, et dire à l'utilisateur que la figure n'a pas été essayée. S'il obtient la fenêtre « Phrase incorrecte », lui demander la ligne affichée.

## Erreurs fréquentes

| Erreur | Correction |
| --- | --- |
| `Droite d passant par A et B` | `Droite (AB)` ou `d droite (AB)` |
| `c cercle de centre A et de rayon 3` | ajouter `(unité Uoxy)` |
| `C graphe de f` | `C graphe de f sur [-5,5] (300 points, repère Roxy)` et le style `points liés` |
| `y=2x+1` dans une équation | `Y=2X+1` |
| `sin(30)` pour 30 degrés | `sin(pi/6)` |
| `Dessin de A:` et `Objet dessinable` mélangés | un style de phrase par type de figure (tableau ci-dessus) |
| Repère invisible | `Objet dessinable Roxy, particularités: gris foncé, dessiné, avec marques numériques` |
| Arc ou homothétie invisible | extrémités à égale distance du centre ; points alignés |
