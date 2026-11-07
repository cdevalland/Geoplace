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
{version du 16-11-2002 MLH}
Unit GEchainesFrancais;
interface
Uses GCconst,GEconst,GPGEimpor;
Function ChaineSelonNumeroFrancais(NumeroPhrase:word):string;

implementation
Function ChaineSelonNumeroFrancais(NumeroPhrase:word):string;
var P:string;
BEGIN
Case NumeroPhrase of
	{Une phrase par langue pour Figure Geospace}
	phrFigureGeospaceFrancais:P:='Figure Géospace';
  phrFigureGeospaceAnglais:P:='Geospace figure (English)';
  phrFigureGeospaceAllemand:P:='Geospace Figur (Deutsch)';
  phrFigureGeospaceItalien:P:='Geospace Figura (Italiano)';

  phrGrosAlias:P:='A la place de #1, afficher en grand: #2';
	phralias:P:='A la place de #1, afficher: #2';

	phrRapPointLibre:P:='#1 point libre dans l''espace';
	phrRapPointMobileDansPlan:P:='#2 point libre dans le plan #1';
	phrRapPointMobileSurSegment:P:='#2 point libre sur le segment #1';
	phrRapPointMobileSurDroite:P:='#2 point libre sur la droite #1';
	phrRapPointMobileSurCercle:P:='#2 point libre sur le cercle #1';
	phrRapPointACoordEntieres:P:='#2 point libre à coordonnées entières (repère #1)';
	phrRapPointMobileSurDemiDroite:P:='#2 point libre sur la demi-droite #1';
	phrRapPointMobileSurArc:P:='#2 point libre sur l''arc #1';
	phrRapPointaAbscisseEntiere:P:='#2 point libre d''abscisse entière dans le repère de la droite #1';
	phrRapPointLibreDansPolygone:P:='#2 point libre dans le polygone #1';
	phrRapPointLibreSurSphere:P:='#2 point libre sur la sphère #1';

	phrRapPointRepereDroiteUL:P:='#3 point d''abscisse #2 dans le repère #1 (unité de longueur #4)';
	phrRapPointRepereDroite:P:='#3 point d''abscisse #2 dans le repère #1';
	phrRapPointReperePlanUL:P:='#4 point de coordonnées (#2,#3) dans le repère #1 (unité de longueur #5)';
	phrRapPointReperePlan:P:='#4 point de coordonnées (#2,#3) dans le repère #1';
	phrRapPointRepereEspaceUL:P:='#5 point de coordonnées (#2,#3,#4) dans le repère #1 (unité de longueur #6)';
	phrRapPointRepereEspace:P:='#5 point de coordonnées (#2,#3,#4) dans le repère #1';
	phrRapPointSurDemiDroite:P:='#4 point sur demi-droite #2, distance à l''origine #3 (unité de longueur #1)';
	phrRapMilieu:P:='#2 milieu du segment #1';

	phrRapInterDroitePlan:P:='#3 point d''intersection de la droite #1 et du plan #2';
	phrRapPointInterDroites:P:='#3 point d''intersection des droites #1 et #2';
	phrRapUnPointInterDroiteCercle:P:='#4 point d''intersection #1 de la droite #2 et du cercle #3';
	phrRapUnPointInterDeuxCercles:P:='#4 point d''intersection #1 des cercles #2 et #3';
	phrRapPointInterDroiteCercleAutre:P:='#4 point d''intersection de la droite #1 et du cercle #2 autre que #3';
	phrRapPointInterDeuxCerclesAutre:P:='#4 point d''intersection des cercles #1 et #2 autre que #3';
	phrRapInterDroiteSphere2pts:P:='#4 point d''intersection #1 de la droite #2 et de la sphère #3';
	phrRapInterDroiteSphere1pt:P:='#4 point d''intersection de la droite #1 et de la sphère #2 autre que #3';

	phrRapCentreDeGravite:P:='#2 centre de gravité du triangle #1';
	phrRapCentreDuCercleCirconscrit:P:='#2 centre du cercle circonscrit au triangle #1';
	phrRapCentreDuCercleInscrit:P:='#2 centre du cercle inscrit dans le triangle #1';
	phrRapOrthocentre:P:='#2 orthocentre du triangle #1';
	phrRapCentreCercle:P:='#2 centre du cercle #1';
	phrRapBarycentreUL:P:='#2 barycentre de #1 (unité de longueur #3)';
	phrRapBarycentre:P:='#2 barycentre de #1';

	phrRapPointImageParTransformationPredefinie:P:='#3 image du point #2 par la transformation #1';
	phrRapPointImageParTranslationUL:P:='#3 image de #2 par la translation de vecteur #1 (unité de longueur #4)';
	phrRapPointImageParTranslation:P:='#3 image de #2 par la translation de vecteur #1';
	phrRapPointImageParSymetrieCentrale:P:='#3 image de #2 par la symétrie de centre #1';
	phrRapPointImageParSymetrieAxiale:P:='#3 image de #2 par la symétrie d''axe #1';
	phrRapPointImageParProjectionOrthogonaleSurDroite:P:='#3 projeté orthogonal de #2 sur la droite #1';
	phrRapPointImageParHomothetieDeRapportDonneUL:P:='#4 image de #3 par l''homothétie de centre #1 et de rapport #2 (unité de longueur #5)';
	phrRapPointImageParHomothetieDeRapportDonne:P:='#4 image de #3 par l''homothétie de centre #1 et de rapport #2';
	phrRapPointImageParHomothetieDonneePar2Points:P:='#5 image de #4 par l''homothétie de centre #1 transformant #2 en #3';
	phrRapPointImageParRotationAxeAngleUL:P:='#5 image de #4 par la rotation d''axe #2 et d''angle #3 (#1) (unité de longueur #6)';
	phrRapPointImageParRotationAxeAngle:P:='#5 image de #4 par la rotation d''axe #2 et d''angle #3 (#1)';
	phrRapPointImageParSymetriePlane:P:='#3 image de #2 dans la symétrie par rapport au plan #1';
	phrRapPointImageParProjectionOrthogonaleSurPlan:P:='#3 projeté orthogonal de #2 sur le plan #1';
	phrRapParTranslationPointImage:P:='#4 image de #3 par la translation transformant #1 en #2';
	phrRapPointImageParProjectionSurPlanParallelementADroite:P:='#4 projeté de #3 sur le plan #1 parallèlement à la droite #2';

	phrRapSegment:P:='Segment #1';
	phrRapDemiDroite:P:='Demi-droite #1';
	phrRapDroite:P:='Droite #1';
	phrRapDroiteParallele:P:='#3 droite parallèle à #2 passant par #1';
	phrRapDroitePerpendiculaireAplan:P:='#3 droite perpendiculaire au plan #2 passant par #1';
	phrRapDroitePerpendiculaire:P:='#3 droite perpendiculaire à la droite #2 passant par #1';
	phrRapDroiteInterPlans:P:='#3 droite d''intersection des plans #1 et #2';
	phrRapDroitevecteurDirecteurUL:P:='#3 droite passant par #1 et de vecteur directeur #2 (unité de longueur #4)';
	phrRapDroiteVecteurDirecteur:P:='#3 droite passant par #1 et de vecteur directeur #2';
	phrRapBissectrice:P:='#2 bissectrice de l''angle #1';
	phrRapDroiteImage:P:='#3 image de la droite #1 par la transformation #2';
	phrRapDroiteAvecRepereUL:P:='#5 droite munie du repère (#1,#2) graduation #3 sur [#4] (unité de longueur #6)';
	phrRapDroiteAvecRepere:P:='#5 droite munie du repère (#1,#2) graduation #3 sur [#4]';
  phrRapDroiteNommeeDeuxPoints:P:='#2 droite (#1)';
  phrRapDemiDroiteNommee:P:='#3 demi-droite d''origine #1 passant par #2';
  phrRapSegmentNomme:P:='#2 segment [#1]';

	phrRapCerclePlanCentrePoint:P:='#4 cercle de centre #2 passant par #3 dans le plan #1';
	phrRapCercleAxePoint:P:='#3 cercle d''axe #1 passant par #2';
	phrRapCercleCirconscrit:P:='#2 cercle circonscrit au triangle #1';
	phrRapCercleInscrit:P:='#2 cercle inscrit dans le triangle #1';
	phrRapCerclePlanCentreRayon:P:='#5 cercle de centre #3 et de rayon #4 dans le plan #2 (unité #1)';
	phrRapInterPlanSphere:P:='#3 section de la sphère #1 par le plan #2';
	phrRapCercleInterSpheres:P:='#3 cercle d''intersection des sphères #1 et #2';

	phrRapArcAxeOrigineExtremite:P:='#4 arc de cercle d''axe #1, d''origine #2 et d''extrémité #3';

	phrRapPlanParallele:P:='#3 plan passant par #1 et parallèle au plan #2';
	phrRapPlanPerpendiculaire:P:='#3 plan passant par #1 et perpendiculaire à la droite #2';
	phrRapPlanEquationUL:P:='#3 plan d''équation #2 dans le repère #1 (unité de longueur #4)';
	phrRapPlanEquation:P:='#3 plan d''équation #2 dans le repère #1';
	phrRapPlanMediateur:P:='#2 plan médiateur du segment #1';
	phrRapPlanRepereUL:P:='#4 plan muni du repère (#1,#2,#3) (unité de longueur #5)';
	phrRapPlanRepere:P:='#4 plan muni du repère (#1,#2,#3)';
	phrRapPlanParalleleA2droites:P:='#4 plan passant par #1 et parallèle aux droites #2 et #3';
	phrRapPlanNommeTroisPoints:P:='#2 plan (#1)';
	phrRapPlanPointDroite:P:='#3 plan défini par le point #1 et la droite #2';
	phrRapPlanDeuxDroites:P:='#3 plan défini par les droites #1 et #2';

	phrRapLieuUL:P:='#4 lieu du point #2, pilote #1 (#3 points) (unité de longueur #5)';
	phrRapLieu:P:='#4 lieu du point #2, pilote #1 (#3 points)';
	phrRapCourbeParametreeUL:P:='#8 courbe paramétrée par X=#3, Y=#4, Z=#5, #2 décrivant [#6] (#7 points, repère #1) (unité de longueur #9)';
	phrRapCourbeParametree:P:='#8 courbe paramétrée par X=#3, Y=#4, Z=#5, #2 décrivant [#6] (#7 points, repère #1)';
	phrRapGrapheFonctionUL:P:='#5 courbe définie par Y=#2, X décrivant [#3] (#4 points, repère #1) (unité de longueur #6)';
	phrRapGrapheFonction:P:='#5 courbe définie par Y=#2, X décrivant [#3] (#4 points, repère #1)';

  phrRapGrapheFonctionA2variablesUL:P:='#7 graphe de #2 sur [#3] x [#5] (#4 x #6 points, repère #1) (unité de longueur #8)';
  phrRapGrapheFonctionA2variables:P:='#7 graphe de #2 sur [#3] x [#5] (#4 x #6 points, repère #1)';
  phrRapLieuA2pilotesUL:P:='#6 lieu du point #5, pilotes #1 et #3 (#2 x #4 points) (unité de longueur #7)';
  phrRapLieuA2pilotes:P:='#6 lieu du point #5, pilotes #1 et #3 (#2 x #4 points)';

	phrRapTranslationUL:P:='#2 translation de vecteur #1 (unité de longueur #3)';
	phrRapTranslation:P:='#2 translation de vecteur #1';
	phrRapComposee:P:='#3 composée: #1 suivie de #2';
	phrRapSymetrieCentrale:P:='#2 symétrie de centre #1';
	phrRapSymetrieAxiale:P:='#2 symétrie d''axe #1';
	phrRapSymetriePlane:P:='#2 symétrie par rapport au plan #1';
	phrRapHomothetieDefinieParRapportUL:P:='#3 homothétie de centre #1 et de rapport #2 (unité de longueur #4)';
	phrRapHomothetieDefinieParRapport:P:='#3 homothétie de centre #1 et de rapport #2';
	phrRapHomothetieDefinieParImage:P:='#4 homothétie de centre #1 transformant #2 en #3';
	phrRapRotAngleNumUL:P:='#4 rotation d''axe #2 et d''angle #3 (#1) (unité de longueur #5)';
	phrRapRotAngleNum:P:='#4 rotation d''axe #2 et d''angle #3 (#1)';
	phrRapRotAxePointImage:P:='#4 rotation définie par l''axe #1 et les points #2 et #3';
	phrRapTranslationPointImage:P:='#3 translation transformant #1 en #2';

	phrRapComDessin:P:='#3 (touche #2) dessin en bloc de #1';
	phrRapComDessinParEtapes:P:='#3 (touche #2) dessin par étapes de #1';
	phrRapComAleatoire:P:='#3 (touche #2) affectation aléatoire de #1';
	phrRapComPosition:P:='#3 (touche #2) position mémorisée de #1';
	phrRapComVueMemorisee:P:='#2 (touche #1) vue mémorisée';
	phrRapComPlanDeFace:P:='#4 (touche #3) vue de face du plan #1 en #2 étape(s)';
	phrRapComRotationRelativeUL:P:='#5 (touche #4) rotation relative d''angle #3 (#1) dirigée par #2 (unité de longueur #6)';
	phrRapComRotationRelative:P:='#5 (touche #4) rotation relative d''angle #3 (#1) dirigée par #2';
	phrRapComRotationAbsolueUL:P:='#7 (touche #6) rotation absolue d''angle #5 (#1) dirigée par (#2,#3,#4) (unité de longueur #8)';
	phrRapComRotationAbsolue:P:='#7 (touche #6) rotation absolue d''angle #5 (#1) dirigée par (#2,#3,#4)';
	phrRapComTrace:P:='#3 (touche #2) garder la trace de #1';
	phrRapComTraceALaDemande:P:='#3 (touche #2) garder à la demande la trace de #1';
	phrRapComSelection:P:='#3 (touche #2) sélection de #1 pour pilotage au clavier';
	phrRapComAffectation:P:='#4 (touche #3) valeur(s) de #2 affectée(s) à #1';
	phrRapComRepetitionUL:P:='#5 (touche #4) répéter #2 fois: #1 (délai #3 ms) (unité de longueur #6)';
	phrRapComRepetition:P:='#5 (touche #4) répéter #2 fois: #1 (délai #3 ms)';
	phrRapComNettoyageTraces:P:='#2 (touche #1) quitter un mode trace';
	phrRapComCreationIterative:P:='#5 (touche #4) itération: #1 en remplaçant #2 respectivement par #3';
	phrRapComProjectionOblique:P:='#4 (touche #3) projection oblique de paramètres #1, #2';
	phrRapComProjectionObliqueUL:P:='#4 (touche #3) projection oblique de paramètres #1, #2 (unité de longueur #5)';
  phrRapComTableauDeValeurs:P:='#6 (touche #5) tableau de #1 à partir de #2 (pas #3) (#4 lignes)';

	phrRapCalDistancePointPlan:P:='#4 distance du point #2 au plan #3 (unité de longueur #1)';
	phrRapCalDistancePointDroite:P:='#4 distance du point #2 à la droite #3 (unité de longueur #1)';
	phrRapCalRayonCercle:P:='#3 rayon de #2 (unité de longueur #1)';
	phrrapCalVolumeSolide:P:='#3 volume du solide #2 (unité de longueur #1)';
	phrRapCalAngleGeometrique:P:='#3 mesure de l''angle géométrique #2 en #1';
	phrRapCalAireConvexe:P:='#3 aire du convexe #2 (unité de longueur #1)';
	phrRapCalAireTriangle:P:='#3 aire du triangle #2 (unité de longueur #1)';
	phrRapCalAbscissePointSurDroite:P:='#3 abscisse de #1 dans le repère #2';
	phrRapCalAbscissePoint:P:='#3 abscisse du point #2 (repère #1)';
	phrRapCalOrdonneePoint:P:='#3 ordonnée du point #2 (repère #1)';
	phrRapCalCotePoint:P:='#3 cote du point #2 (repère #1)';
	phrRapCalAbscisseVecteurUL:P:='#3 abscisse du vecteur #2 (repère #1) (unité de longueur #4)';
	phrRapCalAbscisseVecteur:P:='#3 abscisse du vecteur #2 (repère #1)';
	phrRapCalOrdonneeVecteurUL:P:='#3 ordonnée du vecteur #2 (repère #1) (unité de longueur #4)';
	phrRapCalOrdonneeVecteur:P:='#3 ordonnée du vecteur #2 (repère #1)';
	phrRapCalCoteVecteurUL:P:='#3 cote du vecteur #2 (repère #1) (unité de longueur #4)';
	phrRapCalCoteVecteur:P:='#3 cote du vecteur #2 (repère #1)';
	phrRapPerimetrePolygone:P:='#3 périmètre du polygone #2 (unité de longueur #1)';

	phrRapRepereUL:P:='#5 repère (#1,#2,#3,#4) (unité de longueur #6)';
	phrRapRepere:P:='#5 repère (#1,#2,#3,#4)';
	phrRapUniteDeLongueurUL:P:='#2 unité de longueur (vecteur unitaire #1) (unité de longueur #3)';
	phrRapUniteDeLongueur:P:='#2 unité de longueur (vecteur unitaire #1)';
	phrRapVecteurRepere:P:='#5 (#2,#3,#4) (repère #1)';
  phrRapFonction3varUL:P:='#5 fonction:(#1,#2,#3)|->#4 (unité de longueur #6)';
	phrRapFonction3var:P:='#5 fonction: (#1,#2,#3)|->#4';
  phrRapFonction2varUL:P:='#4 fonction:(#1,#2)|->#3 (unité de longueur #5)';
	phrRapFonction2var:P:='#4 fonction: (#1,#2)|->#3';
	phrRapFonctionUL:P:='#3 fonction:#1|->#2 (unité de longueur #4)';
	phrRapFonction:P:='#3 fonction: #1|->#2';
  phrRapFonctionDefinieParValeurs:P:='#2 fonction définie par valeurs (#1 interpolation)';
	phrRapPolygoneConvexeDefiniParSommets:P:='#2 polygone convexe de sommets #1';
	phrRapPolygoneImage:P:='#3 image du polygone #1 par la transformation #2';
	phrRapPolygoneRegulierUL:P:='#4 polygone régulier d''axe #1, de sommet #2, à #3 côtés (unité de longueur #5)';
	phrRapPolygoneRegulier:P:='#4 polygone régulier d''axe #1, de sommet #2, à #3 côtés';
	phrRapPolygoneEnveloppe:P:='#2 polygone enveloppe convexe de #1';
	phrRapPolyedreConvexe:P:='#2 polyèdre convexe de sommets #1';
	phrRapInterPolyedreDemiEspace:P:='#4 intersection du polyèdre #3 et du demi-espace (#1,#2)';
	phrRapInterPolyedres:P:='#3 intersection des polyèdres #1 et #2';
	phrRapPolyedreImage:P:='#3 image du polyèdre #1 par la transformation #2';
	phrRapSectionPlanPolyedre:P:='#3 section du polyèdre #1 par le plan #2';
	phrRapPrismeRegulier:P:='#6 prisme régulier d''axe #2, hauteur #3, base de sommet #4 à #5 côtés (unité de longueur #1)';
	phrRapPyramideReguliere:P:='#6 pyramide régulière d''axe #2, hauteur #3, base de sommet #4 à #5 côtés (unité de longueur #1)';
	phrRapPolyedreEnveloppe:P:='#2 polyèdre enveloppe convexe de #1';
	phrRapSphereCentreRayon:P:='#4 sphère de centre #2 et de rayon #3 (unité de longueur #1)';
	phrRapPatronPolyedreUL:P:='#3 patron du polyèdre #1, coefficient d''ouverture #2 (unité de longueur #4)';
	phrRapPatronPolyedre:P:='#3 patron du polyèdre #1, coefficient d''ouverture #2';
	phrRapCylindreAxeRayon:P:='#4 cylindre de rayon #3 et d''axe le segment #2 (unité de longueur #1)';
	phrRapCone:P:='#5 cône de sommet #2 et de base de centre #3 et de rayon #4 (unité de longueur #1)';
	phrRapTroncDeCone:P:='#6 tronc de cône de bases (#2, #3) et (#4, #5) (unité de longueur #1)';
	phrRapCalotteSpherique:P:='#4 intersection de la sphère #3 et du demi-espace (#1,#2)';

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
	phrRapAffichageLongueurSegment:P:='#4 affichage de la longueur du segment #2 (unité #1) (#3 décimales)';
	phrRapAffichageCoordonneesPoint:P:='#4 affichage des coordonnées du point #2 (repère #1) (#3 décimales)';
	phrRapAffichageEquationPlan:P:='#4 affichage d''une équation du plan #2 (repère #1) (#3 décimales)';
  phrRapAffichageTexte:P:='#2 affichage du texte: #1';

	phrRapVecteurRepereUL:P:='#5 (#2,#3,#4) (repère #1) (unité de longueur #6)';
	phrRapCalculAlgebriqueUL:P:='#2 = #1 (unité de longueur #3)';
	phrRapCalculAlgebrique:P:='#2 = #1';

	phrRapPointo:P:='#1 origine du repère #2';
	phrRapDroiteox:P:='#1 droite portant l''axe des abscisses de #2';
	phrRapDroiteoy:P:='#1 droite portant l''axe des ordonnées de #2';
	phrRapDroiteoz:P:='#1 droite portant l''axe des cotes de #2';
	phrRapRepereRxyz:P:='#1 repère orthonormal direct';
	phrRapVecteuri:P:='#1 premier vecteur de base de #2';
	phrRapVecteurj:P:='#1 deuxième vecteur de base de #2';
	phrRapVecteurk:P:='#1 troisième vecteur de base de #2';
	phrRapUnite:P:='#1 unité de longueur liée au repère #2';
	phrRapTime:P:='#1 représente l''heure (en secondes)';
	phrRapIndisponible:P:='(*) interdit de pilotage';
	phrRapNonValide:P:='xx objet actuellement non valide';
	phrRapTitre:P:=' : Rappel des objets';

  phrRapPointDonne:P:='#1 point donné';
  phrRapDroiteDonnee :P:='#1 droite donnée';
	phrRapDemiDroiteDonnee:P:='#1 demi-droite donnée';
	phrRapCercleDonne:P:='#1 cercle donné';
  phrRapArcDonne:P:='#1 arc donné';
	phrRapReelDonne:P:='#1 réel donné';
	phrRapVecteurDonne:P:='#1 vecteur donné';
	phrRapRepereDonne:P:='#1 repère donné';
	phrRapUniteDeLongueurDonnee:P:='#1 unité de longueur donnée';
  phrRapBisUniteDeLongueurDonnee:P:='#1 unité de longueur donné';
	phrRapTransformationDonnee:P:='#1 transformation donnée';
  phrRapFonctionDonnee :P:='#1 fonction donnée';
  phrRapSuiteDonnee :P:='#1 suite donnée';
  phrRapVariableMuette:P:='#1 variable muette';
  phrRapFonction2VariablesDonnee :P:='#1 fonction à 2 variables donnée';
  phrRapFonction3VariablesDonnee :P:='#1 fonction à 3 variables donnée';
  phrRapPlanDonne :P:='#1 plan donné';
  phrRapPolyedreDonne :P:='#1 polyèdre donné';
  phrRapSphereDonnee :P:='#1 sphère donnée';
  phrRapConeDonne :P:='#1 cône donné';
  phrRapCylindreDonne :P:='#1 cylindre donné';
  phrRapTroncDeConeDonne :P:='#1 tronc de cône donné';
  phrRapPolygoneConvexeDonne :P:='#1 polygone convexe donné';
  phrRapSegmentDonne:P:='#1 segment donné';

	phrObjetLibre1param:P:='Objet libre #1, paramètre: #2';
	phrObjetLibre2param:P:='Objet libre #1, paramètres: #2, #3';
	phrObjetLibre3param:P:='Objet libre #1, paramètres: #2, #3, #4';
	phrObjetLibrevaleur:P:='Objet libre #1, valeur: #2';
	phrObjetDessinable:P:='Dessin de #1: #2';
	phrUxyzParRapportAFenetre:P:='Uxyz par rapport à la petite dimension de la fenêtre: #1';
	phrOrientationRxyz:P:='Rotations de Rxyz: verticale: #1 horizontale: #2 frontale: #3';
	phrPositionRxyz:P:='Paramètres de position de Rxyz: #1, #2';
	phrNumeroVersion:P:='Numéro de version: #1';
	phrTitre:P:='Titre: #1';
	phrLibreActif:P:='Objet libre actif au clavier: #1';
	phrHauteurZoneAffichage:P:='Hauteur de la zone des affichages: #1';
	phrObjetsLibresBloques:P:='Objets libres bloqués: #1';
	phrObjetsAccesInterdit:P:='Objets d''accès interdit: #1';
	phrObjetsProteges:P:='Objets protégés: #1';
	phrDessinLimite:P:='Dessins limités au convexe #1: #2';
	phrPilotageEnBoucle:P:='Pilotage en boucle pour: #1';
	phrAffichageEnGrosCaracteres:P:='Affichage en gros caractères';
	phrNomDesPointsNonAffiches:P:='Noms des points non affichés';
	phrPositionDeLAffichage:P:='Position de l''affichage #1: (#2,#3)';
	phrParametresComPosition:P:='Paramètres pour #1: #2';
	phrCommentaire:P:='Commentaire';
	phrOptionsInterdites:P:='Options interdites: #1';
	phrPasDePilotage:P:='Pas de pilotage au clavier de #1: #2 (#3)';
	phrDelaiDeMiseAlheure:P:='Heure mise à jour toutes les #1 ms';
	phrRepereParDefaut:P:='Repère par défaut: #1';
	phrUniteDeLongueurParDefaut:P:='Unité de longueur par défaut: #1';
	phrAnglesEnDegresParDefaut:P:='Angles en degrés par défaut';
	phrChangementDeCadrageInterdit:P:='Changement de cadrage interdit';
	phrFilDeFer:P:='Figure en fil de fer';
	phrPartiesCacheesEnPointille:P:='Parties cachées en pointillé';
	phrRepereRxyzAffiche:P:='Repère Rxyz affiché';
	phrLimiteImage:P:='Double cadre limitant l''image (impression ou copie) : (#1 , #2) >> (#3 , #4) par rapport à la fenêtre';
	phrParametresImpression:P:='Paramètres d''impression : #1, #2 égale à #3 mm';
	phrParametresCopieAjustee:P:='Paramètres de copie ajustée : #1, #2 égale à #3 mm';
	phrProjectionOblique:P:='Projection oblique';
	phrParametresProjection:P:='Paramètres de projection: #1, #2';
	phrPlanDeFaceParDefaut:P:='Plan de face par défaut: #1 en #2 étapes';
	phrPlanIsoleParDefaut:P:='Plan #1 isolé par défaut';
	phrPlanIsole:P:='Plan #1 isolé';
	phrPlanDeFaceMaintenu:P:='Plan de face maintenu de face';
	phrFinDeLaFigure:P:='Fin de la figure';
	phrChangementDeVueInterdit:P:='Changement de vue interdit';
  phrParametresLimiteImage:P:='Paramètres du double cadre limitant l''image : #1, #2 égale à #3 mm';
  phrSelectionTrace:P:='Sélection pour trace: #1';
  phrSuiteSelectionTrace:P:='Suite de la sélection pour trace: #1';
  phrValeursPour:P:='Valeurs pour #1: #2';
  phrPrefCopieImpression:P:='Préférences pour l''impression ou la copie ajustée :';
	phrLargeurParDefaut:P:='Unité de référence : #1 égale à #2 mm';
	phrTypeDeCopieParDefaut:P:='Type de copie : #1';

{#pragma Phrases liées aux prototypes}
	phrDebutDe:P:='Début de #1';
	phrFinDe:P:='Fin de #1';
	phrDescriptionInterface:P:='Description de l''interface';

{phrases programmeur devant être écrites initialement dans le texte}
  phrProtegerSaufRedefinition:P:='Protéger #1 sauf d''une redéfinition';
  phrObjetsARappelLimite:P:='Objets protégés à rappel limité: #1';
  phrExportationInterdite:P:='Exportation interdite';
  phrPointLibreColle:P:='Le point #1 doit coller au point #2';
  phrCouleurDeFond:P:='Couleur du fond: #1';
	phrInterdireCreationDesHS:P:='Interdire la création des objets non valides';
	phrAutoriserCreationDesHS:P:='Autoriser la création des objets non valides';
	phrDemarrerAffichageEnGrosCaracteres:P:='Démarrer avec l''affichage en gros caractères';
	phrDemarrerModeTrace:P:='Démarrer en mode trace';
	phrDemarrerModeTraceALaDemande:P:='Démarrer en mode trace à la demande';
	phrDemarrerExecuterCommande:P:='Démarrer en exécutant #1 fois la ou les commandes associées à la touche #2';
	phrDemarrerExecuterCommandeNom:P:='Démarrer en exécutant  #1 fois les commandes #2';
	phrDemarrerTempsActif:P:='Démarrer avec le temps actif';
	phrDemarrerEnAffichantLeCommentaire:P:='Démarrer en affichant le commentaire';
  phrPrototypePriveDeMenu:P:='Prototype non accessible par le menu';

{phrases utiles seulement en programmation extérieure}
	phrSupprimer:P:='Supprimer #1';
	phrAutoriserAcces:P:='Autoriser accès à #1';
	phrDeproteger:P:='Déprotéger #1';
	phrDebloquer:P:='Débloquer #1';
	phrRenommer:P:='Renommer #1: #2';
	phrAffecterVariableNumerique:P:='Affecter la variable numérique #1, valeur: #2';
	phrAffecterPointSurPoint:P:='Affecter le point libre #1, valeur: #2';
	phrAffecterPointparCoordonnees:P:='Affecter le point libre #1, coordonnées: (#2,#3,#4) dans le repère #5';
	phrHistorique:P:='Historique';
	phrAutoriserPiloter:P:='Autoriser piloter #1';
	phrModeTrace:P:='Mode trace';
	phrModeTraceALaDemande:P:='Mode Trace à la demande';
	phrSortirModeTrace:P:='Sortir du mode Trace';
	phrAnnulerAnnuler:P:='Annuler Annuler';
	phrAnnuler:P:='Annuler';
	phrExecuterCommande:P:='Exécuter #1 fois la ou les commandes associées à la touche #2';
 	phrExecuterCommandeNom :P:='Exécuter #1 fois les commandes #2';
	phrImportationActive:P:='Importation active';
	phrImportationInactive:P:='Importation inactive';
	phrChangementDeCadrageAutorise:P:='Changement de cadrage autorisé';
	phrDessiner:P:='Dessiner #1';
	phrGommer:P:='Gommer #1';
	phrAutoriserOptions:P:='Autoriser les options : #1';
	phrMettrePlanDeFace:P:='Mettre de face le plan #1 en #2 étapes';
	phrNePlusIsolerUnPlan:P:='Ne plus isoler un plan';
	phrProjectionOrthogonale:P:='Projection orthogonale';
	phrModeOpaque:P:='Mode opaque';
	phrRepereRxyzNonAffiche:P:='Repère Rxyz non affiché';
	phrPasDeRotationClavier:P:='Pas de rotation au clavier en degrés: #1';
	phrPlanDeFaceNonMaintenuDeFace:P:='Plan de face non maintenu de face';
	phrModeOpaqueAvecPointille:P:='Mode avec pointillés';
	phrNomDesPointsAffiches:P:='Nom des points affichés';
	phrExportationAutorisee:P:='Exportation autorisée';
	phrTempsActif:P:='Temps actif';
	phrTempsInactif:P:='Temps inactif';
	phrChangementDeVueAutorise:P:='Changement de vue autorisé';
	phrImportationRotationsActive:P:='Importation des rotations de Rxyz active';
	phrImportationRotationsInactive:P:='Importation des rotations de Rxyz inactive';
	phrExportationRotationsActive:P:='Exportation des rotations de Rxyz active';
	phrExportationRotationsInactive:P:='Exportation des rotations de Rxyz inactive';
  phrSupprimerAntecedents:P:='Supprimer pour #1 les images de: #2';
  phrChangerDessin:P:='Changer le dessin de #1, particularités: #2';

{#pragma phrases pour fourniture de texte}
  phrTexteFigure:P:='Texte de la figure';
  phrLigneCreation:P:='Phrase de création de #1';
  phrLigneCreationAuDelaDe:P:='Phrases de création au-delà de #1';
  phrDernierLibreBouge:P:='Nom du dernier objet libre bougé';
	phrNomPilotableAuClavier:P:='Nom de l''objet pilotable au clavier';

  phrBisObjetDessinable:P:='Objet dessinable #1, particularités: #2';
	phrBisSphere:P:='#4 sphère de centre #2 et de rayon #3 (unité #1)';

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
	MotMarqueNonDessinee:P:='marque non dessinée';
	MotNomNonDessine:P:='nom non dessiné';
	MotTirete:P:='tireté';
	MotTraitEpais:P:='trait épais';
	MotNonGradue:P:='non gradué';
	MotChiffre:P:='avec marques numériques';
	MotQuadrille:P:='avec quadrillage';
	MotOpaque:P:='opaque';
	MothHorizontal:P:='hachures horizontales';
	MothVertical:P:='hachures verticales';
	MothDiagonal:P:='hachures diagonales';
	MothDiagonalInverse:P:='hachures diagonales inverses';
	MotNonDessine:P:='non dessiné';
	MotPointsLies:P:='points liés';
	MotEspace:P:='Espace';
	MotDegre:P:='degré';
	MotRadian:P:='radian';
	MotModifiable:P:='modifiable';
	MotNonModifiable:P:='non modifiable';
	MotRelatifFenetre:P:='/ fenêtre';
	MotRelatifArc:P:='/ arc';
	MotRelatifCercle:P:='/ cercle';
	MotRelatifSegment:P:='/ segment';
	MotRelatifRepereDemiDroite:P:='/ repère de la demi-droite';
	MotRelatifUxyz:P:='/ Uxyz';
	MotEnBoucle:P:='en boucle';
	MotRelatifRepereDroite:P:='/ repère de la droite';
	MotOuvert:P:='ouvert';
	MotFerme:P:='fermé';
	MotDessine:P:='dessiné';
	MotPointsNonLies:P:='points non liés';
	MotPointsFins:P:='points fins';
	MotMarqueFine:P:='marque fine';
	MotMarqueEpaisse:P:='marque épaisse';
	motNomAuDessus:P:='nom au-dessus';
	motNomAuDessous:P:='nom au-dessous';
	motNomAdroite:P:='nom à droite';
	motNomAgauche:P:='nom à gauche';
	motLargeurImage:P:='largeur de l''image';
	motUniteUxyz:P:='unité de longueur Uxyz';
	MotNoirEtBlanc:P:='noir et blanc';
	MotCouleur:P:='couleur';
	MotPoint:P:='point';
	MotDemiDroite:P:='demi-droite';
	MotDroite:P:='droite';
	MotSegment:P:='segment';
	MotCourbe:P:='courbe';
	MotCercle:P:='cercle';
	MotArc:P:='arc de cercle';
	MotRepere:P:='repère';
	MotNombreReel:P:='nombre réel';
	Motvecteur:P:='vecteur';
	MotFonction:P:='fonction';
	MotTransformation:P:='transformation';
	MotPlan:P:='plan';
	MotPolygoneConvexe:P:='polygone convexe';
  MotAffichage:P:='affichage';
  MotSphere:P:='sphère';
  MotCone:P:='cône';
  MotAvec:P:='avec';
  MotSans:P:='sans';
  MotTroncDeCone:P:='tronc de cône';
  MotCylindre:P:='cylindre';
  MotPolyedreConvexe:P:='polyèdre convexe';
  MotSuite:P:='suite';
  MotMain:P:='main';
  MotUniteDeLongueur:P:='unité de longueur';
  MotCommande:P:='commande';
  MotFonctionA2Variables:P:='fonction à 2 variables';
  MotFonctionA3Variables:P:='fonction à 3 variables';
  MotPatronPolyedre:P:='patron de polyèdre';
  MotCalotteSpherique:P:='calotte sphérique';{PS actuellement inutilisé}
  MotVectoriseCouleur:P:='vectorisée en couleur';{type de copie :}
  MotVectoriseNoirEtBlanc:P:='vectorisée en noir et blanc';{type de copie :}
  MotPointParPointCouleur:P:='point par point en couleur';{type de copie :}
  MotPointLiePilote1:P:='lignes de niveau du premier paramètre';
  MotPointLiePilote2:P:='lignes de niveau du deuxième paramètre';
{
#pragma  *****************************************
#pragma  ***  TABLE DE CHAINES POUR LES MENUS  ***
#pragma  *****************************************
}
	cm_Creer:P:='&Créer';
		cm_Point:P:='&Point';
			cm_PointMobile:P:='&Point libre';
				cm_PointLibre:P:='Dans l''&espace';
				cm_PointACoordonneesEntieres:P:='A coordonnées &entières';
				cm_PointMobileSurSegment:P:='Sur un &segment';
				cm_PointMobileSurdemiDroite:P:='Sur une de&mi-droite';
				cm_PointMobileSurDroite:P:='Sur une &droite';
				cm_PointMobileSurCercle:P:='Sur un ce&rcle';
				cm_PointMobileSurArc:P:='Sur un &arc';
				cm_PointaAbscisseEntiere:P:='A a&bscisse entière';
				cm_PointMobileDansPlan:P:='Dans un &plan';
				cm_pointLibreDansPolygone:P:='Dans un pol&ygone';
				cm_pointLibreSurSphere:P:='Sur une sp&hère';
			cm_pointRepere:P:='Point &repéré';
				cm_pointRepereEspace:P:='Dans l''&espace';
				cm_PointReperedansPlan:P:='Dans un &plan';
				cm_PointRepereSurDroite:P:='Sur une &droite';
				cm_PointRepereSurDemiDroite:P:='Sur une d&emi-droite';
			cm_InterDroites:P:='&Intersection 2 droites';
			cm_interDroitePlan:P:='Intersection droite-plan';
			cm_InterDroiteCercle:P:='I&ntersection droite-cercle';{sous-menu dans les GPchaines}
			cm_InterCercles:P:='In&tersection 2 cercles';{sous-menu dans les GPchaines}
			cm_InterDroiteSphere:P:='Intersection droite-&sphère';
				cm_InterDroiteSphere2pts:P:='&2 points';
				cm_InterDroiteSphere1pt:P:='&Deuxième point';
			cm_Milieu:P:='&Milieu';
			cm_Centre:P:='&Centre (divers)';{sous-menu dans les GPchaines}
			cm_Barycentre:P:='&Barycentre';
			cm_Transformes:P:='P&oint image par';
				cm_ParPredefinie:P:='&Transformation déjà créée';
				cm_ParSymetrieAxiale:P:='Symétrie &axiale';
				cm_ParSymetrieCentrale:P:='Symétrie &centrale';
				cm_ParTranslation:P:='Translation (&vecteur)';
				cm_ParTranslationPointImage:P:='Tra&nslation (point-image)';
				cm_parRotationAxeAngle:P:='&Rotation (axe-angle)';
				cm_ParHomRapport:P:='&Homothétie (centre-rapport)';
				cm_ParHomImage:P:='H&omothétie (centre-point-image)';
				cm_ParSymetriePlane:P:='Symétrie par rapport à un plan';
				cm_ParProjectionOrthogonaleSurPlan:P:='Pro&jection orthogonale sur un plan';
				cm_ParProjectionOrthogonaleSurDroite:P:='Projection orthogonale sur une &droite';
        cm_parProjectionSurPlanParallelementADroite:P:='Projection sur plan parallèlement à droite';
{#pragma -----------------------------------------------------------}
		cm_Ligne:P:='L&igne';
			cm_Droite:P:='&Droite(s)';
				cm_Droites2pts:P:='Définies par &2 points';
				cm_Parallele:P:='&Parallèle';
				cm_droitePerpendiculaireAplan:P:='Perpe&ndiculaire à un plan';
				cm_droitePerpendiculaireAdroite:P:='Perpendiculaire à une &droite';
				cm_droiteInterPlans:P:='I&ntersection de 2 plans';
				cm_Bissectrice:P:='&Bissectrice';
				cm_DroiteImage:P:='&Image d''une droite';
				cm_DroiteVecteurDirecteur:P:='Point et &vecteur directeur';
				cm_DroiteAvecRepere:P:='Munie d''un &repère';
        cm_droiteNommeeDeuxPoints:P:='&Nommée définie par 2 points';
      cm_DemiDroite:P:='De&mi-droite(s)';{sous-menu dans les GPchaines}
      cm_segment:P:='&Segment(s)';{sous-menu dans les GPchaines}
			cm_polygoneGE:P:='&Polygone convexe';
				cm_PolygoneConvexeParSommets:P:='&Défini par ses sommets';
				cm_sectionPlanPolyedre:P:='&Section d''un polyèdre par un plan';
				cm_polygoneImage:P:='&Image d''un polygone';
				cm_polygoneRegulier:P:='Polygone &régulier';
				cm_polygoneEnveloppe:P:='&Enveloppe convexe';
			cm_Cercle:P:='&Cercle';
				cm_CerPlanCentreRayon:P:='Défini par plan, centre et &rayon';
				cm_cerAxePoint:P:='Défini par &axe et point';
				cm_CerPlancentrePoint:P:='Défini par plan, centre et &point';
				cm_CerCirconscrit:P:='&Circonscrit';
				cm_CerInscrit:P:='&Inscrit';
				cm_interPlanSphere:P:='&Section d''une sphère par un plan';
				cm_cercleInterSpheres:P:='I&ntersection de 2 sphères';
			cm_ArcAxeOrigineExtremite:P:='&Arc de cercle';
			cm_Courbe:P:='C&ourbe';
				cm_courbeParametree:P:='&Courbe paramétrée';
				cm_CourbeLieu:P:='&Lieu d''un point';
				cm_grapheFonction:P:='&Graphe d''une fonction';
      cm_maillage:P:='&Maillage';
      	cm_grapheFonctionA2variables:P:='&Graphe d''une fonction à 2 variables';
        cm_lieuA2pilotes:P:='&Lieu d''un point avec 2 pilotes';
{#pragma -----------------------------------------------------------}
	cm_Plan:P:='P&lan';
		cm_PlanParallele:P:='&Parallèle à un plan';
		cm_PlanPerpendiculaire:P:='P&erpendiculaire à une droite';
		cm_PlanMediateur:P:='&Médiateur';
		cm_planEquation:P:='&Défini par une équation';
		cm_planRepere:P:='Muni d''un &repère';
		cm_planParalleleA2droites:P:='Para&llèle à deux droites';
		cm_planNommeTroisPoints:P:='&Nommé défini par trois points';
		cm_planPointdroite:P:='Défini par &un point et une droite';
		cm_planDeuxDroites:P:='Défini par &deux droites';
{#pragma -----------------------------------------------------------}
	cm_Transformation:P:='&Transformation';
		cm_SymetriePlane:P:='Symétrie par rapport à un &plan';
		cm_SymetrieAxiale:P:='Symétrie &axiale';
		cm_SymetrieCentrale:P:='Symétrie &centrale';
		cm_Translation:P:='&Translation (vecteur)';
		cm_TranslationPointImage:P:='Tra&nslation (point-image)';
		cm_RotAngleNum:P:='&Rotation (axe-angle)';
		cm_RotAxePointImage:P:='Rotation (axe &et 2 points)';
		cm_HomothetieDefinieParRapport:P:='&Homothétie (centre-rapport)';
		cm_HomothetieDefinieParImage:P:='H&omothétie (centre-point-image)';
		cm_Composee:P:='Com&posée de 2 transformations';
{#pragma -----------------------------------------------------------}
		cm_Numerique:P:='&Numérique';
			cm_VariableEntiere:P:='Variable &entière libre dans un intervalle';
			cm_VariableReelle:P:='Variable &réelle libre dans un intervalle';
			cm_VariableEntierelibre:P:='Variable e&ntière libre';
			cm_VariableReelleLibre:P:='Variable r&éelle libre';
			cm_CalculGeometrique:P:='Calcul &géométrique';
				cm_CalRayonCercle:P:='&Rayon d''un cercle';
				cm_CalAireTriangle:P:='Aire d''un &triangle';
				cm_CalDistancePointDroite:P:='Distance d''un point à une &droite';
				cm_CalDistancePointPlan:P:='D&istance d''un point à un plan';
				cm_CalAireConvexe:P:='Aire d''un conve&xe';
				cm_CalAngleGeometrique:P:='Angle &géométrique';
				cm_CalVolumeSolide:P:='&Volume d''un solide';
				cm_CalAbscissePointSurDroite:P:='&Abscisse d''un point sur une droite';
				cm_CalAbscissePointEspace:P:='A&bscisse d''un point dans l''espace';
				cm_CalOrdonneePointEspace:P:='&Ordonnée d''un point dans l''espace';
				cm_calCotePointEspace:P:='&Cote d''un point dans l''espace';
				cm_CalAbscisseVecteur:P:='Ab&scisse d''un vecteur';
				cm_CalOrdonneeVecteur:P:='Ordo&nnée d''un vecteur';
				cm_CalCoteVecteur:P:='Cote d''&un vecteur';
				cm_perimetrePolygone:P:='&Périmètre d''un polygone';
			cm_CalculAlgebrique:P:='Calcul &algébrique';
      cm_fonction:P:='&Fonction numérique';{sous-menu dans les GPchaines}
			cm_suiteNonRecurrente:P:='&Suite non récurrente';
			cm_suiteRecurrenteDordre1:P:='Suite récurrente d''ordre &1';
			cm_suiteRecurrenteDordre2:P:='Suite récurrente d''ordre &2';
      cm_indicePremierNul:P:='&Indice du premier terme nul d''une suite';
{#pragma -----------------------------------------------------------}
		cm_Repere:P:='&Repère';
		cm_UniteDeLongueur:P:='&Unité de longueur';
		cm_Vecteur:P:='&Vecteur';
			cm_Calculvectoriel:P:='&Expression vectorielle';
			cm_VecteurRepere:P:='Donné par ses &coordonnées';
{#pragma -----------------------------------------------------------}
		cm_solide:P:='&Solide';
			cm_polyedre:P:='&Polyèdre convexe';
				cm_polyedreConvexe:P:='&Défini par ses sommets';
				cm_InterPolyedreDemiEspace:P:='Intersection polyèdre/demi-&espace';
				cm_InterPolyedres:P:='Inter&section de deux polyèdres';
				cm_polyedreImage:P:='&Image d''un polyèdre';
				cm_prismeRegulier:P:='&Prisme régulier';
				cm_pyramideReguliere:P:='P&yramide régulière';
				cm_polyedreEnveloppe:P:='Enve&loppe convexe';
			cm_sphereCentreRayon:P:='&Sphère';
			cm_cylindreAxeRayon:P:='C&ylindre';
			cm_cone:P:='&Cône';
			cm_troncDeCone:P:='&Tronc de Cône';
			cm_calotteSpherique:P:='Ca&lotte sphérique';
			cm_patronPolyedre:P:='P&atron d''un polyèdre';
{#pragma -----------------------------------------------------------}
		cm_Affichage:P:='&Affichage';
			cm_F9ScalaireDejaDefini:P:='&Variable numérique déjà définie';
			cm_affichageLongueurSegment:P:='&Longueur d''un segment';
			cm_F9CoordonneesPoint:P:='&Coordonnées d''un point';
			cm_AffichageEquationPlan:P:='&Equation d''un plan';
      cm_affichageTexte:P:='&Texte';
{#pragma -----------------------------------------------------------}
		cm_Commande:P:='C&ommande';
			cm_ComCreationIterative:P:='Création &itérative';
			cm_ComDessin:P:='Dessin en &bloc';
			cm_ComDessinParEtapes:P:='Dessin par &étapes';
			cm_ComTrace:P:='&Trace';
			cm_ComAffectation:P:='Affectations &directes';
			cm_ComPosition:P:='Affectations &mémorisées';
			cm_ComAleatoire:P:='Affectations &aléatoires';
			cm_comChangementDeVue:P:='C&hangement de vue';
				cm_ComVueMemorisee:P:='Par &mémorisation';
				cm_comPlanDeFace:P:='Par choix d''un plan de &face';
				cm_comRotationRelative:P:='Par rotation &relative';
				cm_comRotationAbsolue:P:='Par rotation &absolue';
			cm_ComTraceALaDemande:P:='Trace à la &demande';
			cm_ComSelection:P:='Sélection pour &pilotage au clavier';
			cm_ComRepetition:P:='&Répétition de commandes';
			cm_ComNettoyageTraces:P:='&Sortie d''un mode Trace';
			cm_comProjectionOblique:P:='Projection &oblique paramétrée';
      cm_comTableauDeValeurs:P:='Tableau de &valeurs';
{#pragma -----------------------------------------------------------}
	cm_Piloter:P:='&Piloter';{sous-menu dans les GPchaines}
{#pragma -----------------------------------------------------------}
	cm_Afficher:P:='&Afficher';
		cm_SelectionTraces:P:='&Sélection trace';
		cm_ModeTrace:P:='Mode &trace (bascule)';
		cm_ModeTraceAlaDemande:P:='Mode trace à la &demande (bascule)';
		cm_Rappel:P:='&Rappels (F2)';
		cm_Texte:P:='&Commentaire (F3)';
		cm_Lettres:P:='&Noms des points affichés (maj N)';
		cm_SeparerLettres:P:='Séparer &les noms des points (maj S)';
		cm_OxyDessine:P:='Repère R&xyz affiché (maj R)';
		cm_FilDeFer:P:='Figure en &fil de fer';
		cm_PartiesCacheesEnPointille :P:='&Parties cachées en pointillé';
		cm_ModeDeLoin:P:='Tra&its épais (bascule)';
		cm_ZoomIn:P:='&Agrandir (>)';
		cm_ZoomOut:P:='Réd&uire (<)';
		cm_vuePlanIsole:P:='&Plan isolé';
{#pragma -----------------------------------------------------------}
	cm_Divers:P:='&Divers';
		cm_Style:P:='&Style crayon';
		cm_LimiteCadre:P:='&Limiter des dessins';
		cm_Decadrer:P:='&Ne pas limiter des dessins';
		cm_ModifierDupliquer:P:='&Modifier/Dupliquer (Ctrl M)';
		cm_RepeteCommandeEnCours:P:='Répé&ter (Ctrl B)';
		cm_RetraitObjet:P:='S&upprimer';
		cm_Renommer:P:='&Renommer';
		cm_Historique:P:='&Historique';
		cm_Filtrer:P:='&Filtrer';{sous-menu dans les GPchaines}
		cm_Proteger:P:='&Protéger';
		cm_DeProteger:P:='Déproté&ger';
		cm_ModifierMenus:P:='M&odifier les menus';
    cm_creerPrototype:P:='Créer un protot&ype';
{#pragma -----------------------------------------------------------}
	cm_Editer:P:='&Editer';{sous-menu dans les GPchaines}
{#pragma -----------------------------------------------------------}
	cm_Vue:P:='&Vues';
		cm_vueInitiale:P:='Vue &initiale (CTRL-F1)';
		cm_oyzDeFace:P:='Vue standard avec o&yz de face (F7)';
		cm_oxyDeFace:P:='Vue standard avec o&xy de face (F8)';
		cm_ozxDeFace:P:='Vue standard avec o&zx de face (F9)';
		cm_planDeFace:P:='Vue avec un &autre plan de face';
		cm_planDeFaceMaintenu:P:='Plan de face &maintenu de face';
		cm_vuePrecedente:P:='Vue &précédente (F11)';
		cm_vueSuivante:P:='Vue &suivante (F12)';
		cm_projectionOblique:P:='Projection &oblique';
		cm_parametresProjection:P:='Pa&ramètres de projection';
{#pragma -----------------------------------------------------------}
  cm_Prototype:P:='&Objet selon prototype';

{************************************************************************
***  TABLE DE CHAINES POUR LES PHRASES D''INVITE ***}
	phrInvCote:P:=' Cote:';
	phrInvPolyedreAntecedent:P:='Polyèdre (de départ):';
	phrInvPolyedreImage:P:='Polyèdre image:';
	phrInvNomDeLaCalotte:P:='Nom de la calotte:';
	phrInvNomDuPerimetre:P:='Nom du périmètre:';
	phrInvPremiereSphere:P:='Première sphère:';
	phrInvDeuxiemeSphere:P:='Deuxième sphère:';
	phrInvPremierPlan:P:='Premier plan:';
	phrInvDeuxiemePlan:P:='Deuxième plan:';
	phrInvPlanPassantPar:P:='Plan passant par:';
	phrInvNomDuPlan:P:='Nom du plan:';
	phrInvDeuxiemePolyedre:P:='Deuxième polyèdre:';
	phrInvPolygoneAntecedent:P:='Polygone antécédent:';
	phrInvPolygoneImage:P:='Polygone image:';
	phrInvVecteurDirecteur:P:='Vecteur directeur:';
	phrInvTroisiemeVecteur:P:='Troisième vecteur:';
	phrInvNomDuPlanAvecRepere:P:='plan (3 points ou muni d''un repère):';
	phrInvPlanAmettreDeFace:P:='Mettre aussi ce plan de face:';
	phrInvNomIntersection:P:='Nom de l''intersection:';
	phrInvPremierPolyedre:P:='Premier polyèdre:';
	phrInvNomDuPolyedre:P:='Nom du polyèdre:';
	phrInvBornesPourLeDessin:P:='Bornes pour le dessin:';
	phrInvEtPerpendiculaireAuPlan:P:='et perpendiculaire au plan:';
	phrInvEtParalleleAuPlan:P:='et parallèle au plan:';
	phrInvExpressionDeLaCoteZ:P:='Expression de la cote Z:';
	phrInvPointDuPremierDemiPlan:P:='Point du premier demi-plan:';
	phrInvPointDuDeuxiemeDemiPlan:P:='Point du deuxième demi-plan:';
	phrInvNomDuConvexe:P:='Nom du convexe:';
	phrInvNomDeLaSphere:P:='Nom de la sphère:';
	phrInvNomDuVolume:P:='Nom du volume:';
	phrInvNomDuSolide:P:='Nom du solide:';
	phrInvPlanFrontiere:P:='Plan frontière:';
	phrInvPointDuDemiEspace:P:='Point du demi-espace:';
	phrInvNomDeLaCote:P:='Nom de la cote:';
	phrInvVecteurAxial:P:='Vecteur axial:';
	phrInvAbscisseVersLavant:P:='Abscisse (+ vers l''avant):';
	phrInvOrdonneeVersLaDroite:P:='Ordonnée (+ vers la droite):';
	phrInvCoteVersLeHaut:P:='Cote (+ vers le haut):';
	phrInvNombreDetapes:P:='Nombre d''étapes (1 à 50):';
	phrInvCoefficientDouverture:P:='Coefficient d''ouverture (0 à 1):';
	phrInvNomDuPatron:P:='Nom du patron:';
	phrInvSegmentAxial:P:='Axe (segment):';
	phrInvNomDuCylindre:P:='Nom du cylindre:';
  phrInvPlanTroisPoints:P:='Plan (3 points):';
	phrInvAbscisseDuProjete:P:='Abscisse du projeté (-2 à 2):';
	phrInvOrdonneeDuProjete:P:='Ordonnée du projeté (-2 à 2):';
	phrInvSommetDuCone:P:='Sommet du cône:';
	phrInvCentreDeLaBase:P:='Centre de la base:';
	phrInvRayonDeLaBase:P:='Rayon de la base:';
	phrInvNomDuCone:P:='Nom du cône:';
	phrInvCentreDeLaBase1:P:='Centre de la base 1:';
	phrInvCentreDeLaBase2:P:='Centre de la base 2:';
	phrInvRayonDeLaBase1:P:='Rayon de la base 1:';
	phrInvRayonDeLaBase2:P:='Rayon de la base 2:';
	phrInvNomDuTroncDeCone:P:='Nom du tronc de cône:';
	phrInvNomDuPrisme:P:='Nom du prisme:';
	phrInvNomDeLaPyramide:P:='Nom de la pyramide:';
	phrInvUnSommetDeLaBase:P:='Pour la base, nom d''un sommet:';
	phrInvListePourPolyedreEnveloppe:P:='Liste de points, polygones ou polyèdres:';
	phrInvListePourPolygoneEnveloppe:P:='Liste de points ou polygones:';
  phrInvNombreDeValeurs:P:='Nombre de valeurs:';
	phrInvBornesPourLaVariable1:P:='Bornes pour la variable 1:';
	phrInvBornesPourLaVariable2:P:='Bornes pour la variable 2:';
	phrInvNomDuPremierPilote :P:='Nom du premier pilote:';
	phrInvNomDuSecondPilote:P:='Nom du second pilote:';
  phrInvNomDuLieu:P:='Nom du lieu:';
  phrUniteUxyz:P:='unité de longueur Uxyz';

{TABLE DE CHAINES POUR LES TITRES ET COMMENTAIRES}

{PHRASES TITRES POUR LES POINTS}
	BasePhrTit+cm_PointLibre:P:='Point libre dans l''espace';
	BasePhrTit+cm_PointMobileDansPlan:P:='Point libre dans un plan';
	BasePhrTit+cm_PointLibreDansPolygone:P:='Point libre dans un polygone';
	BasePhrTit+cm_PointLibreSurSphere:P:='Point libre sur une sphère';

	BasePhrTit+cm_PointRepereEspace:P:='Point repéré dans l''espace';
	BasePhrTit+cm_PointReperedansPlan:P:='Point repéré dans un plan';
	BasePhrTit+cm_PointRepereSurDroite:P:='Point repéré sur une droite';
	BasePhrTit+cm_PointRepereSurDemiDroite:P:='Point repéré sur une demi-droite';

	BasePhrTit+cm_InterDroitePlan:P:='Intersection d''une droite et d''un plan';
	BasePhrTit+cm_InterDroiteSphere2pts:P:='Intersection droite-sphère 2 points';
	BasePhrTit+cm_InterDroiteSphere1pt:P:='Intersection droite-sphère 1 point';

	BasePhrTit+cm_ParSymetriePlane:P:='Images par symétrie par rapport à un plan';
	BasePhrTit+cm_ParRotationAxeAngle:P:='Images par rotation axe-angle';
	BasePhrTit+cm_ParProjectionOrthogonaleSurDroite:P:='Images par projection orthogonale sur une droite';
	BasePhrTit+cm_ParProjectionOrthogonaleSurPlan:P:='Images par projection orthogonale sur un plan';
	BasePhrTit+cm_ParProjectionSurPlanParallelementADroite:P:='Images par projection sur plan parallèlement à droite';

{PHRASES TITRES POUR LES LIGNES}
	BasePhrTit+cm_Parallele:P:='Droite parallèle à une droite';
	BasePhrTit+cm_DroitePerpendiculaireAdroite:P:='Droite perpendiculaire à une droite';
	BasePhrTit+cm_DroitePerpendiculaireAplan:P:='Droite perpendiculaire à un plan';
	BasePhrTit+cm_DroiteInterPlans:P:='Droite intersection de 2 plans';
	BasePhrTit+cm_DroiteVecteurDirecteur:P:='Droite définie par point et vecteur directeur';
	BasePhrTit+cm_CerPlanCentreRayon:P:='Cercle défini par plan, centre et rayon';
	BasePhrTit+cm_CerAxePoint:P:='Cercle défini par axe et point';
	BasePhrTit+cm_CerPlanCentrePoint:P:='Cercle défini par plan, centre et point';
	BasePhrTit+cm_InterPlanSphere:P:='Intersection d''une sphère et d''un plan';
	BasePhrTit+cm_CercleInterSpheres:P:='Intersection de deux sphères';
	BasePhrTit+cm_ArcAxeOrigineExtremite:P:='Arc de cercle';
	BasePhrTit+cm_PolygoneConvexeParSommets:P:='Polygone convexe défini par ses sommets';
	BasePhrTit+cm_SectionPlanPolyedre:P:='Section d''un polyèdre par un plan';
	BasePhrTit+cm_PolygoneImage:P:='Polygone image';
	BasePhrTit+cm_PolygoneRegulier:P:='Polygone régulier';
	BasePhrTit+cm_PolygoneEnveloppe:P:='Polygone enveloppe convexe';
  BasePhrTit+cm_grapheFonctionA2variables:P:='Graphe d''une fonction à 2 variables';
  BasePhrTit+cm_lieuA2pilotes:P:='Lieu d''un point avec 2 pilotes';

{PHRASES TITRES POUR LES PLANS}
	BasePhrTit+cm_PlanParallele:P:='Plan parallèle';
	BasePhrTit+cm_PlanPerpendiculaire:P:='Plan perpendiculaire';
	BasePhrTit+cm_PlanEquation:P:='Plan défini par une équation';
	BasePhrTit+cm_PlanRepere:P:='Plan muni d''un repère';
	BasePhrTit+cm_PlanMediateur:P:='Plan médiateur';
	BasePhrTit+cm_PlanParalleleA2droites:P:='Plan parallèle à 2 droites';
	BasePhrTit+cm_PlanNommeTroisPoints:P:='Plan nommé défini par 3 points';
	BasePhrTit+cm_PlanPointDroite:P:='Plan défini par un point et une droite';
	BasePhrTit+cm_PlanDeuxDroites:P:='Plan défini par deux droites';

{PHRASES TITRES POUR LES TRANSFORMATIONS}
	BasePhrTit+cm_SymetriePlane:P:='Symétrie par rapport à un plan';
	BasePhrTit+cm_RotAngleNum:P:='Rotation (axe-angle)';
	BasePhrTit+cm_RotAxePointImage:P:='Rotation (axe et 2 points)';

{PHRASES TITRES POUR LE NUMERIQUE}
	BasePhrTit+cm_CalDistancePointPlan:P:='Distance d''un point à un plan';
	BasePhrTit+cm_CalVolumeSolide:P:='Volume d''un solide';
	BasePhrTit+cm_CalAireConvexe:P:='Aire d''un convexe';
	BasePhrTit+cm_CalAbscissePointEspace:P:='Abscisse d''un point dans l''espace';
	BasePhrTit+cm_CalOrdonneePointEspace:P:='Ordonnée d''un point dans l''espace';
	BasePhrTit+cm_calCotePointEspace:P:='Cote d''un point dans l''espace';
	BasePhrTit+cm_CalCoteVecteur:P:='Cote d''un vecteur';
	BasePhrTit+cm_PerimetrePolygone:P:='Périmètre d''un polygone';

{PHRASES TITRES POUR LES SOLIDES}
	BasePhrTit+cm_PolyedreConvexe:P:='Polyèdre convexe';
	BasePhrTit+cm_InterPolyedreDemiEspace:P:='Intersection polyèdre/demi-espace';
	BasePhrTit+cm_PolyedreImage:P:='Polyèdre image';
	BasePhrTit+cm_InterPolyedres:P:='Intersection de deux polyèdres';
	BasePhrTit+cm_SphereCentreRayon:P:='Sphère définie par centre et rayon';
	BasePhrTit+cm_PatronPolyedre:P:='Patron d''un polyèdre';
	BasePhrTit+cm_CylindreAxeRayon:P:='Cylindre défini par axe et rayon';
	BasePhrTit+cm_Cone:P:='Cône défini par sommet et base';
	BasePhrTit+cm_TroncDeCone:P:='Tronc de cône défini par rayons et centres des bases';
	BasePhrTit+cm_CalotteSpherique:P:='Intersection sphère/demi-espace';
	BasePhrTit+cm_PrismeRegulier:P:='Prisme régulier';
	BasePhrTit+cm_PyramideReguliere:P:='Pyramide régulière';
	BasePhrTit+cm_PolyedreEnveloppe:P:='Polyèdre enveloppe convexe';

{PHRASES TITRES POUR LES AFFICHAGES}
	BasePhrTit+cm_AffichageEquationPlan:P:='Affichage d''une équation d''un plan';

{	PHRASES TITRES POUR LES COMMANDES}
	BasePhrTit+cm_ComVueMemorisee:P:='Commande de mémorisation d''une vue';
	BasePhrTit+cm_ComPlanDeFace:P:='Commande pour voir un plan de face';
	BasePhrTit+cm_ComRotationRelative:P:='Commande de rotation (relative) du dessin';
	BasePhrTit+cm_ComRotationAbsolue:P:='Commande de rotation (absolue) du dessin';
	BasePhrTit+cm_ComProjectionOblique:P:='Commande de projection oblique';

{	PHRASES TITRES POUR LES AUTRES MENUS}
	BasePhrTit+cm_LimiteCadre:P:='Limiter des dessins à un convexe';
	BasePhrTit+cm_ParametresProjection:P:='Paramètres pour la projection oblique';
	BasePhrTit+cm_PlanDeFace:P:='Vue d''un plan de face';
	BasePhrTit+cm_VuePlanIsole:P:='Vue d''un plan isolé';

{FIN DES PHRASES A TRADUIRE^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^}
{PHRASES DE TEST}
  phrTestExistenceDeGenre:P:='Teste existence d''un objet #1 de genre #2';
	phrTestExistenceAvecAntecedents:P:='Teste existence d''un objet #1 ayant #2 parmi ses antécédents';
  phrTestExistenceValeurEgaleA:P:='Teste existence d''un objet de valeur égale à la valeur de #1';
  phrTestExistenceValeurEgaleAPrecision:P:='Teste existence d''un objet de valeur égale à la valeur de #1 (tolérance: #2)';
  phrTestExistenceEgaleA:P:='Teste existence d''un objet égal à #1';
  phrTestExistenceEgaleAPrecision:P:='Teste existence d''un objet égal à #1 (tolérance: #2)';
	phrTestExistenceAvecCode:P:='Teste existence d''un objet #1, #2';
	phrTestExistence:P:='Teste existence d''un objet #1';
  phrTestMemesAntecedentsDirects:P:='Teste #1 et #2 ont les mêmes antécédents directs';
  phrTestEgaliteDesValeursDesFonctions:P:='Teste égalité des valeurs des fonctions #1 et #2 sur #3,#4';
	phrTestEgaliteDesValeursDesFonctionsPrecision:P:='Teste égalité des valeurs des fonctions #1 et #2 sur #3,#4 (tolérance: #5)';
	phrTestEgaliteDesFonctions:P:='Teste égalité des fonctions #1 et #2 sur #3,#4';
	phrTestEgaliteDesFonctionsPrecision:P:='Teste égalité des fonctions #1 et #2 sur #3,#4 (tolérance: #5)';
  phrTestEgaliteDesValeursDesSuitesPrecision:P:='Teste égalité des valeurs des suites #1 et #2 sur #3,#4 (tolérance: #5)';
  phrTestEgaliteDesValeursDesSuites:P:='Teste égalité des valeurs des suites #1 et #2 sur #3,#4';
  phrTestEgaliteDesSuitesPrecision:P:='Teste égalité des suites #1 et #2 sur #3,#4 (tolérance: #5)';
  phrTestEgaliteDesSuites:P:='Teste égalité des suites #1 et #2 sur #3,#4';
	phrTestEgaliteDesValeursPrecision:P:='Teste égalité des valeurs de #1 et #2 (tolérance: #3)';
	phrTestEgaliteDesValeurs:P:='Teste égalité des valeurs de #1 et #2';
	phrTestEgaliteDesObjetsPrecision:P:='Teste égalité de #1 et #2 (tolérance: #3)';
	phrTestEgaliteDesObjets:P:='Teste égalité de #1 et #2';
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
	phrTestCoplanariteDesValeursDesDroitesPrecision:P:='Teste coplanarité des valeurs des droites #1 et #2 (tolérance: #3)';
	phrTestCoplanariteDesValeursDesDroites:P:='Teste coplanarité des valeurs des droites #1 et #2';
	phrTestCoplanariteDesDroitesPrecision:P:='Teste coplanarité des droites #1 et #2 (tolérance: #3)';
	phrTestCoplanariteDesDroites:P:='Teste coplanarité des droites #1 et #2';
  phrTestValeursDesDroitesSecantesPrecision:P:='Teste valeurs des droites #1 et #2 sécantes (tolérance: #3)';
  phrTestValeursDesDroitesSecantes:P:='Teste valeurs des droites #1 et #2 sécantes';
  phrTestDroitesSecantesPrecision:P:='Teste droites #1 et #2 sécantes (tolérance: #3)';
  phrTestDroitesSecantes:P:='Teste droites #1 et #2 sécantes';
  phrTestValeurDeDroiteDansValeurDePlan:P:='Teste valeur de la droite #1 dans valeur du plan #2';
  phrTestValeurDeDroiteDansValeurDePlanPrecision:P:='Teste valeur de la droite #1 dans valeur du plan #2 (tolérance: #3)';
  phrTestDroiteDansPlan:P:='Teste droite #1 dans plan #2';
  phrTestDroiteDansPlanPrecision:P:='Teste droite #1 dans plan #2 (tolérance: #3)';
  phrTestValeurDeDroiteParalleleAValeurDePlan:P:='Teste valeur de la droite #1 parallèle à valeur du plan #2';
  phrTestValeurDeDroiteParalleleAValeurDePlanPrecision:P:='Teste valeur de la droite #1 parallèle à valeur du plan #2 (tolérance: #3)';
  phrTestDroiteParalleleAPlanPrecision:P:='Teste droite #1 parallèle à plan #2 (tolérance: #3)';
  phrTestDroiteParalleleAPlan:P:='Teste droite #1 parallèle à plan #2';
  phrTestValeurDeDroitePerpendiculaireAValeurDePlan:P:='Teste valeur de la droite #1 perpendiculaire à valeur du plan #2';
  phrTestValeurDeDroitePerpendiculaireAValeurDePlanPrecision:P:='Teste valeur de la droite #1 perpendiculaire à valeur du plan #2 (tolérance: #3)';
  phrTestDroitePerpendiculaireAPlan:P:='Teste droite #1 perpendiculaire à plan #2';
  phrTestDroitePerpendiculaireAPlanPrecision:P:='Teste droite #1 perpendiculaire à plan #2 (tolérance: #3)';
  phrTestParallelismeDesValeursDesPlans:P:='Teste parallélisme des valeurs des plans #1 et #2';
  phrTestParallelismeDesValeursDesPlansPrecision:P:='Teste parallélisme des valeurs des plans #1 et #2 (tolérance: #3)';
  phrTestParallelismeDesPlans:P:='Teste parallélisme des plans #1 et #2';
  phrTestParallelismeDesPlansPrecision:P:='Teste parallélisme des plans #1 et #2 (tolérance: #3)';
  phrTestObjetAAntecedentsVariables:P:='Teste #1 a des antécédents variables';
  phrTestObjetVariable:P:='Teste #1 variable';
  phrTestValeurDuCercleDansValeurDuPlanPrecision:P:='Teste valeur du cercle #1 dans valeur du plan #2 (tolérance: #3)';
  phrTestValeurDuCercleDansValeurDuPlan:P:='Teste valeur du cercle #1 dans valeur du plan #2';
  phrTestCercleDansPlanPrecision:P:='Teste cercle #1 dans plan #2 (tolérance: #3)';
  phrTestCercleDansPlan:P:='Teste cercle #1 dans plan #2';
  phrTestValeurDuCercleSurValeurDeSpherePrecision:P:='Teste valeur du cercle #1 sur valeur de la sphère #2 (tolérance: #3)';
  phrTestValeurDuCercleSurValeurDeSphere:P:='Teste valeur du cercle #1 sur valeur de la sphère #2';
  phrTestCercleSurSpherePrecision:P:='Teste cercle #1 sur sphère #2 (tolérance: #3)';
  phrTestCercleSurSphere:P:='Teste cercle #1 sur sphère #2';
  phrTestValeurDuPolygoneInclusDansValeurDuPolygonePrecision:P:='Teste valeur du polygone #1 inclus dans valeur du polygone #2 (tolérance: #3)';
  phrTestValeurDuPolygoneInclusDansValeurDuPolygone:P:='Teste valeur du polygone #1 inclus dans valeur du polygone #2';
  phrTestPolygoneInclusDansPolygonePrecision:P:='Teste polygone #1 inclus dans polygone #2 (tolérance: #3)';
  phrTestPolygoneInclusDansPolygone:P:='Teste polygone #1 inclus dans polygone #2';
  phrTestExpressionAlgebrique:P:='Teste #1 est une expression algébrique';
  phrTestExpressionVectorielle:P:='Teste #1 est une expression vectorielle';

{PHRASES CODES POUR LES POINTS}
	BasePhrCode+cm_PointLibre:P:='point libre dans l''espace';
	BasePhrCode+cm_PointMobileDansPlan:P:='point libre dans un plan';
	BasePhrCode+cm_PointLibreDansPolygone:P:='point libre dans un polygone';
	BasePhrCode+cm_PointLibreSurSphere:P:='point libre sur une sphère';
	BasePhrCode+cm_PointRepereEspace:P:='point repéré dans l''espace';
	BasePhrCode+cm_PointReperedansPlan:P:='point repéré dans un plan';
	BasePhrCode+cm_InterDroitePlan:P:='intersection d''une droite et d''un plan';
	BasePhrCode+cm_InterDroiteSphere2pts:P:='intersection droite-sphère (2 points)';
	BasePhrCode+cm_InterDroiteSphere1pt:P:='intersection droite-sphère (2° point)';
	BasePhrCode+cm_ParSymetrieAxiale:P:='image par symétrie axiale';
	BasePhrCode+cm_ParSymetrieCentrale:P:='image par symétrie centrale';
	BasePhrCode+cm_ParSymetriePlane:P:='image par symétrie par rapport à un plan';
	BasePhrCode+cm_ParRotationAxeAngle:P:='image par rotation axe-angle';
	BasePhrCode+cm_ParProjectionOrthogonaleSurPlan:P:='image par projection orthogonale sur plan';
	BasePhrCode+cm_ParProjectionSurPlanParallelementADroite:P:='image par projection sur plan parallèlement à droite';
{PHRASES CODES POUR LES LIGNES}
	BasePhrCode+cm_Parallele:P:='droite parallèle à une droite';
	BasePhrCode+cm_DroitePerpendiculaireAdroite:P:='droite perpendiculaire à une droite';
	BasePhrCode+cm_DroitePerpendiculaireAplan:P:='droite perpendiculaire à un plan';
	BasePhrCode+cm_DroiteInterPlans:P:='droite intersection de 2 plans';
	BasePhrCode+cm_DroiteVecteurDirecteur:P:='droite définie par point et vecteur directeur';
	BasePhrCode+cm_CerPlanCentreRayon:P:='cercle défini par plan, centre et rayon';
	BasePhrCode+cm_CerAxePoint:P:='cercle défini par axe et point';
	BasePhrCode+cm_CerPlanCentrePoint:P:='cercle défini par plan, centre et point';
	BasePhrCode+cm_InterPlanSphere:P:='intersection d''une sphère et d''un plan';
	BasePhrCode+cm_CercleInterSpheres:P:='intersection de deux sphères';
	BasePhrCode+cm_ArcAxeOrigineExtremite:P:='arc de cercle';
	BasePhrCode+cm_PolygoneConvexeParSommets:P:='polygone convexe défini par ses sommets';
	BasePhrCode+cm_SectionPlanPolyedre:P:='section d''un polyèdre par un plan';
	BasePhrCode+cm_PolygoneImage:P:='polygone image';
	BasePhrCode+cm_PolygoneRegulier:P:='polygone régulier';
	BasePhrCode+cm_PolygoneEnveloppe:P:='polygone enveloppe convexe';
{PHRASES CODES POUR LES PLANS}
	BasePhrCode+cm_PlanParallele:P:='plan parallèle';
	BasePhrCode+cm_PlanPerpendiculaire:P:='plan perpendiculaire';
	BasePhrCode+cm_PlanEquation:P:='plan défini par une équation';
	BasePhrCode+cm_PlanRepere:P:='plan muni d''un repère';
	BasePhrCode+cm_PlanMediateur:P:='plan médiateur';
	BasePhrCode+cm_PlanParalleleA2droites:P:='plan parallèle à 2 droites';
	BasePhrCode+cm_PlanNommeTroisPoints:P:='plan nommé défini par 3 points';
	BasePhrCode+cm_PlanPointDroite:P:='plan défini par un point et une droite';
	BasePhrCode+cm_PlanDeuxDroites:P:='plan défini par deux droites';
{PHRASES CODES POUR LES TRANSFORMATIONS}
	BasePhrCode+cm_SymetriePlane:P:='symétrie par rapport à un plan';
	BasePhrCode+cm_RotAngleNum:P:='rotation (axe-angle)';
	BasePhrCode+cm_RotAxePointImage:P:='rotation (axe et 2 points)';
{PHRASES CODES POUR LE NUMERIQUE}
	BasePhrCode+cm_CalDistancePointPlan:P:='distance d''un point à un plan';
	BasePhrCode+cm_CalVolumeSolide:P:='volume d''un solide';
	BasePhrCode+cm_CalAireConvexe:P:='aire d''un convexe';
	BasePhrCode+cm_CalAbscissePointEspace:P:='abscisse d''un point dans l''espace';
	BasePhrCode+cm_CalOrdonneePointEspace:P:='ordonnée d''un point dans l''espace';
	BasePhrCode+cm_CalCotePointEspace:P:='cote d''un point dans l''espace';
	BasePhrCode+cm_CalCoteVecteur:P:='cote d''un vecteur';
	BasePhrCode+cm_PerimetrePolygone:P:='périmètre d''un polygone';
{PHRASES CODES POUR LES SOLIDES}
	BasePhrCode+cm_PolyedreConvexe:P:='polyèdre convexe';
	BasePhrCode+cm_InterPolyedreDemiEspace:P:='intersection polyèdre/demi-espace';
	BasePhrCode+cm_PolyedreImage:P:='polyèdre image';
	BasePhrCode+cm_InterPolyedres:P:='intersection de deux polyèdres';
	BasePhrCode+cm_SphereCentreRayon:P:='sphère définie par centre et rayon';
	BasePhrCode+cm_PatronPolyedre:P:='patron d''un polyèdre';
	BasePhrCode+cm_CylindreAxeRayon:P:='cylindre défini par axe et rayon';
	BasePhrCode+cm_Cone:P:='cône défini par sommet et base';
	BasePhrCode+cm_TroncDeCone:P:='tronc de cône défini par rayons et centres des bases';
	BasePhrCode+cm_CalotteSpherique:P:='intersection sphère/demi-espace';
	BasePhrCode+cm_PrismeRegulier:P:='prisme régulier';
	BasePhrCode+cm_PyramideReguliere:P:='pyramide régulière';
	BasePhrCode+cm_PolyedreEnveloppe:P:='polyèdre enveloppe convexe';
{PHRASES CODES POUR LES AFFICHAGES}
	BasePhrCode+cm_AffichageEquationPlan:P:='affichage d''une équation d''un plan';
{PHRASES CODES POUR LES COMMANDES}
	BasePhrCode+cm_ComVueMemorisee:P:='commande de mémorisation d''une vue';
	BasePhrCode+cm_ComPlanDeFace:P:='commande pour voir un plan de face';
	BasePhrCode+cm_ComRotationRelative:P:='commande de rotation (relative) du dessin';
	BasePhrCode+cm_ComRotationAbsolue:P:='commande de rotation (absolue) du dessin';
	BasePhrCode+cm_ComProjectionOblique:P:='commande de projection oblique';

{Phrases utilisées pour compatibilité par d'anciens documents en français : Ne pas traduire}
  {#pragma anciennes phrases de test pour compatibilité}
	phrExistenceDeGenre:P:='Existence d''un objet #1 de genre #2';
	phrExistenceAvecAntecedents:P:='Existence d''un objet #1 ayant #2 parmi ses antécédents';
	phrExistenceAvecCode:P:='Existence d''un objet #1, #2';
	phrExistence:P:='Existence d''un objet #1';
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
	phrCoplanariteDesValeursDesDroitesPrecision:P:='Coplanarité des valeurs des droites #1 et #2 (tolérance: #3)';
	phrCoplanariteDesValeursDesDroites:P:='Coplanarité des valeurs des droites #1 et #2';
	phrCoplanariteDesDroitesPrecision:P:='Coplanarité des droites #1 et #2 (tolérance: #3)';
	phrCoplanariteDesDroites:P:='Coplanarité des droites #1 et #2';
{fin des anciennes phrases de test}
  BasePhrCodeBis+cm_GrapheFonction:P:='graphe d''une fonction';
  BasePhrCodeBis+cm_FonctionNumerique:P:='fonction';
  BasePhrCodeBis+cm_InterDroites:P:='intersection de droites';
  BasePhrCodeBis+cm_InterDC2pts:P:='intersection droite-cercle 2 points';
	BasePhrCodeBis+cm_InterDC1pt:P:='intersection droite-cercle 1 point';
	BasePhrCodeBis+cm_InterCC2pts:P:='intersection 2 cercles 2 points';
	BasePhrCodeBis+cm_InterCC1pt:P:='intersection 2 cercles 1 point';
	BasePhrCodeBis+cm_InterDroiteSphere2pts:P:='intersection droite-sphère 2 points';
	BasePhrCodeBis+cm_InterDroiteSphere1pt:P:='intersection droite-sphère 1 point';
  BasePhrCodeBis+cm_ParPredefinie:P:='image par transformation prédéfinie';
  BasePhrCodeBis+cm_F9ScalaireDejaDefini:P:='affichage de la valeur d''une variable numérique déjà définie';
  BasePhrCodeBis+cm_ParProjectionOrthogonaleSurDroite:P:='image par projection orthogonale sur une droite';
	BasePhrCodeBis+cm_ParProjectionOrthogonaleSurPlan:P:='image par projection orthogonale sur un plan';
  BasePhrCodeBis+cm_AffichageEquationPlan:P:='affichage de l''équation d''un plan';
	BasePhrCodeBis+cm_TranslationPointImage:P:='translation définie par point et image';
	BasePhrCodeBis+cm_HomothetieDefinieParRapport:P:='homothétie définie par centre et rapport';
	BasePhrCodeBis+cm_HomothetieDefinieParImage:P:='homothétie définie par centre, point et image';
	BasePhrCodeBis+cm_RotAngleNum:P:='rotation définie par axe et angle';
	BasePhrCodeBis+cm_RotAxePointImage:P:='rotation définie par axe et 2 points';
  else P:=GPphraseDeNumero(numeroPhrase);
 END {du case NumeroPhrase of};
 Result:=P;
end;
end.

