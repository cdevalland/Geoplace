# Figures modèles

Huit figures complètes, vérifiées par Géoplace. Partir de la plus proche de la demande, puis l'adapter.

## Plan : cercle circonscrit, avec réponse révélée par une touche

L'élève déplace A, B ou C, cherche le centre du cercle, puis appuie sur ESPACE.

```geoplan figure
Figure Géoplan
Numéro de version: 2

Position de Roxy: Xmin: -7, Xmax: 7, Ymax: 7.5

A point libre
   Objet libre A, paramètres: -4, -3
   Objet dessinable A, particularités: bleu, marque épaisse
B point libre
   Objet libre B, paramètres: 4, -3
   Objet dessinable B, particularités: bleu, marque épaisse
C point libre
   Objet libre C, paramètres: 2, 3
   Objet dessinable C, particularités: bleu, marque épaisse
T polygone ABC
   Objet dessinable T, particularités: trait épais
m1 médiatrice du segment [AB]
   Objet dessinable m1, particularités: vert foncé, tireté, non dessiné
m2 médiatrice du segment [BC]
   Objet dessinable m2, particularités: vert foncé, tireté, non dessiné
O point d'intersection des droites m1 et m2
   Objet dessinable O, particularités: rouge, marque épaisse, non dessiné
c cercle de centre O passant par A
   Objet dessinable c, particularités: rouge, non dessiné

Hauteur de la zone des affichages: 48
A0 affichage du texte: Déplace les points $kbleus$n. Où placer le centre du cercle passant par A, B et C ?
   Position de l'affichage A0: (10,4)
A1 affichage du texte: Touche $gESPACE$m : la construction, étape par étape.
   Position de l'affichage A1: (10,24)

Cm0 (touche ESPACE) dessin par étapes de m1, m2, O, c

Commentaire
Cercle circonscrit à un triangle
Les médiatrices des côtés sont concourantes en O, qui est à égale distance de A, B et C.
Déplacer C pour obtenir un angle obtus : O sort du triangle.
Fin de la figure
```

## Plan : fonction du second degré, avec curseurs

```geoplan figure
Figure Géoplan
Numéro de version: 2

Position de Roxy: Xmin: -8, Xmax: 8, Ymax: 9
Objet dessinable Roxy, particularités: gris foncé, dessiné, avec marques numériques

a réel libre de [-2,2]
   Objet libre a, paramètre: 0.5
p réel libre de [-5,5]
   Objet libre p, paramètre: 1
q réel libre de [-4,4]
   Objet libre q, paramètre: -2
f fonction: x|->a*(x-p)^2+q
Cf graphe de f sur [-10,10] (400 points, repère Roxy)
   Objet dessinable Cf, particularités: bleu, trait épais, points liés
S point de coordonnées (p,q) dans le repère Roxy
   Objet dessinable S, particularités: rouge, marque épaisse

Hauteur de la zone des affichages: 72
   Curseur de a: (10,4), pas 0.1, longueur 200
   Curseur de p: (10,26), pas 0.5, longueur 200
   Curseur de q: (10,48), pas 0.5, longueur 200
A0 affichage du texte: f(x) = val(a,1) (x - val(p,1))² + val(q,1)
   Position de l'affichage A0: (380,14)

Commentaire
Forme canonique : la courbe a pour sommet S(p, q).
Que se passe-t-il quand a change de signe ? Quand a = 0 ?
Fin de la figure
```

## Plan : tangente à une courbe

```geoplan figure
Figure Géoplan
Numéro de version: 2

Position de Roxy: Xmin: -4, Xmax: 4, Ymax: 4.3
Objet dessinable Roxy, particularités: gris foncé, dessiné, avec marques numériques

f fonction: x|->x^3/3-x
g fonction: x|->x^2-1
Cf graphe de f sur [-4,4] (400 points, repère Roxy)
   Objet dessinable Cf, particularités: bleu, points liés
t réel libre de [-3,3]
   Objet libre t, paramètre: 1.5
M point de coordonnées (t,f(t)) dans le repère Roxy
   Objet dessinable M, particularités: rouge, marque épaisse
m = g(t)
d droite passant par M et de coefficient directeur m (repère Roxy)
   Objet dessinable d, particularités: rouge

Hauteur de la zone des affichages: 48
   Curseur de t: (10,4), pas 0.1, longueur 300
A0 affichage du texte: Coefficient directeur de la tangente en M : $rval(m,2)$n
   Position de l'affichage A0: (10,26)

Commentaire
f(x) = x³/3 - x et f'(x) = x² - 1.
Déplacer M avec le curseur. Où la tangente est-elle horizontale ?
Fin de la figure
```

## Plan : cercle trigonométrique

Le point `M` est tiré à la souris sur le cercle.

```geoplan figure
Figure Géoplan
Numéro de version: 2

Position de Roxy: Xmin: -1.6, Xmax: 1.6, Ymax: 1.7
Objet dessinable Roxy, particularités: gris foncé, dessiné

c cercle de centre o et de rayon 1 (unité Uoxy)
M point libre sur le cercle c
   Objet libre M, paramètre: 0.8
   Objet dessinable M, particularités: noir, marque épaisse
C projeté orthogonal de M sur ox
   Objet dessinable C, particularités: bleu
S projeté orthogonal de M sur oy
   Objet dessinable S, particularités: rouge
Segment [oM]
Segment [oC]
   Objet dessinable [oC], particularités: bleu, trait épais
Segment [oS]
   Objet dessinable [oS], particularités: rouge, trait épais
Segment [MC]
   Objet dessinable [MC], particularités: gris foncé, tireté
Segment [MS]
   Objet dessinable [MS], particularités: gris foncé, tireté
x abscisse de M (repère Roxy)
y ordonnée de M (repère Roxy)

Hauteur de la zone des affichages: 48
A0 affichage du texte: $kcosinus = val(x,2)$n
   Position de l'affichage A0: (10,4)
A1 affichage du texte: $rsinus = val(y,2)$n
   Position de l'affichage A1: (10,24)

Commentaire
Tirer M sur le cercle : son abscisse est le cosinus de l'angle, son ordonnée le sinus.
Fin de la figure
```

## Plan : lieu géométrique

```geoplan figure
Figure Géoplan
Numéro de version: 2

Position de Roxy: Xmin: -6, Xmax: 6, Ymax: 6

O point libre
   Objet libre O, paramètres: -2, 0
c cercle de centre O et de rayon 3 (unité Uoxy)
A point libre
   Objet libre A, paramètres: 4, 1
M point libre sur le cercle c
   Objet libre M, paramètre: 1.2
   Objet dessinable M, particularités: bleu, marque épaisse
Segment [AM]
   Objet dessinable [AM], particularités: gris foncé
I milieu du segment [AM]
   Objet dessinable I, particularités: rouge, marque épaisse
L lieu du point I, pilote M (300 points)
   Objet dessinable L, particularités: rouge, points liés, non dessiné

Cm0 (touche T) garder la trace de I
Cm1 (touche ESPACE) dessin en bloc de L

Commentaire
I est le milieu de [AM]. Quelle ligne décrit I quand M parcourt le cercle ?
Touche T : garder la trace de I, puis tirer M. Touche ESPACE : montrer le lieu.
C'est l'image du cercle par l'homothétie de centre A et de rapport 1/2.
Fin de la figure
```

## Espace : section d'un cube par un plan

```geospace figure
Figure Géospace
Numéro de version: 1

Uxyz par rapport à la petite dimension de la fenêtre: 0.13
Rotations de Rxyz: verticale: -20 horizontale: 25 frontale: 0

A point de coordonnées (2,-2,-2) dans le repère Rxyz
   Dessin de A: marque non dessinée
B point de coordonnées (2,2,-2) dans le repère Rxyz
   Dessin de B: marque non dessinée
C point de coordonnées (-2,2,-2) dans le repère Rxyz
   Dessin de C: nom à droite, marque non dessinée
D point de coordonnées (-2,-2,-2) dans le repère Rxyz
   Dessin de D: nom à gauche, marque non dessinée
E point de coordonnées (2,-2,2) dans le repère Rxyz
   Dessin de E: marque non dessinée
F point de coordonnées (2,2,2) dans le repère Rxyz
   Dessin de F: marque non dessinée
G point de coordonnées (-2,2,2) dans le repère Rxyz
   Dessin de G: marque non dessinée
H point de coordonnées (-2,-2,2) dans le repère Rxyz
   Dessin de H: marque non dessinée
cub polyèdre convexe de sommets ABCDEFGH
   Dessin de cub: opaque
I point libre sur le segment [EF]
   Objet libre I, paramètre: 0.4
   Dessin de I: bleu, marque épaisse
J point libre sur le segment [EH]
   Objet libre J, paramètre: 0.6
   Dessin de J: bleu, marque épaisse
K point libre sur le segment [AE]
   Objet libre K, paramètre: 0.3
   Dessin de K: bleu, marque épaisse
P plan (IJK)
L section du polyèdre cub par le plan P
   Dessin de L: rouge, trait épais, non dessiné

Cm0 (touche ESPACE) dessin en bloc de L
Cm1 (touche F) vue de face du plan P en 20 étape(s)
Parties cachées en pointillé

Commentaire
Section du cube ABCDEFGH par le plan (IJK)
Déplacer I, J et K sur leurs arêtes. Imaginer la section, puis la montrer avec ESPACE.
Touche F : voir la section de face, en vraie grandeur.
Pour tourner la figure : bouton droit de la souris.
Fin de la figure
```

## Espace : section d'une pyramide, avec volumes

```geospace figure
Figure Géospace
Numéro de version: 1

Uxyz par rapport à la petite dimension de la fenêtre: 0.15
Rotations de Rxyz: verticale: -15 horizontale: 20 frontale: 0
Paramètres de position de Rxyz: 0.5, 0.7

n entier libre de [3,12]
   Objet libre n, paramètre: 4
t réel libre de [0,3]
   Objet libre t, paramètre: 1.5
A point de coordonnées (2,0,0) dans le repère Rxyz
   Dessin de A: non dessiné
S point de coordonnées (0,0,3) dans le repère Rxyz
Pyr pyramide régulière d'axe oz, hauteur 3, base de sommet A à n côtés (unité de longueur Uxyz)
   Dessin de Pyr: bleu, opaque
P plan d'équation Z=t dans le repère Rxyz
L section du polyèdre Pyr par le plan P
   Dessin de L: rouge, trait épais
r = 1-t/3
v = r^3

Hauteur de la zone des affichages: 56
   Curseur de n: (10,4)
   Curseur de t: (10,28), pas 0.1, longueur 200
A0 affichage du texte: Rapport des longueurs : val(r,2)
   Position de l'affichage A0: (380,4)
A1 affichage du texte: Rapport des volumes : val(v,3)
   Position de l'affichage A1: (380,28)
Parties cachées en pointillé

Commentaire
La petite pyramide, au-dessus de la section, est une réduction de la grande.
Fin de la figure
```

## Espace : patron d'un cube

```geospace figure
Figure Géospace
Numéro de version: 1

Uxyz par rapport à la petite dimension de la fenêtre: 0.11
Rotations de Rxyz: verticale: -35 horizontale: 25 frontale: 0

A point de coordonnées (1,-1,0) dans le repère Rxyz
   Dessin de A: non dessiné
cub prisme régulier d'axe oz, hauteur 2, base de sommet A à 4 côtés (unité de longueur Uxyz)
   Dessin de cub: non dessiné
b réel libre de [0,1]
   Objet libre b, paramètre: 0.4
Pat patron du polyèdre cub, coefficient d'ouverture b
   Dessin de Pat: bleu, opaque

Hauteur de la zone des affichages: 28
   Curseur de b: (10,4), pas 0.05, longueur 300

Commentaire
Le cube est fermé pour b = 0, à plat pour b = 1.
Fin de la figure
```
