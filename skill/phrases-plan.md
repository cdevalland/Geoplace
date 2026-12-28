# Phrases du plan (Géoplan, fichiers `.g2w`)

Chaque ligne ci-dessous est un exemple accepté par Géoplace : garder les mots exactement, ne changer que les noms et les nombres. Les exemples s'appuient sur ces objets :

```geoplan socle
A point libre
   Objet libre A, paramètres: -3, -1
B point libre
   Objet libre B, paramètres: 3, -1
C point libre
   Objet libre C, paramètres: 1, 3
D point libre
   Objet libre D, paramètres: -2, 2
a réel libre de [0,5]
   Objet libre a, paramètre: 2
n entier libre de [3,12]
   Objet libre n, paramètre: 5
f fonction: x|->x^2/4-1
d droite (AB)
k cercle de centre A passant par C
k2 cercle de centre B et de rayon 5 (unité Uoxy)
```

Objets prédéfinis, à ne pas créer : `o`, `ox`, `oy`, `Roxy` (repère), `i`, `j` (vecteurs), `Uoxy` (unité de longueur), `time`.

## Points libres (déplaçables à la souris)

La ligne `Objet libre` donne la position de départ : 2 nombres dans le plan, 1 nombre sur une ligne.

```geoplan
M point libre
   Objet libre M, paramètres: 1, 2
P point libre à coordonnées entières (repère Roxy)
   Objet libre P, paramètres: 2, 1
S point libre sur le segment [AB]
   Objet libre S, paramètre: 0.25
S2 point libre sur la demi-droite [AC)
   Objet libre S2, paramètre: 0.5
S3 point libre sur la droite (AB)
   Objet libre S3, paramètre: 1
S4 point libre sur la droite ox
   Objet libre S4, paramètre: 2.5
S5 point libre sur le cercle k
   Objet libre S5, paramètre: 1.2
S6 point libre d'abscisse entière dans le repère de la droite ox
   Objet libre S6, paramètre: 2
```

Sur un segment, le paramètre va de 0 (première extrémité) à 1. Sur un cercle, c'est un angle en radians.

```geoplan
B1 image de B par la rotation de centre A et d'angle 80 (degré)
arc arc d'origine B et d'extrémité B1 sur un cercle de centre A
M point libre sur l'arc arc
   Objet libre M, paramètre: 0.5
cad cadre de diagonale [AC]
N point libre dans le cadre cad
   Objet libre N, paramètres: 0.5, 0.5
```

## Points construits

```geoplan
M point de coordonnées (a,2a+1) dans le repère Roxy
N point d'abscisse 1/3 dans le repère (AB)
P sur demi-droite [AC), distance à l'origine 2 (unité Uoxy)
Q point sur le cercle k, angle /ox: 60 (degré)
I milieu du segment [AB]
H projeté orthogonal de C sur (AB)
K projeté de C sur (AB) parallèlement à (AD)
G centre de gravité du triangle ABC
O centre du cercle circonscrit au triangle ABC
J centre du cercle inscrit dans le triangle ABC
U orthocentre du triangle ABC
V centre du cercle k2
W barycentre de (A,1) (B,2) (C,a)
```

`point d'abscisse t dans le repère (AB)` : A pour t=0, B pour t=1.

## Intersections

```geoplan
Droite (CD)
I point d'intersection des droites d et (CD)
M1 point d'intersection 1 de la droite d et du cercle k
M2 point d'intersection 2 de la droite d et du cercle k
N1 point d'intersection 1 des cercles k et k2
N2 point d'intersection 2 des cercles k et k2
c3 cercle de centre D passant par C
P point d'intersection des cercles k et c3 autre que C
Q point d'intersection de la droite (AC) et du cercle k autre que C
```

## Images par une transformation

Directement :

```geoplan
A1 image de A par la symétrie de centre C
A2 image de A par la symétrie d'axe (BC)
A3 image de A par la translation de vecteur vec(B,C)
A4 image de A par la translation de vecteur 2vec(i)+vec(j)
A5 image de A par la translation transformant B en C
A6 image de A par l'homothétie de centre C et de rapport 1/2
A7 image de A par la rotation de centre C et d'angle 60 (degré)
A8 image de A par la rotation de centre C et d'angle pi/3 (radian)
A9 image de A dans la similitude (centre C angle 45 (degré) rapport 2)
I milieu du segment [AB]
B1 image de C par l'homothétie de centre A transformant B en I
B2 image de C dans la similitude de centre A transformant B en D
B3 image de A par la rotation de centre C et d'angle DAB
```

Dans une homothétie `transformant B en I`, le centre, B et I doivent être alignés.

Ou en nommant la transformation, pour l'appliquer à plusieurs objets :

```geoplan
s symétrie de centre A
s1 symétrie d'axe (BC)
t translation de vecteur vec(A,B)
t1 translation transformant A en B
r rotation de centre A et d'angle 90 (degré)
r1 rotation de centre A et d'angle BAC
h homothétie de centre A et de rapport 1.5
I milieu du segment [AB]
h1 homothétie de centre A transformant B en I
q similitude centre A angle 30 (degré) rapport 2
q1 similitude de centre A transformant B en C
g composée: r suivie de t
C1 image de C par la transformation g
d1 image de la droite d par la transformation r
c1 image du cercle k par la transformation h
```

## Droites, demi-droites, segments

`Droite`, `Demi-droite` et `Segment`, avec une majuscule, créent et dessinent la ligne ; on la désigne ensuite par `(AB)`, `[AB)` ou `[AB]`.

```geoplan
Droite (AC)
Demi-droite [AB)
Segment [AB]
d1 droite (AD)
d2 demi-droite d'origine A passant par D
s segment [AD]
d3 droite parallèle à (AB) passant par C
d4 droite perpendiculaire à (AB) passant par C
d5 médiatrice du segment [AB]
d6 bissectrice de l'angle BAC
d7 droite passant par C et de coefficient directeur a (repère Roxy)
d8 droite d'équation Y=2X-1 (repère Roxy)
d9 droite d'équation X=a (repère Roxy)
e droite munie du repère (A,vec(i)) graduation 1
```

Dans une équation, `X` et `Y` sont en majuscules.

## Cercles et arcs

```geoplan
c1 cercle de centre A passant par B
c2 cercle de centre A et de rayon a (unité Uoxy)
c3 cercle de centre A et de rayon BC/2 (unité Uoxy)
c4 cercle circonscrit au triangle ABC
c5 cercle inscrit dans le triangle ABC
c6 cercle de diamètre [AB]
c7 cercle de centre C tangent à (AB)
e1 demi-cercle d'origine A et d'extrémité B
Q point sur le cercle k, angle /ox: 100 (degré)
e2 arc d'origine C et d'extrémité Q sur le cercle k
e3 arc d'origine C et d'extrémité Q sur un cercle de centre A
```

Un arc tourne dans le sens direct, de l'origine vers l'extrémité. Ses deux extrémités doivent être sur le cercle (à égale distance du centre), sinon il n'existe pas.

## Polygones, rectangles, demi-plans

```geoplan
T polygone ABC
P polygone régulier à n sommets de centre A passant par D
R rectangle de diagonale [AC]
R1 rectangle de 2 sur a en (1,0) (repère Roxy)
E demi-plan ouvert limité par la droite d et contenant C
E1 demi-plan d'inéquation Y<2X+1 dans le repère Roxy
```

Tracer les côtés d'un polygone se fait avec `polygone` : inutile d'ajouter les segments.

## Variables et calculs

```geoplan
b réel libre de [-2,4]
   Objet libre b, paramètre: 1
m entier libre de [1,10]
   Objet libre m, paramètre: 4
u réel libre
   Objet libre u, paramètre: 0.5
s = a^2+3b
L longueur du segment [AB] (unité de longueur Uoxy)
S aire du triangle ABC (unité de longueur Uoxy)
D1 distance du point C à la droite d (unité de longueur Uoxy)
R rayon de k2 (unité de longueur Uoxy)
an mesure de l'angle géométrique BAC en degré
an2 mesure de l'angle de vecteurs (vec(A,B),vec(A,C)) en radian
p produit scalaire vec(A,B).vec(A,C) (unité de longueur Uoxy)
m1 coefficient directeur de la droite d (repère Roxy)
xC abscisse de C (repère Roxy)
yC ordonnée de C (repère Roxy)
q = AB/AC
```

## Fonctions, suites, courbes

```geoplan
g fonction: x|->a*sin(x)+1
g2 fonction: (x,y)|->x^2+y^2
Cg graphe de g sur [-6,6] (300 points, repère Roxy)
   Objet dessinable Cg, particularités: bleu, points liés
C1 courbe définie par Y=X^3-X, X décrivant [-2,2] (200 points, repère Roxy)
   Objet dessinable C1, particularités: vert foncé, points liés
C2 courbe paramétrée par X=2cos(t), Y=sin(2t), t décrivant [0,2pi] (300 points, repère Roxy)
   Objet dessinable C2, particularités: rouge, points liés
C3 courbe en polaires: rho=1+cos(t), t décrivant [0,2pi] (300 points, repère Roxy)
   Objet dessinable C3, particularités: rose foncé, points liés
```

Sans `points liés`, une courbe reste une suite de points séparés.

```geoplan
u suite définie à partir de 0 par u(n)=0.5u(n-1)+2 et le premier terme 1
v suite définie à partir de 0 par v(n)=v(n-1)+v(n-2) et les premiers termes 1 et 1
w suite définie à partir de 1 par w(n)=1/n
G graphe de la suite u sur [0,10] (repère Roxy)
un = u(n)
```

Lieu du point `I` quand le point libre `M` (le pilote) parcourt son support :

```geoplan
M point libre sur le cercle k
   Objet libre M, paramètre: 1
I milieu du segment [BM]
L lieu du point I, pilote M (300 points)
   Objet dessinable L, particularités: rouge, points liés
```

## Repères et vecteurs

```geoplan
R repère (o,vec(i),0.1vec(j)) (graduations: 1,10)
   Objet dessinable R, particularités: avec marques numériques
vec(u) (2,1) (repère Roxy)
vec(v) = 2vec(u)-vec(A,B)
M image de A par la translation de vecteur vec(u)
```

Pour des axes ordinaires, il suffit de dessiner `Roxy` (voir SKILL.md). Géoplace ne dessine pas les vecteurs : créer une flèche avec des segments si elle est nécessaire.

## Affichages

```geoplan
L longueur du segment [AB] (unité de longueur Uoxy)
Hauteur de la zone des affichages: 130
A0 affichage du scalaire L (2 décimales)
   Position de l'affichage A0: (10,4)
A1 affichage de la longueur du segment [AB] (unité de longueur Uoxy) (2 décimales)
   Position de l'affichage A1: (10,24)
A2 affichage des coordonnées du point C (repère Roxy) (2 décimales)
   Position de l'affichage A2: (10,44)
A3 affichage de l'équation réduite de la droite d (repère Roxy) (2 décimales)
   Position de l'affichage A3: (10,64)
A4 affichage d'une mesure (en degré) de l'angle BAC (1 décimales)
   Position de l'affichage A4: (10,84)
A5 affichage de l'aire du triangle ABC (unité de longueur Uoxy) (2 décimales)
   Position de l'affichage A5: (10,104)
A6 affichage du texte: $gPérimètre$m : val(AB+BC+CA,2) cm
   Position de l'affichage A6: (300,4)
A7 affichage d'une équation de la droite d (repère Roxy) (2 décimales)
   Position de l'affichage A7: (300,24)
```

## Curseurs

Un curseur se pose sur une variable libre dans un intervalle ; l'intervalle est celui de la variable.

```geoplan
b réel libre de [-3,3]
   Objet libre b, paramètre: 1
Hauteur de la zone des affichages: 72
   Curseur de b: (10,4), pas 0.1, longueur 300
   Curseur de a: (10,26), pas 0.5
   Curseur de n: (10,48)
```

## Commandes au clavier

L'élève appuie sur la touche indiquée. `dessin en bloc` montre ou cache les objets, d'un coup. Le délai d'une répétition est d'au moins 50 ms.

```geoplan
Segment [AC]
m médiatrice du segment [AB]
   Objet dessinable m, particularités: rouge, non dessiné
M point libre sur le cercle k
   Objet libre M, paramètre: 1
Cm0 (touche S) dessin en bloc de m
Cm1 (touche ESPACE) dessin par étapes de m, [AC]
Cm2 (touche T) garder la trace de M
Cm3 (touche Q) quitter un mode trace
Cm4 (touche P) sélection de a pour pilotage au clavier
Cm5 (touche 0) valeur(s) de 0 affectée(s) à a
Cm6 (touche H) affectation aléatoire de A, B
Cm7 (touche I) valeur(s) de a+0.05 affectée(s) à a
Cm8 (touche R) répéter 50 fois: Cm7 (délai 50 ms)
Cm9 (touche Z) zoom sur le point A, rapport 2
```

## Réglages de la figure

```geoplan
A la place de A, afficher: \A_1\
Couleur du fond: couleur RVB(255,255,240)
Objet libre actif au clavier: a
Pas de pilotage au clavier de a: 0.1 (modifiable)
Objets libres bloqués: B, D
Angles en degrés par défaut
Noms des points non affichés
Démarrer en affichant le commentaire
```
