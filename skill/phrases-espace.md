# Phrases de l'espace (Géospace, fichiers `.g3w`)

Chaque ligne ci-dessous est un exemple accepté par Géoplace : garder les mots exactement, ne changer que les noms et les nombres. Les exemples s'appuient sur ces objets :

```geospace socle
A point de coordonnées (2,-2,0) dans le repère Rxyz
B point de coordonnées (2,2,0) dans le repère Rxyz
C point de coordonnées (-2,2,0) dans le repère Rxyz
D point de coordonnées (-2,-2,0) dans le repère Rxyz
S point de coordonnées (0,0,3) dans le repère Rxyz
a réel libre de [0,5]
   Objet libre a, paramètre: 2
n entier libre de [3,12]
   Objet libre n, paramètre: 5
Pyr polyèdre convexe de sommets SABCD
s sphère de centre o et de rayon 2.5 (unité de longueur Uxyz)
c cercle de centre o et de rayon 2 dans le plan oxy (unité Uxyz)
```

Objets prédéfinis, à ne pas créer : `o`, `ox`, `oy`, `oz`, les plans `oxy`, `oyz`, `ozx`, `Rxyz` (repère), `i`, `j`, `k` (vecteurs), `Uxyz` (unité de longueur), `time`.

Un plan se désigne par son nom ou par trois points : `ABC`.

## Points libres (déplaçables à la souris)

```geospace
M point libre dans l'espace
   Objet libre M, paramètres: 1, 1, 2
N point libre dans le plan oxy
   Objet libre N, paramètres: 1, 0.5
M1 point libre sur le segment [SA]
   Objet libre M1, paramètre: 0.4
M2 point libre sur la droite oz
   Objet libre M2, paramètre: 1
M3 point libre sur la demi-droite [AB)
   Objet libre M3, paramètre: 0.5
M4 point libre sur le cercle c
   Objet libre M4, paramètre: 1
M5 point libre sur la sphère s
   Objet libre M5, paramètres: 0.5, 0.5
f polygone convexe de sommets SAB
M6 point libre dans le polygone f
   Objet libre M6, paramètres: 0.5, 0.3
```

## Points construits

```geospace
E point de coordonnées (a,0,1) dans le repère Rxyz
E1 point de coordonnées (1,2) dans le repère oxy
F point d'abscisse 1/3 dans le repère (SA)
F1 point sur demi-droite [SA), distance à l'origine 2 (unité de longueur Uxyz)
I milieu du segment [AB]
G centre de gravité du triangle SAB
O centre du cercle circonscrit au triangle SAB
J centre du cercle inscrit dans le triangle SAB
U orthocentre du triangle SAB
V centre du cercle c
W barycentre de (A,1) (B,2) (S,a)
H projeté orthogonal de A sur la droite (SC)
H1 projeté orthogonal de A sur le plan SBC
H2 projeté de A sur le plan SBC parallèlement à la droite (CD)
```

## Intersections

```geospace
P plan (SBD)
K point d'intersection de la droite (AC) et du plan P
K1 point d'intersection des droites (AC) et (BD)
d droite d'intersection des plans SAB et SCD
N1 point d'intersection 1 de la droite (SA) et de la sphère s
N2 point d'intersection 2 de la droite (SA) et de la sphère s
N3 point d'intersection 1 de la droite (AC) et du cercle c
N4 point d'intersection de la droite (AC) et du cercle c autre que N3
c1 section de la sphère s par le plan P
s2 sphère de centre A et de rayon 2 (unité de longueur Uxyz)
c2 cercle d'intersection des sphères s et s2
Q plan d'équation Z=1 dans le repère Rxyz
L section du polyèdre Pyr par le plan Q
```

## Images par une transformation

```geospace
A1 image de A par la symétrie de centre S
A2 image de A par la symétrie d'axe (SB)
A3 image de A dans la symétrie par rapport au plan SBC
A4 image de A par la translation de vecteur vec(B,C)
A5 image de A par la translation de vecteur 2vec(k)
A6 image de A par la translation transformant B en S
A7 image de A par l'homothétie de centre S et de rapport 1/2
A8 image de A par la rotation d'axe oz et d'angle 60 (degré)
```

En nommant la transformation, on l'applique aussi à une droite, un polygone, un polyèdre :

```geospace
t translation de vecteur 2vec(k)
t1 translation transformant A en S
r rotation d'axe oz et d'angle a (radian)
r1 rotation définie par l'axe oz et les points A et B
h homothétie de centre S et de rapport 1/2
u symétrie de centre o
u1 symétrie d'axe oz
u2 symétrie par rapport au plan oxy
g composée: r suivie de t
A1 image du point A par la transformation g
d1 image de la droite (AB) par la transformation r
P1 image du polyèdre Pyr par la transformation h
f polygone convexe de sommets SAB
f1 image du polygone f par la transformation r
```

## Droites, demi-droites, segments

```geospace
Droite (AC)
Demi-droite [SA)
Segment [BD]
d droite (SB)
e demi-droite d'origine S passant par C
e1 segment [AC]
d1 droite parallèle à (AB) passant par S
d2 droite perpendiculaire au plan SBC passant par A
d3 droite perpendiculaire à la droite (AB) passant par C
d4 droite passant par S et de vecteur directeur vec(i)+vec(k)
d5 bissectrice de l'angle ASB
d6 droite munie du repère (o,vec(i)) graduation 1 sur [-3,3]
```

## Plans

Un plan n'est pas dessiné : pour le montrer, dessiner un polygone contenu dans ce plan.

```geospace
P plan (ABS)
P1 plan passant par S et parallèle au plan ABC
P2 plan passant par A et perpendiculaire à la droite (SC)
P3 plan médiateur du segment [SA]
P4 plan d'équation X+Y+2Z=3 dans le repère Rxyz
P5 plan passant par S et parallèle aux droites (AB) et (BC)
P6 plan défini par le point S et la droite (AB)
P7 plan défini par les droites (SA) et (SB)
P8 plan muni du repère (S,vec(i),vec(j))
```

## Cercles, arcs, polygones

```geospace
c1 cercle de centre A et de rayon 1 dans le plan ABC (unité Uxyz)
c2 cercle de centre o passant par A dans le plan oxy
c3 cercle d'axe oz passant par A
c4 cercle circonscrit au triangle SAB
c5 cercle inscrit dans le triangle SAB
e arc de cercle d'axe oz, d'origine A et d'extrémité B
f polygone convexe de sommets ABCD
f1 polygone régulier d'axe oz, de sommet A, à n côtés
```

## Solides

Les sommets d'un polyèdre sont donnés dans un ordre quelconque : Géoplace en prend l'enveloppe convexe.

```geospace
E image de A par la translation de vecteur 4vec(k)
F image de B par la translation de vecteur 4vec(k)
G image de C par la translation de vecteur 4vec(k)
H image de D par la translation de vecteur 4vec(k)
cub polyèdre convexe de sommets ABCDEFGH
   Dessin de cub: opaque
pr prisme régulier d'axe oz, hauteur 3, base de sommet A à n côtés (unité de longueur Uxyz)
py pyramide régulière d'axe oz, hauteur 3, base de sommet A à 6 côtés (unité de longueur Uxyz)
s1 sphère de centre S et de rayon a (unité de longueur Uxyz)
cy cylindre de rayon 1 et d'axe le segment [oS] (unité de longueur Uxyz)
co cône de sommet S et de base de centre o et de rayon 2 (unité de longueur Uxyz)
tr tronc de cône de bases (o, 2) et (S, 1) (unité de longueur Uxyz)
```

Morceaux de solides, et patron (coefficient 0 : solide fermé ; 1 : à plat) :

```geospace
Q plan d'équation Z=1 dans le repère Rxyz
p1 intersection du polyèdre Pyr et du demi-espace (Q,A)
b réel libre de [0,1]
   Objet libre b, paramètre: 0.5
p2 patron du polyèdre Pyr, coefficient d'ouverture b
p3 prisme régulier d'axe oz, hauteur 2, base de sommet A à 4 côtés (unité de longueur Uxyz)
p4 intersection des polyèdres Pyr et p3
p5 polyèdre enveloppe convexe de p1, p3
```

`demi-espace (Q,A)` : le côté du plan Q qui contient A.

## Variables et calculs

```geospace
b = a^2+1
v volume du solide Pyr (unité de longueur Uxyz)
f polygone convexe de sommets SAB
w aire du convexe f (unité de longueur Uxyz)
w1 aire du triangle SAB (unité de longueur Uxyz)
p périmètre du polygone f (unité de longueur Uxyz)
d1 distance du point A au plan SBC (unité de longueur Uxyz)
d2 distance du point A à la droite (SC) (unité de longueur Uxyz)
r rayon de c (unité de longueur Uxyz)
an mesure de l'angle géométrique ASB en degré
xA abscisse du point A (repère Rxyz)
yA ordonnée du point A (repère Rxyz)
zA cote du point S (repère Rxyz)
l = SA
```

## Courbes et surfaces

```geospace
C1 courbe paramétrée par X=2cos(t), Y=2sin(t), Z=t/4, t décrivant [0,4pi] (300 points, repère Rxyz)
   Dessin de C1: bleu, points liés
g fonction: (x,y)|->sin(x)*cos(y)
M1 graphe de g sur [-3,3] x [-3,3] (40 x 40 points, repère Rxyz)
   Dessin de M1: vert foncé, points liés
```

Lieux, avec un ou deux pilotes (un point libre ou une variable libre) :

```geospace
M point libre sur le cercle c
   Objet libre M, paramètre: 1
I milieu du segment [SM]
L lieu du point I, pilote M (200 points)
   Dessin de L: rouge, points liés
t réel libre de [0,1]
   Objet libre t, paramètre: 0.5
N point d'abscisse t dans le repère (SM)
L2 lieu du point N, pilotes M et t (30 x 10 points)
   Dessin de L2: bleu, points liés
```

## Vecteurs et repères

```geospace
vec(u) (1,0,2) (repère Rxyz)
vec(v) = vec(A,B)§vec(A,S)
R repère (A,vec(i),vec(j),vec(k))
M point de coordonnées (1,1,1) dans le repère R
```

`§` est le produit vectoriel, `&` le produit scalaire.

## Affichages

```geospace
Hauteur de la zone des affichages: 90
A0 affichage du scalaire a (2 décimales)
   Position de l'affichage A0: (10,4)
A1 affichage de la longueur du segment [SA] (unité Uxyz) (2 décimales)
   Position de l'affichage A1: (10,24)
A2 affichage des coordonnées du point S (repère Rxyz) (1 décimales)
   Position de l'affichage A2: (10,44)
P plan (SAB)
A3 affichage d'une équation du plan P (repère Rxyz) (2 décimales)
   Position de l'affichage A3: (10,64)
A4 affichage du texte: $gHauteur$m : val(SA,2)
   Position de l'affichage A4: (300,4)
```

## Curseurs

```geospace
b réel libre de [-3,3]
   Objet libre b, paramètre: 1
Hauteur de la zone des affichages: 72
   Curseur de b: (10,4), pas 0.1, longueur 300
   Curseur de a: (10,26), pas 0.5
   Curseur de n: (10,48)
```

## Commandes au clavier

Le délai d'une répétition est d'au moins 50 ms.

```geospace
P plan d'équation Z=1 dans le repère Rxyz
L section du polyèdre Pyr par le plan P
   Dessin de L: rouge, trait épais, non dessiné
Segment [AC]
Cm0 (touche S) dessin en bloc de L
Cm1 (touche ESPACE) dessin par étapes de L, [AC]
Cm2 (touche F) vue de face du plan P en 20 étape(s)
Cm3 (touche V) vue mémorisée
   Paramètres pour Cm3: -20 25 0
Cm4 (touche P) sélection de a pour pilotage au clavier
Cm5 (touche 0) valeur(s) de 0 affectée(s) à a
Cm6 (touche I) valeur(s) de a+0.05 affectée(s) à a
Cm7 (touche R) répéter 50 fois: Cm6 (délai 50 ms)
Cm8 (touche T) garder la trace de S
Cm9 (touche Q) quitter un mode trace
```

## Réglages de la figure

```geospace
A la place de A, afficher: \A_1\
Parties cachées en pointillé
Repère Rxyz affiché
Couleur du fond: couleur RVB(255,255,240)
Objet libre actif au clavier: a
Angles en degrés par défaut
Interdire la création des objets non valides
Démarrer en affichant le commentaire
```

Au lieu de `Parties cachées en pointillé` : rien (parties cachées invisibles) ou `Figure en fil de fer` (tout en trait plein).

```geospace
Figure en fil de fer
Projection oblique
Paramètres de projection: -0.7, -0.5
```
