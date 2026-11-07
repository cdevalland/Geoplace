{Copyright Association pour l'Innovation Didactique
contributeur : Philippe Sérès 
http://www.aid-creem.org

Ce logiciel, appelé Geoplan/Geospace, est un programme informatique servant à la géométrie interactive.

Ce logiciel est régi par la licence CeCILL soumise au droit français et
respectant les principes de diffusion des logiciels libres. Vous pouvez
utiliser, modifier et/ou redistribuer ce programme sous les conditions
de la licence CeCILL telle que diffusée par le CEA, le CNRS et l'INRIA 
sur le site "http://www.cecill.info".

En contrepartie de l'accessibilité au code source et des droits de copie,
de modification et de redistribution accordés par cette licence, il n'est
offert aux utilisateurs qu'une garantie limitée.  Pour les mêmes raisons,
seule une responsabilité restreinte pèse sur l'auteur du programme,  le
titulaire des droits patrimoniaux et les concédants successifs.

A cet égard  l'attention de l'utilisateur est attirée sur les risques
associés au chargement,  à l'utilisation,  à la modification et/ou au
développement et à la reproduction du logiciel par l'utilisateur étant 
donné sa spécificité de logiciel libre, qui peut le rendre complexe à 
manipuler et qui le réserve donc à des développeurs et des professionnels
avertis possédant  des  connaissances  informatiques approfondies.  Les
utilisateurs sont donc invités à charger  et  tester  l'adéquation  du
logiciel à leurs besoins dans des conditions permettant d'assurer la
sécurité de leurs systèmes et ou de leurs données et, plus généralement, 
à l'utiliser et l'exploiter dans les mêmes conditions de sécurité. 

Le fait que vous puissiez accéder à cet en-tête signifie que vous avez 
pris connaissance de la licence CeCILL, et que vous en avez accepté les
termes.}
{version du 13-12-2002 MLH, PS}
{*******************************************
 ***  TABLE DE CHAINES POUR LES RAPPELS  ***
 *******************************************}
Unit GPchainesFrancais;
interface
Uses GCconst,GPconst;
Function ChaineSelonNumeroFrancais(NumeroPhrase:word):string;

implementation
Function ChaineSelonNumeroFrancais(NumeroPhrase:word):string;
var P:string;
BEGIN
Case NumeroPhrase of
  {Une phrase par langue pour Figure Geoplan}
	phrFigureGeoplanFrancais:P:='Figure Géoplan';
  phrFigureGeoplanAnglais:P:='Geoplan figure (English)';
  phrFigureGeoplanAllemand:P:='Geoplan Figur (Deutsch)';
  phrFigureGeoplanItalien:P:='Geoplan Figura (Italiano)';
	phrFigureGeoplanEspagnol:P:='Figura Geoplan (Español)';
{Ces deux là sont placées au début de la table car elle peuvent contenir un signe =}
	phrGrosAlias:P:='A la place de #1, afficher en grand: #2';
	phralias:P:='A la place de #1, afficher: #2';

	phrRapPointLibre:P:='#1 point libre';
	phrRapPointMobileSurSegment:P:='#2 point libre sur le segment #1';
	phrRapPointMobileSurDroite:P:='#2 point libre sur la droite #1';
	phrRapPointMobileSurCercle:P:='#2 point libre sur le cercle #1';
	phrRapPointMobileDansCadre:P:='#2 point libre dans le cadre #1';
	phrRapPointACoordEntieres:P:='#2 point libre à coordonnées entières (repère #1)';
	phrRapPointMobileSurDemiDroite:P:='#2 point libre sur la demi-droite #1';
	phrRapPointMobileSurArc:P:='#2 point libre sur l''arc #1';
	phrRapPointaAbscisseEntiere:P:='#2 point à abscisse entière sur #1';{compatible GeoplanW}
  phrRapBisPointaAbscisseEntiere:P:='#2 point libre d''abscisse entière dans le repère de la droite #1';
	phrRapPointRepereSurCercleUL:P:='#4 point sur le cercle #2, angle /ox: #3 (#1) (unité de longueur #5)';
	phrRapPointRepereSurCercle:P:='#4 point sur le cercle #2, angle /ox: #3 (#1)';
	phrRapPointRepereDroiteUL:P:='#3 point d''abscisse #2 dans le repère #1 (unité de longueur #4)';
	phrRapPointRepereDroite:P:='#3 point d''abscisse #2 dans le repère #1';
	phrRapPointReperePlanUL:P:='#4 point de coordonnées (#2,#3) dans le repère #1 (unité de longueur #5)';
	phrRapPointReperePlan:P:='#4 point de coordonnées (#2,#3) dans le repère #1';
	phrRapPointSurDemiDroite:P:='#4 sur demi-droite #2, distance à l''origine #3 (unité #1)';
	phrRapMilieu:P:='#2 milieu du segment #1';

	phrRapPointInterDroites:P:='#3 point d''intersection des droites #1 et #2';
	phrRapUnPointInterDroiteCercle:P:='#4 point d''intersection #1 de la droite #2 et du cercle #3';
	phrRapUnPointInterDeuxCercles:P:='#4 point d''intersection #1 des cercles #2 et #3';
	phrRapPointInterDroiteCercleAutre:P:='#4 point d''intersection de la droite #1 et du cercle #2 autre que #3';
	phrRapPointInterDeuxCerclesAutre:P:='#4 point d''intersection des cercles #1 et #2 autre que #3';

	phrRapCentreDeGravite:P:='#2 centre de gravité du triangle #1';
	phrRapCentreDuCercleCirconscrit:P:='#2 centre du cercle circonscrit au triangle #1';
	phrRapCentreDuCercleInscrit:P:='#2 centre du cercle inscrit dans le triangle #1';
	phrRapOrthocentre:P:='#2 orthocentre du triangle #1';
	phrRapCentreCercle:P:='#2 centre du cercle #1';
	phrRapBarycentreUL:P:='#2 barycentre de #1 (unité de longueur #3)';
	phrRapBarycentre:P:='#2 barycentre de #1';

	phrRapPointImageParTransformationPredefinie:P:='#3 image de #2 par la transformation #1';
	phrRapPointImageParTranslationUL:P:='#3 image de #2 par la translation de vecteur #1 (unité de longueur #4)';
	phrRapPointImageParTranslation:P:='#3 image de #2 par la translation de vecteur #1';
	phrRapPointImageParSymetrieCentrale:P:='#3 image de #2 par la symétrie de centre #1';
	phrRapPointImageParSymetrieAxiale:P:='#3 image de #2 par la symétrie d''axe #1';
	phrRapPointImageParProjectionOrthogonale:P:='#3 projeté orthogonal de #2 sur #1';
	phrRapPointImageParHomothetieDeRapportDonneUL:P:='#4 image de #3 par l''homothétie de centre #1 et de rapport #2 (unité de longueur #5)';
	phrRapPointImageParHomothetieDeRapportDonne:P:='#4 image de #3 par l''homothétie de centre #1 et de rapport #2';
	phrRapPointImageParHomothetieDonneePar2Points:P:='#5 image de #4 par l''homothétie de centre #1 transformant #2 en #3';
	phrRapBisPointImageParHomothetieDonneePar2Points:P:='#5 image de #4 par l''homothétie de centre #1 telle que #2 donne #3';
	phrRapPointImageParRotationAngleMesureUL:P:='#5 image de #4 par la rotation de centre #2 et d''angle #3 (#1) (unité de longueur #6)';
	phrRapPointImageParRotationAngleMesure:P:='#5 image de #4 par la rotation de centre #2 et d''angle #3 (#1)';
	phrRapPointImageParRotationAngleTroisPoints:P:='#4 image de #3 par la rotation de centre #1 et d''angle #2';
	phrRapParSimilitudeCentreAngleRapportUL:P:='#6 image de #5 dans la similitude (centre #2 angle #3 (#1) rapport #4 (unité de longueur #7))';
	phrRapParSimilitudeCentreAngleRapport:P:='#6 image de #5 dans la similitude (centre #2 angle #3 (#1) rapport #4)';
	phrRapParSimilitudeCentrePointImage:P:='#5 image de #4 dans la similitude de centre #1 transformant #2 en #3';
	phrRapParTranslationPointImage:P:='#4 image de #3 par la translation transformant #1 en #2';
	phrRapParProjectionSurDroiteParallelementADroite:P:='#4 projeté de #3 sur #1 parallèlement à #2';

	phrRapSegment:P:='Segment #1';
	phrRapDemiDroite:P:='Demi-droite #1';
	phrRapDroite:P:='Droite #1';
	phrRapDroiteParallele:P:='#3 droite parallèle à #2 passant par #1';
	phrRapDroitePerpendiculaire:P:='#3 droite perpendiculaire à #2 passant par #1';
	phrRapDroiteCoeffDirecteurUL:P:='#4 droite passant par #2 et de coefficient directeur #3 (repère #1) (unité de longueur #5)';
	phrRapDroiteCoeffDirecteur:P:='#4 droite passant par #2 et de coefficient directeur #3 (repère #1)';
	phrRapBissectrice:P:='#2 bissectrice de l''angle #1';
	phrRapDroiteEquation:P:='#3 droite d''équation #2 (repère #1)';
	phrRapMediatrice:P:='#2 médiatrice du segment #1';
	phrRapDroiteImage:P:='#3 image de la droite #1 par la transformation #2';
	phrRapDroiteEquationUL:P:='#3 droite d''équation #2 (repère #1) (unité de longueur #4)';
	phrRapDroiteAvecRepereUL:P:='#4 droite munie du repère (#1,#2) graduation #3 (unité de longueur #5)';
	phrRapDroiteAvecRepere:P:='#4 droite munie du repère (#1,#2) graduation #3';
	phrRapDroiteNommeeDeuxPoints:P:='#2 droite (#1)';
  phrRapDemiDroiteNommee:P:='#3 demi-droite d''origine #1 passant par #2';
  phrRapSegmentNomme:P:='#2 segment [#1]';

	phrRapCercleCentrePoint:P:='#3 cercle de centre #1 passant par #2';
	phrRapCercleCirconscrit:P:='#2 cercle circonscrit au triangle #1';
	phrRapCercleInscrit:P:='#2 cercle inscrit dans le triangle #1';
	phrRapCercleCentreTangente:P:='#3 cercle de centre #1 tangent à #2';
	phrRapCercleDiametre:P:='#2 cercle de diamètre #1';
	phrRapCercleCentreRayon:P:='#4 cercle de centre #2 et de rayon #3 (unité #1)';
	phrRapCercleImage:P:='#3 image du cercle #1 par la transformation #2';

	phrRapArcDemiCercle:P:='#3 demi-cercle d''origine #1 et d''extrémité #2';
	phrRapArcDefiniParCentre:P:='#4 arc d''origine #2 et d''extrémité #3 sur un cercle de centre #1';
	phrRapArcDefiniParCercle:P:='#4 arc d''origine #2 et d''extrémité #3 sur le cercle #1';

	phrRapPolygoneDefiniParSommets:P:='#2 polygone #1';
	phrRapPolygoneRegulierUL:P:='#4 polygone régulier à #1 sommets de centre #2 passant par #3 (unité de longueur #5)';
	phrRapPolygoneRegulier:P:='#4 polygone régulier à #1 sommets de centre #2 passant par #3';

	phrRapRectangleDonneParDiagonale:P:='#2 rectangle de diagonale #1';
	phrRapRectangleDonneParCoordonneesUL:P:='#6 rectangle de #4 sur #5 en (#2,#3) (repère #1) (unité de longueur #7)';
	phrRapRectangleDonneParCoordonnees:P:='#6 rectangle de #4 sur #5 en (#2,#3) (repère #1)';

	phrRapLieuUL:P:='#4 lieu du point #2, pilote #1 (#3 points) (unité de longueur #5)';
	phrRapLieu:P:='#4 lieu du point #2, pilote #1 (#3 points)';
	phrRapCourbeGrapheUL:P:='#5 graphe de #2 sur [#3] (#4 points, repère #1) (unité de longueur #6)';
	phrRapCourbeGraphe:P:='#5 graphe de #2 sur [#3] (#4 points, repère #1)';
  phrRapCourbeGrapheULSansDecoupage:P:='#4 graphe de #2 sur [#3] (repère #1) (unité de longueur #5)';
	phrRapCourbeGrapheSansDecoupage:P:='#4 graphe de #2 sur [#3] (repère #1)';
	phrRapGrapheExpressionUL:P:='#5 courbe définie par Y=#2, X décrivant [#3] (#4 points, repère #1) (unité de longueur #6)';
	phrRapGrapheExpression:P:='#5 courbe définie par Y=#2, X décrivant [#3] (#4 points, repère #1)';
	phrRapCourbeParametreeUL:P:='#7 courbe paramétrée par X=#3, Y=#4, #2 décrivant [#5] (#6 points, repère #1) (unité de longueur #8)';
	phrRapCourbeParametree:P:='#7 courbe paramétrée par X=#3, Y=#4, #2 décrivant [#5] (#6 points, repère #1)';
	phrRapPolaireUL:P:='#6 courbe en polaires: rho=#3, #2 décrivant [#4] (#5 points, repère #1) (unité de longueur #7)';
	phrRapPolaire:P:='#6 courbe en polaires: rho=#3, #2 décrivant [#4] (#5 points, repère #1)';
	phrRapGrapheSuiteUL:P:='#4 graphe de la suite #2 sur [#3] (repère #1) (unité de longueur #5)';
	phrRapGrapheSuite:P:='#4 graphe de la suite #2 sur [#3] (repère #1)';

	phrRapTranslationUL:P:='#2 translation de vecteur #1 (unité de longueur #3)';
	phrRapTranslation:P:='#2 translation de vecteur #1';
	phrRapComposee:P:='#3 composée: #1 suivie de #2';
	phrRapSymetrieCentrale:P:='#2 symétrie de centre #1';
	phrRapSymetrieAxiale:P:='#2 symétrie d''axe #1';
	phrRapHomothetieDefinieParRapportUL:P:='#3 homothétie de centre #1 et de rapport #2 (unité de longueur #4)';
	phrRapHomothetieDefinieParRapport:P:='#3 homothétie de centre #1 et de rapport #2';
	phrRapHomothetieDefinieParImage:P:='#4 homothétie de centre #1 transformant #2 en #3';
	phrRapRotAngleNumUL:P:='#4 rotation de centre #2 et d''angle #3 (#1) (unité de longueur #5)';
	phrRapRotAngleNum:P:='#4 rotation de centre #2 et d''angle #3 (#1)';
	phrRapRotAngle3Points:P:='#3 rotation de centre #1 et d''angle #2';
	phrRapSimilitudeCentreAngleRapportUL:P:='#5 similitude centre #2 angle #3 (#1) rapport #4 (unité de longueur #6)';
	phrRapSimilitudeCentreAngleRapport:P:='#5 similitude centre #2 angle #3 (#1) rapport #4';
	phrRapSimilitudeCentrePointImage:P:='#4 similitude de centre #1 transformant #2 en #3';
	phrRapTranslationPointImage:P:='#3 translation transformant #1 en #2';

	phrRapComDessin:P:='#3 (touche #2) dessin en bloc de #1';
	phrRapComDessinParEtapes:P:='#3 (touche #2) dessin par étapes de #1';
	phrRapComAleatoire:P:='#3 (touche #2) affectation aléatoire de #1';
	phrRapComPosition:P:='#3 (touche #2) position mémorisée de #1';
	phrRapComTrace:P:='#3 (touche #2) garder la trace de #1';
	phrRapComTraceALaDemande:P:='#3 (touche #2) garder à la demande la trace de #1';
	phrRapComSelection:P:='#3 (touche #2) sélection de #1 pour pilotage au clavier';
	phrRapComAffectation:P:='#4 (touche #3) valeur(s) de #2 affectée(s) à #1';
	phrRapComZoomSurPointUL:P:='#4 (touche #3) zoom sur le point #1, rapport #2 (unité de longueur #5)';
	phrRapComZoomSurPoint:P:='#4 (touche #3) zoom sur le point #1, rapport #2';
	phrRapComRepetitionUL:P:='#5 (touche #4) répéter #2 fois: #1 (délai #3 ms) (unité de longueur #6)';
	phrRapComRepetition:P:='#5 (touche #4) répéter #2 fois: #1 (délai #3 ms)';
	phrRapComNettoyageTraces:P:='#2 (touche #1) quitter un mode trace';
	phrRapComCreationIterative:P:='#5 (touche #4) itération: #1 en remplaçant #2 respectivement par #3';
  phrRapComTableauDeValeurs:P:='#6 (touche #5) tableau de #1 à partir de #2 (pas #3) (#4 lignes)';

	phrRapRepereUL:P:='#6 repère (#1,#2,#3) (graduations: #4,#5) (unité de longueur #7)';
	phrRapRepere:P:='#6 repère (#1,#2,#3) (graduations: #4,#5)';
	phrRapCadre:P:='#2 cadre de diagonale #1';
	phrRapUniteDeLongueurUL:P:='#2 unité de longueur (vecteur unitaire #1) (unité de longueur #3)';
	phrRapUniteDeLongueur:P:='#2 unité de longueur (vecteur unitaire #1)';
	phrRapVecteurRepere:P:='#4 (#2,#3) (repère #1)';
	phrRapFonction3varUL:P:='#5 fonction:(#1,#2,#3)|->#4 (unité de longueur #6)';
	phrRapFonction3var:P:='#5 fonction: (#1,#2,#3)|->#4';
	phrRapFonction2varUL:P:='#4 fonction:(#1,#2)|->#3 (unité de longueur #5)';
	phrRapFonction2var:P:='#4 fonction: (#1,#2)|->#3';
	phrRapFonctionUL:P:='#3 fonction:#1|->#2 (unité de longueur #4)';
	phrRapFonction:P:='#3 fonction: #1|->#2';
  phrRapFonctionDefinieParValeurs:P:='#2 fonction définie par valeurs (#1 interpolation)';

	phrRapDemiPlanDroitePoint:P:='#4 demi-plan #1 limité par la droite #2 et contenant #3';
	phrRapDemiPlanInequationUL:P:='#3 demi-plan d''inéquation #2 dans le repère #1 (unité de longueur #4)';
	phrRapDemiPlanInequation:P:='#3 demi-plan d''inéquation #2 dans le repère #1';

	phrRapCalCoefficientDirecteur:P:='#3 coefficient directeur de la droite #2 (repère #1)';
	phrRapCalLongueurSegment:P:='#3 longueur du segment #2 (unité de longueur #1)';
	phrRapCalDistancePointDroite:P:='#4 distance du point #2 à la droite #3 (unité de longueur #1)';
	phrRapCalRayonCercle:P:='#3 rayon de #2 (unité de longueur #1)';
	phrRapCalAngleVecteursUL:P:='#4 mesure de l''angle de vecteurs (#2,#3) en #1 (unité de longueur #5)';
	phrrapCalAngleVecteurs:P:='#4 mesure de l''angle de vecteurs (#2,#3) en #1';
	phrRapCalAngleGeometrique:P:='#3 mesure de l''angle géométrique #2 en #1';
	phrRapCalProduitScalaire:P:='#4 produit scalaire #2.#3 (unité de longueur #1)';
	phrRapCalAireTriangle:P:='#3 aire du triangle #2 (unité de longueur #1)';
	phrRapCalAbscissePointSurDroite:P:='#3 abscisse de #1 dans le repère #2';
	phrRapCalAbscissePointOuVecteurUL:P:='#3 abscisse de #2 (repère #1) (unité de longueur #4)';
	phrRapCalAbscissePointOuVecteur:P:='#3 abscisse de #2 (repère #1)';
	phrRapCalOrdonneePointOuVecteurUL:P:='#3 ordonnée de #2 (repère #1) (unité de longueur #4)';
	phrRapCalOrdonneePointOuVecteur:P:='#3 ordonnée de #2 (repère #1)';

	phrRapVariableEntiereUL:P:='#2 entier libre de [#1] (unité de longueur #3)';
	phrRapVariableEntiere:P:='#2 entier libre de [#1]';
	phrRapVariableReelleUL:P:='#2 réel libre de [#1] (unité de longueur #3)';
	phrRapVariableReelle:P:='#2 réel libre de [#1]';
	phrRapVariableEntiereLibre:P:='#1 entier libre';
	phrRapVariableReelleLibre:P:='#1 réel libre';

	phrRapSuiteRecurrenteDordre2UL:P:='#5 suite définie à partir de #1 par #4 et les premiers termes #2 et #3 (unité de longueur #6)';
	phrRapSuiteRecurrenteDordre2:P:='#5 suite définie à partir de #1 par #4 et les premiers termes #2 et #3';
	phrRapSuiteRecurrenteDordre1UL:P:='#4 suite définie à partir de #1 par #3 et le premier terme #2 (unité de longueur #5)';
	phrRapSuiteRecurrenteDordre1:P:='#4 suite définie à partir de #1 par #3 et le premier terme #2';
	phrRapSuiteNonRecurrenteUL:P:='#3 suite définie à partir de #1 par #2 (unité de longueur #4)';
	phrRapSuiteNonRecurrente:P:='#3 suite définie à partir de #1 par #2';
  phrRapIndicePremierNul:P:='#2 indice du premier terme nul de la suite #1';

	phrRapAffichageScalaireDejaDefini:P:='#3 affichage du scalaire #1 (#2 décimales)';
	phrRapAffichageCoordonneesPoint:P:='#4 affichage des coordonnées du point #2 (repère #1) (#3 décimales)';
	phrRapAffichageEquationDeDroite:P:='#4 affichage d''une équation de la droite #2 (repère #1) (#3 décimales)';
	phrRapAffichageEquationDeDroiteReduite:P:='#4 affichage de l''équation réduite de la droite #2 (repère #1) (#3 décimales)';
  phrRapAffichageLongueurSegment:P:='#4 affichage de la longueur du segment #2 (unité de longueur #1) (#3 décimales)';
  phrRapAffichageAireTriangle:P:='#4 affichage de l''aire du triangle #2 (unité de longueur #1) (#3 décimales)';
  phrRapAffichageAngleGeometrique:P:='#4 affichage d''une mesure (en #1) de l''angle #2 (#3 décimales)';
  phrRapAffichageTexte:P:='#2 affichage du texte: #1';

	phrRapVecteurRepereUL:P:='#4 (#2,#3) (repère #1) (unité de longueur #5)';
	phrRapCalculAlgebriqueUL:P:='#2 = #1 (unité de longueur #3)';
	phrRapCalculAlgebrique:P:='#2 = #1';

	phrRapPointo:P:='#1 origine du repère #2';
	phrRapDroiteox:P:='#1 droite portant l''axe des abscisses de #2';
	phrRapDroiteoy:P:='#1 droite portant l''axe des ordonnées de #2';
	phrRapRepereoxy:P:='#1 repère orthonormal';
	phrRapVecteuri:P:='#1 premier vecteur de base de #2';
	phrRapVecteurj:P:='#1 second vecteur de base de #2';
	phrRapUnite:P:='#1 unité de longueur liée au repère #2';
	phrRapTime:P:='#1 représente l''heure (en secondes)';
	phrRapIndisponible:P:='(*) interdit de pilotage';
	phrRapNonValide:P:='xx objet actuellement non valide';
	phrRapTitre:P:=' : Rappel des objets'; {inutilisé?}

	phrRapPointDonne:P:='#1 point donné';
	phrRapDroiteDonnee:P:='#1 droite donnée';
  phrRapDemiDroiteDonnee:P:='#1 demi-droite donnée';
	phrRapCercleDonne:P:='#1 cercle donné';
  phrRapArcDonne:P:='#1 arc donné';
	phrRapReelDonne:P:='#1 réel donné';
	phrRapVecteurDonne:P:='#1 vecteur donné';
	phrRapRepereDonne:P:='#1 repère donné';
	phrRapUniteDeLongueurDonnee:P:='#1 unité de longueur donnée';
  phrRapBisUniteDeLongueurDonnee:P:='#1 unité de longueur donné';
	phrRapTransformationDonnee:P:='#1 transformation donnée';
  phrRapFonctionDonnee:P:='#1 fonction donnée';
  phrRapSuiteDonnee:P:='#1 suite donnée';
  phrRapVariableMuette:P:='#1 variable muette';
  phrRapFonction2VariablesDonnee:P:='#1 fonction à 2 variables donnée';
  phrRapFonction3VariablesDonnee:P:='#1 fonction à 3 variables donnée';
  phrRapSegmentDonne:P:='#1 segment donné';

	phrObjetLibre1param:P:='Objet libre #1, paramètre: #2';
	phrObjetLibre2param:P:='Objet libre #1, paramètres: #2, #3';
	phrObjetLibrevaleur:P:='Objet libre #1, valeur: #2';
  phrObjetDessinable:P:='Objet dessinable #1, particularités: #2';
	phrBisObjetDessine:P:='Dessin de #1: #2';
  phrPositionRoxy:P:='Position de Roxy: Xmin: #1, Xmax: #2, Ymax: #3';
	phrNumeroVersion:P:='Numéro de version: #1';
	phrLibreActif:P:='Objet libre actif au clavier: #1';
	phrHauteurZoneAffichage:P:='Hauteur de la zone des affichages: #1';
	phrObjetsLibresBloques:P:='Objets libres bloqués: #1';
	phrObjetsAccesInterdit:P:='Objets d''accès interdit: #1';
	phrObjetsProteges:P:='Objets protégés: #1';
	phrDessinLimite:P:='Dessins limités au cadre #1: #2';
	phrPilotageEnBoucle:P:='Pilotage en boucle pour: #1';
	phrNomDesPointsNonAffiches:P:='Noms des points non affichés';
	phrPositionDeLAffichage:P:='Position de l''affichage #1: (#2,#3)';
	phrParametresComPosition:P:='Paramètres pour #1: #2';
  phrSelectionTrace:P:='Sélection pour trace: #1';
	phrSuiteSelectionTrace:P:='Suite de la sélection pour trace: #1';
	phrCommentaire:P:='Commentaire';
	phrOptionsInterdites:P:='Options interdites: #1';
	phrPasDePilotage:P:='Pas de pilotage au clavier de #1: #2 (#3)';
	phrDelaiDeMiseAlheure:P:='Heure mise à jour toutes les #1 ms';
	phrRepereParDefaut:P:='Repère par défaut: #1';
	phrUniteDeLongueurParDefaut:P:='Unité de longueur par défaut: #1';
	phrAnglesEnDegresParDefaut:P:='Angles en degrés par défaut';
	phrChangementDeCadrageInterdit:P:='Changement de cadrage interdit';
	phrParametresImpression:P:='Paramètres d''impression : #1, #2 égale à #3 mm, limitée à #4';
	phrParametresCopieAjustee:P:='Paramètres de copie ajustée : #1, #2 égale à #3 mm, limitée à #4';
	phrLimiteImage:P:='Double cadre limitant l''image (impression ou copie) : (#1 , #2) >> (#3 , #4) par rapport à la fenêtre';
	phrParametresLimiteImage:P:='Paramètres du double cadre limitant l''image : #1, #2 égale à #3 mm';
  phrImportationActive:P:='Importation active';
	phrFinDeLaFigure:P:='Fin de la figure';
  phrValeursPour:P:='Valeurs pour #1: #2';
  phrPrefCopieImpression:P:='Préférences pour l''impression ou la copie ajustée :';
	phrLargeurParDefaut:P:='Unité de référence : #1 égale à #2 mm';
	phrCadreParDefaut:P:='Cadre limitant l''image : #1';
	phrTypeDeCopieParDefaut:P:='Type de copie : #1';

{Phrases liées aux prototypes}
	phrDebutDe:P:='Début de #1';
	phrFinDe:P:='Fin de #1';
	phrDescriptionInterface:P:='Description de l''interface';

{phrases programmeur devant être écrites initialement dans le texte
phrases inaccessibles par menu ou fichier de configuration
écrites la première fois "à la main';
puis mémorisées et intégrées dans l''état de la figure}
	phrProtegerSaufRedefinition:P:='Protéger #1 sauf d''une redéfinition';
	phrObjetsARappelLimite:P:='Objets protégés à rappel limité: #1';
	phrExportationInterdite:P:='Exportation interdite';
	phrPointLibreColle:P:='Le point #1 doit coller au point #2';
  phrCouleurDeFond:P:='Couleur du fond: #1';
{cette dernière phrase ne prend effet que si l''affichage
en gros caractères a été mis en service.
l'affichage est alors géant au lieu d''être simplement grand

les deux phrases ci-dessous prennent le pas sur le fichier de
configuration éventuellement utilisé}phrPrefInterdireCreationDesHS,
	phrInterdireCreationDesHS:P:='Interdire la création des objets non valides';
	phrAutoriserCreationDesHS:P:='Autoriser la création des objets non valides';

{phrase exécutée et mémorisée indépendamment de l'état de la figure au moment de
la sauvegarde et du fichier de configuration éventuellement utilisé}
 phrDemarrerAffichageEnGrosCaracteres:P:='Démarrer avec l''affichage en gros caractères';

{phrases mémorisées à exécution différée:
soit après le chargement et l'affichage de la figure
soit en sortie de l'éditeur de texte si le texte est pris
comme nouveau texte de la figure}
	phrDemarrerModeTrace:P:='Démarrer en mode trace';
	phrDemarrerModeTraceALaDemande:P:='Démarrer en mode trace à la demande';
	phrDemarrerExecuterCommande:P:='Démarrer en exécutant #1 fois la ou les commandes associées à la touche #2';
	phrDemarrerExecuterCommandeNom:P:='Démarrer en exécutant  #1 fois les commandes #2';
	phrDemarrerTempsActif:P:='Démarrer avec le temps actif';
	phrDemarrerEnAffichantLeCommentaire:P:='Démarrer en affichant le commentaire';
  phrPrototypePriveDeMenu:P:='Prototype non accessible par le menu';

{phrases utiles seulement en programmation hors GeoplanW}
	phrSupprimer:P:='Supprimer #1';
	phrAutoriserAcces:P:='Autoriser accès à #1';
	phrDeproteger:P:='Déprotéger #1';
	phrDebloquer:P:='Débloquer #1';
	phrRenommer:P:='Renommer #1: #2';
	phrAffecterVariableNumerique:P:='Affecter la variable numérique #1, valeur: #2';
	phrAffecterPointSurPoint:P:='Affecter le point libre #1, valeur: #2';
	phrAffecterPointparCoordonnees:P:='Affecter le point libre #1, coordonnées: (#2,#3) dans le repère #4';
	phrHistorique:P:='Historique';
	phrAutoriserPiloter:P:='Autoriser piloter #1';
	phrModeTrace:P:='Mode trace';
	phrModeTraceALaDemande:P:='Mode Trace à la demande';
	phrSortirModeTrace:P:='Sortir du mode Trace';
	phrAnnulerAnnuler:P:='Annuler Annuler';
	phrAnnuler:P:='Annuler';
	phrExecuterCommande:P:='Exécuter #1 fois la ou les commandes associées à la touche #2';
	phrExecuterCommandeNom:P:='Exécuter #1 fois les commandes #2';
	phrImportationInactive:P:='Importation inactive';
	phrChangementDeCadrageAutorise:P:='Changement de cadrage autorisé';
	phrDessiner:P:='Dessiner #1';
	phrGommer:P:='Gommer #1';
	phrAutoriserOptions:P:='Autoriser les options : #1';
	phrExportationAutorisee:P:='Exportation autorisée';
	phrTempsActif:P:='Temps actif';
	phrTempsInactif:P:='Temps inactif';
	phrNomDesPointsAffiches:P:='Noms des points affichés';
  phrSupprimerAntecedents:P:='Supprimer pour #1 les images de: #2';
  phrChangerDessin:P:='Changer le dessin de #1, particularités: #2';

{phrases pour fourniture de texte}
  phrTexteFigure:P:='Texte de la figure';
  phrLigneCreation:P:='Phrase de création de #1';
  phrLigneCreationAuDelaDe:P:='Phrases de création au-delà de #1';
  phrDernierLibreBouge:P:='Nom du dernier objet libre bougé';
	phrNomPilotableAuClavier:P:='Nom de l''objet pilotable au clavier';
  phrEnsembleReduit:P:='Ecriture simplifiée de l''ensemble #1';
	phrLigneRappel:P:='Phrase de rappel de #1';
  phrLigneRappelAuDelaDe:P:='Phrases de rappel au-delà de #1';
  phrLigneConditionAppartenance:P:='Condition pour que #1 appartienne à #2';

  MotBlanc:P:='blanc';
  MotNoir:P:='noir';
  MotGris:P:='gris';
  MotGrisFonce:P:='gris foncé';
  MotRose:P:='rose';
  MotRoseFonce:P:='rose foncé';
  MotRouge:P:='rouge';
  MotRougeFonce:P:='rouge foncé';
  MotCiel:P:='ciel';
  MotCielFonce:P:='ciel foncé';
  MotBleu:P:='bleu';
  MotBleuFonce:P:='bleu foncé';
  MotJaune:P:='jaune';
  MotJauneFonce:P:='jaune foncé';
  MotVert:P:='vert';
  MotVertFonce:P:='vert foncé';
  MotCouleurDuFond:P:='couleur du fond';
  MotMarqueNonDessinee:P:='marque non dessinée';
  MotNomNonDessine:P:='nom non dessiné';
  MotTirete:P:='tireté';
  MotTraitEpais:P:='trait épais';
  MotNonGradue:P:='non gradué';
  MotChiffre:P:='avec marques numériques';
  MotQuadrille:P:='avec quadrillage';
  MotPlein:P:='rempli avec la couleur du bord';
  MothHorizontal:P:='hachures horizontales';
  MothVertical:P:='hachures verticales';
  MothDiagonal:P:='hachures diagonales';
	MothDiagonalInverse:P:='hachures diagonales inverses';
  MotCroise:P:='hachures croisées';
  MotCroiseDiagonal:P:='hachures croisées en diagonales';
  MotNonDessine:P:='non dessiné';
  MotRempliCouleurFond:P:='rempli avec la couleur du fond';
  MotPointsLies:P:='points liés';
  MotEspace:P:='ESPACE';
  MotDegre:P:='degré';
  MotRadian:P:='radian';
  MotModifiable:P:='modifiable';
  MotNonModifiable:P:='non modifiable';
  MotRelatifFenetre:P:='/ fenêtre';
  MotRelatifArc:P:='/ arc';
  MotRelatifCercle:P:='/ cercle';
  MotRelatifSegment:P:='/ segment';
  MotRelatifRepereDemiDroite:P:='/ repère de la demi-droite';
  MotRelatifRoxy:P:='/ Roxy';
  MotEnBoucle:P:='en boucle';
  MotRelatifRepereDroite:P:='/ repère de la droite';
  MotOuvert:P:='ouvert';
  MotFerme:P:='fermé';
  MotDessine:P:='dessiné';
  MotPointsNonLies:P:='points non liés';
  MotPointsFins:P:='points fins';
  MotMarqueFine:P:='marque fine';
  MotMarqueEpaisse:P:='marque épaisse';
  MotNomAuDessus:P:='nom au-dessus';
  MotNomAuDessous:P:='nom au-dessous';
  MotNomAdroite:P:='nom à droite';
  MotNomAgauche:P:='nom à gauche';
  MotLargeurImage:P:='largeur de l''image';
  MotUniteUoxy:P:='unité de longueur Uoxy';
  MotNoirEtBlanc:P:='noir et blanc';
	MotCouleur:P:='couleur';
  MotFenetre:P:='la fenêtre';
  MotPoint:P:='point';
  MotDroite:P:='droite';
  MotDemiDroite:P:='demi-droite';
  MotSegment:P:='segment';
  MotCourbe:P:='courbe';
  MotCercle:P:='cercle';
  MotArc:P:='arc de cercle';
  MotRepere:P:='repère';
  MotNombreReel:P:='nombre réel';
  Motvecteur:P:='vecteur';
  MotFonction:P:='fonction';
  MotSuite:P:='suite';
  MotTransformation:P:='transformation';
  MotDemiPlan:P:='demi-plan';
  MotPolygone:P:='polygone';
  MotAirede:P:='Aire de ';
  MotAngle:P:='Angle ';
  MotAffichage:P:='affichage';
  MotAvec:P:='avec';
  MotSans:P:='sans';
  MotUniteDeLongueur:P:='unité de longueur';
  MotRectangle:P:='rectangle';
  MotCadre:P:='cadre';
  MotCommande:P:='commande';
  MotFonctionA2Variables:P:='fonction à 2 variables';
  MotFonctionA3Variables:P:='fonction à 3 variables';
  MotVectoriseCouleur:P:='vectorisée en couleur';{type de copie :}
  MotVectoriseNoirEtBlanc:P:='vectorisée en noir et blanc';{type de copie :}
  MotPointParPointCouleur:P:='point par point en couleur';{type de copie :}
  MotAucuneSousEntenduTouche:P:='aucune';

{*** TABLE DE CHAINES POUR LES MENUS ***
----------------------------------------}
  cm_Creer:P:='&Créer';
  	cm_Point:P:='&Point';
  		cm_PointMobile:P:='&Point libre';
  			cm_PointLibre:P:='Dans le &plan';
  			cm_PointACoordonneesEntieres:P:='A coordonnées &entières';
  			cm_PointDansCadre:P:='Dans un &cadre';
  			cm_PointMobileSurSegment:P:='Sur un &segment';
  			cm_PointMobileSurdemiDroite:P:='Sur une de&mi-droite';
				cm_PointMobileSurDroite:P:='Sur une &droite';
  			cm_PointMobileSurCercle:P:='Sur un ce&rcle';
  			cm_PointMobileSurArc:P:='Sur un &arc';
  			cm_PointaAbscisseEntiere:P:='A a&bscisse entière';
  		cm_PointRepere:P:='P&oint repéré';
  			cm_PointReperedansPlan:P:='Dans le &plan';
  			cm_PointRepereSurDroite:P:='Sur une &droite';
  			cm_PointRepereSurDemiDroite:P:='Sur une d&emi-droite';
  			cm_PointRepereSurCercle:P:='Sur un &cercle';
  		cm_InterDroites:P:='&Intersection 2 droites';
  		cm_InterDroiteCercle:P:='I&ntersection droite-cercle';
  			cm_InterDC2pts:P:='&2 points';
  			cm_InterDC1pt:P:='&Deuxième point';
  		cm_InterCercles:P:='In&tersection 2 cercles';
  			cm_InterCC2pts:P:='&2 points';
  			cm_InterCC1pt:P:='&Deuxième point';
  		cm_Milieu:P:='&Milieu';
  		cm_Centre:P:='&Centre (divers)';
  			cm_CentreDeGravite:P:='Centre de &gravité';
  			cm_CentreCercleInscrit:P:='Cercle &inscrit';
				cm_CentreCercleCirconscrit:P:='Cercle &circonscrit';
  			cm_Orthocentre:P:='&Orthocentre';
  			cm_CentreCerclePredefini:P:='Cercle &déjà créé';
  		cm_Barycentre:P:='&Barycentre';
  		cm_Transformes:P:='Point im&age par';
  			cm_ParPredefinie:P:='&Transformation déjà créée';
  			cm_ParSymetrieAxiale:P:='Symétrie &axiale';
  			cm_ParSymetrieCentrale:P:='Symétrie &centrale';
  			cm_ParTranslation:P:='Translation (&vecteur)';
  			cm_ParTranslationPointImage:P:='Tra&nslation (point-image)';
  			cm_ParRotAngleNum:P:='&Rotation (angle mesuré)';
  			cm_ParRotAngle3pt:P:='Rotation (angle &3 points)';
  			cm_ParHomRapport:P:='&Homothétie (centre-rapport)';
				cm_ParHomImage:P:='H&omothétie (centre-point-image)';
  			cm_ParSimilitudeCentreAngleRapport:P:='&Similitude (centre, angle, rapport)';
  			cm_ParSimilitudeCentrePointImage:P:='S&imilitude (centre, point, image)';
  			cm_ParProjection:P:='&Projection orthogonale';
  			cm_ParProjectionSurDroiteParallelementADroite:P:='Pro&jection sur droite parallèlement à droite';
  	cm_Ligne:P:='&Ligne';
  		cm_Droite:P:='&Droite(s)';
  			cm_Droites2pts:P:='Définies par &2 points';
  			cm_Parallele:P:='&Parallèle';
  			cm_Perpendiculaire:P:='P&erpendiculaire';
  			cm_Mediatrice:P:='&Médiatrice';
  			cm_Bissectrice:P:='&Bissectrice';
  			cm_DroiteImage:P:='&Image d''une droite';
  			cm_DroitePtCoef:P:='P&oint-coefficient directeur';
  			cm_DroiteEquation:P:='&Définie par une équation';
  			cm_DroiteAvecRepere:P:='M&unie d''un repère';
  			cm_DroiteNommeeDeuxPoints:P:='&Nommée définie par 2 points';
  		cm_DemiDroite:P:='De&mi-droite(s)';
  			cm_DemiDroites:P:='Définies par &2 points';
				cm_DemiDroiteNommee:P:='&Nommée définie par 2 points';
  		cm_segment:P:='&Segment(s)';
  			cm_Segments:P:='Définis par &2 points';
  			cm_segmentNomme:P:='&Nommé défini par 2 points';
  		cm_Cercle:P:='&Cercle';
  			cm_CerCentreRayon:P:='Défini par centre et &rayon';
  			cm_CerCentrePoint:P:='Défini par centre et un &point';
  			cm_CerCirconscrit:P:='&Circonscrit';
  			cm_CerInscrit:P:='&Inscrit';
  			cm_CerCentreTangente:P:='Défini par centre et une &tangente';
  			cm_CerDiametre:P:='Défini par un &diamètre';
  			cm_CerImage:P:='I&mage d''un cercle';
  		cm_Arc:P:='&Arc de cercle';
				cm_DemiCercle:P:='&Demi-cercle';
  			cm_ArcDefiniParCercle:P:='&Arc défini par extrémités et cercle';
  			cm_ArcDefiniParCentre:P:='A&rc défini par extrémités et centre';
  		cm_Courbe:P:='C&ourbe';
  			cm_CourbeLieu:P:='&Lieu d''un point';
  			cm_CourbeGraphe:P:='Graphe d''une &fonction déjà créée';
  			cm_grapheFonction:P:='&Graphe d''une fonction';
  			cm_courbeParametree:P:='&Courbe paramétrée';
  			cm_polaire:P:='Courbe en coordonnées &polaires';
  			cm_grapheSuite:P:='Graphe d''une &suite';
  		cm_PolygoneGP:P:='&Polygone';
  			cm_PolygoneParSommets:P:='&Polygone défini par ses sommets';
  			cm_PolygoneRegulier:P:='&Régulier avec centre et sommet';
  		cm_Rectangle:P:='&Rectangle';
  			cm_RectDiagonale:P:='Défini par une &diagonale';
  			cm_RectNumerique:P:='Défini par des &coordonnées';
  	cm_Transformation:P:='&Transformation';
  		cm_SymetrieAxiale:P:='Symétrie &axiale';
  		cm_SymetrieCentrale:P:='Symétrie &centrale';
			cm_Translation:P:='&Translation (vecteur)';
  		cm_TranslationPointImage:P:='Tra&nslation (point-image)';
  		cm_RotAngleNum:P:='&Rotation (Angle mesuré)';
  		cm_RotAngle3pt:P:='Rotation (angle &3 points)';
  		cm_HomothetieDefinieParRapport:P:='&Homothétie (centre-rapport)';
  		cm_HomothetieDefinieParImage:P:='H&omothétie (centre-point-image)';
  		cm_SimilitudeCentreAngleRapport:P:='&Similitude (centre, angle, rapport)';
  		cm_SimilitudeCentrePointImage:P:='S&imilitude (centre, point, image)';
  		cm_Composee:P:='Com&posée de 2 transformations';
  	cm_Numerique:P:='&Numérique';
  		cm_VariableEntiere:P:='Variable &entière libre dans un intervalle';
  		cm_VariableReelle:P:='Variable &réelle libre dans un intervalle';
			cm_VariableEntierelibre:P:='Variable e&ntière libre';
  		cm_VariableReelleLibre:P:='Variable r&éelle libre';
  		cm_CalculGeometrique:P:='Calcul &géométrique';
  			cm_CalLongueurSegment:P:='&Longueur d''un segment';
  			cm_CalRayonCercle:P:='&Rayon d''un cercle';
  			cm_CalCoefficientDirecteur:P:='&Coefficient directeur';
  			cm_CalAireTriangle:P:='Aire d''un &triangle';
  			cm_CalDistancePointDroite:P:='&Distance d''un point à une droite';
  			cm_CalProduitScalaire:P:='&Produit scalaire';
  			cm_CalAngleGeometrique:P:='Angle &géométrique';
  			cm_CalAngleVecteurs:P:='Angle de &vecteurs';
  			cm_CalAbscissePointSurDroite:P:='&Abscisse d''un point sur une droite';
  			cm_CalAbscissePointDansPlan:P:='A&bscisse d''un point dans le plan';
  			cm_CalOrdonneePointDansPlan:P:='&Ordonnée d''un point dans le plan';
  			cm_CalAbscisseVecteur:P:='Ab&scisse d''un vecteur';
  			cm_CalOrdonneeVecteur:P:='Ordo&nnée d''un vecteur';
  		cm_CalculAlgebrique:P:='Calcul &algébrique';
  		cm_fonction:P:='&Fonction numérique';
  			cm_FonctionNumerique:P:='A &1 variable';
  			cm_FonctionExpression2var:P:='A &2 variables';
  			cm_FonctionExpression3var:P:='A &3 variables';
    		cm_fonctionDefinieParValeurs:P:='Définie par &valeurs';
			cm_suiteNonRecurrente:P:='&Suite non récurrente';
			cm_suiteRecurrenteDordre1:P:='Suite récurrente d''ordre &1';
			cm_suiteRecurrenteDordre2:P:='Suite récurrente d''ordre &2';
			cm_indicePremierNul:P:='&Indice du premier terme nul d''une suite';
		cm_Repere:P:='&Repère';
		cm_UniteDeLongueur:P:='&Unité de longueur';
		cm_Vecteur:P:='&Vecteur';
			cm_Calculvectoriel:P:='&Expression vectorielle';
			cm_VecteurRepere:P:='Donné par ses &coordonnées';
		cm_demiPlan:P:='&Demi-plan';
			cm_DemiPlanDroitePoint:P:='Défini par &droite-point';
			cm_DemiPlanInequation:P:='Défini par &inéquation';
		cm_Cadre:P:='&Cadre';
		cm_Affichage:P:='&Affichage';
			cm_F9ScalaireDejaDefini:P:='&Variable numérique déjà définie';
			cm_F9CoordonneesPoint:P:='&Coordonnées d''un point';
			cm_F9EquationDroite:P:='&Equation d''une droite';
			cm_F9EquationReduite:P:='Equation &réduite d''une droite';
			cm_AffichageLongueurSegment:P:='&Longueur d''un segment';
			cm_AffichageAireTriangle:P:='&Aire d''un triangle';
			cm_AffichageAngleGeometrique:P:='&Mesure d''un angle géométrique';
			cm_affichageTexte:P:='&Texte';
		cm_Commande:P:='Co&mmande';
			cm_ComCreationIterative:P:='Création &itérative';
			cm_ComDessin:P:='&Dessin en bloc';
			cm_ComDessinParEtapes:P:='D&essin par étapes';
			cm_ComTrace:P:='&Trace';
			cm_ComAffectation:P:='&Affectations directes';
  		cm_ComPosition:P:='Affectations &mémorisées';
  		cm_ComAleatoire:P:='A&ffectations aléatoires';
			cm_ComZoomSurPoint:P:='&Zoom sur point';
  		cm_ComTraceALaDemande:P:='T&race à la demande';
  		cm_ComSelection:P:='Sé&lection pour pilotage au clavier';
  		cm_ComRepetition:P:='Ré&pétition de commandes';
  		cm_ComNettoyageTraces:P:='&Sortie d''un mode Trace';
  		cm_comTableauDeValeurs:P:='Tableau de &valeurs';
  cm_Piloter:P:='&Piloter';
  	cm_PiloterAuClavier:P:='&Piloter au clavier';
  	cm_modifierParametresPilotage:P:='&Modifier paramètres de pilotage au clavier';
  	cm_boucler:P:='&Boucler le pilotage';
  	cm_deboucler:P:='&Déboucler le pilotage';
  	cm_AffecterVariableNumerique:P:='Affecter une &variable numérique libre';
  	cm_AffecterPointSurPoint:P:='Placer un point &libre sur un point';
  	cm_AffecterPointParCoordonnees:P:='Placer un point libre par &coordonnées';
  	cm_tempsActif:P:='&Temps actif (maj T)';
  	cm_delaiDeMiseAlheure:P:='&Rythme de lecture du temps';
  	cm_import:P:='&Importer';
  cm_Afficher:P:='&Afficher';
  	cm_SelectionTraces:P:='&Sélection trace';
  	cm_ModeTrace:P:='Mode &trace (bascule)';
  	cm_ModeTraceAlaDemande:P:='Mode trace à la &demande (bascule)';
  	cm_Rappel:P:='&Rappels (F2)';
  	cm_Texte:P:='&Commentaire (F3)';
  	cm_Lettres:P:='&Noms des points affichés (maj N)';
  	cm_SeparerLettres:P:='Séparer &les noms des points (maj S)';
  	cm_OxyDessine:P:='Repère R&oxy affiché (maj R)';
  	cm_ModeDeLoin:P:='Traits é&pais (bascule)';
  	cm_ZoomIn:P:='&Agrandir (>)';
		cm_ZoomOut:P:='Réd&uire (<)';
  	cm_CadrageInitial:P:='Revenir au cadrage &initial';
	cm_Divers:P:='&Divers';
  	cm_Style:P:='&Style crayon';
  	cm_LimiteCadre:P:='&Cadrer';
  	cm_Decadrer:P:='&Décadrer';
  	cm_ModifierDupliquer:P:='&Modifier/Dupliquer (Ctrl M)';
  	cm_RepeteCommandeEnCours:P:='Répé&ter (Ctrl B)';
  	cm_RetraitObjet:P:='S&upprimer';
  	cm_Renommer:P:='&Renommer';
  	cm_Historique:P:='&Historique';
  	cm_Filtrer:P:='&Filtrer';
  		cm_Bloquer:P:='&Interdire piloter';
  		cm_DeBloquer:P:='&Autoriser piloter';
  		cm_InterdireAcces:P:='I&nterdire accès';
  		cm_AutoriserAcces:P:='A&utoriser accès';
  	cm_Proteger:P:='&Protéger';
  	cm_DeProteger:P:='Déproté&ger';
  	cm_ModifierMenus:P:='M&odifier les menus';
  	cm_creerPrototype:P:='Créer un protot&ype';
  cm_Editer:P:='&Editer';
  	cm_Copier:P:='Copier &image (automatique)';
  	cm_CopierAjuster:P:='Copier i&mage (copie ajustée)';
  	cm_CopierRappels:P:='Copier &rappels sélectionnés';
  	cm_EditerTexteFigure:P:='&Editer texte figure';
  	cm_EditerCommentaire:P:='Editer &commentaire';
  	cm_Annuler:P:='&Annuler';
  	cm_AnnulerAnnuler:P:='A&nnuler annuler';
  	cm_LimiterImage:P:='&Limiter l''image';
{-----------------------------------------------------------}
  cm_Prototype:P:='&Objet selon prototype';
(*************************************************************************
 ***  TABLE DE CHAINES POUR LES Menus de GoEdite ***
 ************************************************************************)
  cm_ExecuterTexte:P:='E&xécuter';
  cm_AideEditeur:P:='A&ide';
  cm_ActualiserCommentaire:P:='A&ctualiser';
  cm_HelpTexteEditeur:P:='&?';
	cm_PrintTexteEditeur:P:='&Imprimer';
	PhrOuvreListePhrasesCreationPourTreeview:P:='Phrases de création';
	PhrOuvreListeAutresPhrasesPourTreeview:P:='Phrases à écrire directement dans le texte de la figure';
	PhrOuvreListePhrasesParametresPourTreeview:P:='Paramètres des objets ou de la figure';
  PhrOuvreListePhrasesEditerImprimerPourTreeview:P:='Editer - Imprimer';
	PhrOuvreListeElementsDePhrasePourTreeview:P:='Eléments de phrases';
  PhrFigureGeoplanPourTreeview:P:='Figure Géoplan';
	PhrFigureGeospacePourTreeview:P:='Figure Géospace';

(************************************************************************
 ***  TABLE DE CHAINES POUR LES PHRASES D''INVITE **
 ************************************************************************)
  phrInvAbscisse:P:='Abscisse:';
  phrInvOrdonnee:P:='Ordonnée:';
  phrInvNomDuPoint:P:='Nom du point:';
  phrInvNomDuSegment:P:='Nom du segment:';
  phrInvNomDuMilieu:P:='Nom du milieu:';
  phrInvNomDuTriangle:P:='Nom du triangle:';
  phrInvNomDuCentre:P:='Nom du centre:';
  phrInvNomDuCercle:P:='Nom du cercle:';
  phrInvPointDuCercle:P:='Point du cercle:';
  phrInvCercleAntecedent:P:='Cercle (de départ):';
  phrInvNomTransformation:P:='Nom de la transformation:';
	phrInvCercleImage:P:='Cercle image:';
  phrInvRayon:P:='Rayon:';
  phrInvNomTangente:P:='Nom de la tangente:';
  phrInvNomDiametre:P:='Nom du diamètre:';
  phrInvAngleAvecOx:P:='Angle avec ox:';
  phrInvPointsPonderes:P:='Liste de points pondérés:';
  phrInvBarycentre:P:='Barycentre:';
  phrInvOrigine:P:='Origine:';
  phrInvParametre:P:='Paramètre:';
  phrInvDemiDroite:P:='Demi-droite:';
  phrInvDistanceOrigine:P:='Distance/origine:';
  phrInvExtremite:P:='Extrémité:';
  phrInvNomDeLarc:P:='Nom de l''arc:';
  phrInvDiagonaleDuCadre:P:='Diagonale du cadre:';
  phrInvNomDuCadreNouveau:P:='Nom du cadre:';
  phrInvPasDeGraduation:P:='Pas de graduation:';
  phrInvHorizontal:P:='Pas de graduation (1er axe):';
  phrInvVertical:P:='Pas de graduation (2ème axe):';
  phrInvNomDuRepere:P:='Nom du repère:';
  phrInvNomDesPoints:P:='Nom des points:';
  phrInvNomDuCadre:P:='Nom du cadre:';
  phrInvNomDeLaDroite:P:='Nom de la droite:';
  phrInvNomDeLaVariable:P:='Nom de la variable:';
  phrInvVecteur:P:='Vecteur:';
  phrInvNomDeLaTranslation:P:='Nom de la translation:';
  phrInvNomDeLaSymetrie:P:='Nom de la symétrie:';
  phrInvNomDeLaxe:P:='Nom de l''axe:';
  phrInvInfoAngle3pt:P:='ex: BAC pour l''angle de [AB) vers [AC)';
  phrInvAngle:P:='Angle:';
  phrInvNomDeLaRotation:P:='Nom de la rotation:';
  phrInvAngle3pt:P:='Angle (3 pts):';
  phrInvRapport:P:='Rapport:';
  phrInvAntecedent:P:='Antécédent:';
	phrInvImage:P:='Image:';
  phrInvNomDeLhomothetie:P:='Nom de l''homothétie:';
  phrInvPremiereTransformation:P:='Première transformation:';
  phrInvSuivieDe:P:='              suivie de:';
  phrInvNomDeLaComposee:P:='Nom de la composée:';
  phrInvDiagonaleDuRectangle:P:='Diagonale du rectangle:';
  phrInvNomDuRectangle:P:='Nom du rectangle:';
  phrInvAbscisseGauche:P:='Abscisse gauche:';
  phrInvOrdonneeBas:P:='Ordonnée bas:';
  phrInvLargeur:P:='Largeur:';
  phrInvHauteur:P:='Hauteur:';
  phrInvDroitePassantPar:P:='Droite passant par:';
  phrInvEtParalleleALaDroite:P:='et parallèle à la droite:';
  phrInvEtPerpendiculaireALaDroite:P:='et perpendiculaire à la droite:';
  phrInvNomDeLaBissectrice:P:='Nom de la bissectrice:';
  phrInvNomDeLaMediatrice:P:='Nom de la médiatrice:';
  phrInvDroiteAntecedent:P:='Droite (de départ):';
  phrInvDroiteImage:P:='Droite image:';
  phrInvCoefficientDirecteur:P:='Coefficient directeur:';
  phrInvEquation:P:='Equation:';
  phrInfoSensArc:P:='Arc tracé dans le sens direct';
  phrInvAntecedents:P:='Points (de départ):';
  phrInvImagesRespectives:P:='Images de ces points:';
  phrInvTranslationDeVecteur:P:='Translation de vecteur:';
  phrInvSymetrieDaxe:P:='Symétrie d''axe:';
  phrInvSymetrieDeCentre:P:='Symétrie de centre:';
  phrInvSurLaDroite:P:='sur la droite:';
  phrInvTransformation:P:='Transformation:';
  phrInvPremiereDroite:P:='Première droite:';
  phrInvDeuxiemeDroite:P:='Deuxième droite:';
  phrInvPointDintersection:P:='Point d''intersection:';
	phrInvPointsDintersection:P:='Points d''intersection:';
  phrInvPointDintersection2:P:='2° point d''intersection:';
  phrInvPointDejaConnu:P:='Point déjà connu:';
  phrInvPremierCercle:P:='Premier cercle:';
  phrInvDeuxiemeCercle:P:='Deuxième cercle:';
  phrInvNomDeLaLongueur:P:='Nom de la longueur:';
  phrInvNomDuRayon:P:='Nom du rayon:';
  phrInvNomDuCoefficientDirecteur:P:='Nom du coefficient directeur:';
  phrInvNomDeLaire:P:='Nom de l''aire:';
  phrInvNomDeLaDistance:P:='Nom de la distance:';
  phrInvPremierVecteur:P:='Premier vecteur:';
  phrInvDeuxiemeVecteur:P:='Deuxième vecteur:';
  phrInvNomDuProduitScalaire:P:='Nom du produit scalaire:';
  phrInvRepereDeLaDroite:P:='Droite munie d''un repère ou 2 points:';
  phrInvNomDeLabscisse:P:='Nom de l''abscisse:';
  phrInvNomDeLaMesure:P:='Nom de la mesure:';
  phrInvNomDeLaMesureDeLangle:P:='Nom de la mesure de l''angle:';
  phrInvNomDeLordonnee:P:='Nom de l''ordonnée:';
  phrInvListeDesSommets:P:='Liste des sommets (3 à 40):';
  phrInvNomDuPolygone:P:='Nom du polygone:';
  phrInvNomDunSommet:P:='Nom d''un sommet:';
  phrInvNombreDeCotes:P:='Nombre de côtés (3 à 40):';
  phrInvNomDeLaFonction:P:='Nom de la fonction:';
  phrInvDecoupage:P:='Nombre de points (20 à 1000):';
  phrInvPilote:P:='Pilote: ';
  phrInvNomDuPointQuiDecritLeLieu:P:='Nom du point qui décrit le lieu:';
  phrInvNomsDesSegments:P:='Noms des segments:';
  phrInvNomsDesDemiDroites:P:='Noms des demi-droites:';
  phrInvValeur:P:='Valeur:';
  phrInvNomDeLaVariableMuette:P:='Nom de la variable muette:';
  phrInvExpressionDeLaFonction:P:='Expression de la fonction:';
	phrInvNomDuCalcul:P:='Nom du calcul:';
  phrInvExpressionDuCalcul:P:='Expression du calcul:';
  phrInvCentreDeGravite:P:='Centre de gravité:';
  phrInvCentreDuCercleInscrit:P:='Centre du cercle inscrit:';
  phrInvCentreDuCercleCirconscrit:P:='Centre du cercle circonscrit:';
  phrInvOrthoCentre:P:='Orthocentre:';
  phrInvNomDeLaDemiDroite:P:='Nom de la demi-droite:';
  phrInvNomDesDroites:P:='Noms des droites:';
  phrInvChoixDuRepere:P:='Repère:';
  phrInvChoixUniteAngle:P:='Unité d''angle:';
  phrInvChoixUniteLongueur:P:='Unité de longueur:';
  phrInvVecteurUnitaire:P:='Vecteur:';
  phrInvNomDeLunite:P:='Nom de l''unité:';
  phrInvExpressionvectorielle:P:='Expression vectorielle:';
  phrInvNomDuVecteur:P:='Nom du vecteur:';
  phrInvNomDeLaSimilitude:P:='Nom de la similitude:';
  phrInvNomDuScalaire:P:='Nom de la variable numérique:';
  phrInvNomDeLAffichage:P:='Nom de l''affichage:';
  phrInvNombreDeDecimales:P:='Nombre de décimales (0 à 6):';
  phrInvObjetsAReproduire:P:='Objets à reproduire:';
  phrInvAntecedentsARemplacer:P:='Antécédents à remplacer:';
  phrInvRespectivementPar:P:='respectivement par:';
  phrInvParLaTouche:P:='à l''appui sur la touche:';
  phrInvTouchePourRestituerPosition:P:='puis restituée à l''appui sur la touche:';
  phrInvObjetsAChangerDEtat:P:='Objets à changer d''état:';
  phrInvObjetsAAffecterAleatoirement:P:='Objets à affecter aléatoirement:';
  phrInvAnciensNoms:P:='Anciens noms:';
  phrInvNouveauxNoms:P:='Nouveaux noms:';
  phrInvListeDesObjetsACadrer:P:='Objets à cadrer :';
  phrInvListeDesObjetsAPositionner:P:='Objets dont la valeur actuelle sera mémorisée:';
  phrInvListeDesObjetsGarderTrace:P:='Objets dont on gardera la trace:';
  phrInvListeDesObjetsAAffecter:P:='Objets libres:';
  phrInvValeurAttribuee:P:='valeur attribuée:';
	phrInvAPlacerSur:P:='à placer sur la position actuelle de:';
  phrInvChoixParametrePilotage:P:='Pilotage:';
  phrInvPasDePilotage:P:='Pas du pilotage:';
  phrInvNomDeLaDroiteAvecRepere:P:='droite (2 points ou munie d''un repère):';
  phrInvNomDeLObjet:P:='Nom de l''objet:';
  phrInvNomDeLObjetLibre:P:='Nom de l''objet libre à piloter';
  phrInvNomDeLaCommande:P:='Nom de la commande:';
  phrInvValeursAPrendre:P:='positions ou valeurs attribuées:';
  phrInvPasModifiable:P:='Modifiable par les touches + et -';
  phrInvDimensionReference:P:='unité:';
  phrInvNomDuDemiPlan:P:='Nom du demi-plan:';
  phrInvInequation:P:='Inéquation:';
  phrInvChoixOuvertFerme:P:='Demi-plan:';
  phrInvCommandesArepeter:P:='Commandes à répéter:';
  phrInvNombreDeFois:P:='Nombre maximum de fois:';
  phrInvBornes:P:='Bornes (ex: -5 2/3):';
  phrInvNomDuParametre:P:='Nom du paramètre:';
  phrInvNomDuParametreAngulaire:P:='Nom du paramètre angulaire:';
  phrInvRayonVecteur:P:='Expression du "rayon-vecteur" \~r;s:~r\:';
  phrInvNomDeLaCourbe:P:='Nom de la courbe:';
  phrInvExpressionDeLaFonctionVariableX:P:='Expression de la fonction (variable X):';
  phrInvExpressionDeLabscisseX:P:='Expression de l''abscisse X:';
  phrInvExpressionDeLordonneeY:P:='Expression de l''ordonnée Y:';
  phrInvPeriodeMinimum:P:='Délai minimum (50 à 60000 ms):';
  phrInvTouchePourEntrerSortir:P:='Touche pour entrer dans le mode:';
  phrInvDelaiDeMiseAlheure:P:='En millisecondes (50 à 60000):';
  phrInvImpressionCouleur:P:='Impression en couleur';
  phrInvCopieCouleur:P:='Copie en couleur';
  phrInvUniteDeReference:P:='Unité de référence:';
  phrInvNombreDeMillimetresUniteDeReference:P:='Nombre de millimètres de l''unité :';
  phrInvDefinieApartirDe:P:='Définie à partir de:';
  phrInvDefinitionDuTermeDindiceN:P:='Expression du terme d''indice n:';
  phrInvValeurDuPremierTerme:P:='Valeur du premier terme:';
	phrInvValeurDuDeuxiemeTerme:P:='Valeur du deuxième terme:';
  phrInvNomDeLaSuite:P:='Nom de la suite:';
  phrInvNomDuGraphe:P:='Nom du graphe:';
  phrInvBornesGrapheSuite:P:='Bornes (ex: n1 n2):';
  phrInvQuiTransformeLePoint:P:='qui transforme le point:';
  phrInvEnLePoint:P:='            en le point:';
  phrInvImageLimiteeAuCadre:P:='Cadre limitant l''image:';
  phrInvObjetsAntecedents:P:='Objets antécédents:';
  phrInvObjetResultant:P:='Objet résultant:';
  phrInvPhraseModele:P:='Phrase modèle:';
  phrInvTitreDuPrototype:P:='Titre du prototype:';
  phrInvDroiteDeuxPoints:P:='Droite (2 points):';
  phrInvProjectionSurLaDroite:P:='Projection sur la droite:';
  phrInvParallelementALaDroite:P:='parallèlement à la droite:';
  phrInvTexteAafficher:P:='Texte à afficher:';
  phrInvVariablesEtDecimales:P:='Variables (pilote en premier) et décimales (0 à 6):';
  phrInvValeurInitiale:P:='Valeur initiale du pilote:';
  phrInvPasDeCalcul:P:='Pas de variation du pilote:';
  phrInvNombreDeLignes:P:='Nombre de lignes:';
  phrInvNomDeLindice:P:='Nom de l''indice:';
  phrInvDecoupageAsterisque:P:='Nombre de points** :';
  phrInvPointDeLaDemiDroite:P:='Point de la demi-droite:';
  phrInvNomDesExtremites:P:='Noms des extrémités:';
  phrInvVariableMuette1:P:='Variable muette 1:';
  phrInvVariableMuette2:P:='Variable muette 2:';
  phrInvVariableMuette3:P:='Variable muette 3:';
  phrInvNomDuMaillage:P:='Nom du maillage:';
	phrInvTypeDeCopie:P:='Type de copie:';
	phrComboBitmapCouleur:P:='Point par point (en couleur)';
	phrComboVectoriseCouleur:P:='Vectorisée en couleur';
	phrComboVectoriseNoirEtBlanc:P:='Vectorisée en noir et blanc';
(******************************************
 ***  TABLE DE CHAINES POUR LES TITRES  ***
 ******************************************)

{PHRASES TITRES POUR LES POINTS}

	BasePhrTit+cm_PointLibre:P:='Points libres';
	BasePhrTit+cm_PointACoordonneesEntieres:P:='Point libre à coordonnées entières';
	BasePhrTit+cm_PointDansCadre:P:='Point libre dans un cadre';
	BasePhrTit+cm_PointMobileSurDroite:P:='Point libre sur une droite';
	BasePhrTit+cm_PointMobileSurSegment:P:='Point libre sur un segment';
	BasePhrTit+cm_PointMobileSurCercle:P:='Point libre sur un cercle';
	BasePhrTit+cm_PointMobileSurdemiDroite:P:='Point libre sur une demi-droite';
	BasePhrTit+cm_PointMobileSurArc:P:='Point libre sur un arc';
	BasePhrTit+cm_PointaAbscisseEntiere:P:='Point sur droite à abscisse entière';

	BasePhrTit+cm_PointReperedansPlan:P:='Point repéré dans le plan';
	BasePhrTit+cm_PointRepereSurDroite:P:='Point repéré sur une droite';
	BasePhrTit+cm_PointRepereSurDemiDroite:P:='Point repéré sur une demi-droite';
	BasePhrTit+cm_PointRepereSurCercle:P:='Point repéré sur un cercle';

	BasePhrTit+cm_InterDroites:P:='Intersection de droites';
	BasePhrTit+cm_InterDC2pts:P:='Intersection droite-cercle (2 points)';
	BasePhrTit+cm_InterDC1pt:P:='Intersection droite-cercle (2° point)';
	BasePhrTit+cm_InterCC2pts:P:='Intersections 2 cercles (2 points)';
	BasePhrTit+cm_InterCC1pt:P:='Intersection 2 cercles (2° point)';

	BasePhrTit+cm_Milieu:P:='Milieu';
	BasePhrTit+cm_CentreDeGravite:P:='Centre de gravité';
	BasePhrTit+cm_CentreCercleInscrit:P:='Centre du cercle inscrit';
	BasePhrTit+cm_CentreCercleCirconscrit:P:='Centre du cercle circonscrit';
	BasePhrTit+cm_Orthocentre:P:='Orthocentre';
	BasePhrTit+cm_CentreCerclePredefini:P:='Centre d''un cercle';
	BasePhrTit+cm_Barycentre:P:='Barycentre de points pondérés';

	BasePhrTit+cm_ParPredefinie:P:='Images par transformation déjà créée';
	BasePhrTit+cm_ParSymetrieAxiale:P:='Images par symétrie axiale';
	BasePhrTit+cm_ParSymetrieCentrale:P:='Images par symétrie centrale';
	BasePhrTit+cm_ParTranslation:P:='Images par translation vectorielle';
	BasePhrTit+cm_ParTranslationPointImage:P:='Images par translation point-image';
	BasePhrTit+cm_ParRotAngleNum:P:='Images par rotation angle mesuré';
	BasePhrTit+cm_ParRotAngle3pt:P:='Images par rotation angle 3 points';
	BasePhrTit+cm_ParHomRapport:P:='Images par homothétie centre-rapport';
	BasePhrTit+cm_ParHomImage:P:='Images par homothétie centre-point-image';
	BasePhrTit+cm_ParSimilitudeCentreAngleRapport:P:='Images par similitude centre-angle-rapport';
	BasePhrTit+cm_ParSimilitudeCentrePointImage:P:='Images par similitude centre-point-image';
	BasePhrTit+cm_ParProjection:P:='Images par projection orthogonale';
	BasePhrTit+cm_ParProjectionSurDroiteParallelementADroite:P:='Images par projection sur droite parallèlement à droite';

	{PHRASES TITRES POUR LES LIGNES}

	BasePhrTit+cm_Segments:P:='Segments';
	BasePhrTit+cm_DemiDroites:P:='Demi-droites';

	BasePhrTit+cm_Droites2pts:P:='Droites définies par 2 points';
	BasePhrTit+cm_Parallele:P:='Parallèle';
	BasePhrTit+cm_Perpendiculaire:P:='Perpendiculaire';
	BasePhrTit+cm_Mediatrice:P:='Médiatrice';
	BasePhrTit+cm_Bissectrice:P:='Bissectrice';
	BasePhrTit+cm_DroitePtCoef:P:='Droite définie par point et coefficient directeur';
	BasePhrTit+cm_DroiteEquation:P:='Droite donnée par une équation';
	BasePhrTit+cm_DroiteNommeeDeuxPoints:P:='Droite nommée définie par 2 points';
	BasePhrTit+cm_DroiteAvecRepere:P:='Droite munie d''un repère';
	BasePhrTit+cm_DroiteImage:P:='Droite image d''une droite';
	BasePhrTit+cm_DemiDroiteNommee:P:='Demi-droite nommée définie par 2 points';
  BasePhrTit+cm_segmentNomme:P:='Segment nommé défini par 2 points';

	BasePhrTit+cm_CerCentreRayon:P:='Cercle défini par centre et rayon';
	BasePhrTit+cm_CerCentrePoint:P:='Cercle défini par centre et point';
	BasePhrTit+cm_CerCirconscrit:P:='Cercle circonscrit';
	BasePhrTit+cm_CerInscrit:P:='Cercle inscrit';
	BasePhrTit+cm_CerCentreTangente:P:='Cercle défini par centre et tangente';
	BasePhrTit+cm_CerDiametre:P:='Cercle défini par un diamètre';
	BasePhrTit+cm_CerImage:P:='Cercle image d''un cercle';

	BasePhrTit+cm_DemiCercle:P:='Demi-cercle';
	BasePhrTit+cm_ArcDefiniParCercle:P:='Arc (2 points sur cercle)';
	BasePhrTit+cm_ArcDefiniParCentre:P:='Arc (centre et 2 points)';
	BasePhrTit+cm_RectDiagonale:P:='Rectangle (diagonale)';
	BasePhrTit+cm_RectNumerique:P:='Rectangle (coordonnées)';
	BasePhrTit+cm_PolygoneParSommets:P:='Polygone';
	BasePhrTit+cm_PolygoneRegulier:P:='Polygone régulier';

	BasePhrTit+cm_CourbeGraphe:P:='Graphe d''une fonction d''une variable déjà créée';
	BasePhrTit+cm_grapheFonction:P:='Graphe d''une fonction d''une variable';
	BasePhrTit+cm_CourbeLieu:P:='Lieu d''un point';
	BasePhrTit+cm_CourbeParametree:P:='Courbe paramétrée';
	BasePhrTit+cm_Polaire:P:='Courbe en coordonnées polaires';
	BasePhrTit+cm_GrapheSuite:P:='Graphe d''une suite';

{PHRASES TITRES DU MENU TRANSFORMATIONS}

	BasePhrTit+cm_Translation:P:='Translation (vecteur)';
	BasePhrTit+cm_TranslationPointImage:P:='Translation (point-image)';
	BasePhrTit+cm_SymetrieAxiale:P:='Symétrie axiale';
	BasePhrTit+cm_SymetrieCentrale:P:='Symétrie centrale';
	BasePhrTit+cm_RotAngleNum:P:='Rotation (angle numérique)';
	BasePhrTit+cm_RotAngle3pt:P:='Rotation (angle défini par 3 points)';
	BasePhrTit+cm_HomothetieDefinieParRapport:P:='Homothétie (centre, rapport)';
	BasePhrTit+cm_HomothetieDefinieParImage:P:='Homothétie (centre, point-image)';
	BasePhrTit+cm_SimilitudeCentreAngleRapport:P:='Similitude (centre, angle, rapport)';
	BasePhrTit+cm_SimilitudeCentrePointImage:P:='Similitude (centre, point-image)';
	BasePhrTit+cm_Composee:P:='Composée';

{	PHRASES TITRES DU MENU NUMERIQUE}

	BasePhrTit+cm_VariableEntiere:P:='Variable entière libre dans un intervalle';
	BasePhrTit+cm_VariableReelle:P:='Variable réelle libre dans un intervalle';
	BasePhrTit+cm_VariableEntiereLibre:P:='Variable entière libre';
	BasePhrTit+cm_VariableReelleLibre:P:='Variable réelle libre';
	BasePhrTit+cm_CalculAlgebrique:P:='Calcul algébrique';
	BasePhrTit+cm_FonctionNumerique:P:='Fonction (expression à 1 variable)';
	BasePhrTit+cm_FonctionExpression2var:P:='Fonction (expression à 2 variables)';
  BasePhrTit+cm_FonctionExpression3var:P:='Fonction (expression à 3 variables)';
	BasePhrTit+cm_SuiteNonRecurrente:P:='Suite définie sans récurrence';
	BasePhrTit+cm_SuiteRecurrenteDordre1:P:='Suite récurrente d''ordre 1';
	BasePhrTit+cm_SuiteRecurrenteDordre2:P:='Suite récurrente d''ordre 2';
	BasePhrTit+cm_FonctionDefinieParValeurs:P:='Fonction définie par valeurs';
	BasePhrTit+cm_IndicePremierNul:P:='Indice du premier terme nul d''une suite';

	BasePhrTit+cm_CalLongueurSegment:P:='Longueur d''un segment';
	BasePhrTit+cm_CalRayonCercle:P:='Rayon d''un cercle';
	BasePhrTit+cm_CalCoefficientDirecteur:P:='Coefficient directeur';
	BasePhrTit+cm_CalAireTriangle:P:='Aire d''un triangle';
	BasePhrTit+cm_CalDistancePointDroite:P:='Distance d''un point à une droite';
	BasePhrTit+cm_CalAbscissePointSurDroite:P:='Abscisse d''un point sur une droite';
	BasePhrTit+cm_CalAngleGeometrique:P:='Angle géométrique';
	BasePhrTit+cm_CalAngleVecteurs:P:='Angle de vecteurs';
	BasePhrTit+cm_CalProduitScalaire:P:='Produit scalaire';
	BasePhrTit+cm_CalAbscissePointDansPlan:P:='Abscisse d''un point';
	BasePhrTit+cm_CalOrdonneePointDansPlan:P:='ordonnée d''un point';
	BasePhrTit+cm_CalAbscisseVecteur:P:='Abscisse d''un vecteur';
	BasePhrTit+cm_CalOrdonneeVecteur:P:='Ordonnée d''un vecteur';

{PHRASES TITRES DIVERS CREATIONS}

	BasePhrTit+cm_Cadre:P:='Cadre';
	BasePhrTit+cm_Repere:P:='Repère';
	BasePhrTit+cm_UniteDeLongueur:P:='Unité de longueur';
	BasePhrTit+cm_Calculvectoriel:P:='Vecteur donné par une expression';
	BasePhrTit+cm_VecteurRepere:P:='Vecteur donné par ses coordonnées';
	BasePhrTit+cm_DemiPlanDroitePoint:P:='Demi-plan défini par droite et point';
	BasePhrTit+cm_DemiPlanInequation:P:='Demi-plan défini par une inéquation';

{PHRASES TITRES DU MENU AFFICHAGES}

	BasePhrTit+cm_F9ScalaireDejaDefini:P:='Affichage de la valeur d''une variable numérique déjà définie';
	BasePhrTit+cm_F9CoordonneesPoint:P:='Affichage des coordonnées d''un point';
	BasePhrTit+cm_F9EquationDroite:P:='Affichage d''une équation d''une droite (type AX+BY=C)';
	BasePhrTit+cm_F9EquationReduite:P:='Affichage l'' équation d''une droite (type Y=AX+B ou X=A)';
	BasePhrTit+cm_AffichageLongueurSegment:P:='Affichage de la longueur d''un segment';
	BasePhrTit+cm_AffichageAireTriangle:P:='Affichage de l''aire d''un triangle';
	BasePhrTit+cm_AffichageAngleGeometrique:P:='Affichage de la mesure d''un angle géométrique';
	BasePhrTit+cm_AffichageTexte:P:='Affichage d''un texte';

{PHRASES TITRES DU MENU COMMANDES}

	BasePhrTit+cm_ComCreationIterative:P:='Commande de création itérative';
	BasePhrTit+cm_ComDessin:P:='Commande de dessin en bloc';
	BasePhrTit+cm_ComDessinParEtapes:P:='Commande de dessin par étapes';
	BasePhrTit+cm_ComAleatoire:P:='Commande d''affectations aléatoires';
	BasePhrTit+cm_ComPosition:P:='Commande d''affectations mémorisées';
	BasePhrTit+cm_ComTrace:P:='Commande d''entrée en mode trace';
	BasePhrTit+cm_ComAffectation:P:='Commande d''affectations directes';
	BasePhrTit+cm_ComZoomSurPoint:P:='Commande de zoom sur point';
	BasePhrTit+cm_ComTraceALaDemande:P:='Commande d''entrée en mode trace à la demande';
	BasePhrTit+cm_ComSelection:P:='Commande de sélection pour pilotage au clavier';
	BasePhrTit+cm_ComRepetition:P:='Commande de répétition de commandes';
	BasePhrTit+cm_ComNettoyageTraces:P:='Commande de sortie d''un mode Trace';
	BasePhrTit+cm_ComTableauDeValeurs:P:='Commande de tableau de valeurs';

{PHRASES TITRES HORS MENU CRÉER}

	BasePhrTit+cm_Renommer:P:='Renommer';
	BasePhrTit+cm_limiteCadre:P:='Cadrer';
	BasePhrTit+cm_AffecterVariableNumerique:P:='Affecter une variable numérique libre';
	BasePhrTit+cm_AffecterPointSurPoint:P:='Placer un point libre sur un point';
	BasePhrTit+cm_AffecterPointParCoordonnees:P:='Placer un point libre par coordonnées';
	BasePhrTit+cm_modifierParametresPilotage:P:='Modifier les paramètres de pilotage';
	BasePhrTit+cm_ModifierDupliquer:P:='Modifier/Dupliquer un objet';
	BasePhrTit+cm_DelaiDeMiseAlheure:P:='Rythme de lecture du temps';
	BasePhrTit+cm_Imprimer:P:='Imprimer';
	BasePhrTit+cm_CopierAjuster:P:='Copie ajustée de l''image';
	BasePhrTit+cm_CreerPrototype:P:='Créer un prototype';

{ PHRASES DE COMMENTAIRES}
  phrComVariableConcernee:P:='Variable concernée : #1';
  phrComDroiteEquation:P:='Utiliser X et Y. Exemple: 2X-3Y+5=0';
  phrComSeparateurs:P:='Séparer les noms par un espace';
  phrComDroiteAvecRepere:P:='Pour définir le repère donnez:';
  phrComInequation:P:='Utiliser X et Y. Exemple: 2X-3Y+5<0';
  phrComBarycentre:P:='Exemple: (A,-2) (B,3)';
  phrComComTracesAlaDemande:P:='On utilisera ENTREE pour laisser chaque trace';
  phrComPolaire:P:='Le paramètre sera écrit \~q;s:~q\ dans les rappels';
  phrComImageLimitee:P:='Image limitée au double cadre';
  phrComComTableauDeValeurs:P:=' Exemple: (n,0) (x,6)';
  phrComDecoupageAsterisque:P:='Le nombre de points (20 à 1000) ne sera pas utilisé'
  	+chr(13)+'pour une fonction définie par valeurs.';
	phrComComVueMemorisee:P:='La vue actuelle sera mémorisée';
	phrComPlanEquation:P:='Utiliser X,Y et Z. Exemple: 2X-3Y+Z+5=0';
	phrComRotationPointImage:P:='L''angle est défini par un dièdre';
	phrComComRotationAbsolue:P:='Coordonnées du vecteur axial:';
  phrComParametresProjection:P:='Pour un vecteur unitaire normal à l''écran:';
  phrComPointsMaillage:P:='Maximum 10000 points (exemple: 100x100)';    

  MotBoutonOk:P:='Ok';
  MotBoutonAide:P:='Aide';
  MotBoutonAnnuler:P:='Annuler';
  MotBoutonCopier:P:='Copier';
  MessGoFenetrNomFigure:P:='Figure #1';
  MessGoFenetrFigureChangee:P:='La figure a changé.';
  MessGoFenetrSauvegarde:P:='Voulez-vous enregistrer la figure ?';
  MessGoFenetrFermerEditeurTexte:P:='il faut fermer la fenêtre '+chr(13)+'de l''éditeur de texte.';
  MessGoFenetrAvantdeFermer:P:='Avant de fermer une figure, prière de'+chr(13)+'fermer tout dialogue qui la concerne.';
  MessGoFenetrChoisirSelectionTrace:P:='Aucun objet n''est sélectionné.'+chr(13)+''+chr(13)+'(Utiliser le Menu Sélection trace.)';
  MessGoFenetrTrace:P:='Mode TRACE impossible !';
  MessGoFenetrTraceALaDemande:P:='Mode TRACE A LA DEMANDE impossible !';
	MessGoFenetrPasDeLibreActif:P:='Il faut d''abord choisir l''objet'+chr(13)+'pilotable au clavier.'+chr(13)+''+chr(13)+'(Utiliser le menu Piloter au clavier.)';
  MessGoFenetrModifParamPilotage:P:='Modification impossible !';
  MessGoFenetrImpressionInutile:P:='Impression abandonnée';
  MessGoFenetrFenetreAImprimerVide:P:='Aucun objet de la figure'+chr(13)+'#1 n''est dessiné.';
  MessGoFenetrImpression:P:='Impression de #1';
  MessGoFenetrAffichagesTropSerres:P:='  Les affichages sont trop serrés.'+chr(13)+'Voulez-vous quand même imprimer ?';
  MessGOFenetrZoneAffichagesTropPetite:P:='La zone des affichages n''est pas assez haute.'+chr(13)+'Voulez-vous quand même imprimer ?';
  MessGOFenetrObjetsHorsZone:P:='Certains objets comportant un motif vont déborder.'+chr(13)+'Voulez-vous quand même imprimer ?';
  MessGOFenetrNomFichierIncorrect:P:='Le nom  #1  est incorrect.';
  MessGOFenetrNomDunFichierDejaOuvert:P:='Une figure nommée #1'+chr(13)+'est déjà ouverte.';
  MessGOFenetrFichierExisteDeja:P:='Le fichier #1'+chr(13)+'existe déjà, le remplacer ?';
  MessGOFenetrFichierExisteEtProtege:P:='Le fichier #1'+chr(13)+'existe déjà et est protégé.';
  MessGOFenetrVerifiezLeLecteur:P:='Vérifiez le lecteur.';
  MessGOFenetrLecteurNonPret:P:='Le lecteur n''est pas prêt.';
  MessGOFenetrPasAssezDePlace:P:='Il n''y a pas assez de place sur le disque.';
  MessGOFenetrEditionImpossible:P:='Edition impossible';
  MotGoFenetrOptionsMenu:P:='Options du menu de #1';
  MotGOFenetrErreurEnregistrement:P:='Erreur d''enregistrement';
  MotGOFenetrEnregistrement:P:='Enregistrement';
  MotGOFenetrEnregistrementDe:P:='Enregistrement de #1';
  MotGoDlgsLecteurNonPret:P:='Attention ! Lecteur non prêt.';
  MotGoDlgsErreur:P:='Erreur !';
  MotGoDlgsAucunLecteurPret:P:='Attention ! Aucun lecteur n''est prêt.';
    {A reprendre en 2002}
  MotGoStyleTitre:P:='Styles';
  MotGoStyleFermer:P:='Fermer';
  MotGoStylePoint:P:='Point';    {longueur maxi: 15}
  MotGoStyleLigne:P:='Ligne';    {longueur maxi: 15}
  MotGoStyleRepere:P:='Repère';    {longueur maxi: 15}
  MotGoStyleMotif:P:='Motif';       {longueur maxi: 15}
  MotGoStyleMaillage:P:='Maillage';       {longueur maxi: 15}
  MotGoStyleSelection:P:='Sélection';   {longueur maxi: 15}
	MotGoStyleNon:P:='  non  ';      {longueur exacte: 7}
	MotGoStyleDessine:P:='dessiné';    {longueur exacte: 7}
	MotGoStyleCouleurCourante:P:='couleur courante';  {longueur exacte: 16}
	MessGoSaisieSaisieIncomplete:P:='Saisie incomplète';
	MessGoSaisieAttention:P:='Attention !';
	MotGoSaisieExpression:P:='Expression';
	MotGoInfObjHistorique:P:='Historique';
	MotGoInfobjHistoInterdit:P:='interdit';
	MotGoInfobjAccesInterdit:P:='Objet d''''accès interdit.';
	MotGoInfobjBloque:P:='Objet interdit de pilotage';
	MotGoInfobjProtege:P:='Objet protégé';
	MotGoInfobjBloqueEtProtege:P:='Objet interdit de pilotage et protégé';
	MotGoInfobjProtegeRappelLimite:P:='Objet protégé à rappel limité';
	MotGoInfobjProtegeSaufRedefinition:P:='Objet protégé sauf d''''une redéfinition';
	MotGoInfobjTitreFenInfo:P:='Informations sur un objet';
	MotGoRappelPasDObjetConcerne:P:='----- Pas d''objet concerné -----';
	MotGoRappelObjetsPredefinis:P:='----- OBJETS PRÉDÉFINIS -----';
	MotGoRappelObjetsConstruits:P:='----- OBJETS CRÉÉS -----';
	MotGoRappelAffichages:P:='----- AFFICHAGES -----';
	MotGoRappelCommandes:P:='----- COMMANDES -----';
	MotGoRappelRappelsUtiles:P:='Rappels utiles';
	MotEditWndsPasTrouve:P:='pas trouvé.';{inutilisé?}
	MotEditWndsChercherRemplacer:P:='Chercher/Remplacer';   {inutilisé?}
	MotEditWndsRemplacerCetteOccurrence:P:='Remplacer cette occurrence ?';   {inutilisé?}
	MotEditWndsSansNom:P:='(sans nom)'; {inutilisé?}
	MotEditWndsEnregistrer:P:='Enregistrer ?';  {inutilisé?}
	MotEditWndsAChangeEnregistrer:P:='a changé.'+chr(13)+''+chr(13)+'   Pour ne pas perdre les modifications,'+chr(13)+'faites exécuter le texte (bouton Annuler)'+chr(13)+'ou enregistrez le (bouton Oui).'+chr(13)+''+chr(13)+'       Enregistrer ?';  {inutilisé?}
  MotEditWndsTexteModifie:P:='Texte modifié'; {inutilisé?}
  MotEditWndsRemplacerSelection:P:='Remplacer le texte sélectionné ?';  {inutilisé?}
  MotEditWndsInsertion:P:='Insertion'; {inutilisé?}
  MotEditWndsTexteAInsererTropLong:P:='Texte à insérer trop long.';  {inutilisé?}
  MotEditWndsErreurdInsertion:P:='Erreur d''insertion';  {inutilisé?}
  MotEditWndsFichierTropLong:P:='Fichier trop grand.';  {inutilisé?}
  MotEditWndsChargementImpossible:P:='Chargement impossible'; {inutilisé?}
  MotEditWndsFaireSelection:P:='Il faut sélectionner une partie du texte.'; {inutilisé?}
  MotEditWndsErreur:P:='Erreur';  {inutilisé?}
  MotEditWndsProblemeMemoire:P:='Plus assez de mémoire disponible.'; {inutilisé? PS oui}
  MotEditWndsFermerCommentaire:P:='Fermer l''éditeur de commentaire'; {inutilisé?}
  MotEditWndsCommentaireModifie:P:='Si vous fermez sans ''Actualiser'','+chr(13)+'les modifications seront perdues.'+chr(13)+''+chr(13)+'     Fermer quand même ?';  {inutilisé?}

(************************************************************
***  POUR LES BOUTONS OU COMBO-BOX  (utiles dans GPinterf)***
************************************************************)
  phrQuestionAcreerQuandMeme:P:='Confirmez-vous la création? (O/N):';
  phrVoulezVousRedefinir:P:='Voulez-vous redéfinir #1? (O/N):';
  phrOUI:P:='Oui';
  phrNON:P:='Non';
  phrLargeurFenetre:P:='largeur de l''image';
  phrLongueurCercle:P:='longueur du cercle #1';
  phrLongueurArc:P:='longueur de l''arc #1';
  phrLongueurSegment:P:='longueur du segment #1';
  phrUniteUoxy:P:='unité de longueur Uoxy';
  phrUniteRepereDroite:P:='unité de longueur de #1';
  phrPilotageBoucle:P:='bouclé';
  phrPilotageNonBoucle:P:='non bouclé';
  phrToucheCommandeDejaUtilisee:P:='La touche que vous avez choisie est'+chr(13)+'déjà utilisée par une autre commande.'+chr(13)+'Voulez-vous vraiment grouper des commandes?';
  phrAucunSousEntenduObjetApiloter,phrAucun:P:='aucun';

(***************************************************
 ***  TABLE DE CHAINES POUR LES PHRASES D''ERREUR  **
****************************************************)
{phrases pour objets invalides mais pouvant être créés quand même}
  er_demiDroiteInvalide:P:='Demi-droite non valide:points confondus.';
  er_MotifNonPrecise:P:='Motif de non validité non précisé.';
  er_PointsConfondus:P:='Les points sont confondus.';
  er_PointsAlignes:P:='Les points sont alignés.';
  er_PointsNonAlignes:P:='Les points ne sont pas alignés.';
  er_AntecedentInvalide:P:='Au moins un des antécédents est non valide.';
  er_ActCalculImpossible:P:='Un calcul est impossible.';
  er_AucunPointSurCourbe:P:='La courbe n''a aucun point.';
  er_BarycentreInexistant:P:='La somme des coefficients est nulle.';
  er_RapportHomothetieNonNul:P:='Le rapport d'' homothétie ne peut pas être nul.';
  er_ActDistanceNegative:P:='Une distance ne peut pas être négative.';
  er_ActAngleNonDefini:P:='Angle non défini : points confondus.';
  er_ActAetBtousDeuxNuls:P:='Les coefficients de X et Y ne doivent pas'+chr(13)+'être tous les deux nuls';
  er_ActDroitesNonSecantes:P:='Les deux droites ne sont pas sécantes.';
  er_ActDroiteCercleNonSecants:P:='La droite et le cercle ne sont pas sécants.';
  er_ActCerclesNonSecants:P:='Les deux cercles ne sont pas sécants.';
  er_PointNonSurDroite:P:='Le point n''est pas sur la droite.';
  er_PointNonSurCercle:P:='Le point n''est pas sur le cercle.';
  er_ActNombreDeSommetsIncorrect:P:='Nombre de sommets incorrect.';
  er_ActDecoupageIncorrect:P:='Nombre de points incorrect.';
  er_PointActuellementSurDroite:P:='Le point est sur la droite.';
  er_CentresConfondus:P:='Les cercles sont concentriques.';
  er_droiteInvalide:P:='La droite est non valide: points confondus.';
  er_vecteurNul:P:='Les deux vecteurs doivent être non nuls.';
  er_cercleDeRayonNul:P:='Un arc de cercle ne peut avoir un rayon nul.';
  er_droiteVerticale:P:='La droite est parallèle à l''axe des ordonnées.';
  er_premierPoint:P:='Le premier point ne fait pas partie de l''intersection.';
  er_RapportSimilitudeNonNul:P:='Le rapport d''une similitude ne peut pas être nul.';
  er_AngleSimilitudeNonDefini:P:='Impossible de définir l''angle'+chr(13)+'de la similitude.';
	er_VecteurDuRepereNul:P:='Un vecteur d''un repère ne doit pas être nul.';
  er_AxesRepereNonConforme:P:='Les axes du repère doivent être'+chr(13)+'parallèles à ceux de Roxy.';
  er_HauteurLargeurPositives:P:='Hauteur et largeur doivent être'+chr(13)+'des nombres positifs.';
  er_VecteursColineaires:P:='Les deux vecteurs du repère sont'+chr(13)+'colinéaires ou trop petits.';
  er_BornesIncorrectes:P:='Bornes incorrectes.';
  er_RayonPositif:P:='Le rayon doit être un nombre positif.';
  er_UniteDeLongueurNonNul:P:='Le vecteur donné est nul.';
  er_ValeurHorsLimites:P:='Une valeur donnée est hors limites.';
  er_IndicePremierTermeIncorrect:P:='L''indice du premier terme est incorrect.';
  er_AngleRotationNonDefini:P:='L''angle de la rotation'+chr(13)+'n''est pas défini.';
  er_piloteInvalide:P:='Le pilote est non valide.';
  er_piloteIndependant:P:='L''objet qui décrit le lieu est'+chr(13)+'indépendant du pilote.';
  er_RapportHomothetieNonDefini:P:='Il est impossible de calculer le rapport'+chr(13)+'de l''homothétie (points confondus).';
  er_RapportHomothetieHorsLimites:P:='La valeur du rapport d''homothétie'+chr(13)+'est hors limites.';
  er_BornesHorsFenetre:P:='Les valeurs des bornes placent le graphe'+chr(13)+'en dehors de la fenêtre de la figure.';
  er_indicePremierNulInvalide:P:='Premier terme nul non trouvé.';
  er_ActABCtousTroisNuls:P:='Les coefficients de X, Y et Z ne doivent pas'+chr(13)+'être tous les trois nuls.';
  er_pourPolygoneEnveloppe:P:='#1 n''est ni un point, ni un polygone.';
  er_pourPolyedreEnveloppe:P:='#1 n''est ni un point, ni un polygone,'+chr(13)+'ni un polyèdre.';
  er_cerclesSecantsEnUnSeulPoint:P:='Les cercles sont sécants'+chr(13)+'en un seul point.';
  er_droiteCercleSecantsEnUnSeulPoint:P:='La droite et le cercle sont'+chr(13)+'sécants en un seul point.';
  er_tropDaretes:P:='Le nombre d''arêtes d''un polyèdre'+chr(13)+'ou d''un patron est limité à 160.';
  er_tropDeCotes:P:='Le nombre de côtés d''une face ou d''un'+chr(13)+'polygone est limité à 40.';
  er_sommetsCoplanaires:P:='Les sommets sont coplanaires.';
  er_tropDeFaces:P:='Le nombre de faces d''un polyèdre'+chr(13)+'est limité à 50.';
  er_VecteursCoplanaires:P:='Les trois vecteurs du repère'+chr(13)+'sont coplanaires ou trop petits.';
  er_ActDroiteSphereNonSecantes:P:='La droite et la sphère'+chr(13)+'ne sont pas sécantes.';
  er_tropDeSommets:P:='Le nombre de sommets d''un polyèdre'+chr(13)+'ou d''un polygone est limité à 80.';
  er_RayonPositifouNul:P:='Le rayon doit être strictement positif.';
  er_PlanInvalide:P:='Le plan est non valide (points alignés).';
  er_DroitesParalleles:P:='Les deux droites sont parallèles.';
  er_VecteurAxial:P:='Le vecteur axial ne doit pas être nul.';
  er_DroitesNonCoplanaires:P:='Les droites ne sont pas coplanaires.';
  er_PlanDroiteNonSecants:P:='Le plan et la droite ne sont pas sécants.';
  er_DroiteParalleleAuPlan:P:='La droite est parallèle au plan.';
  er_PlanNonSecants:P:='Les plans ne sont pas sécants.';
  er_BissectriceNonDefinie:P:='La bissectrice n''est pas définie'+chr(13)+'car les points sont alignés.';
  er_CentreNonDansPlan:P:='Le centre n''appartient pas au plan.';
  er_PointNonDansPlan:P:='Le point n''appartient pas au plan.';
  er_PointCentreConfondus:P:='Le centre et le point sont confondus.';
  er_PointSurAxe:P:='Le point appartient à l''axe.';
  er_PlanSphereNonSecants:P:='Le plan et la sphère ne sont pas sécants.';
  er_PointsNonEquidistantsAxe:P:='L''origine et l''extrémité doivent'+chr(13)+'être équidistants de l''axe.';
  er_PointNonDansPlanPerpendiculaireAxe:P:='L''origine et l''extémité doivent être dans'+chr(13)+'le même plan perpendiculaire à l''axe.';
  er_planPolyedreNonSecants:P:='Le polyèdre et le plan'+chr(13)+'ne sont pas sécants.';
  er_polyedreDemiEspaceNonSecants:P:='Le polyèdre et le demi-espace'+chr(13)+'ne sont pas sécants.';
  er_polyedresNonSecants:P:='Les polyèdres ne sont pas sécants.';
  er_hauteurPositive:P:='La hauteur doit être positive.';
  er_patronTropDeSommets:P:='Le nombre de sommets d''un patron'+chr(13)+'est limité à 160.';
  er_droitesConfondues:P:='Les droites sont confondues.';
  er_demiEspaceNonDefini:P:='Le demi-espace n''est pas défini.';
  er_intersectionVide:P:='L''intersection est vide.';
  er_intersectionReduiteAunPoint:P:='L''intersection est réduite à un point.';
  er_spheresNonSecantes:P:='Les sphères ne sont pas sécantes.';
  er_sommetSurArete:P:='#1 serait sur l''arête [#2].';
  er_sommetsConfondus:P:='Les sommets #1 et #2 seraient confondus.';
  er_sommetInterieurPolyedre:P:='#1 serait à l''intérieur du polyèdre'+chr(13)+'#2.';
  er_sommetInterieurPolygone:P:='#1 serait à l''intérieur du polygone'+chr(13)+'#2.';
  er_sommetInterieurFace:P:='#1 serait à l''intérieur de la face'+chr(13)+'#2.';
  er_OptionImpossibleDeCreer:P:='Création d''objets non valides interdite dans cette figure';

{phrases pour objets ne pouvant pas être créés}
  er_NomIncorrect:P:='Donnée incorrecte: #1';
  er_StructureSaturee:P:='Structure saturée';
  er_objetDefiniApartirDeLuiMeme:P:='L''objet #1 ne peut être'+chr(13)+'défini à partir de lui-même.';
  er_DefinitionCirculaire:P:='Les objets #1 et #2 ne peuvent chacun'+chr(13)+'être défini à partir de l''autre.';
  er_NomInconnu:P:='Le nom #1 est inconnu.';
  er_NomDejaUtilise:P:='Il existe déjà un objet #1.';
  er_DonneeManquante:P:='Il manque une donnée.';
  er_RedefinitionImpossible:P:='La redéfinition de #1 est interdite.';
  er_PointsDifferentsExiges:P:='Des points différents sont exigés.';
  er_SommeCoefNulle:P:='La somme des coefficients des points'+chr(13)+'pondérés ne doit pas être nulle.';
  er_RapportHomothetieNonValable:P:='Le rapport de l''homothétie'+chr(13)+'ne doit pas être nul.';
  er_RapportSimilitudeNonValable:P:='Le rapport de la similitude'+chr(13)+'ne doit pas être nul.';
  er_doitResterLibrePourCommande:P:='#1 doit rester libre, car il est'+chr(13)+'utilisé comme tel dans une commande.';
	er_NombreIncorrect:P:='Nombre incorrect';
  er_DistanceNegative:P:='Une distance ne doit pas être négative.';
  er_EchelleNonPositive:P:='Echelle non positive';  {inutilisé?}
  er_AngleNonDefini:P:='Angle non défini';
  er_RepereNonOrthonorme:P:='Repère non orthonormé';
  er_IncompatibleAvecUnLieu:P:='#1 est utilisé comme pilote et doit'+chr(13)+'donc rester variable sur un intervalle.';
  er_NombreDeSommetsIncorrect:P:='Nombre de sommets incorrect';
  er_SommetsConsecutifsIdentiques:P:='Sommets consécutifs identiques';
  er_DecoupageIncorrect:P:='Nombre de points incorrect';
  er_NombreImpairDePoints:P:='La liste comporte un nombre impair de points.';
  er_LigneDejaCreee:P:='#1 ne peut pas être créé 2 fois.';
  er_ExtremitesDistinctesExigees:P:='Extrémités distinctes exigées.';
  er_TropDeVariables:P:='Une expression contient trop de variables.';
  er_SyntaxeIncorrecte:P:='Syntaxe incorrecte';
  er_TropDeConstantes:P:='Une expression contient plus de 28 constantes.';
  er_CalculImpossible:P:='Un calcul s''avère impossible.';
  er_AucuneVariableAutorisee:P:='Aucune variable autorisée';
  er_TropDeCreations:P:='Trop de créations';
  er_BorneManquante:P:='Borne manquante';
  er_MaxObjets:P:='250 objets maximum';
  er_UtiliserVecPourUnVecteur:P:='Ecrire vec(#1) pour le vecteur #1';
  er_operationNonDefinieSurPoints:P:='Opération non définie'; {inutilisé?}
  er_typesIncompatiblesDansUneOperation:P:='Types incompatibles dans une opération';
  er_AmbiguAsurBfoisC:P:='Une expression ambiguë du type A/B*C'+chr(13)+'doit être précisée avec des parenthèses.';
  er_AmbiguAsurBsurC:P:='Une expression ambiguë du type A/B/C'+chr(13)+'doit être précisée avec des parenthèses.';
  er_AmbiguApuissanceBpuissanceC:P:='Une expression ambiguë du type A^B^C'+chr(13)+'doit être précisée avec des parenthèses.';
  er_UtiliserMuPourUneRelation:P:='Seule la fonction µ peut'+chr(13)+'avoir une relation comme argument.';
  er_ArgumentDeMuDoitEtreRelation:P:='L''argument de la fonction µ doit être une relation';
  er_ArgumentDeVecNonValable:P:='Un vecteur est mal écrit.';
  er_virguleManquanteDansFonctionAdeuxVariables:P:='Il doit manquer une virgule (fonction de 2 variables?)';
  er_virguleManquanteDansFonctionAtroisVariables:P:='Il doit manquer une virgule (fonction de 3 variables?)';
  er_virguleHorsFonctionAdeuxVariables:P:='Une virgule est non valable.';
  er_nomDunObjetExistantNeConvenantPas:P:='L''objet #1 ne convient pas ici';
	er_ToucheNonValable:P:='Le nom de la touche est incorrect.';
  er_toucheReservee:P:='La touche est réservée.';
  er_objetNonAccessible:P:='Il existe bien un objet #1,'+chr(13)+'mais il est interdit d''accès.';
  er_objetNePouvantEtrePilote:P:='Cet objet ne peut pas être pilote.';
  er_listesIncompatibles:P:='Les 2 listes doivent avoir le même nombre d''éléments.';
  er_ManqueVariableMuette:P:='Il faut choisir le nom de la variable muette.';
  er_ObjetNonLibre:P:='L''objet #1 n''est pas libre.';
  er_AffectationImpossible:P:='Affectation impossible';
  er_ObjetNonModifiable:P:='L''objet #1 n''est pas modifiable.';
  er_RedefinitionImpossibleDroiteGraduee:P:='Redéfinition impossible, graduation nécessaire'; {inutilisé?}
  er_PasDePilotagePositif:P:='Le pas doit être positif.';
  er_PasDePilotageEntier:P:='Le pas doit être entier.';
  er_EquationDeDroiteIncorrecte:P:='Equation non valable comme équation de droite';
	er_EquationDePlanIncorrecte:P:='Equation non valable'+chr(13)+'comme équation de plan.';  
  er_CreationInvalide:P:='#1 serait non valide.';
  er_ULAPreciser:P:='Ce que vous avez écrit nécessite'+chr(13)+'de préciser l''unité de longueur.';
  er_PressePapierNonDisponible:P:='Le presse papier n''est pas disponible.';
  er_PhraseIncorrecte:P:='Phrase incorrecte.';
  er_Erreur:P:='ERREUR';
  er_LigneNonExecutable:P:='Ligne non exécutable';
  er_ObjetNonDessinable:P:='L''objet #1 n''est pas dessinable.';
  er_MotNonReconnu:P:='Mot non reconnu: #1';
  er_ObjetBloque:P:='Le pilotage de l''objet libre #1 est interdit.';
  er_DroiteNonReperee:P:='Vous devez donner deux points'+chr(13)+'ou une droite munie d''un repère,'+chr(13)+'ce qui n''est pas le cas de #1.';
  er_ValeurIncorrecte:P:='Valeur incorrecte: #1';
  er_UniteDAngleIncorrecte:P:='Unité d''angle incorrecte';
  er_ListeIncorrecte:P:='Liste incorrecte';
  er_ChoixPas:P:='Le pas ne peut être à la fois paramétré'+chr(13)+'et modifiable par + ou -.';
  er_RenommerProtege:P:='Il est impossible de renommer #1,'+chr(13)+'parce qu''il est protégé.';
  er_PointSurDroite:P:='Le point appartient à la droite.';
  er_MajusculeOublieePourX:P:='Vous avez peut-être oublié la majuscule pour X.';
  er_MajusculeOublieePourY:P:='Vous avez peut-être oublié la majuscule pour Y.';
	er_MajusculeOublieePourZ:P:='Vous avez peut-être oublié'+chr(13)+'la majuscule pour Z.';
  er_InequationIncorrecte:P:='inéquation incorrecte';
  er_RelationAttendue:P:='L''expression #1 n''est pas une relation.';
	er_EquationAttendue:P:='L''expression #1 n''est pas une équation de droite.';
  er_InequationAttendue:P:='L''expression #1 n''est pas une inéquation.';
  er_VecteurAttendu:P:='L''expression #1 n''est pas une expression vectorielle.';
  er_NombreAttendu:P:='L''expression #1 n''est pas une expression numérique.';
  er_AetBtousdeuxnuls:P:='Les coefficients de X et Y ne doivent'+chr(13)+'pas être tous deux nuls.';
	er_ABCtousTroisnuls:P:='les coefficients de X,Y et Z ne doivent'+chr(13)+'pas être tous trois nuls.';
	  er_TropDExpressions:P:='Il y a trop d''expressions.';
  er_fermeOuvert:P:='Un demi-plan est fermé ou ouvert.';
  er_tailleNom:P:='Le nom d''un objet ne doit pas'+chr(13)+'dépasser 4 caractères.';
  er_premierCaractere:P:='Le nom d''un objet doit commencer par une lettre.';
  er_deuxiemeCaractere:P:='Le deuxième caractère de #1 est incorrect.';
  er_troisiemeCaractere:P:='Le troisième caractère de #1 est incorrect.';
  er_quatriemeCaractere:P:='Le quatrième caractère de #1 est incorrect.';
  er_pointOuDroitexouy:P:='Un point ou une droite ne'+chr(13)+'peuvent être nommés x ou y.';
  er_contientNomDeFonction:P:='Le nom #1 contient le nom de la'+chr(13)+'fonction ou de l''opération #2.';
  er_objetNePouvantLaisserDeTraces:P:='#1 ne peut pas laisser de traces.';
  er_donneesIncompatibles:P:='Données incompatibles';
  er_bornesIdentiques:P:='Bornes identiques';      {inutilisé?}
  er_nomGenantPourLobjet:P:='Le nom #1 serait utilisé 2 fois,'+chr(13)+'dans des sens différents,'+chr(13)+'dans la définition de l''objet #2.';
  er_retraitAffectantProtege:P:='La suppression de #1 entraînerait'+chr(13)+'celle d''un objet protégé.';
  er_numeroMenuIncorrect:P:='#1 est un numéro d''option de menu incorrect.';
  er_selectionTraceNonFaite:P:='Aucun objet n''est sélectionné.'+chr(13)+'Utiliser d''abord l''article Sélection Trace.';
  er_selectionPilotageNonFaite:P:='Aucun objet n''est sélectionné.'+chr(13)+'Utiliser d''abord l''article Piloter au clavier.';
  er_droiteDoitResterGraduee:P:='La droite #1 doit rester une droite'+chr(13)+'avec repère, à cause de l''objet #2.';
  er_libreNonAleatoire:P:='La variable #1 n''étant pas bornée, ne convient'+chr(13)+'pas pour une affectation aléatoire';
  er_antecedentDifferentDuCentre:P:='L''antécédent doit être différent du centre.';
  er_nomDuneSuiteIncorrect:P:='Le nom d''une suite est limité à un caractère'+chr(13)+'(le caractère n étant, de plus, interdit).';
  er_entierNaturelAttendu:P:='Les indices doivent être des entiers de 0 à 30000.';
  er_definitionDuTermedindiceN:P:='Pour une définition par texte,'+chr(13)+'l''expression doit commencer par #1(n)= .';
  er_confusionAvecNomDuneSuite:P:='Le nom de l''objet #2 est génant'+chr(13)+'à cause de la suite nommée #1.';
  er_parenthesageFonctionSuite:P:='L''argument d''une fonction ou d''une suite'+chr(13)+'doit être mis entre parenthèses.';
  er_suiteRecurrenteDordre1MalDefinie:P:='Pour définir le terme d''indice n,'+chr(13)+'utiliser seulement #1(n-1).';
  er_suiteRecurrenteDordre2MalDefinie:P:='Pour définir le terme d''indice n,'+chr(13)+'utiliser seulement #1(n-1) ou #1(n-2).';
  er_Impression:P:='Impression impossible';
	er_ProblemeLargeurImpression:P:='  La largeur totale est plus grande'+chr(13)+'que la largeur disponible (#1 mm).';
  er_ProblemeHauteurImpression:P:='  La hauteur totale est plus grande'+chr(13)+'que la hauteur disponible (#1 mm).';
  er_manqueNomdeLasuite:P:='Indiquer d''abord le nom de la suite';
  er_listeRemplacantsDansCommandeIterative:P:='Pour un bon fonctionnement de la commande,'+chr(13)+'la liste des remplaçants doit être incluse'+chr(13)+'dans celle des objets à reproduire.';
  er_dependanceDirecteDansCommandeIterative:P:='La définition de l''objet #1 n''utilise aucun'+chr(13)+'des objets à reproduire ou à remplacer.';
  er_RedefinitionIncompatibleAvecUneCommande:P:='La redéfinition de #1 est incompatible avec la commande #2.';
  er_listesNonDisjointesDansCommandeIterative:P:='L''objet #1 ne peut être à la fois reproduit et remplacé.';
  er_objetsIncompatiblesDansCommandeIterative:P:='L''objet #1 ne peut pas'+chr(13)+'remplacer l''objet #2.';
  er_dependanceDirecteBisDansCommandeIterative:P:='L''objet #1 n''est utilisé dans la définition'+chr(13)+'d''aucun des objets à reproduire.';
  er_repetitionDansUneListe:P:='L''objet #1 est présent 2 fois dans une liste.';
  er_objetNonReproductible:P:='Les affichages et les commandes ne sont'+chr(13)+'pas des objets reproductibles.';
  er_cadrerAffichage:P:='Les dessins des affichages ne peuvent être limités';
  er_cadreHS:P:='Le cadre #1 est actuellement non valide';
  er_cadreHorsEcran:P:='Le cadre #1 n''a aucune partie commune avec la fenêtre';
  er_objetRappelLimite:P:='Il existe bien un objet #1,'+chr(13)+'mais il ne peut être modifié.';
  er_pointAuLieuDeDroite:P:='#1 est un point et non une droite.';
  er_premierPilote:P:='La première variable doit être libre.';
  er_fonctionNonParValeurs:P:='#1 n''est pas définie par valeurs.';
  er_avecSans:P:='#1 non compris, mot ''avec'' ou mot ''sans'' attendu.';
  er_separerAvecEspace:P:='Séparer les données avec espace.';
  er_couleurRVB:P:='Couleur RVB incorrecte.';
  er_variablesMuettesDeMemeNom:P:='Des variables muettes ont le même nom.';
	er_sommetsNonTousDifferents:P:='Le sommet #1 est proposé 2 fois.';
	er_planDoitResterRepere:P:='Le plan #1 doit rester un plan'+chr(13)+'avec repère, à cause de l''objet #2.';
	er_planNonRepere:P:='Vous devez donner trois points'+chr(13)+'ou un plan muni d''un repère,'+chr(13)+'ce qui n''est pas le cas de #1.';
	er_objetNonConvexe:P:='Vous devez donner le nom'+chr(13)+' d''un objet convexe.';
	er_NonSolide:P:='Vous devez donner le nom d''un solide.';
	er_sommetsAlignes:P:='Les sommets sont alignés.';
	er_sommetsNonCoplanaires:P:='Les sommets ne sont pas coplanaires.';
	er_planInexistant:P:='#1 ne convient pas pour un plan.';
	er_pasVraimentOblique:P:='Dans ce cas la projection'+chr(13)+'serait en fait orthogonale.';
  er_pilotesDifferents:P:='Les deux pilotes doivent être différents.';   
  er_parenthesage:P:='Il y a une erreur de parenthésage.';
  er_objetNonRenommable:P:='L''objet #1 ne peut pas être renommé.';
  er_ProtoTitreEntreCrochets:P:='Le titre d''un prototype doit'+chr(13)+'être écrit entre crochets.';
  er_protoPasDeLigneDeFin:P:='Il manque la ligne de fin'+chr(13)+'de définition du prototype.';
  er_protoTexteTropLong:P:='Le texte définissant le prototype est trop long.';
  er_protoNeFabriqueRien:P:='Le prototype ne crée aucun objet.';
  er_protoObjetsDonnesEnTete:P:='Tous les objets donnés doivent être'+chr(13)+'en tête de la définition du prototype.';
  er_protoObjetPasDuBonCode:P:='Un prototype ne peut créer #1.';
  er_protoPhraseModeleAbsente:P:='Il manque la phrase modèle du prototype.';
  er_protoErreurDansVec:P:='Erreur dans l''utilisation de vec.';
  er_protoNomInconnu:P:='Nom inconnu : #1.';
  er_protoPasDeNomEnTetePhraseModele:P:='Le nom de l''objet créé par le prototype doit'+chr(13)+'être écrit au début de la ''phrase modèle''.';
  er_protoDeuxNomsCollesIncompatibles:P:='Les noms des objets qui ne sont '+chr(13)+'pas des points doivent être séparés.';
	er_protoManqueObjetsDonnesDansPhraseModele:P:='La phrase modèle doit comporter'+chr(13)+'les noms de tous les objets donnés.';
  er_protoAntecedentMauvaisGenre:P:='L''objet #1 ne peut être utilisé'+chr(13)+'comme antécédent dans un prototype.';
  er_protoTitreIncorrect:P:='Les caractères ] [ % sont interdits dans le titre.';
  er_protoObjetDonneInutilise:P:='L''objet #1 n''est pas utilisé'+chr(13)+' dans la construction de #2.';
  er_protoObjetResultatDonne:P:='Le résultat ne doit pas être un objet donné.';
  er_protoTropDeVariablesMuettes:P:='Le nombre de variables muettes est limité à 3.';
  er_protoInviteManquante:P:='Invite manquante dans un prototype.';


  phrInfoAccesInterdit:P:='Objet d''accès interdit';
  phrInfoBloque:P:='Objet interdit de pilotage';
  phrInfoProtege:P:='Objet protégé';
  phrInfoBloqueProtege:P:='Objet interdit de pilotage et protégé';
  phrInfoTit:P:='Informations sur un objet';
  phrInfoPoint:P:='point';
  phrInfoCercle:P:='cercle';
  phrInfoArc:P:='arc de cercle';
  phrInfoRepere:P:='repère';
  phrInfoNombre:P:='nombre réel';
  phrInfoFonction:P:='fonction';
  phrInfoFonction2variables:P:='fonction à 2 variables';
  phrInfoFonction3variables:P:='fonction à 3 variables';
  phrInfoUniteDeLongueur:P:='unité de longueur';
  phrInfoRectangle:P:='rectangle';
  phrInfoPolygone:P:='polygone';
  phrInfoVecteur:P:='vecteur';
  phrInfoTransformation:P:='transformation';
  phrInfoCourbe:P:='courbe';
  phrInfoAffichage:P:='affichage';
  phrInfoCadre:P:='cadre';
  phrInfoCommande:P:='commande';
  phrInfoDemiPlan:P:='demi-plan';
  phrInfoDroite:P:='droite';
  phrInfoDemiDroite:P:='demi-droite';
  phrInfoSegment:P:='segment';
  phrInfoProtegeArappelLimite:P:='Objet protégé à rappel limité';
  phrInfoSuite:P:='suite';
  phrInfoMaillage:P:='maillage';
	phrInfoPlan:P:='plan';
	phrInfoPolygoneConvexe:P:='polygone convexe';
	phrInfoPolyedreConvexe:P:='polyèdre convexe';
	phrInfoSphere:P:='sphère';
	phrInfoPatronPolyedre:P:='patron de polyèdre';
	phrInfoCylindre:P:='cylindre';
	phrInfoCone:P:='cône';
	phrInfoTroncDeCone:P:='tronc de cône';
	phrInfoCalottespherique:P:='calotte sphérique';
  phrInviteDefaut:P:='Antécédent';
  phrInviteResultatDefaut:P:='Résultat';
  phrAideDefaut:P:='Aide particulière non écrite.';

{Phrases supplémentaires oubliées et rajoutées pour version multilingue}
  PhrSuppAide:P:='Aide';
  PhrSuppFichiers:P:='Fichiers';
  PhrSuppFichierEnLectureSeule:P:='est un fichier en lecture seule';
  PhrSuppDessinNonCopiable:P:='dessin non copiable';
  PhrSuppEditeurExpression:P:='Editeur d''expression';
  PhrSuppEditeurTexteMath:P:='Editeur de texte mathématique';
  PhrSuppEditeurTexteFigure:P:='Edition du texte';
  PhrSuppEditeurCeTexteEstExecutable:P:='Ce texte est exécutable.'+chr(13)+'Remplacer la figure actuelle?';
  PhrSuppEditeurTexteIncorrect:P:='texte incorrect non appliqué.';
  PhrSuppEditeurFichierIncorrect:P:='Le texte contenu dans ce fichier'+chr(13)+'est incorrect. Le charger quand même?';
  PhrSuppEditeurEnregistrerTexteIncorrect:P:='Le texte de l''éditeur est incorrect.'+chr(13)+'Voulez-vous enregistrer quand même?';
  PhrSuppEditeurEnregistrerTexteModifie:P:='Le texte de l''éditeur a été modifié.'+chr(13)+'Voulez-vous fermer quand même?';
	MotSuppCouleurRVB:P:='couleur RVB(';
  PhrSuppObjetsDeLaFigure:P:='Objets de la figure';
  PhrSuppAucunObjet:P:='Aucun objet disponible';
  PhrSuppUneCouleurStandard:P:='Une couleur non standard va être'+chr(13)+'remplacée par une couleur standard.'+chr(13)+'Voulez-vous faire ce remplacement ?';
  PhrSuppTableauDeValeurs:P:='Tableau de valeurs';
  PhrSuppCopierLeTableau:P:='Copier le tableau';
  PhrSuppOption:P:='Option';
  PhrSuppVirguleDecimale:P:='Utiliser la virgule décimale';
  PhrSuppMenusAutorises:P:='Menus autorisés';
  PhrSuppMenusInterdits:P:='Menus interdits';
  PhrSuppFiltrerLesMenus:P:='Filtrer les menus';
  PhrSuppInviteNomFonction:P:='Nom de la fonction';
  PhrSuppAntecedentImage:P:='Antécédent   Image';
  PhrSuppAjouter:P:='Ajouter';
  PhrSuppAntecedents:P:='   Antécédents';
  PhrSuppImages:P:='    Images';
  PhrSuppAvecInterpolation:P:='Avec interpolation';
  {Pour FenEditTM et FenEditExpr}
	cm_EditeurTexteMathAppliquer:P:='&Appliquer';
	cm_EditeurTexteMathCopierLeDessin:P:='Copier le &dessin';
	MotLabelExpressionEnLigne:P:='Expression en ligne';
	MotLabelExpressionDessinee:P:='Expression dessinée';
	MotLabelTexteEnLigne:P:='Texte avec expressions non dessinées';
	MotLabelTexteDessine:P:='Texte avec expressions dessinées';
	PhraseExpressionIncorrecte:P:='L''écriture est incorrecte; Confirmez vous?';
	{pour InfoEtBoutons}
	PhrSuppAlerteEnHaut:P:=',en haut';
	PhrSuppAlerteEnBas:P:=',en bas';
	PhrSuppAlerteAGauche:P:=',à gauche';
	PhrSuppAlerteADroite:P:=',à droite';

  PhrSuppEditionCommentaire:P:='Edition du commentaire';

{Pour Geoplace}
  itemNouvelleFigureDuPlan:P:='Nouvelle figure du &plan';
	itemNouvelleFigureDeLespace:P:='Nouvelle figure de l''&espace';
	itemOuvrir:P:='&Ouvrir';
  itemQuitterGeoplace:P:='&Quitter';
  itemOptionsGeoplace:P:='&Options';
  itemLangueGeoplace:P:='&Langue';
  itemFrancaisGeoplace:P:='&Français';
  itemAnglaisGeoplace:P:='&Anglais';
  itemAllemandGeoplace:P:='A&lleman&d';
  itemItalienGeoplace:P:='&Italien';
	itemEspagnolGeoplace:P:='&Espagnol';
	itemAideGE32PourGeoplace:P:='Aide pour l''&espace';
  itemAideGP32PourGeoplace:P:='Aide pour le &plan';
  itemAideGeoplace:P:='Aide pour &Geoplan-Geospace';
  itemAproposGeoplace:P:='&A propos';
  itemFenetreGeoplace:P:='Fe&nêtre';
  itemCascadeGeoplace:P:='&Cascade';
  itemMosaiqueHGeoplace:P:='Mosaïque &horizontale';
  itemMosaiqueVGeoplace:P:='Mosaïque &verticale';
	itemBarreDoutilsGeoplace:P:='&Barre d''outils';
  itemFermerFigureActiveGeoplace:P:='&Fermer la figure active';
  survolBoutonChargerGeoplace:P:='Ouvrir une figure du plan ou de l''espace';
	survolBoutonSauverGeoplace:P:='Sauver la figure active';
	survolBoutonRappelsGeoplace:P:='Rappel des objets de la figure';
	survolBoutonStyleGeoplace:P:='Ouvrir la boite de styles';
	survolBoutonInferieurGeoplace:P:='Agrandir le dessin (plus près)';
	survolBoutonSuperieurGeoplace:P:='Réduire le dessin (plus loin)';
	survolBoutonLoupeGeoplace:P:='Agrandir l''affichage des noms';
	survolBoutonRepereOxyGeoplace:P:='Afficher le repère prédéfini';
	survolBoutonLimiteImageGeoplace:P:='Afficher le cadre limitant l''image';
	survolBoutonBisGeoplace:P:='Répéter la dernière option du menu';
	survolBoutonModifierDupliquerGeoplace:P:='Modifier / Dupliquer';
	survolBoutonTraceGeoplace:P:='Mode Trace';
	survolBoutonTraceAlaDemandeGeoplace:P:='Mode Trace à la demande';
	survolBoutonFilDeFerGeoplace:P:='Vue en "fil de fer"';
	survolBoutonPointillesGeoplace:P:='Parties cachées en pointillé';
	survolBoutonVuePrecedenteGeoplace:P:='Vue précédente';
	survolBoutonVueSuivanteGeoplace:P:='Vue suivante';
	survolBoutonProjectionObliqueGeoplace:P:='Projection oblique';
	survolBoutonPlanDeFaceMaintenuGeoplace:P:='Plan de face maintenu';
	survolBoutonPlanIsoleGeoplace:P:='Vue d''un plan isolé';
  survolBoutonAvanceHistorique:P:='Avancer dans l''historique';
  survolBoutonReculeHistorique:P:='Reculer dans l''historique';
  survolBoutonAideHistorique:P:='Aide de l''historique';
  survolBoutonArretHistorique:P:='Arrêter l''historique';
  figureGeoplanOuGeospace:P:='Figure Géoplan ou Géospace';
  texteErroneAcorriger:P:='Attention figure vide pour l''instant...'
  +chr(13)+'Texte à corriger puis à exécuter dans l''éditeur.';
  itemFermer:P:='&Fermer';
  itemAutreTexte:P:='&Texte auxiliaire';
  phrTexteAuxiliaireModifie:P:='Le texte auxiliaire a été modifié.'+chr(13)
  	+'Voulez-vous enregistrer ses modifications?';
  phrTitAidePourPrototype:P:='Aide pour prototype';
	phrBtnAideGenerale:P:='Aide générale';
  phrConfiguereImprimante:P:='&Configurer l''imprimante';
  fermerDialogueAvantChangementDeLangue:P:='Fermer les dialogues ouverts'
  	+chr(13)+'avant un changement de langue.';
  itemAssocierGeoplace:P:='&Associer';
  phrVoulezVousAssocier:P:='Voulez-vous associer les fichiers figures'
  	               +#13#10+'Geoplan (.g2w) et Geospace (.g3w)'
                   +#13#10+'à cette version de Geoplan-Geospace ?';
  phrTitAssocierFichiers:P:='Associer les fichiers';
  phrPreferences:P:='&Préférences';
	phrFichierDInitialisations:P:='Fichier de configuration';
	phrOptionsDesMenus:P:='Options des menus :';
	phrAutresChoix:P:='Autres choix :';
	phrDossierTravailInitial:P:='Dossier de travail initial :';
	motBoutonParcourir:P:='Parcourir';
	phrVoirAideNouvelleFigure:P:='Voir l''aide pour personnaliser les "Nouvelles figures".';
  phrOuvrirUneFigureDuPlan:P:='&Ouvrir une figure du plan';
  phrOuvrirUneFigureDeLespace:P:='O&uvrir une figure de l''espace';
  phrFigureGeoplanPourOuvrir:P:='Figure Géoplan';
	phrFigureGeospacePourOuvrir:P:='Figure Géospace';
  phrFiguresSurFondNoir:P:='&Figures sur fond noir';
  phrPrefOuvrirFiguresSurFondNoir:P:='Ouvrir les figures sur fond noir';
  phrPrefOuvrirUneSeuleFigureAlaFois:P:='Ouvrir une seule figure à la fois';
  phrPrefOuvrirSansBarreDoutils:P:='Ouvrir sans barre d''outils';
  phrPrefSansMessageSauvegarde:P:='Quitter sans proposer de sauvegarde';
  phrPrefSansFichierRecent:P:='Ne pas proposer les fichiers récemment ouverts';
  phrPrefInterdireMultiLancement:P:='Interdire d''ouvrir plusieurs instances de Geoplan-Geospace';
  phrOptionsDesMenusAretirer:P:='Options à retirer des menus :';
  phrInfoMonoFenetre:P:='Geoplan-Geospace est configuré pour'+
  	#13#10+'n''autoriser qu''une seule figure ouverte.';
	phrFichierNonValide:P:='Fichier non valide :';
	phrCopieNonEffectuee:P:='Copie du texte non effectuée';
	phrHauteurDessinTropGrande:P:='La hauteur du texte est trop grande.';
  phrEnregistrerUneImage:P:='Enre&gistrer une image';
	phrFiltreEnregistrerImage:
  P:='Image point par point compressée (*.jpg)|*.jpg|Métafichier vectorisé (*.emf)|*.emf';

{Pour GP0}
	PhrGP0DessinPassif:P:='GEOPLAN'+chr(13)+'DESSIN'+chr(13)+'PASSIF';

{GPEdit}
  cm_EditCut:P:='&Couper';
  cm_EditCopy:P:='C&opier';
  cm_EditPaste:P:='Co&ller';
  cm_EditClear:P:='&Supprimer';
  cm_EditUndo:P:='&Annuler';
  cm_EditFind:P:='';
  cm_EditReplace:;
  cm_EditFindNext:;

  cm_FileNew:;
  cm_FileOpen:P:='&Charger';
  cm_FileSave:P:='E&nregistrer';
  cm_FileSaveAs:P:='En&registrer sous';
  cm_Exit:P:='';

	cm_ToutSelectionner:P:='Selectionner &tout';
  cm_Fichier:P:='&Fichier';
  cm_ListeDesPhrases:P:='&Liste des phrases';
  cm_Redo:P:='&Refaire';

{------------FIN TRADUCTION (Phrases de test et de code------}
{anciennes phrases de test à ne pas traduire}
	phrExistence:P:='Existence d''un objet #1';
	phrExistenceDeGenre:P:='Existence de #1 de genre #2';
	phrEgaliteDesValeursDesFonctions:P:='Egalité des valeurs des fonctions #1 et #2 sur #3,#4';
	phrEgaliteDesValeursDesFonctionsPrecision:P:='Egalité des valeurs des fonctions #1 et #2 sur #3,#4 (tolérance: #5)';
	phrEgaliteDesFonctions:P:='Egalité des fonctions #1 et #2 sur #3,#4';
	phrEgaliteDesFonctionsPrecision:P:='Egalité des fonctions #1 et #2 sur #3,#4 (tolérance: #5)';
	phrEgaliteDesValeursPrecision:P:='Egalité des valeurs de #1 et #2 (tolérance: #3)';
	phrEgaliteDesValeurs:P:='Egalité des valeurs de #1 et #2';
	phrEgaliteDesObjetsPrecision:P:='Egalité de #1 et #2 (tolérance: #3)';
	phrEgaliteDesObjets:P:='Egalité de #1 et #2';
	phrValeurDuPointSurValeurDe:P:='Valeur du point #1 sur valeur de #2';
	phrValeurDuPointSurValeurDePrecision:P:='Valeur du point #1 sur valeur de #2 (tolérance: #3)';
	phrPointSur:P:='Point #1 sur #2';
	phrPointSurPrecision:P:='Point #1 sur #2 (tolérance: #3)';
	phrParallelismeDesValeursDesDroites:P:='Parallélisme des valeurs des droites #1 et #2';
	phrParallelismeDesValeursDesDroitesPrecision:P:='Parallélisme des valeurs des droites #1 et #2 (tolérance: #3)';
	phrParallelismeDesDroites:P:='Parallélisme des droites #1 et #2';
	phrParallelismeDesDroitesPrecision:P:='Parallélisme des droites #1 et #2 (tolérance: #3)';
	phrOrthogonaliteDesValeursDesDroites:P:='Orthogonalité des valeurs des droites #1 et #2';
	phrOrthogonaliteDesValeursDesDroitesPrecision:P:='Orthogonalité des valeurs des droites #1 et #2 (tolérance: #3)';
	phrOrthogonaliteDesDroites:P:='Orthogonalité des droites #1 et #2';
	phrOrthogonaliteDesDroitesPrecision:P:='Orthogonalité des droites #1 et #2 (tolérance: #3)';
	phrExistenceAvecAntecedents:P:='Existence d''un objet #1 ayant #2 parmi ses antécédents';
	phrExistenceAveccode:P:='Existence d''un objet #1, #2';
  phrExistenceAveccode2:P:='Existence d''un objet #1, #2';
{celle-ci sera prioritaire
nouvelles phrases de test}
  phrTestExistence:P:='Teste existence d''un objet #1';
  phrTestMemesAntecedentsDirects:P:='Teste #1 et #2 ont les mêmes antécédents directs';
  phrTestExistenceValeurEgaleA:P:='Teste existence d''un objet de valeur égale à la valeur de #1';
  phrTestExistenceValeurEgaleAPrecision:P:='Teste existence d''un objet de valeur égale à la valeur de #1 (tolérance: #2)';
  phrTestExistenceEgaleA:P:='Teste existence d''un objet égal à #1';
  phrTestExistenceEgaleAPrecision:P:='Teste existence d''un objet égal à #1 (tolérance: #2)';
	phrTestExistenceDeGenre:P:='Teste existence d''un objet #1 de genre #2';
	phrTestEgaliteDesValeursDesFonctions:P:='Teste égalité des valeurs des fonctions #1 et #2 sur #3,#4';
	phrTestEgaliteDesValeursDesFonctionsPrecision:P:='Teste égalité des valeurs des fonctions #1 et #2 sur #3,#4 (tolérance: #5)';
	phrTestEgaliteDesFonctions:P:='Teste égalité des fonctions #1 et #2 sur #3,#4';
	phrTestEgaliteDesFonctionsPrecision:P:='Teste égalité des fonctions #1 et #2 sur #3,#4 (tolérance: #5)';
  phrTestEgaliteDesValeursDesSuitesPrecision:P:='Teste égalité des valeurs des suites #1 et #2 sur #3,#4 (tolérance: #5)';
  phrTestEgaliteDesValeursDesSuites:P:='Teste égalité des valeurs des suites #1 et #2 sur #3,#4';
  phrTestEgaliteDesSuitesPrecision:P:='Teste égalité des suites #1 et #2 sur #3,#4 (tolérance: #5)';
  phrTestEgaliteDesSuites:P:='Teste égalité des suites #1 et #2 sur #3,#4';
  phrTestEgaliteDesEnsemblesPrecision:P:='Teste égalité des ensembles #1 et #2 (tolérance: #3)';
  phrTestEgaliteDesEnsembles:P:='Teste égalité des ensembles #1 et #2';
	phrTestEgaliteDesValeursPrecision:P:='Teste égalité des valeurs de #1 et #2 (tolérance: #3)';
	phrTestEgaliteDesValeurs:P:='Teste égalité des valeurs de #1 et #2';
	phrTestEgaliteDesObjetsPrecision:P:='Teste égalité de #1 et #2 (tolérance: #3)';
	phrTestEgaliteDesObjets:P:='Teste égalité de #1 et #2';
  phrTestPartieR:P:='Teste #1 est une partie de R';
  phrTestExpressionAlgebrique:P:='Teste #1 est une expression algébrique';
  phrTestExpressionVectorielle:P:='Teste #1 est une expression vectorielle';
  phrTestOrdreCroissantDesValeursDesNombres:P:='Teste valeur de #1 inférieure à valeur de #2';
  phrTestOrdreCroissantDesNombres:P:='Teste #1 inférieur à #2';
	phrTestValeurDuPointSurValeurDe:P:='Teste valeur du point #1 sur valeur de #2';
	phrTestValeurDuPointSurValeurDePrecision:P:='Teste valeur du point #1 sur valeur de #2 (tolérance: #3)';
	phrTestPointSur:P:='Teste point #1 sur #2';
	phrTestPointSurPrecision:P:='Teste point #1 sur #2 (tolérance: #3)';
	phrTestParallelismeDesValeursDesDroites:P:='Teste parallélisme des valeurs des droites #1 et #2';
	phrTestParallelismeDesValeursDesDroitesPrecision:P:='Teste parallélisme des valeurs des droites #1 et #2 (tolérance: #3)';
	phrTestParallelismeDesDroites:P:='Teste parallélisme des droites #1 et #2';
	phrTestParallelismeDesDroitesPrecision:P:='Teste parallélisme des droites #1 et #2 (tolérance: #3)';
	phrTestOrthogonaliteDesValeursDesDroites:P:='Teste orthogonalité des valeurs des droites #1 et #2';
	phrTestOrthogonaliteDesValeursDesDroitesPrecision:P:='Teste orthogonalité des valeurs des droites #1 et #2 (tolérance: #3)';
	phrTestOrthogonaliteDesDroites:P:='Teste orthogonalité des droites #1 et #2';
	phrTestOrthogonaliteDesDroitesPrecision:P:='Teste orthogonalité des droites #1 et #2 (tolérance: #3)';
	phrTestExistenceAvecAntecedents:P:='Teste existence d''un objet #1 ayant #2 parmi ses antécédents';
	phrTestExistenceAveccode:P:='Teste existence d''un objet #1, #2';
  phrTestExistenceAveccode2:P:='Teste existence d''un objet #1, #2';

{celle-ci sera prioritaire}
  phrTestObjetAAntecedentsVariables:P:='Teste #1 a des antécédents variables';
  phrTestObjetVariable:P:='Teste #1 variable';


(*END

STRINGTABLE
BEGIN

#pragma PHRASES CODE POUR LES POINTS
*)
BasePhrCode+cm_PointLibre:P:='point libre';
BasePhrCode+cm_PointACoordonneesEntieres:P:='point libre à coordonnées entières';
BasePhrCode+cm_PointDansCadre:P:='point libre dans un cadre';
BasePhrCode+cm_PointMobileSurDroite:P:='point libre sur une droite';
BasePhrCode+cm_PointMobileSurSegment:P:='point libre sur un segment';
BasePhrCode+cm_PointMobileSurCercle:P:='point libre sur un cercle';
BasePhrCode+cm_PointMobileSurdemiDroite:P:='point libre sur une demi-droite';
BasePhrCode+cm_PointMobileSurArc:P:='point libre sur un arc';
BasePhrCode+cm_PointaAbscisseEntiere:P:='point sur droite à abscisse entière';

BasePhrCode+cm_PointReperedansPlan:P:='point repéré dans le plan';
BasePhrCode+cm_PointRepereSurDroite:P:='point repéré sur une droite';
BasePhrCode+cm_PointRepereSurDemiDroite:P:='point repéré sur une demi-droite';
BasePhrCode+cm_PointRepereSurCercle:P:='point repéré sur un cercle';

BasePhrCode+cm_InterDroites:P:='intersection de deux droites';
BasePhrCode+cm_InterDC2pts:P:='intersection droite-cercle (2 points)';
BasePhrCode+cm_InterDC1pt:P:='intersection droite-cercle (2° point)';
BasePhrCode+cm_InterCC2pts:P:='intersection 2 cercles (2 points)';
BasePhrCode+cm_InterCC1pt:P:='intersection 2 cercles (2° point)';

BasePhrCode+cm_Milieu:P:='milieu';
BasePhrCode+cm_CentreDeGravite:P:='centre de gravité';
BasePhrCode+cm_CentreCercleInscrit:P:='centre du cercle inscrit';
BasePhrCode+cm_CentreCercleCirconscrit:P:='centre du cercle circonscrit';
BasePhrCode+cm_Orthocentre:P:='orthocentre';
BasePhrCode+cm_CentreCerclePredefini:P:='centre d''un cercle';
BasePhrCode+cm_Barycentre:P:='barycentre de points pondérés';

BasePhrCode+cm_ParPredefinie:P:='image par transformation déjà créée';
BasePhrCode+cm_ParSymetrieAxiale:P:='image par symétrie axiale';
BasePhrCode+cm_ParSymetrieCentrale:P:='image par symétrie centrale';
BasePhrCode+cm_ParTranslation:P:='image par translation vectorielle';
BasePhrCode+cm_ParTranslationPointImage:P:='image par translation point-image';
BasePhrCode+cm_ParRotAngleNum:P:='image par rotation angle mesuré';
BasePhrCode+cm_ParRotAngle3pt:P:='image par rotation angle 3 points';
BasePhrCode+cm_ParHomRapport:P:='image par homothétie centre-rapport';
BasePhrCode+cm_ParHomImage:P:='image par homothétie centre-point-image';
BasePhrCode+cm_ParSimilitudeCentreAngleRapport:P:='image par similitude centre-angle-rapport';
BasePhrCode+cm_ParSimilitudeCentrePointImage:P:='image par similitude centre-point-image';
BasePhrCode+cm_ParProjection:P:='image par projection orthogonale';
BasePhrCode+cm_ParProjectionSurDroiteParallelementADroite:P:='image par projection sur droite parallèlement à droite';
(*    
#pragma PHRASES CODE POUR LES LIGNES
*)
BasePhrCode+cm_Segments:P:='segment';
BasePhrCode+cm_DemiDroites:P:='demi-droite';

BasePhrCode+cm_Droites2pts:P:='droite définie par 2 points';
BasePhrCode+cm_Parallele:P:='droite parallèle à une droite';
BasePhrCode+cm_Perpendiculaire:P:='droite perpendiculaire à une droite';
BasePhrCode+cm_Mediatrice:P:='médiatrice';
BasePhrCode+cm_Bissectrice:P:='bissectrice';
BasePhrCode+cm_DroitePtCoef:P:='droite définie par point et coefficient directeur';
BasePhrCode+cm_DroiteEquation:P:='droite donnée par une équation';
BasePhrCode+cm_DroiteNommeeDeuxPoints:P:='droite nommée définie par 2 points';
BasePhrCode+cm_DroiteAvecRepere:P:='droite munie d''un repère';
BasePhrCode+cm_DroiteImage:P:='droite image d''une droite';
BasePhrCode+cm_DemiDroiteNommee:P:='demi-droite nommée définie par 2 points';
BasePhrCode+cm_segmentNomme:P:='segment nommé défini par 2 points';

BasePhrCode+cm_CerCentreRayon:P:='cercle défini par centre et rayon';
BasePhrCode+cm_CerCentrePoint:P:='cercle défini par centre et point';
BasePhrCode+cm_CerCirconscrit:P:='cercle circonscrit';
BasePhrCode+cm_CerInscrit:P:='cercle inscrit';
BasePhrCode+cm_CerCentreTangente:P:='cercle défini par centre et tangente';
BasePhrCode+cm_CerDiametre:P:='cercle défini par un diamètre';
BasePhrCode+cm_CerImage:P:='cercle image d''un cercle';

BasePhrCode+cm_DemiCercle:P:='demi-cercle';
BasePhrCode+cm_ArcDefiniParCercle:P:='arc (2 points sur cercle)';
BasePhrCode+cm_ArcDefiniParCentre:P:='arc (centre et 2 points)';
BasePhrCode+cm_RectDiagonale:P:='rectangle (diagonale)';
BasePhrCode+cm_RectNumerique:P:='rectangle (coordonnées)';
BasePhrCode+cm_PolygoneParSommets:P:='polygone';
BasePhrCode+cm_PolygoneRegulier:P:='polygone régulier';

BasePhrCode+cm_CourbeGraphe:P:='graphe d''une fonction d''une variable déjà créée';
BasePhrCode+cm_grapheFonction:P:='graphe d''une fonction d''une variable';
BasePhrCode+cm_CourbeLieu:P:='lieu d''un point';
BasePhrCode+cm_CourbeParametree:P:='courbe paramétrée';
BasePhrCode+cm_Polaire:P:='courbe en coordonnées polaires';
BasePhrCode+cm_GrapheSuite:P:='graphe d''une suite';
(*#pragma PHRASES CODE DU MENU TRANSFORMATIONS*)
BasePhrCode+cm_Translation:P:='translation définie par un vecteur';
BasePhrCode+cm_TranslationPointImage:P:='translation point-image';
BasePhrCode+cm_SymetrieAxiale:P:='symétrie axiale';
BasePhrCode+cm_SymetrieCentrale:P:='symétrie centrale';
BasePhrCode+cm_RotAngleNum:P:='rotation (angle numérique)';
BasePhrCode+cm_RotAngle3pt:P:='rotation (angle défini par 3 points)';
BasePhrCode+cm_HomothetieDefinieParRapport:P:='homothétie centre-rapport';
BasePhrCode+cm_HomothetieDefinieParImage:P:='homothétie centre-point-image';
BasePhrCode+cm_SimilitudeCentreAngleRapport:P:='similitude centre-angle-rapport';
BasePhrCode+cm_SimilitudeCentrePointImage:P:='similitude centre-point-image';
BasePhrCode+cm_Composee:P:='transformation composée';
(*#pragma PHRASES CODE DU MENU NUMERIQUE*)
BasePhrCode+cm_VariableEntiere:P:='variable entière libre dans un intervalle';
BasePhrCode+cm_VariableReelle:P:='variable réelle libre dans un intervalle';
BasePhrCode+cm_VariableEntiereLibre:P:='variable entière libre';
BasePhrCode+cm_VariableReelleLibre:P:='variable réelle libre';
BasePhrCode+cm_CalculAlgebrique:P:='calcul algébrique';
BasePhrCode+cm_FonctionNumerique:P:='fonction (expression à 1 variable)';
BasePhrCode+cm_fonctionExpression2var:P:='fonction (expression à 2 variables)';
BasePhrCode+cm_fonctionExpression3var:P:='fonction (expression à 3 variables)';
BasePhrCode+cm_fonctionDefinieParValeurs:P:='fonction définie par valeurs';
BasePhrCode+cm_SuiteNonRecurrente:P:='suite définie sans récurrence';
BasePhrCode+cm_SuiteRecurrenteDordre1:P:='suite récurrente d''ordre 1';
BasePhrCode+cm_SuiteRecurrenteDordre2:P:='suite récurrente d''ordre 2';
BasePhrCode+cm_CalLongueurSegment:P:='longueur d''un segment';
BasePhrCode+cm_CalRayonCercle:P:='rayon d''un cercle';
BasePhrCode+cm_CalCoefficientDirecteur:P:='coefficient directeur';
BasePhrCode+cm_CalAireTriangle:P:='aire d''un triangle';
BasePhrCode+cm_CalDistancePointDroite:P:='distance d''un point à une droite';
BasePhrCode+cm_CalAbscissePointSurDroite:P:='abscisse d''un point sur une droite';
BasePhrCode+cm_CalAngleGeometrique:P:='angle géométrique';
BasePhrCode+cm_CalAngleVecteurs:P:='angle de vecteurs';
BasePhrCode+cm_CalProduitScalaire:P:='produit scalaire';
BasePhrCode+cm_CalAbscissePointDansPlan:P:='abscisse d''un point dans le plan';
BasePhrCode+cm_CalOrdonneePointDansPlan:P:='ordonnée d''un point dans le plan';
BasePhrCode+cm_CalAbscisseVecteur:P:='abscisse d''un vecteur';
BasePhrCode+cm_CalOrdonneeVecteur:P:='ordonnée d''un vecteur';
(*
#pragma PHRASES CODE DIVERS CREATIONS
*)
BasePhrCode+cm_Cadre:P:='cadre';
BasePhrCode+cm_Repere:P:='repère';
BasePhrCode+cm_UniteDeLongueur:P:='unité de longueur';
BasePhrCode+cm_Calculvectoriel:P:='vecteur donné par une expression';
BasePhrCode+cm_VecteurRepere:P:='vecteur donné par ses coordonnées';
BasePhrCode+cm_DemiPlanDroitePoint:P:='demi-plan défini par droite et point';
BasePhrCode+cm_DemiPlanInequation:P:='demi-plan défini par une inéquation';
(*#pragma PHRASES CODE DU MENU AFFICHAGES*)
BasePhrCode+cm_F9ScalaireDejaDefini:P:='affichage de la valeur d''une variable numérique';
BasePhrCode+cm_F9CoordonneesPoint:P:='affichage des coordonnées d''un point';
BasePhrCode+cm_F9EquationDroite:P:='affichage d''une équation d''une droite (type AX+BY=C)';
BasePhrCode+cm_F9EquationReduite:P:='affichage de l''équation d''une droite (type Y=AX+B ou X=A)';
BasePhrCode+cm_AffichageLongueurSegment:P:='affichage de la longueur d''un segment';
BasePhrCode+cm_AffichageAireTriangle:P:='affichage de l''aire d''un triangle';
BasePhrCode+cm_AffichageAngleGeometrique:P:='affichage d''une mesure d''un angle géométrique';
BasePhrCode+cm_affichageTexte:P:='affichage d''un texte';
(*#pragma PHRASES CODE DU MENU COMMANDES*)
BasePhrCode+cm_ComCreationIterative:P:='commande de création itérative';
BasePhrCode+cm_ComDessin:P:='commande de dessin en bloc';
BasePhrCode+cm_ComDessinParEtapes:P:='commande de dessin par étapes';
BasePhrCode+cm_ComAleatoire:P:='commande d''affectations aléatoires';
BasePhrCode+cm_ComPosition:P:='commande d''affectations mémorisées';
BasePhrCode+cm_ComTrace:P:='commande d''entrée en mode trace';
BasePhrCode+cm_ComAffectation:P:='commande d''affectations directes';
BasePhrCode+cm_ComZoomSurPoint:P:='commande de zoom sur point';
BasePhrCode+cm_ComTraceALaDemande:P:='commande d''entrée en mode trace à la demande';
BasePhrCode+cm_ComSelection:P:='commande de sélection pour pilotage au clavier';
BasePhrCode+cm_ComRepetition:P:='commande de répétition de commandes';
BasePhrCode+cm_ComNettoyageTraces:P:='commande de sortie d''un mode Trace';
BasePhrCode+cm_comTableauDeValeurs:P:='commande de tableau de valeurs';

BasePhrCodeBis+cm_CourbeGraphe:P:='graphe d''une fonction prédéfinie';
BasePhrCodeBis+cm_grapheFonction:P:='graphe d''une fonction';
BasePhrCodeBis+cm_FonctionNumerique:P:='fonction';
BasePhrCodeBis+cm_InterDroites:P:='intersection de droites';
BasePhrCodeBis+cm_InterDC2pts:P:='intersections droite-cercle (2 points)';
BasePhrCodeBis+cm_InterCC2pts:P:='intersections 2 cercles (2 points)';
BasePhrCodeBis+cm_PointDansCadre:P:='point libre dans cadre';
BasePhrCodeBis+cm_PointMobileSurDroite:P:='point libre sur droite';
BasePhrCodeBis+cm_PointMobileSurSegment:P:='point libre sur segment';
BasePhrCodeBis+cm_PointMobileSurCercle:P:='point libre sur cercle';
BasePhrCodeBis+cm_PointMobileSurdemiDroite:P:='point libre sur demi-droite';
BasePhrCodeBis+cm_PointMobileSurArc:P:='point libre sur arc';
BasePhrCodeBis+cm_ParPredefinie:P:='image par transformation prédéfinie';
BasePhrCodeBis+cm_Parallele:P:='parallèle';
BasePhrCodeBis+cm_Perpendiculaire:P:='perpendiculaire';
BasePhrCodeBis+cm_Composee:P:='composée';
BasePhrCodeBis+cm_F9ScalaireDejaDefini:P:='valeur d''une variable numérique déjà définie';
BasePhrCodeBis+cm_F9EquationDroite:P:='équation d''une droite (type AX+BY=C)';
BasePhrCodeBis+cm_F9EquationReduite:P:='équation d''une droite (type Y=AX+B ou X=A)';
BasePhrCodeBis+cm_CalAbscissePointDansPlan:P:='abscisse d''un point';
BasePhrCodeBis+cm_CalOrdonneePointDansPlan:P:='ordonnée d''un point';

{Phrases concernant les complexes}
  {items de menus}
  cm_dansPlanComplexe:P:='&Avec les complexes';
    cm_pointRepereAffixe:P:='&Point d''affixe donnée dans le plan complexe';
    cm_vecteurRepereAffixe:P:='&Vecteur d''affixe donnée dans le plan complexe';
    cm_affixePoint:P:='&Affixe d''un point dans le plan complexe';
    cm_affixeVecteur:P:='A&ffixe d''un vecteur dans le plan complexe';
    cm_expressionComplexe:P:='&Complexe défini par une expression';
    cm_fonctionDeCdansC:P:='&Fonction de C dans C';
  {phrases d'invite}
  phrInvAffixe:P:='Expression de l''affixe:';
  phrInvNomDeLaffixe:P:='Nom de l''affixe:';
  phrInvExpressionAlgebriqueComplexe:P:='Expression algébrique complexe:';
  phrInvNomDuComplexe:P:='Nom du complexe:';
  {phrases d'erreur}

  {titres de boites de dialogue}
  BasePhrTit+cm_pointRepereAffixe:P:='Point d''affixe donnée dans le plan complexe';
  BasePhrTit+cm_vecteurRepereAffixe:P:='Vecteur d''affixe donnée dans le plan complexe';
  BasePhrTit+cm_affixePoint:P:='Affixe d''un point dans le plan complexe';
  BasePhrTit+cm_affixeVecteur:P:='Affixe d''un vecteur dans le plan complexe';
  BasePhrTit+cm_expressionComplexe:P:='Complexe défini par une expression';
  BasePhrTit+cm_fonctionDeCdansC:P:='Fonction de C dans C';
  {phrases de définition des objets}
  phrRapExpressionComplexe:P:='#2 complexe égal à #1';
  phrRapPointRepereParAffixe:P:='#2 point d''affixe #1';
  phrRapVecteurDaffixeDonnee:P:='#2 vecteur d''affixe #1';
  phrRapAffixeDunPoint:P:='#2 affixe du point #1';
  phrRapAffixeDunVecteur:P:='#2 affixe du vecteur #1';
  phrRapFonctionDeCdansC:P:='#3 fonction de C dans C: #1|->#2';
  phrRapComplexeDonne:P:='#1 complexe donné';
  phrRapFonctionDeCdansCdonnee:P:='#1 fonction de C dans C donnée';
  phrRapVariableComplexeMuette:P:='#1 variable complexe muette';
  {autres phrases}
  phrInfoNombreComplexe:P:='nombre complexe';
  phrInfoFonctionDeCdansC:P:='fonction de C dans C';

else P:='numero de phrase non présent sur la liste';
 END {du case NumeroPhrase of};
 Result:=P;
end;
end.





