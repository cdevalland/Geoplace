# Géoplace : les nouveautés par rapport à Geoplan-Geospace

Géoplace est la nouvelle version de **Geoplan-Geospace**, le logiciel de géométrie dynamique du plan et de l'espace créé par l'AID-CREEM.

## Pourquoi une nouvelle version ?

L'objectif est de rendre le logiciel **multi-plateforme**. Le programme d'origine, écrit en 2008 avec Delphi 4, ne fonctionnait que sous Windows. Ses sources ont été recompilées avec des outils libres et actuels, Lazarus et Free Pascal, qui produisent le même programme pour Linux, Windows et macOS (en version d'essai).

- **Le moteur graphique a été entièrement réécrit.** L'original dessinait les figures avec les fonctions de Windows, qui n'existent pas sur les autres systèmes. Géoplace les dessine avec une bibliothèque indépendante du système (BGRABitmap).
- **Le moteur de calcul d'origine, écrit en Pascal, a été repris intégralement**, sans réécriture, pour garantir une parfaite compatibilité. Constructions, calculs, lieux, animations et format des fichiers sont ceux de Geoplan-Geospace.
- **Tous les exemples et toutes les sources ont d'abord été convertis en UTF-8**, le codage actuel des textes. Le logiciel se détache ainsi des anciens codages DOS et Windows, qui déformaient les accents hors de Windows.

On y retrouve **les mêmes figures, les mêmes menus et les mêmes calculs**. Les 209 figures d'exemple ont été comparées à la version d'origine. Les valeurs calculées sont les mêmes. À l'écran, les seules différences viennent du lissage des traits et des polices de caractères. Géoplace corrige en plus plusieurs défauts de l'original et apporte des améliorations pratiques.

Version 2026.12.29, sous licence libre CeCILL 2.1, comme l'original.

## Sur quels ordinateurs ?

- **Linux** : un seul fichier, `Geoplace-x86_64.AppImage`, à rendre exécutable puis à lancer, sans installation. Un script facultatif, `integrer-geoplace.sh`, ajoute Géoplace au menu des applications et fait ouvrir les figures `.g2w` et `.g3w` d'un double-clic.
- **Windows** : une archive `Geoplace-windows.zip` à décompresser, sans installation, pour les Windows 64 bits (tous les Windows actuels).
- **macOS** : [version d'essai](https://github.com/cdevalland/Geoplace/releases/tag/v2026.12.29-macos-essai1) pour les Mac à puce Apple (M1 ou plus récent), pas encore validée par des utilisateurs. La page de téléchargement explique l'installation et les essais à faire.

Les figures créées avec Geoplan-Geospace s'ouvrent directement dans Géoplace.

## Plus facile à prendre en main

- **Exemples intégrés** : *Fichier → Exemples…* ouvre directement les figures d'exemple fournies avec le logiciel (plan, espace, figures communicantes). Un exemple modifié ne peut pas être écrasé par erreur : *Enregistrer* demande un nouveau nom.
- **Jeu de recherches d'intersections dans l'espace** : *Fichier → Jeu de recherches d'intersections…* propose les 54 situations d'*Interesp*, un imagiciel de l'AID-CREEM pour Windows 3.x qui ne fonctionne plus sur les ordinateurs actuels. Comme dans Interesp, on lit l'introduction de la série, puis, après **Suite**, on clique sur la vignette de la situation choisie (niveau de difficulté indiqué par une à trois étoiles). Les situations sont dans le dossier `Interesp`, à côté des exemples : 36 situations dans `Intersections classiques` (intersection d'une droite et d'un plan, de deux plans, sections de cubes, de pyramides, de prismes…) et 18 dans `Autres intersections` (sphères, cercles, cônes…). Chaque figure est celle que recevait l'élève (points donnés bloqués, menus inutiles interdits), à une différence près : l'énoncé, qui s'ouvrait dans le commentaire, est affiché en haut de la figure pour rester sous les yeux pendant la recherche. La touche **E** cache ou fait réapparaître l'énoncé, la touche **A** l'aide de la situation ; la bande des textes s'ajuste à ce qui est affiché, et les textes, coupés à l'origine pour les écrans étroits de l'époque, sont recollés en paragraphes puis renvoyés à la ligne selon la largeur de la fenêtre, comme dans une page web (dans les figures ouvertes depuis le dossier `Interesp` seulement ; ailleurs, comme dans Geospace, chaque texte garde sa ligne et la bande sa hauteur). Les fichiers des figures ne sont pas modifiés et restent lisibles par le Geospace d'origine. Le commentaire reste accessible par F3. Les énoncés et les aides de chaque situation sont réunis dans le fichier `Énoncés et aides.md` de ce dossier. Dans chaque série, `Introduction.txt` est le texte d'introduction (première ligne : titre) et `vignettes/` contient les vignettes, capturées dans Interesp ; on peut les modifier sans recompiler. **Vérification de la réponse** (les 54 situations) : comme dans Interesp, l'élève construit l'objet demandé (point, droite, plan, cercle, sphère…) et le nomme X, puis la touche **R** vérifie sa réponse. Géoplace fait bouger les points libres de la figure et contrôle que X reste égal à la solution, cachée dans la figure (ou, quand il y en a une infinité, qu'il garde les propriétés demandées) : un point placé à la main au bon endroit est donc refusé, avec un message qui l'explique. Une réponse fausse est commentée (« X est bien sur la droite (SD), mais il n'est pas dans le plan (IJK) », « X passe bien par M, mais il n'est pas parallèle au plan (ABC) »), de même qu'un objet X absent ou d'un autre genre. Les tests utilisés sont ceux du moteur de Geospace, dont se servait Interesp.
- **Une seule commande d'ouverture** : *Fichier → Ouvrir une figure…* et une seule icône dans la barre d'outils, au lieu de deux. Géoplace reconnaît lui-même une figure du plan (`.g2w`) ou de l'espace (`.g3w`).
- **Le curseur indique ce qu'on peut faire** :
  - au survol d'un point qu'on peut déplacer, il devient une pince ouverte, qui se referme sur le point au clic ;
  - au survol de la séparation entre les valeurs et la figure, ou des bords du cadre d'impression, il devient une double flèche.
- **Un double-clic sur un objet** (point, droite, cercle, polygone, texte affiché…) ouvre directement sa boîte de modification, sans passer par *Modifier/Dupliquer* ni taper son nom. Cela marche aussi dans la liste des objets de la figure (*Rappel*, touche F2). Un double-clic ailleurs dans la figure, ou sur un objet qu'on ne peut pas modifier comme le repère, affiche toujours le menu de la figure.
- **Une étiquette à la place du nom d'un point** : les dialogues de création et de modification des points (double-clic sur le point) ont une ligne *Étiquette*. Le texte saisi s'affiche à la place du nom, avec les règles d'écriture des commentaires (lettres grecques, indices, racines…) et, avec `val(…)`, des valeurs de la figure mises à jour en direct, par exemple `AB=val(dist(A,B),2)`. Le bouton **E** en montre le rendu ; vider la ligne rend son nom au point. Le nom reste limité à une lettre, mais l'étiquette peut compter jusqu'à 140 caractères. Géoplace écrit pour cela la phrase « A la place de A, afficher: … » de Geoplan-Geospace, qui n'était accessible qu'en modifiant le texte de la figure : les figures restent lisibles par l'ancien programme.
- **Des curseurs** : une variable libre dans un intervalle, réelle ou entière, peut avoir un curseur, comme dans GeoGebra ou MathGraph. On tire son bouton à la souris et la figure change en même temps ; on tire son texte pour le déplacer. Il s'ajoute en cochant *Afficher un curseur* dans la boîte de la variable, où l'on règle aussi le pas et la longueur de la barre, ou par *Piloter → Afficher un curseur*. Les bornes peuvent dépendre d'autres variables, comme dans [L,2L]. Cela marche dans le plan et dans l'espace ; des exemples sont dans `Plan/Curseurs` et `Espace/Curseurs`. Les figures avec curseur ne sont pas lisibles par l'ancien programme ; les autres le restent.
- **La molette de la souris** agrandit ou réduit la figure, comme les commandes *Agrandir* et *Réduire*. Elle fonctionne aussi avec un pavé tactile.
- **Des onglets pour les figures ouvertes**, avec une croix pour fermer chacune. *Fenêtre* permet aussi de les disposer en mosaïque, horizontale ou verticale.
- **Le nom de la figure active** s'affiche dans la barre de titre.
- **La figure active réagit tout de suite au clavier** (F2, Maj+R…), sans clic préalable.
- **La fenêtre retrouve sa taille et sa position** d'une séance à l'autre.
- **Un fichier ouvert alors que Géoplace tourne déjà** (double-clic sur une figure, par exemple) s'ajoute à la fenêtre ouverte, dans un nouvel onglet.
- **Les boîtes de dialogue** (Oui, Non, Annuler…) sont dans la langue choisie pour le logiciel.

## Un affichage plus net

- **Lissage des traits** : *Options → Lisser les traits* adoucit les droites, les cercles et les courbes. Il est activé par défaut, et on peut le désactiver pour retrouver l'aspect d'origine.
- **Accents et symboles** : les lettres accentuées et les symboles mathématiques (π, ∞, ∧, produit scalaire…) s'affichent correctement partout, dans les figures, les textes et les expressions.
- **Le même rendu sur tous les systèmes** : le dessin des figures ne dépend plus de Windows. Il est identique sous Linux et sous Windows, hachures et pointillés compris.
- **Des textes agrandis plus lisibles** : avec *Traits épais*, les textes affichés passent au double de leur taille normale, dans la même police à chasse fixe. L'original les écrivait en Arial de 55 pixels comprimée, aux lettres irrégulièrement espacées, et une ligne de la fenêtre ne tenait qu'une quarantaine de caractères.
- **Des mouvements fluides, même avec des textes affichés** : la bande des textes en haut de la figure n'est plus redessinée à chaque image quand on pilote un point ou qu'on fait glisser ou tourner la figure. Géoplace garde son image et ne la refait que si un texte, sa position, sa couleur, le fond ou la taille de la fenêtre change. Avec une dizaine de lignes de texte, une image se dessine en quelques millisecondes au lieu d'une centaine (près d'une seconde sous Wine).

## Images et copier-coller

- **Copie vectorielle** : *Editer → Copier image (automatique)* place dans le presse-papiers un dessin vectoriel de 150 mm de large. Collé dans un traitement de texte (LibreOffice, Word…), il reste net quel que soit l'agrandissement, à l'écran comme à l'impression. Le raccourci **Ctrl+C** fait la même copie, sauf dans une figure qui a associé une de ses commandes à cette touche.
- **Copie ajustée** : *Editer → Copier image (copie ajustée)* garde le choix du type (vectoriel en couleur, en noir et blanc, ou image bitmap) et de la taille. Le bitmap est utile pour les logiciels qui n'acceptent pas les dessins vectoriels (logiciel de dessin, courriel…).
- **Copie en TikZ, pour LaTeX** (figures du plan et de l'espace) : *Editer → Copier la figure en TikZ (LaTeX)* demande la taille du dessin, par la longueur d'une unité ou par la largeur totale, et s'il faut commenter le code. Le code s'affiche ensuite dans une fenêtre, avec un bouton pour le copier et le coller directement dans un document LaTeX. Pour n'exporter qu'une partie de la figure, utilisez d'abord *Editer → Limiter l'image*.
- **Enregistrer une image** : *Fichier → Enregistrer une image* propose quatre formats :
  - JPG ;
  - **SVG**, l'image vectorielle du web, que lisent les navigateurs, Inkscape et les traitements de texte récents ;
  - EMF, le format vectoriel de Windows et de Word ;
  - **TikZ**, un dessin à insérer dans un document LaTeX avec `\input` (voir ci-dessous).

### Un code TikZ propre, fait pour être retouché

Un export naïf recopierait l'écran : un cercle deviendrait une suite de petits segments, un triangle trois traits sans lien entre eux. Géoplace procède autrement : il lit les **objets géométriques** de la figure et traduit chacun, autant que possible, par l'objet correspondant de TikZ, avec sa syntaxe propre.

| Dans Géoplace | Dans le code TikZ |
|---|---|
| Point | `\coordinate`, avec son nom et ses coordonnées (trois dans l'espace) |
| Segment, polygone, arêtes d'un polyèdre | une ligne qui passe par les points nommés : `(A) -- (B) -- (C) -- cycle` |
| Cercle, arc | `circle`, `arc`, avec son centre et son rayon |
| Cercle de l'espace, sphère, cône, cylindre | de vraies ellipses (`ellipse`) et de vrais arcs, les parties cachées en tirets |
| Nom de point, texte, formule | du texte et des formules LaTeX |

Chaque objet est précédé, en commentaire, de la phrase qui le définit dans Géoplace. Voici par exemple l'essentiel du code d'un triangle ABC, avec le milieu I de [AB], la médiane [CI] et le cercle de diamètre [AB] :

```latex
\coordinate (I) at (0.5,-1); % I milieu du segment [AB]
\coordinate (A) at (-2,-1); % A point libre
\coordinate (B) at (3,-1); % B point libre
\coordinate (C) at (0,2.5); % C point libre
% k cercle de centre I passant par A
\draw[red] (I) circle[radius=2.5];
% T polygone ABC
\draw (A) -- (B) -- (C) -- cycle;
% Segment [CI]
\draw[blue] (C) -- (I);
```

**On peut donc modifier le dessin à la main.** Il suffit ici de changer les coordonnées de C, sur une seule ligne : à la compilation suivante, le triangle, la médiane et le nom du point suivent. De même, le style ou la couleur d'un objet se change sur sa propre ligne.

**Ce que TikZ ne refait pas** : les constructions. Les milieux, les intersections, les rayons et les parties cachées sont calculés par Géoplace et écrits avec leur valeur. Dans l'exemple, si on déplace A, le triangle suit, mais I et le cercle restent en place : il faut les corriger aussi, ou modifier la figure dans Géoplace et l'exporter de nouveau.

**Ce qui n'a pas d'équivalent simple dans TikZ** est écrit avec des coordonnées calculées :

- les courbes, les lieux et les maillages sont des listes de points, débarrassées des points inutiles ;
- les droites, coupées au bord du dessin, les marques de codage et les hachures de l'espace ne suivent pas les points.

Une figure de l'espace est exportée dans la position où on la voit. Les traces, l'image de fond et la barre des curseurs ne sont pas exportées.

## Créer une figure avec une IA

Une figure Géoplace est un texte en français : `c cercle de centre O passant par A`. Une IA (Claude, ChatGPT, Gemini…) peut donc l'écrire. Le dossier [skill](skill/SKILL.md) lui donne les phrases reconnues, les règles à respecter, huit figures modèles et des conseils pour la classe.

Il suffit de copier l'une des demandes ci-dessous et de remplacer la description par celle de la figure voulue. Plus elle est précise (ce que l'élève déplace, ce qui s'affiche, ce qu'une touche révèle), meilleur est le résultat.

### Avec une IA en ligne

Une IA utilisée dans le navigateur (ChatGPT, Claude, Gemini…) écrit la figure, mais ne peut pas ouvrir Géoplace pour l'essayer. Exemple dans le plan :

```text
Lis https://raw.githubusercontent.com/cdevalland/Geoplace/main/skill/SKILL.md
et les fichiers qu'il indique, puis crée une figure Géoplace du plan :
un rectangle ABCD de périmètre 12 dont un curseur règle la longueur x = AB.
Affiche les deux dimensions, le périmètre et l'aire. À côté, place le point M
de coordonnées (x ; aire). La touche S montre ou cache la courbe de l'aire en
fonction de x. L'élève doit trouver pour quelle valeur de x l'aire est maximale.
Donne-moi le fichier .g2w, ou le texte de la figure à copier.
```

Ouvrir ensuite le fichier obtenu, ou coller le texte dans *Editer → Editer texte figure*, puis *Exécuter*. Si la fenêtre « Phrase incorrecte » apparaît, recopier à l'IA la ligne affichée : elle la corrigera. Si l'IA ne sait pas lire une adresse, lui joindre les quatre fichiers du dossier [skill](skill).

### Avec une IA installée sur l'ordinateur

Une IA qui peut lancer des programmes, comme Claude Code, fait vérifier la figure par Géoplace (version 2026.12.29 ou plus récente), corrige ses erreurs et regarde le dessin avant de la livrer. Exemple dans l'espace :

```text
Lis https://raw.githubusercontent.com/cdevalland/Geoplace/main/skill/SKILL.md
et les fichiers qu'il indique, puis crée une figure Géoplace de l'espace :
un cylindre inscrit dans une sphère de rayon 3, dont un curseur règle la hauteur.
Affiche la hauteur, le rayon et le volume du cylindre. L'élève doit trouver
pour quelle hauteur le volume est maximal.
Enregistre la figure dans mes documents, sous le nom cylindre.g3w.
Géoplace se trouve ici : C:\Logiciels\Geoplace\Geoplace.exe
Sers-t'en pour vérifier la figure, et regarde l'image avant de me la donner.
```

La ligne « Géoplace se trouve ici » est à adapter :

| Système | Exemple de chemin |
|---|---|
| Windows | `C:\Logiciels\Geoplace\Geoplace.exe` (là où le zip a été décompressé) |
| Linux | `~/Téléchargements/Geoplace-x86_64.AppImage`, ou `~/.local/share/geoplace/Geoplace.AppImage` après l'intégration au menu |
| macOS | `/Applications/Geoplace.app` |

Dans tous les cas, relire la figure avant de l'utiliser en classe : une phrase acceptée n'est pas forcément une propriété juste.

## L'aide

- **L'aide d'origine s'ouvre de nouveau.** Elle était au format WinHelp, que Windows ne lit plus depuis Windows Vista. Elle a été convertie en pages web, qui s'ouvrent dans le navigateur, depuis le menu *Aide* et depuis le bouton *Aide* des boîtes de dialogue.
- **Ce qu'elle propose** :
  - un sommaire ;
  - un index alphabétique avec un champ de recherche ;
  - des définitions qui s'affichent dans une bulle.
- **Les langues** : français, anglais et allemand. L'italien utilise l'aide anglaise.
- **Son contenu** est celui de 2008 : il décrit encore les menus et les fenêtres de l'époque.

## Défauts de l'original corrigés

- **Hachures inversées à l'enregistrement** : les hachures « diagonales » et « diagonales inverses » étaient échangées à chaque enregistrement de la figure. Une figure enregistrée puis rouverte n'avait donc plus le même aspect.
- **Expressions modifiées à l'enregistrement** : les fonctions `cnp` et `anp` étaient réécrites `x0np` (leur majuscule était prise pour une variable). L'expression changeait de sens.
- **Presse-papiers écrasé** : les boutons d'insertion des éditeurs (π, racine, vecteur…) passaient par le presse-papiers et effaçaient ce que l'utilisateur y avait copié. Ils insèrent maintenant directement le symbole.
- **Exemple qui ne s'ouvrait pas** : la figure `Pick.g2w` (théorème de Pick) appelait `re` sa fonction reste euclidien, nom déjà pris par la fonction « partie réelle ». Elle provoquait l'erreur « Phrase incorrecte », y compris dans la version d'origine. La fonction a été renommée et la figure s'ouvre. Sa formule comptait aussi deux fois les sommets du triangle, ce qui donnait un nombre de points intérieurs faux, et même pas entier : elle est corrigée.

## Préférences

- **Plus de base de registre** : les préférences sont enregistrées dans un simple fichier texte, `Geoplace.ini`, dans le dossier de configuration de l'utilisateur. Rien n'est écrit dans le système.

## À savoir

- **Compatibilité avec l'ancien programme** : Géoplace enregistre les figures en UTF-8, le codage actuel des textes. Une figure contenant des lettres accentuées, enregistrée par Géoplace puis ouverte dans l'ancien Geoplan-Geospace, y affichera des accents déformés. L'inverse ne pose aucun problème.
- **Commande par d'autres logiciels abandonnée** : les bibliothèques `gp32` et `ge32` permettaient de piloter Geoplan-Geospace depuis Visual Basic ou Word. Elles ne sont pas reprises.
