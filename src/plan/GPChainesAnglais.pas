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
{13-12-02 PS}
{*******************************************
 ***  TABLE DE CHAINES POUR LES RAPPELS  ***
 *******************************************}
Unit GPchainesAnglais;
interface
Uses GCconst,GPconst;
Function ChaineSelonNumeroAnglais(NumeroPhrase:word):string;

implementation
Function ChaineSelonNumeroAnglais(NumeroPhrase:word):string;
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
	phrGrosAlias:P:='At the place of #1, large display: #2';
	phralias:P:='At the place of #1, display: #2';

	phrRapPointLibre:P:='#1 free point';
	phrRapPointMobileSurSegment:P:='#2 free point on segment #1';
	phrRapPointMobileSurDroite:P:='#2 free point on line #1';
	phrRapPointMobileSurCercle:P:='#2 free point on circle #1';
	phrRapPointMobileDansCadre:P:='#2 free point in frame #1';
	phrRapPointACoordEntieres:P:='#2 free point with integer coordinates (coordinate system #1)';
	phrRapPointMobileSurDemiDroite:P:='#2 free point on ray #1';
	phrRapPointMobileSurArc:P:='#2 free point on arc #1';
	phrRapPointaAbscisseEntiere,
	phrRapBisPointaAbscisseEntiere:P:='#2 free point with integer abscissa in the coordinate system of the line #1';
	phrRapPointRepereSurCercleUL:P:='#4 point on circle #2, angle /ox: #3 (#1) (length unit #5)';
	phrRapPointRepereSurCercle:P:='#4 point on circle #2, angle /ox: #3 (#1)';
	phrRapPointRepereDroiteUL:P:='#3 point with abscissa #2 in coordinate system #1 (length unit #4)';
	phrRapPointRepereDroite:P:='#3 point with abscissa #2 in coordinate system #1';
	phrRapPointReperePlanUL:P:='#4 point with coordinates (#2,#3) in coordinate system #1 (length unit #5)';
	phrRapPointReperePlan:P:='#4 point with coordinates (#2,#3) in coordinate system #1';
	phrRapPointSurDemiDroite:P:='#4 point on ray #2, distance to origin #3 (unit #1)';
	phrRapMilieu:P:='#2 midpoint of segment #1';

	phrRapPointInterDroites:P:='#3 intersection point of lines #1 and #2';
	phrRapUnPointInterDroiteCercle:P:='#4 intersection point #1 of line #2 and circle #3';
	phrRapUnPointInterDeuxCercles:P:='#4 intersection point #1 of circles #2 and #3';
	phrRapPointInterDroiteCercleAutre:P:='#4 intersection point of line #1 and circle #2 other than #3';
	phrRapPointInterDeuxCerclesAutre:P:='#4 intersection point of circles #1 and #2 other than #3';

	phrRapCentreDeGravite:P:='#2 centroid of triangle #1';
	phrRapCentreDuCercleCirconscrit:P:='#2 circumcenter of triangle #1';
	phrRapCentreDuCercleInscrit:P:='#2 incenter of triangle #1';
	phrRapOrthocentre:P:='#2 orthocenter of triangle #1';
	phrRapCentreCercle:P:='#2 center of circle #1';
	phrRapBarycentreUL:P:='#2 barycenter of #1 (length unit #3)';
	phrRapBarycentre:P:='#2 barycenter of #1';

	phrRapPointImageParTransformationPredefinie:P:='#3 image of point #2 by transformation #1';
	phrRapPointImageParTranslationUL:P:='#3 image of #2 by translation of vector #1 (length unit #4)';
	phrRapPointImageParTranslation:P:='#3 image of #2 by translation of vector #1';
	phrRapPointImageParSymetrieCentrale:P:='#3 image of #2 by symmetry with center #1';
	phrRapPointImageParSymetrieAxiale:P:='#3 image of #2 by reflection with axis #1';
	phrRapPointImageParProjectionOrthogonale:P:='#3 image of #2 by orthogonal projection on line #1';
	phrRapPointImageParHomothetieDeRapportDonneUL:P:='#4 image of #3 by homothety with center #1 and ratio #2 (length unit #5)';
	phrRapPointImageParHomothetieDeRapportDonne:P:='#4 image of #3 by homothety with center #1 and ratio #2';
	phrRapPointImageParHomothetieDonneePar2Points:P:='#5 image of #4 by homothety with center #1 transforming #2 into #3';
	phrRapBisPointImageParHomothetieDonneePar2Points:P:='#5 image of #4 by homothety with center #1 which transforms #2 into #3';
	phrRapPointImageParRotationAngleMesureUL:P:='#5 image of #4 by rotation with center #2 and angle #3 (#1) (length unit #6)';
	phrRapPointImageParRotationAngleMesure:P:='#5 image of #4 by rotation with center #2 and angle #3 (#1)';
	phrRapPointImageParRotationAngleTroisPoints:P:='#4 image of #3 by rotation with center #1 and angle #2';
	phrRapParSimilitudeCentreAngleRapportUL:P:='#6 image of #5 by similitude (center #2 angle #3 (#1) ratio #4 (length unit #7))';
	phrRapParSimilitudeCentreAngleRapport:P:='#6 image of #5 by similitude (center #2 angle #3 (#1) ratio #4)';
	phrRapParSimilitudeCentrePointImage:P:='#5 image of #4 by similitude with center #1 transforming #2 into #3';
	phrRapParTranslationPointImage:P:='#4 image of #3 by translation transforming #1 into #2';
	phrRapParProjectionSurDroiteParallelementADroite:P:='#4 image of #3 by projection on line #1 with direction #2';

	phrRapSegment:P:='Segment #1';
	phrRapDemiDroite:P:='Ray #1';
	phrRapDroite:P:='Line #1';
	phrRapDroiteParallele:P:='#3 parallel line to #2 through #1';
	phrRapDroitePerpendiculaire:P:='#3 perpendicular line to #2 through #1';
	phrRapDroiteCoeffDirecteurUL:P:='#4 line through #2 with slope #3 (coordinate system #1) (length unit #5)';
	phrRapDroiteCoeffDirecteur:P:='#4 line through #2 with slope #3 (coordinate system #1)';
	phrRapBissectrice:P:='#2 bisector of angle #1';
	phrRapDroiteEquation:P:='#3 line with equation #2 (coordinate system #1)';
	phrRapMediatrice:P:='#2 perpendicular bisector of segment #1';
	phrRapDroiteImage:P:='#3 image of line #1 by transformation #2';
	phrRapDroiteEquationUL:P:='#3 line with equation #2 (coordinate system #1) (length unit #4)';
	phrRapDroiteAvecRepereUL:P:='#4 line with coordinate system (#1,#2) graduation step #3 (length unit #5)';
	phrRapDroiteAvecRepere:P:='#4 line with coordinate system (#1,#2) graduation step #3';
	phrRapDroiteNommeeDeuxPoints:P:='#2 line (#1)';
  phrRapDemiDroiteNommee:P:='#3 ray with origin #1 through #2';
  phrRapSegmentNomme:P:='#2 segment [#1]';

	phrRapCercleCentrePoint:P:='#3 circle with center #1 through point #2';
	phrRapCercleCirconscrit:P:='#2 circumcircle of triangle #1';
	phrRapCercleInscrit:P:='#2 incircle of triangle #1';
	phrRapCercleCentreTangente:P:='#3 circle with center #1 tangent to #2';
	phrRapCercleDiametre:P:='#2 circle with diameter #1';
	phrRapCercleCentreRayon:P:='#4 circle with center #2 and radius #3 (unit #1)';
	phrRapCercleImage:P:='#3 image of circle #1 by transformation #2';

	phrRapArcDemiCercle:P:='#3 semi-circle with origin #1 and end point #2';
	phrRapArcDefiniParCentre:P:='#4 arc with origin #2 and endpoint #3 on circle with center #1';
	phrRapArcDefiniParCercle:P:='#4 arc with origin #2 and endpoint #3 on circle #1';

	phrRapPolygoneDefiniParSommets:P:='#2 polygon #1';
	phrRapPolygoneRegulierUL:P:='#4 regular polygon with #1 vertices, center #2 with vertex: #3 (length unit #5)';
	phrRapPolygoneRegulier:P:='#4 regular polygon with #1 vertices, center #2 with vertex: #3';

	phrRapRectangleDonneParDiagonale:P:='#2 rectangle with diagonal #1';
	phrRapRectangleDonneParCoordonneesUL:P:='#6 rectangle with dimensions #4 by #5 and vertex (#2,#3) (coordinate system #1) (length unit #7)';
	phrRapRectangleDonneParCoordonnees:P:='#6 rectangle with dimensions #4 by #5 and vertex (#2,#3) (coordinate system #1)';

	phrRapLieuUL:P:='#4 locus of point #2, pilot #1 (#3 points) (length unit #5)';
	phrRapLieu:P:='#4 locus of point #2, pilot #1 (#3 points)';
	phrRapCourbeGrapheUL:P:='#5 graph of #2 on [#3] (#4 points, coordinate system #1) (length unit #6)';
	phrRapCourbeGraphe:P:='#5 graph of #2 on [#3] (#4 points, coordinate system #1)';
  phrRapCourbeGrapheULSansDecoupage:P:='#4 graph of #2 on [#3] (coordinate system #1) (length unit #5)';
	phrRapCourbeGrapheSansDecoupage:P:='#4 graph of #2 on [#3] (coordinate system #1)';
	phrRapGrapheExpressionUL:P:='#5 curve with equation Y=#2, X in [#3] (#4 points, coordinate system #1) (length unit #6)';
	phrRapGrapheExpression:P:='#5 curve with equation Y=#2, X in [#3] (#4 points, coordinate system #1)';
	phrRapCourbeParametreeUL:P:='#7 curve, parametric form: X=#3, Y=#4, #2 in [#5] (#6 points, coordinate system #1) (length unit #8)';
	phrRapCourbeParametree:P:='#7 curve, parametric form: X=#3, Y=#4, #2 in [#5] (#6 points, coordinate system #1)';
	phrRapPolaireUL:P:='#6 curve, polar form: rho=#3, #2 in [#4] (#5 points, coordinate system #1) (length unit #7)';
	phrRapPolaire:P:='#6 curve, polar form: rho=#3, #2 in [#4] (#5 points, coordinate system #1)';
	phrRapGrapheSuiteUL:P:='#4 graph of sequence #2 on [#3] (coordinate system #1) (length unit #5)';
	phrRapGrapheSuite:P:='#4 graph of sequence #2 on [#3] (coordinate system #1)';

	phrRapTranslationUL:P:='#2 translation of vector #1 (length unit #3)';
	phrRapTranslation:P:='#2 translation of vector #1';
	phrRapComposee:P:='#3 result of composition: #1 followed by #2';
	phrRapSymetrieCentrale:P:='#2 symmetry with center #1';
	phrRapSymetrieAxiale:P:='#2 reflection with axis #1';
	phrRapHomothetieDefinieParRapportUL:P:='#3 homothety with center #1 and ratio #2 (length unit #4)';
	phrRapHomothetieDefinieParRapport:P:='#3 homothety with center #1 and ratio #2';
	phrRapHomothetieDefinieParImage:P:='#4 homothety with center #1 transforming #2 into #3';
	phrRapRotAngleNumUL:P:='#4 rotation with center #2 and angle #3 (#1) (length unit #5)';
	phrRapRotAngleNum:P:='#4 rotation with center #2 and angle #3 (#1)';
	phrRapRotAngle3Points:P:='#3 rotation with center #1 and angle #2';
	phrRapSimilitudeCentreAngleRapportUL:P:='#5 similitude with center #2, angle #3 (#1) and ratio #4 (length unit #6)';
	phrRapSimilitudeCentreAngleRapport:P:='#5 similitude with center #2, angle #3 (#1) and ratio #4';
	phrRapSimilitudeCentrePointImage:P:='#4 similitude with center #1 transforming #2 into #3';
	phrRapTranslationPointImage:P:='#3 translation transforming #1 into #2';

	phrRapComDessin:P:='#3 (key #2) whole drawing of #1';
	phrRapComDessinParEtapes:P:='#3 (key #2) step drawing #1';
	phrRapComAleatoire:P:='#3 (key #2) random affectation(s) of #1';
	phrRapComPosition:P:='#3 (key #2) memory of position(s) of #1';
	phrRapComTrace:P:='#3 (key #2) enter trace mode for #1';
	phrRapComTraceALaDemande:P:='#3 (key #2) enter trace-demand mode for #1';
	phrRapComSelection:P:='#3 (key #2) selection of #1 for keyboard piloting';
	phrRapComAffectation:P:='#4 (key #3) value(s) of #2 given to #1';
	phrRapComZoomSurPointUL:P:='#4 (key #3) zoom on point #1, ratio #2 (length unit #5)';
	phrRapComZoomSurPoint:P:='#4 (key #3) zoom on point #1, ratio #2';
	phrRapComRepetitionUL:P:='#5 (key #4) repeat #2 times: #1 (waiting #3 ms) (length unit #6)';
	phrRapComRepetition:P:='#5 (key #4) repeat #2 times: #1 (waiting #3 ms)';
	phrRapComNettoyageTraces:P:='#2 (key #1) exiting trace mode';
	phrRapComCreationIterative:P:='#5 (key #4) iteration: #1 replacing #2 respectively by #3';
  phrRapComTableauDeValeurs:P:='#6 (key #5) table of values of #1 from #2 (step #3) (#4 rows)';

	phrRapRepereUL:P:='#6 coordinate system (#1,#2,#3) (graduations: #4,#5) (length unit #7)';
	phrRapRepere:P:='#6 coordinate system (#1,#2,#3) (graduations: #4,#5)';
	phrRapCadre:P:='#2 frame with diagonal #1';
	phrRapUniteDeLongueurUL:P:='#2 length unit (unit vector #1) (length unit #3)';
	phrRapUniteDeLongueur:P:='#2 length unit (unit vector #1)';
	phrRapVecteurRepere:P:='#4 (#2,#3) (coordinate system #1)';
  phrRapFonction3varUL:P:='#5 function:(#1,#2,#3)|->#4 (length unit #6)';
	phrRapFonction3var:P:='#5 function: (#1,#2,#3)|->#4';
	phrRapFonction2varUL:P:='#4 function:(#1,#2)|->#3 (length unit #5)';
	phrRapFonction2var:P:='#4 function: (#1,#2)|->#3';
	phrRapFonctionUL:P:='#3 function:#1|->#2 (length unit #4)';
	phrRapFonction:P:='#3 function: #1|->#2';
  phrRapFonctionDefinieParValeurs:P:='#2 function defined by values (#1 interpolation)';

	phrRapDemiPlanDroitePoint:P:='#4 half-plane #1 limited by line #2 and containing #3';
	phrRapDemiPlanInequationUL:P:='#3 half-plane defined by inequation #2 coordinate system #1 (length unit #4)';
	phrRapDemiPlanInequation:P:='#3 half-plane defined by inequation #2 coordinate system #1';

	phrRapCalCoefficientDirecteur:P:='#3 slope of line #2 (coordinate system #1)';
	phrRapCalLongueurSegment:P:='#3 length of segment #2 (length unit #1)';
	phrRapCalDistancePointDroite:P:='#4 distance from point #2 to line #3 (length unit #1)';
	phrRapCalRayonCercle:P:='#3 radius of #2 (length unit #1)';
	phrRapCalAngleVecteursUL:P:='#4 measure of angle of vectors (#2,#3) in #1 (length unit #5)';
	phrrapCalAngleVecteurs:P:='#4 measure of angle of vectors (#2,#3) in #1';
	phrRapCalAngleGeometrique:P:='#3 measure of angle #2 in #1';
	phrRapCalProduitScalaire:P:='#4 scalar product #2.#3 (length unit #1)';
	phrRapCalAireTriangle:P:='#3 area of triangle #2 (length unit #1)';
	phrRapCalAbscissePointSurDroite:P:='#3 abscissa of #1 in coordinate system #2';
	phrRapCalAbscissePointOuVecteurUL:P:='#3 X-coordinate of #2 (coordinate system #1) (length unit #4)';
	phrRapCalAbscissePointOuVecteur:P:='#3 X-coordinate of #2 (coordinate system #1)';
	phrRapCalOrdonneePointOuVecteurUL:P:='#3 Y-coordinate of #2 (coordinate system #1) (length unit #4)';
	phrRapCalOrdonneePointOuVecteur:P:='#3 Y-coordinate of #2 (coordinate system #1)';

	phrRapVariableEntiereUL:P:='#2 free integer in [#1] (length unit #3)';
	phrRapVariableEntiere:P:='#2 free integer in [#1]';
	phrRapVariableReelleUL:P:='#2 free real in [#1] (length unit #3)';
	phrRapVariableReelle:P:='#2 free real in [#1]';
	phrRapVariableEntiereLibre:P:='#1 free integer';
	phrRapVariableReelleLibre:P:='#1 free real';

	phrRapSuiteRecurrenteDordre2UL:P:='#5 sequence defined from #1 by #4, first terms #2 and #3 (length unit #6)';
	phrRapSuiteRecurrenteDordre2:P:='#5 sequence defined from #1 by #4, first terms #2 and #3';
	phrRapSuiteRecurrenteDordre1UL:P:='#4 sequence defined from #1 by #3 and first term #2 (length unit #5)';
	phrRapSuiteRecurrenteDordre1:P:='#4 sequence defined from #1 by #3 and first term #2';
	phrRapSuiteNonRecurrenteUL:P:='#3 sequence defined from #1 by #2 (length unit #4)';
	phrRapSuiteNonRecurrente:P:='#3 sequence defined from #1 by #2';
  phrRapIndicePremierNul:P:='#2 index of the first null term of sequence #1';

	phrRapAffichageScalaireDejaDefini:P:='#3 display of value of variable #1 (#2 decimal places)';
	phrRapAffichageCoordonneesPoint:P:='#4 display of coordinates of point #2 (coordinate system #1) (#3 decimal places)';
	phrRapAffichageEquationDeDroite:P:='#4 display of an equation for line #2 (coordinate system #1) (#3 decimal places)';
	phrRapAffichageEquationDeDroiteReduite:P:='#4 display of reduced equation for line #2 (coordinate system #1) (#3 decimals)';
  phrRapAffichageLongueurSegment:P:='#4 display of length of segment #2 (length unit #1) (#3 decimal places)';
  phrRapAffichageAireTriangle :P:='#4 display of area of triangle #2 (length unit #1) (#3 decimal places)';
	phrRapAffichageAngleGeometrique:P:='#4 display of a measurement (in #1) of angle #2 (#3 decimal places)';
  phrRapAffichageTexte:P:='#2 display of text: #1';

	phrRapVecteurRepereUL:P:='#4 (#2,#3) (coordinate system #1) (length unit #5)';
	phrRapCalculAlgebriqueUL:P:='#2 = #1 (length unit #3)';
	phrRapCalculAlgebrique:P:='#2 = #1';

	phrRapPointo:P:='#1 origin of coordinate system #2';
	phrRapDroiteox:P:='#1 X-axis of coordinate system #2';
	phrRapDroiteoy:P:='#1 Y-axis of coordinate system #2';
	phrRapRepereoxy:P:='#1 orthonormal coordinate system';
	phrRapVecteuri:P:='#1 first basis vector of coordinate system #2';
	phrRapVecteurj:P:='#1 second basis vector of coordinate system #2';
	phrRapUnite:P:='#1 length unit of coordinate system #2';
	phrRapTime:P:='#1 time (in seconds)';
	phrRapIndisponible:P:='(*) forbidden as pilot';
	phrRapNonValide:P:='xx invalid object (at present)';
	phrRapTitre:P:=' : Reminder';    {inutilisé?}

	phrRapPointDonne:P:='#1 given point';
	phrRapDroiteDonnee:P:='#1 given line';
	phrRapDemiDroiteDonnee:P:='#1 given ray';
	phrRapCercleDonne:P:='#1 given circle';
	phrRapArcDonne:P:='#1 given arc';
	phrRapReelDonne:P:='#1 given real';
	phrRapVecteurDonne:P:='#1 given vector';
	phrRapRepereDonne:P:='#1 given coordinate system';
	phrRapUniteDeLongueurDonnee:P:='#1 given length unit';
	phrRapBisUniteDeLongueurDonnee:P:='#1 given length unit';
	phrRapTransformationDonnee:P:='#1 given transformation';
	phrRapFonctionDonnee:P:='#1 given function';
	phrRapSuiteDonnee:P:='#1 given sequence';
	phrRapVariableMuette:P:='#1 local variable';
	phrRapFonction2VariablesDonnee:P:='#1 given two-variables function';
	phrRapFonction3VariablesDonnee:P:='#1 given three-variables function';
	phrRapSegmentDonne:P:='#1 given segment';

	phrObjetLibre1param:P:='Free object #1, parameter: #2';
	phrObjetLibre2param:P:='Free object #1, parameters: #2, #3';
	phrObjetLibrevaleur:P:='Free object #1, value: #2';
	phrObjetDessinable:P:='Drawing of #1 : #2';

	phrPositionRoxy:P:='Position of Roxy: Xmin: #1, Xmax: #2, Ymax: #3';
	phrNumeroVersion:P:='Number of version: #1';
	phrLibreActif:P:='Free active object for keyboard: #1';
	phrHauteurZoneAffichage:P:='Height of zone for displays: #1';
	phrObjetsLibresBloques:P:='Free blocked objects: #1';
	phrObjetsAccesInterdit:P:='Not accessible objects: #1';
	phrObjetsProteges:P:='Protected objects: #1';
	phrDessinLimite:P:='Drawings clipped in frame #1: #2';
	phrPilotageEnBoucle:P:='Loop piloting for: #1';
	phrNomDesPointsNonAffiches:P:='Names of points not displayed';
	phrPositionDeLAffichage:P:='Position of the display #1: (#2,#3)';
	phrParametresComPosition:P:='Parameters for #1: #2';
	phrSelectionTrace:P:='Trace selection: #1';
	phrSuiteSelectionTrace:P:='Trace selection (continuation): #1';
	phrCommentaire:P:='Comments';
	phrOptionsInterdites:P:='Forbidden menu options: #1';
	phrPasDePilotage:P:='Step of keyboard piloting for #1: #2 (#3)';
	phrDelaiDeMiseAlheure:P:='Time, update every #1 ms';
	phrRepereParDefaut:P:='Default coordinate system: #1';
	phrUniteDeLongueurParDefaut:P:='Default length unit: #1';
	phrAnglesEnDegresParDefaut:P:='Default angle unit: degree';
	phrChangementDeCadrageInterdit:P:='Forbidden change of framing ';
	phrParametresImpression:P:='Printing parameters: #1, #2 matching to #3 mm, limitation: #4';
	phrParametresCopieAjustee:P:='Adjusted copy parameters: #1, #2 matching to #3 mm, limitation: #4';
	phrLimiteImage:P:='Double frame clipping the picture (for printing or copy): (#1 , #2) >> (#3 , #4) using window dimensions';
	phrParametresLimiteImage:P:='Parameters of clipping double frame: #1, #2 matching to #3 mm';
  phrImportationActive:P:='Active import';
	phrFinDeLaFigure:P:='End of the figure';
  phrValeursPour:P:='Values for #1: #2';
  phrPrefCopieImpression:P:='Preferences for printing or adjusted copy :';
	phrLargeurParDefaut:P:='Reference unit : #1 equals #2 mm';
	phrCadreParDefaut:P:='Frame clipping the picture : #1';
	phrTypeDeCopieParDefaut:P:='Type of copy : #1';

{Phrases liées aux prototypes}
	phrDebutDe:P:='Beginning of #1';
	phrFinDe:P:='End of #1';
	phrDescriptionInterface:P:='Interface description';

{phrases programmeur devant être écrites initialement dans le texte
phrases inaccessibles par menu ou fichier de configuration
écrites la première fois "à la main';
puis mémorisées et intégrées dans l''état de la figure}
	phrProtegerSaufRedefinition:P:='Protect #1 but re-definition';
	phrObjetsARappelLimite:P:='Protected objects with limited descriptions: #1';
	phrExportationInterdite:P:='Forbidden export ';
	phrPointLibreColle:P:='Point #1 must glue to point #2';
	phrCouleurDeFond:P:='Ground color: #1';
{cette dernière phrase ne prend effet que si l''affichage
en gros caractères a été mis en service.
l'affichage est alors géant au lieu d''être simplement grand

les deux phrases ci-dessous prennent le pas sur le fichier de
configuration éventuellement utilisé}phrPrefInterdireCreationDesHS,
	phrInterdireCreationDesHS:P:='Forbid creation of invalid objects';
	phrAutoriserCreationDesHS:P:='Allow creation of invalid objects';

{phrase exécutée et mémorisée indépendamment de l'état de la figure au moment de
la sauvegarde et du fichier de configuration éventuellement utilisé}
 phrDemarrerAffichageEnGrosCaracteres:P:='Start with large font display';

{phrases mémorisées à exécution différée:
soit après le chargement et l'affichage de la figure
soit en sortie de l'éditeur de texte si le texte est pris
comme nouveau texte de la figure}
	phrDemarrerModeTrace:P:='Start with activated trace mode';
	phrDemarrerModeTraceALaDemande:P:='Start with activated trace-demand mode';
	phrDemarrerExecuterCommande:P:='Start with #1 time(s) execution(s) of the command(s) associated with key #2';
	phrDemarrerExecuterCommandeNom:P:='Start with #1 time(s) execution(s) of the command(s) #2';
	phrDemarrerTempsActif:P:='Start with active timer';
	phrDemarrerEnAffichantLeCommentaire:P:='Start with open comments-window';
  phrPrototypePriveDeMenu:P:='Prototype not available by menu';

{phrases utiles seulement en programmation hors GeoplanW}
	phrSupprimer:P:='Suppress #1';
	phrAutoriserAcces:P:='Allow access to #1';
	phrDeproteger:P:='Unprotect #1';
	phrDebloquer:P:='Unblock #1';
	phrRenommer:P:='Rename #1: #2';
	phrAffecterVariableNumerique:P:='Affect free numeric variable #1, value: #2';
	phrAffecterPointSurPoint:P:='Affect free point #1, value: #2';
	phrAffecterPointparCoordonnees:P:='Affect free point #1, coordinates: (#2,#3) in coordinate system #4';
	phrHistorique:P:='History';
	phrAutoriserPiloter:P:='Allow piloting #1';
	phrModeTrace:P:='Trace mode';
	phrModeTraceALaDemande:P:='Trace-demand mode';
	phrSortirModeTrace:P:='Exiting trace mode';
	phrAnnulerAnnuler:P:='Redo';
	phrAnnuler:P:='Undo';
	phrExecuterCommande:P:='Execute #1 time(s) the command(s) associated with key #2';
	phrExecuterCommandeNom:P:='Execute #1 time(s) the command(s) #2';
	phrImportationInactive:P:='Inactive import';
	phrChangementDeCadrageAutorise:P:='Allow change of framing';
	phrDessiner:P:='Draw #1';
	phrGommer:P:='Undraw #1';
	phrAutoriserOptions:P:='Allow options: #1';
	phrExportationAutorisee:P:='Allow export';
	phrTempsActif:P:='Active timer';
	phrTempsInactif:P:='Inactive timer';
	phrNomDesPointsAffiches:P:='Names of points displayed';
  phrSupprimerAntecedents:P:='Suppress for #1 images of: #2';
  phrChangerDessin:P:='Change drawing of #1, particularities: #2';

{phrases pour fourniture de texte}
  phrTexteFigure:P:='Text of the figure';
  phrLigneCreation:P:='Creation phrase of #1';
  phrLigneCreationAuDelaDe:P:='Creation phrases after #1';
  phrDernierLibreBouge:P:='Name of the last moved free object';
	phrNomPilotableAuClavier:P:='Name of object piloted by keyboard';
  phrEnsembleReduit:P:='Standard writing of set #1';
  phrLigneRappel:P:='Recall phrase of #1';
  phrLigneRappelAuDelaDe:P:='Recall phrases after #1';
  phrLigneConditionAppartenance:P:='Condition meaning #1 belongs to #2';

	MotBlanc:P:='white';
	MotNoir:P:='black';
	MotGris:P:='grey';
	MotGrisFonce:P:='dark grey';
	MotRose:P:='pink';
	MotRoseFonce:P:='dark pink';
	MotRouge:P:='red';
  MotRougeFonce:P:='dark red';
	MotCiel:P:='cyan';
	MotCielFonce:P:='dark cyan';
	MotBleu:P:='blue';
	MotBleuFonce:P:='dark blue';
	MotJaune:P:='yellow';
	MotJauneFonce:P:='dark yellow';
	MotVert:P:='green';
	MotVertFonce:P:='dark green';
	MotCouleurDuFond:P:='ground color';
	MotMarqueNonDessinee:P:='undrawed mark';
	MotNomNonDessine:P:='undrawed name';
	MotTirete:P:='dashed';
	MotTraitEpais:P:='thick drawing';
	MotNonGradue:P:='without graduation';
	MotChiffre:P:='with numeric marks';
	MotQuadrille:P:='with squaring';
	MotPlein:P:='filled with border color';
	MothHorizontal:P:='horizontal hash';
	MothVertical:P:='vertical hash';
	MothDiagonal:P:='45°-hash';
	MothDiagonalInverse:P:='-45°-hash';
	MotCroise:P:='crossing hash';
	MotCroiseDiagonal:P:='45° crossing hash';
	MotNonDessine:P:='undrawn';
	MotRempliCouleurFond:P:='filled with ground color';
	MotPointsLies:P:='linked points';
	MotEspace:P:='SPACE';
	MotDegre:P:='degree';
	MotRadian:P:='radian';
	MotModifiable:P:='changeable';
	MotNonModifiable:P:='not changeable';
	MotRelatifFenetre:P:='/ window';
	MotRelatifArc:P:='/ arc';
	MotRelatifCercle:P:='/ circle';
	MotRelatifSegment:P:='/ segment';
	MotRelatifRepereDemiDroite:P:='/ coordinate system of the ray';
	MotRelatifRoxy:P:='/ Roxy';
	MotEnBoucle:P:='loop piloting';
	MotRelatifRepereDroite:P:='/ coordinate system of the line';
	MotOuvert:P:='open';
	MotFerme:P:='closed';
	MotDessine:P:='drawn';
	MotPointsNonLies:P:='not linked points';
	MotPointsFins:P:='small points';
	MotMarqueFine:P:='small mark';
	MotMarqueEpaisse:P:='thick mark';
	MotNomAuDessus:P:='name above';
	MotNomAuDessous:P:='name below';
	MotNomAdroite:P:='name at right';
	MotNomAgauche:P:='name at left';
	MotLargeurImage:P:='width of the picture';
	MotUniteUoxy:P:='length unit Uoxy';
	MotNoirEtBlanc:P:='black and white';
	MotCouleur:P:='color';
	MotFenetre:P:='the window';
	MotPoint:P:='point';
	MotDroite:P:='line';
	MotDemiDroite:P:='ray';
	MotSegment:P:='segment';
	MotCourbe:P:='curve';
	MotCercle:P:='circle';
	MotArc:P:='arc of circle';
	MotRepere:P:='coordinate system';
	MotNombreReel:P:='real number';
	Motvecteur:P:='vector';
	MotFonction:P:='function';
  MotSuite:P:='sequence';
	MotTransformation:P:='transformation';
	MotDemiPlan:P:='half-plane';
	MotPolygone:P:='polygon';
	MotAirede:P:='Area of ';
  MotAngle:P:='Angle ';
  MotAffichage:P:='display';
  MotAvec:P:='with';
  MotSans:P:='without';
	MotUniteDeLongueur:P:='length unit';
  MotRectangle:P:='rectangle';
	MotCadre:P:='frame';
	MotCommande:P:='command';
	MotFonctionA2Variables:P:='2-variables function';
  MotFonctionA3Variables:P:='3-variables function';
  MotVectoriseCouleur:P:='vectorised - colour';{type de copie :}
  MotVectoriseNoirEtBlanc:P:='vectorised - black and white';{type de copie :}
  MotPointParPointCouleur:P:='bitmap - colour';{type de copie :}
  MotAucuneSousEntenduTouche:P:='none';

{*** TABLE DE CHAINES POUR LES MENUS ***
----------------------------------------}
  cm_Creer:P:='&Create';
  	cm_Point:P:='&Point';
  		cm_PointMobile:P:='&Free point';
  			cm_PointLibre:P:='In the &plane';
  			cm_PointACoordonneesEntieres:P:='With &integer coordinates';
				cm_PointDansCadre:P:='In a &frame';
  			cm_PointMobileSurSegment:P:='On a &segment';
  			cm_PointMobileSurdemiDroite:P:='On a &ray';
  			cm_PointMobileSurDroite:P:='On a &line';
  			cm_PointMobileSurCercle:P:='On a &circle';
  			cm_PointMobileSurArc:P:='On an &arc';
  			cm_PointaAbscisseEntiere:P:='&With integer abscissa';
			cm_pointRepere:P:='&Point by coordinate(s)';
  			cm_PointReperedansPlan:P:='In the &plane';
  			cm_PointRepereSurDroite:P:='On a &line';
				cm_PointRepereSurDemiDroite:P:='On a &ray';
  			cm_PointRepereSurCercle:P:='On a &circle';
			cm_InterDroites:P:='&Intersection 2 lines';
  		cm_InterDroiteCercle:P:='I&ntersection line-circle';
  			cm_InterDC2pts:P:='2 &points';
  			cm_InterDC1pt:P:='&Second point';
  		cm_InterCercles:P:='In&tersection 2 circles';
  			cm_InterCC2pts:P:='2 &points';
  			cm_InterCC1pt:P:='&Second point';
			cm_Milieu:P:='&Midpoint';
  		cm_Centre:P:='&Centers (various)';
  			cm_CentreDeGravite:P:='&Centroid';
  			cm_CentreCercleInscrit:P:='&Incenter';
  			cm_CentreCercleCirconscrit:P:='Ci&rcumcenter';
  			cm_Orthocentre:P:='&Orthocenter';
  			cm_CentreCerclePredefini:P:='O&f a circle';
  			cm_Barycentre:P:='&Barycenter';
  		cm_Transformes:P:='Im&age point by';
  			cm_ParPredefinie:P:='&Existing transformation';
  			cm_ParSymetrieAxiale:P:='&Reflection';
  			cm_ParSymetrieCentrale:P:='&Symmetry';
  			cm_ParTranslation:P:='&Translation (vector)';
  			cm_ParTranslationPointImage:P:='Tr&anslation (point-image)';
				cm_ParRotAngleNum:P:='Rotat&ion (measured angle)';
  			cm_ParRotAngle3pt:P:='Rotatio&n (angle 3 points)';
  			cm_ParHomRapport:P:='&Homothety (center-ratio)';
  			cm_ParHomImage:P:='H&omothety (center-point-image)';
  			cm_ParSimilitudeCentreAngleRapport:P:='Si&militude (center, angle, ratio)';
  			cm_ParSimilitudeCentrePointImage:P:='Simi&litude (center, point, image)';
  			cm_ParProjection:P:='Ortho&gonal projection';
				cm_ParProjectionSurDroiteParallelementADroite:P:='&Projection on a line, with direction of';
  	cm_Ligne:P:='&Line';
			cm_Droite:P:='Straight &line(s)';
  			cm_Droites2pts:P:='&Through 2 points';
				cm_Parallele:P:='&Parallel';
  			cm_Perpendiculaire:P:='P&erpendicular';
  			cm_Mediatrice:P:='Pe&rpendicular bisector';
  			cm_Bissectrice:P:='&Bisector';
  			cm_DroiteImage:P:='&Image of a line';
  			cm_DroitePtCoef:P:='P&oint-slope';
  			cm_DroiteEquation:P:='&Defined by an equation';
				cm_DroiteAvecRepere:P:='&With a coordinate system';
  			cm_DroiteNommeeDeuxPoints:P:='&Named, by 2 points';
  		cm_DemiDroite:P:='&Ray(s)';
  			cm_DemiDroites:P:='&By 2 points';
  			cm_DemiDroiteNommee:P:='&Named, by 2 points';
  		cm_segment:P:='&Segment(s)';
  			cm_Segments:P:='&By 2 points';
  			cm_segmentNomme:P:='&Named, by 2 points';
  		cm_Cercle:P:='&Circle';
  			cm_CerCentreRayon:P:='&By center and radius';
  			cm_CerCentrePoint:P:='B&y center and a point';
  			cm_CerCirconscrit:P:='&Circumcircle';
  			cm_CerInscrit:P:='&Incircle';
  			cm_CerCentreTangente:P:='By center and a &tangent line';
				cm_CerDiametre:P:='By a &diameter';
  			cm_CerImage:P:='I&mage of a circle';
  		cm_Arc:P:='&Arc';
 	 			cm_DemiCercle:P:='&Semi-circle';
  			cm_ArcDefiniParCercle:P:='&Arc by endpoints and circle';
  			cm_ArcDefiniParCentre:P:='A&rc by endpoints and center';
  		cm_Courbe:P:='C&urve';
				cm_CourbeLieu:P:='&Locus of a point';
  			cm_CourbeGraphe:P:='&Graph of an existing function';
  			cm_grapheFonction:P:='G&raph of a non-existing function';
  			cm_courbeParametree:P:='&Parametric Curve';
  			cm_polaire:P:='P&olar curve';
				cm_grapheSuite:P:='Gr&aph of a sequence';
  		cm_PolygoneGP:P:='&Polygon';
  			cm_PolygoneParSommets:P:='&Polygon by vertices';
  			cm_PolygoneRegulier:P:='&Regular by center and a vertex';
  		cm_Rectangle:P:='R&ectangle';
  			cm_RectDiagonale:P:='By a &diagonal';
  			cm_RectNumerique:P:='By &coordinates';
  	cm_Transformation:P:='&Transformation';
  		cm_SymetrieAxiale:P:='&Reflection';
  		cm_SymetrieCentrale:P:='&Symmetry';
  		cm_Translation:P:='&Translation (vector)';
  		cm_TranslationPointImage:P:='T&ranslation (point-image)';
  		cm_RotAngleNum:P:='R&otation (angle with measure)';
  		cm_RotAngle3pt:P:='Rot&ation (angle 3 points)';
  		cm_HomothetieDefinieParRapport:P:='&Homothety (center-ratio)';
  		cm_HomothetieDefinieParImage:P:='Ho&mothety (center-point-image)';
  		cm_SimilitudeCentreAngleRapport:P:='S&imilitude (center, angle, ratio)';
  		cm_SimilitudeCentrePointImage:P:='Simi&litude (center, point, image)';
  		cm_Composee:P:='&Composition of 2 transformations';
		cm_Numerique:P:='&Numeric';
  		cm_VariableEntiere:P:='Fr&ee integer variable in an interval';
  		cm_VariableReelle:P:='&Free real variable in an interval';
  		cm_VariableEntierelibre:P:='Free &integer variable';
  		cm_VariableReelleLibre:P:='F&ree real variable';
  		cm_CalculGeometrique:P:='&Geometric measurement';
  			cm_CalLongueurSegment:P:='&Lenght of a segment';
				cm_CalRayonCercle:P:='&Radius of a circle';
  			cm_CalCoefficientDirecteur:P:='&Slope';
  			cm_CalAireTriangle:P:='&Area of a triangle';
  			cm_CalDistancePointDroite:P:='&Distance point-line';
  			cm_CalProduitScalaire:P:='S&calar product';
				cm_CalAngleGeometrique:P:='&Geometric angle';
  			cm_CalAngleVecteurs:P:='A&ngle of vectors';
  			cm_CalAbscissePointSurDroite:P:='A&bscissa of a point on a line';
  			cm_CalAbscissePointDansPlan:P:='&X-coordinate of a point in the plane';
  			cm_CalOrdonneePointDansPlan:P:='&Y-coordinate of a point in the plane';
  			cm_CalAbscisseVecteur:P:='X-coordinate of a &vector';
  			cm_CalOrdonneeVecteur:P:='Y-coordinate of a v&ector';
			cm_CalculAlgebrique:P:='&Algebraic calculation';
  		cm_Fonction:P:='F&unction';
    		cm_FonctionNumerique:P:='&1-variable function';
				cm_FonctionExpression2var:P:='&2-variables function';
				cm_FonctionExpression3var:P:='&3-variables function';
    		cm_fonctionDefinieParValeurs:P:='Function defined by &values';
  		cm_suiteNonRecurrente:P:='&Non-recurrent sequence';
  		cm_suiteRecurrenteDordre1:P:='Recurrent sequence of order &1';
  		cm_suiteRecurrenteDordre2:P:='Recurrent sequence of order &2';
  		cm_indicePremierNul:P:='Inde&x of the first null term of a sequence';
  	cm_Repere:P:='&Coordinate system';
  	cm_UniteDeLongueur:P:='Length &unit';
  	cm_Vecteur:P:='&Vector';
			cm_Calculvectoriel:P:='&Vector expression';
  		cm_VecteurRepere:P:='&By coordinates';
  	cm_demiPlan:P:='&Half-plane';
  		cm_DemiPlanDroitePoint:P:='&By line-point';
  		cm_DemiPlanInequation:P:='B&y inequation';
  	cm_Cadre:P:='&Frame';
  	cm_Affichage:P:='&Display';
  		cm_F9ScalaireDejaDefini:P:='&Existing numeric variable';
			cm_F9CoordonneesPoint:P:='&Coordinates of a point';
  		cm_F9EquationDroite:P:='E&quation of a line';
  		cm_F9EquationReduite:P:='&Reduced equation of a line';
  		cm_AffichageLongueurSegment:P:='&Length of a segment';
			cm_AffichageAireTriangle:P:='&Area of a triangle';
  		cm_AffichageAngleGeometrique:P:='A&ngle measurement';
  		cm_affichageTexte:P:='&Text';
  	cm_Commande:P:='Co&mmand';
  		cm_ComCreationIterative:P:='&Iterative creation ';
  		cm_ComDessin:P:='&Whole-drawing';
  		cm_ComDessinParEtapes:P:='&Step-drawing';
			cm_ComTrace:P:='&Trace';
  		cm_ComAffectation:P:='&Direct affectations';
			cm_ComPosition:P:='&Memorised affectations';
			cm_ComAleatoire:P:='&Random affectations';
  		cm_ComZoomSurPoint:P:='&Zoom on point';
  		cm_ComTraceALaDemande:P:='Tr&ace-demand';
  		cm_ComSelection:P:='S&election for piloting with keyboard';
  		cm_ComRepetition:P:='&Command repetition';
  		cm_ComNettoyageTraces:P:='E&xiting trace mode';
  		cm_comTableauDeValeurs:P:='Table of &values';
  cm_Piloter:P:='&Piloting';
  	cm_PiloterAuClavier:P:='&Piloting with keyboard';
		cm_modifierParametresPilotage:P:='&Change parameters of piloting with keyboard';
  	cm_boucler:P:='&Loop the piloting';
  	cm_deboucler:P:='&Unloop the piloting';
  	cm_AffecterVariableNumerique:P:='&Affect a free numeric variable';
  	cm_AffecterPointSurPoint:P:='Plac&e a free point on a point';
  	cm_AffecterPointParCoordonnees:P:='Place a &free point by its coordinates';
  	cm_tempsActif:P:='Activate &timer (maj T)';
  	cm_delaiDeMiseAlheure:P:='&Duration between time reading';
		cm_import:P:='&Import';
  cm_Afficher:P:='&Showing';
  	cm_SelectionTraces:P:='&Trace selection';
		cm_ModeTrace:P:='T&race mode (flip-flop)';
  	cm_ModeTraceAlaDemande:P:='Tr&ace-demand mode (flip-flop)';
  	cm_Rappel:P:='R&eminder (F2)';
		cm_Texte:P:='&Comments (F3)';
		cm_Lettres:P:='&Display the names of the points (maj N)';
		cm_SeparerLettres:P:='&Split the names of the points (maj S)';
		cm_OxyDessine:P:='D&isplay Roxy coordinate system (maj R)';
  	cm_ModeDeLoin:P:='T&hick drawing (flip-flop)';
		cm_ZoomIn:P:='&Larger (>)';
  	cm_ZoomOut:P:='S&maller (<)';
  	cm_CadrageInitial:P:='&Back to initial dimensions';
  cm_Divers:P:='O&ther';
  	cm_Style:P:='&Drawing styles';
  	cm_LimiteCadre:P:='&Clipping';
  	cm_Decadrer:P:='&Unclipping';
  	cm_ModifierDupliquer:P:='&Modify/Duplicate (Ctrl M)';
  	cm_RepeteCommandeEnCours:P:='&Repeat (Ctrl B)';
  	cm_RetraitObjet:P:='&Suppress';
  	cm_Renommer:P:='R&ename';
  	cm_Historique:P:='&History';
		cm_Filtrer:P:='&Filter';
  		cm_Bloquer:P:='&Forbid piloting';
  		cm_DeBloquer:P:='&Allow piloting';
  		cm_InterdireAcces:P:='F&orbid access';
  		cm_AutoriserAcces:P:='A&llow access';
  	cm_Proteger:P:='&Protect';
  	cm_DeProteger:P:='U&nprotect';
  	cm_ModifierMenus:P:='Mo&dify menus';
		cm_creerPrototype:P:='Cre&ate a prototype';
  cm_Editer:P:='&Edit';
  	cm_Copier:P:='&Copy picture (automatic)';
		cm_CopierAjuster:P:='C&opy picture (adjust copy)';
  	cm_CopierRappels:P:='Co&py selected descriptions';
  	cm_EditerTexteFigure:P:='&Edit text of figure';
  	cm_EditerCommentaire:P:='E&dit comments';
  	cm_Annuler:P:='&Undo';
  	cm_AnnulerAnnuler:P:='&Redo';
  	cm_LimiterImage:P:='&Limit picture';
{-----------------------------------------------------------}
 cm_Prototype:P:='&Object from prototype';
(*************************************************************************
 ***  TABLE DE CHAINES POUR LES Menus de GoEdite ***
 ************************************************************************)
  cm_ExecuterTexte:P:='E&xecute';
  cm_AideEditeur:P:='&Help';
  cm_ActualiserCommentaire:P:='&Update';
  cm_HelpTexteEditeur:P:='&?';
	cm_PrintTexteEditeur:P:='&Print';
	PhrOuvreListePhrasesCreationPourTreeview:P:='Phrases for creation';
	PhrOuvreListeAutresPhrasesPourTreeview:P:='Phrases to be directly written in the text of the figure';
	PhrOuvreListeElementsDePhrasePourTreeview:P:='Pieces of phrases';
	PhrOuvreListePhrasesParametresPourTreeview:P:='Parameters for the objects or for the figure';
  PhrOuvreListePhrasesEditerImprimerPourTreeview:P:='Edit - Print';
	PhrFigureGeoplanPourTreeview:P:='Geoplan figure (English)';
	PhrFigureGeospacePourTreeview:P:='Geospace figure (English)';

 (************************************************************************
 ***  TABLE DE CHAINES POUR LES PHRASES D''INVITE utiles pour GOSaisie **
 ************************************************************************)
  phrInvAbscisse:P:='X-coordinate:';
	phrInvOrdonnee:P:='Y-coordinate:';
  phrInvNomDuPoint:P:='Name of the point:';
  phrInvNomDuSegment:P:='Name of the segment:';
  phrInvNomDuMilieu:P:='Name for the midpoint:';
  phrInvNomDuTriangle:P:='Name of the triangle:';
  phrInvNomDuCentre:P:='Name of the center:';
  phrInvNomDuCercle:P:='Name of the circle:';
  phrInvPointDuCercle:P:='Point on the circle:';
	phrInvCercleAntecedent:P:='Circle (to be transformed):';
  phrInvNomTransformation:P:='Name of the transformation:';
  phrInvCercleImage:P:='Name of the transformed circle:';
	phrInvRayon:P:='Radius:';
  phrInvNomTangente:P:='Name of the tangent line:';
  phrInvNomDiametre:P:='Name of the diameter:';
  phrInvAngleAvecOx:P:='Angle with ox:';
  phrInvPointsPonderes:P:='List of the points with masses:';
  phrInvBarycentre:P:='Barycenter:';
  phrInvOrigine:P:='Origin:';
  phrInvParametre:P:='Parameter:';
  phrInvDemiDroite:P:='Ray:';
  phrInvDistanceOrigine:P:='Distance to origin:';
	phrInvExtremite:P:='Endpoint:';
  phrInvNomDeLarc:P:='Name of the arc:';
  phrInvDiagonaleDuCadre:P:='Diagonal of the frame:';
  phrInvNomDuCadreNouveau:P:='Name of the frame:';
  phrInvPasDeGraduation:P:='Step for graduation:';
  phrInvHorizontal:P:='Step for graduation (1st axis):';
  phrInvVertical:P:='Step for graduation (2nd axis):';
  phrInvNomDuRepere:P:='Name of the coordinate system:';
	phrInvNomDesPoints:P:='Names of the points:';
  phrInvNomDuCadre:P:='Name of the frame:';
  phrInvNomDeLaDroite:P:='Name of the line:';
  phrInvNomDeLaVariable:P:='Name of the variable:';
	phrInvVecteur:P:='Vector:';
  phrInvNomDeLaTranslation:P:='Name of the translation:';
  phrInvNomDeLaSymetrie:P:='Name of the symmetry:';
  phrInvNomDeLaxe:P:='Name of the axis:';
  phrInvInfoAngle3pt:P:='ex: BAC for angle of [AB) towards [AC)';
  phrInvAngle:P:='Angle:';
  phrInvNomDeLaRotation:P:='Name of the rotation:';
  phrInvAngle3pt:P:='Angle (3 pts):';
	phrInvRapport:P:='Ratio:';
  phrInvAntecedent:P:='Antecedent:';
  phrInvImage:P:='Image:';
	phrInvNomDeLhomothetie:P:='Name of the homothety:';
  phrInvPremiereTransformation:P:='First transformation:';
  phrInvSuivieDe:P:='              followed by:';
  phrInvNomDeLaComposee:P:='Name of the result of composition:';
  phrInvDiagonaleDuRectangle:P:='Diagonal of the rectangle:';
  phrInvNomDuRectangle:P:='Name of the rectangle:';
  phrInvAbscisseGauche:P:='Left X-coordinate:';
  phrInvOrdonneeBas:P:='Bottom Y-coordinate:';
  phrInvLargeur:P:='Width:';
  phrInvHauteur:P:='Height:';
	phrInvDroitePassantPar:P:='Line through:';
  phrInvEtParalleleALaDroite:P:='and parallel to the line:';
  phrInvEtPerpendiculaireALaDroite:P:='and perpendicular to the line:';
  phrInvNomDeLaBissectrice:P:='Name of the bisector line:';
  phrInvNomDeLaMediatrice:P:='Name of the perpendicular bisector:';
  phrInvDroiteAntecedent:P:='Line (to be transformed):';
  phrInvDroiteImage:P:='Image line:';
  phrInvCoefficientDirecteur:P:='Slope:';
	phrInvEquation:P:='Equation:';
  phrInfoSensArc:P:='Arc drawn in positive sense';
  phrInvAntecedents:P:='Points (to be transformed):';
  phrInvImagesRespectives:P:='Images of these points:';
	phrInvTranslationDeVecteur:P:='Vector of translation:';
  phrInvSymetrieDaxe:P:='Axis of symmetry:';
  phrInvSymetrieDeCentre:P:='Center of symmetry:';
  phrInvSurLaDroite:P:='On the line:';
  phrInvTransformation:P:='Transformation:';
  phrInvPremiereDroite:P:='First line:';
	phrInvDeuxiemeDroite:P:='Second line:';
  phrInvPointDintersection:P:='Intersection (point):';
  phrInvPointsDintersection:P:='Intersections (points):';
	phrInvPointDintersection2:P:='2° intersection (point):';
  phrInvPointDejaConnu:P:='Existing point:';
  phrInvPremierCercle:P:='First circle:';
  phrInvDeuxiemeCercle:P:='Second circle:';
  phrInvNomDeLaLongueur:P:='Name of the length:';
  phrInvNomDuRayon:P:='Name of the radius:';
  phrInvNomDuCoefficientDirecteur:P:='Name of the slope:';
  phrInvNomDeLaire:P:='Name of the area:';
  phrInvNomDeLaDistance:P:='Name of the distance:';
  phrInvPremierVecteur:P:='First vector:';
	phrInvDeuxiemeVecteur:P:='Second vector:';
  phrInvNomDuProduitScalaire:P:='Name of the scalar product:';
  phrInvRepereDeLaDroite:P:='Line with coordinate system or 2 points:';
  phrInvNomDeLabscisse:P:='Name of the coordinate:';
  phrInvNomDeLaMesure:P:='Name of the measurement:';
  phrInvNomDeLaMesureDeLangle:P:='Name of the measurement of the angle:';
  phrInvNomDeLordonnee:P:='Name of the coordinate:';
  phrInvListeDesSommets:P:='List of the vertices (3 to 40):';
	phrInvNomDuPolygone:P:='Name of the polygon:';
	phrInvNomDunSommet:P:='Name of a vertex:';
	phrInvNombreDeCotes:P:='Number of edges (3 to 40):';
  phrInvNomDeLaFonction:P:='Name of the function:';
	phrInvDecoupage:P:='Number of points (20 to 1000):';
  phrInvPilote:P:='Pilot:';
  phrInvNomDuPointQuiDecritLeLieu:P:='Name of the point which describes the locus:';
  phrInvNomsDesSegments:P:='Names of the segments:';
  phrInvNomsDesDemiDroites:P:='Names of the rays:';
  phrInvValeur:P:='Value:';
	phrInvNomDeLaVariableMuette:P:='Name of the variable:';
  phrInvExpressionDeLaFonction:P:='Expression of the function:';
  phrInvNomDuCalcul:P:='Name of the calculation:';
	phrInvExpressionDuCalcul:P:='Expression of the calculation:';
  phrInvCentreDeGravite:P:='Centroid:';
  phrInvCentreDuCercleInscrit:P:='Incenter:';
  phrInvCentreDuCercleCirconscrit:P:='Circumcenter:';
  phrInvOrthoCentre:P:='Orthocenter:';
  phrInvNomDeLaDemiDroite:P:='Name of the ray:';
  phrInvNomDesDroites:P:='Names of the lines:';
  phrInvChoixDuRepere:P:='Coordinate system:';
  phrInvChoixUniteAngle:P:='Angle unit:';
  phrInvChoixUniteLongueur:P:='Length unit:';
	phrInvVecteurUnitaire:P:='Vector:';
  phrInvNomDeLunite:P:='Name of the unit:';
  phrInvExpressionvectorielle:P:='Vector expression:';
  phrInvNomDuVecteur:P:='Name of the vector:';
  phrInvNomDeLaSimilitude:P:='Name of the similitude:';
  phrInvNomDuScalaire:P:='Name of the numeric variable:';
  phrInvNomDeLAffichage:P:='Name of the display:';
  phrInvNombreDeDecimales:P:='Number of decimal places (0 to 6):';
	phrInvObjetsAReproduire:P:='Objects to reproduce:';
  phrInvAntecedentsARemplacer:P:='Antecedents to replace:';
  phrInvRespectivementPar:P:='respectively by:';
  phrInvParLaTouche:P:='by pressing the key:';
	phrInvTouchePourRestituerPosition:P:='then given back by pressing the key:';
  phrInvObjetsAChangerDEtat:P:='Objects to modify:';
  phrInvObjetsAAffecterAleatoirement:P:='Objects to by randomely affected:';
  phrInvAnciensNoms:P:='Old names:';
  phrInvNouveauxNoms:P:='New names:';
  phrInvListeDesObjetsACadrer:P:='Objects whose drawing will be clipped:';
  phrInvListeDesObjetsAPositionner:P:='Objects whose present value will be saved:';
  phrInvListeDesObjetsGarderTrace:P:='Objects whose trace will be drawn:';
	phrInvListeDesObjetsAAffecter:P:='Free objects:';
  phrInvValeurAttribuee:P:='given value:';
  phrInvAPlacerSur:P:='to place on the present position of:';
	phrInvChoixParametrePilotage:P:='Piloting:';
  phrInvPasDePilotage:P:='Step for piloting:';
  phrInvNomDeLaDroiteAvecRepere:P:='line (2 points or with coordinate system):';
  phrInvNomDeLObjet:P:='Name of the object:';
	phrInvNomDeLObjetLibre:P:='Name of the free object to pilot';
  phrInvNomDeLaCommande:P:='Name of the command:';
  phrInvValeursAPrendre:P:='given positions or values';
  phrInvPasModifiable:P:='Can be changed by the keys + or -';
  phrInvDimensionReference:P:='unit:';
  phrInvNomDuDemiPlan:P:='Name of the half-plane:';
	phrInvInequation:P:='Inequation:';
  phrInvChoixOuvertFerme:P:='Half-plane:';
  phrInvCommandesArepeter:P:='Commands to repeat:';
  phrInvNombreDeFois:P:='Maximum number of times:';
  phrInvBornes:P:='Limits (ex: -5 2/3):';
  phrInvNomDuParametre:P:='Name of the parameter:';
  phrInvNomDuParametreAngulaire:P:='Name of the angular parameter:';
  phrInvRayonVecteur:P:='Expression of polar radius \~r;s:~r\:';
	phrInvNomDeLaCourbe:P:='Name of the curve:';
  phrInvExpressionDeLaFonctionVariableX:P:='Expression of the function (variable X):';
  phrInvExpressionDeLabscisseX:P:='Expression of the X-coordinate:';
  phrInvExpressionDeLordonneeY:P:='Expression of the Y-coordinate:';
	phrInvPeriodeMinimum:P:='Minimum delay (50 to 60000 ms):';
  phrInvTouchePourEntrerSortir:P:='Key for entering into the mode:';
  phrInvDelaiDeMiseAlheure:P:='In milliseconds (50 to 60000):';
  phrInvImpressionCouleur:P:='Color printing';
  phrInvCopieCouleur:P:='Color copy';
  phrInvUniteDeReference:P:='Reference unit:';
  phrInvNombreDeMillimetresUniteDeReference:P:='Number of millimeters for the unit:';
  phrInvDefinieApartirDe:P:='Index of the first term:';
	phrInvDefinitionDuTermeDindiceN:P:='Expression of the term with index n:';
  phrInvValeurDuPremierTerme:P:='Value of the first term:';
  phrInvValeurDuDeuxiemeTerme:P:='Value of the second term:';
	phrInvNomDeLaSuite:P:='Name of the sequence:';
  phrInvNomDuGraphe:P:='Name of the graph:';
  phrInvBornesGrapheSuite:P:='Limits (ex: n1 n2):';
  phrInvQuiTransformeLePoint:P:='transforming the point:';
  phrInvEnLePoint:P:='        into the point:';
  phrInvImageLimiteeAuCadre:P:='Frame limiting picture:';
  phrInvObjetsAntecedents:P:='Antecedent objects:';
  phrInvObjetResultant:P:='Resulting object:';
  phrInvPhraseModele:P:='Pattern phrase:';
  phrInvTitreDuPrototype:P:='Title of prototype:';
	phrInvDroiteDeuxPoints:P:='Line (2 points):';
  phrInvProjectionSurLaDroite:P:='Projection on the line:';
  phrInvParallelementALaDroite:P:='With the direction of line:';
  phrInvTexteAafficher:P:='Text to display:';
  phrInvVariablesEtDecimales:P:='Variables (pilot first) and decimal places (0 to 6):';
  phrInvValeurInitiale:P:='Initial value of the pilot:';
  phrInvPasDeCalcul:P:='Step for piloting:';
  phrInvNombreDeLignes:P:='Number of rows:';
	phrInvNomDeLindice:P:='Name of the index:';
	phrInvDecoupageAsterisque:P:='Number of points ** :';
	phrInvPointDeLaDemiDroite:P:='Point of the ray';
	phrInvNomDesExtremites:P:='Name of endpoints:';
	phrInvVariableMuette1:P:='Local variable 1:';
	phrInvVariableMuette2:P:='Local variable 2:';
	phrInvVariableMuette3:P:='Local variable 3:';
  phrInvNomDuMaillage:P:='Name for the meshing:';
	phrInvTypeDeCopie:P:='Type of copy:';
	phrComboBitmapCouleur:P:='Bitmap (colour)';
	phrComboVectoriseCouleur:P:='Vectorised - coulour';
	phrComboVectoriseNoirEtBlanc:P:='Vectorised - black and white';
(******************************************
 ***  TABLE DE CHAINES POUR LES TITRES  ***
 ******************************************)

	{PHRASES TITRES POUR LES POINTS}
  
	BasePhrTit+cm_PointLibre:P:='Free points';
	BasePhrTit+cm_PointACoordonneesEntieres:P:='Free point with integer coordinates';
	BasePhrTit+cm_PointDansCadre:P:='Free point in a frame';
	BasePhrTit+cm_PointMobileSurDroite:P:='Free point on a line';
  BasePhrTit+cm_PointMobileSurSegment:P:='Free point on a segment';
  BasePhrTit+cm_PointMobileSurCercle:P:='Free point on a circle';
  BasePhrTit+cm_PointMobileSurdemiDroite:P:='Free point on a ray';
  BasePhrTit+cm_PointMobileSurArc:P:='Free point on an arc';
  BasePhrTit+cm_PointaAbscisseEntiere:P:='Free point on a line, with integer abscissa';

  BasePhrTit+cm_PointReperedansPlan:P:='Point by coordinates in the plane';
  BasePhrTit+cm_PointRepereSurDroite:P:='Point by abscissa on a line';
  BasePhrTit+cm_PointRepereSurDemiDroite:P:='Point by abscissa on a ray';
	BasePhrTit+cm_PointRepereSurCercle:P:='Point by angle/ox on a circle';

  BasePhrTit+cm_InterDroites:P:='Intersection of two lines';
  BasePhrTit+cm_InterDC2pts:P:='Intersection line-circle (2 points)';
  BasePhrTit+cm_InterDC1pt:P:='Intersection line-circle (second point)';
  BasePhrTit+cm_InterCC2pts:P:='Intersection 2 circles (2 points)';
  BasePhrTit+cm_InterCC1pt:P:='Intersection 2 circles (second point)';

  BasePhrTit+cm_Milieu:P:='Midpoint';
  BasePhrTit+cm_CentreDeGravite:P:='Centroid';
  BasePhrTit+cm_CentreCercleInscrit:P:='Incenter';
  BasePhrTit+cm_CentreCercleCirconscrit:P:='Circumcenter';
	BasePhrTit+cm_Orthocentre:P:='Orthocenter';
  BasePhrTit+cm_CentreCerclePredefini:P:='Center of a circle';
	BasePhrTit+cm_Barycentre:P:='Barycenter of points with masses';

  BasePhrTit+cm_ParPredefinie:P:='Images by existing transformation';
  BasePhrTit+cm_ParSymetrieAxiale:P:='Images by reflection';
  BasePhrTit+cm_ParSymetrieCentrale:P:='Images by central symmetry';
  BasePhrTit+cm_ParTranslation:P:='Images by translation (vector)';
	BasePhrTit+cm_ParTranslationPointImage:P:='Images by translation (point-image)';
  BasePhrTit+cm_ParRotAngleNum:P:='Images by rotation (angle by value)';
  BasePhrTit+cm_ParRotAngle3pt:P:='Images by rotation (angle 3 points)';
  BasePhrTit+cm_ParHomRapport:P:='Images by homothety (center-ratio)';
  BasePhrTit+cm_ParHomImage:P:='Images by homothety (center-point-image)';
  BasePhrTit+cm_ParSimilitudeCentreAngleRapport:P:='Images by similitude (center-angle-ratio)';
  BasePhrTit+cm_ParSimilitudeCentrePointImage:P:='Images by similitude (center-point-image)';
  BasePhrTit+cm_ParProjection:P:='Images by orthogonal projection on a line';
  BasePhrTit+cm_ParProjectionSurDroiteParallelementADroite:P:='Images by projection on a line with direction of';

  {PHRASES TITRES POUR LES LIGNES}

  BasePhrTit+cm_Segments:P:='Segments';
	BasePhrTit+cm_DemiDroites:P:='Rays';

  BasePhrTit+cm_Droites2pts:P:='Lines through two points';
  BasePhrTit+cm_Parallele:P:='Parallel';
  BasePhrTit+cm_Perpendiculaire:P:='Perpendicular';
  BasePhrTit+cm_Mediatrice:P:='Perpendicular bisector';
  BasePhrTit+cm_Bissectrice:P:='Bisector';
  BasePhrTit+cm_DroitePtCoef:P:='Line defined by point and slope';
  BasePhrTit+cm_DroiteEquation:P:='Line defined by an equation';
  BasePhrTit+cm_DroiteNommeeDeuxPoints:P:='Line with a name, through 2 points';
  BasePhrTit+cm_DroiteAvecRepere:P:='Line with coordinate system';
  BasePhrTit+cm_DroiteImage:P:='Line image of a line';
	BasePhrTit+cm_DemiDroiteNommee:P:='Ray with a name, defined by 2 points';
  BasePhrTit+cm_segmentNomme:P:='Segment with a name, defined by 2 points';

  BasePhrTit+cm_CerCentreRayon:P:='Circle defined by center and radius';
  BasePhrTit+cm_CerCentrePoint:P:='Circle defined by center and a point';
  BasePhrTit+cm_CerCirconscrit:P:='Circumcircle';
  BasePhrTit+cm_CerInscrit:P:='Incircle';
  BasePhrTit+cm_CerCentreTangente:P:='Circle defined by center and tangent line';
	BasePhrTit+cm_CerDiametre:P:='Circle defined by a diameter';
  BasePhrTit+cm_CerImage:P:='Circle image of a circle';

  BasePhrTit+cm_DemiCercle:P:='Semi-circle';
  BasePhrTit+cm_ArcDefiniParCercle:P:='Arc (2 points on circle)';
  BasePhrTit+cm_ArcDefiniParCentre:P:='Arc (center and 2 points)';
  BasePhrTit+cm_RectDiagonale:P:='Rectangle (diagonal)';
  BasePhrTit+cm_RectNumerique:P:='Rectangle (coordinates)';
  BasePhrTit+cm_PolygoneParSommets:P:='Polygon';
  BasePhrTit+cm_PolygoneRegulier:P:='Regular polygon';

  BasePhrTit+cm_CourbeGraphe:P:='Graph of an existing function';
  BasePhrTit+cm_grapheFonction:P:='Graph of a function';
	BasePhrTit+cm_CourbeLieu:P:='Locus of a point';
  BasePhrTit+cm_CourbeParametree:P:='Parametric curve';
  BasePhrTit+cm_Polaire:P:='Polar curve';
  BasePhrTit+cm_GrapheSuite:P:='Graph of a sequence';
  (*
 PHRASES TITRES DU MENU TRANSFORMATIONS
  *)
  BasePhrTit+cm_Translation:P:='Translation (vector)';
  BasePhrTit+cm_TranslationPointImage:P:='Translation (point-image)';
  BasePhrTit+cm_SymetrieAxiale:P:='Reflection';
  BasePhrTit+cm_SymetrieCentrale:P:='Central symmetry';
  BasePhrTit+cm_RotAngleNum:P:='Rotation (angle by value)';
	BasePhrTit+cm_RotAngle3pt:P:='Rotation (angle by 3 points)';
  BasePhrTit+cm_HomothetieDefinieParRapport:P:='Homothety (center-ratio)';
	BasePhrTit+cm_HomothetieDefinieParImage:P:='Homothety (center, point-image)';
	BasePhrTit+cm_SimilitudeCentreAngleRapport:P:='Similitude (center-angle-ratio)';
	BasePhrTit+cm_SimilitudeCentrePointImage:P:='Similitude (center, point-image)';
	BasePhrTit+cm_Composee:P:='Composition of 2 transformations';
	(*
 PHRASES TITRES DU MENU NUMERIQUE
	*)
	BasePhrTit+cm_VariableEntiere:P:='Free integer variable in an interval';
	BasePhrTit+cm_VariableReelle:P:='Free real variable in an interval';
	BasePhrTit+cm_VariableEntiereLibre:P:='Free integer variable';
	BasePhrTit+cm_VariableReelleLibre:P:='Free real variable';
	BasePhrTit+cm_CalculAlgebrique:P:='Algebraic calculation';
	BasePhrTit+cm_FonctionNumerique:P:='1-variable function';
	BasePhrTit+cm_FonctionExpression2var:P:='2-variables function';
	BasePhrTit+cm_FonctionExpression3var:P:='3-variables function';
	BasePhrTit+cm_SuiteNonRecurrente:P:='Non-recurrent sequence';
	BasePhrTit+cm_SuiteRecurrenteDordre1:P:='Recurrent sequence of order 1';
	BasePhrTit+cm_SuiteRecurrenteDordre2:P:='Recurrent sequence of order 2';
	BasePhrTit+cm_FonctionDefinieParValeurs:P:='Function defined by values';
	BasePhrTit+cm_IndicePremierNul:P:='Index of the first null term of a sequence';

	BasePhrTit+cm_CalLongueurSegment:P:='Length of a segment';
	BasePhrTit+cm_CalRayonCercle:P:='Radius of a circle';
	BasePhrTit+cm_CalCoefficientDirecteur:P:='Slope';
	BasePhrTit+cm_CalAireTriangle:P:='Area of a triangle';
	BasePhrTit+cm_CalDistancePointDroite:P:='Distance from a point to a line';
	BasePhrTit+cm_CalAbscissePointSurDroite:P:='Abscissa of a point on a line';
	BasePhrTit+cm_CalAngleGeometrique:P:='Geometric angle';
	BasePhrTit+cm_CalAngleVecteurs:P:='Angle of two vectors';
	BasePhrTit+cm_CalProduitScalaire:P:='Scalar product';
	BasePhrTit+cm_CalAbscissePointDansPlan:P:='X-coordinate of a point';
	BasePhrTit+cm_CalOrdonneePointDansPlan:P:='Y-coordinate of a point';
	BasePhrTit+cm_CalAbscisseVecteur:P:='X-coordinate of a vector';
	BasePhrTit+cm_CalOrdonneeVecteur:P:='Y-coordinate of a vector';
	(*
 PHRASES TITRES DIVERS CREATIONS
	*)
	BasePhrTit+cm_Cadre:P:='Frame';
	BasePhrTit+cm_Repere:P:='Coordinate system';
	BasePhrTit+cm_UniteDeLongueur:P:='Length unit';
	BasePhrTit+cm_Calculvectoriel:P:='Vector expression';
	BasePhrTit+cm_VecteurRepere:P:='Vector given by its coordinates';
	BasePhrTit+cm_DemiPlanDroitePoint:P:='Half-plane defined by a line and a point';
	BasePhrTit+cm_DemiPlanInequation:P:='Half-plane defined by an inequation';
	(*
 PHRASES TITRES DU MENU AFFICHAGES
	*)
	BasePhrTit+cm_F9ScalaireDejaDefini:P:='Display of the value of an existing numeric variable';
	BasePhrTit+cm_F9CoordonneesPoint:P:='Display of the coordinates of a point';
  BasePhrTit+cm_F9EquationDroite:P:='Display of an equation of a line (type AX+BY=C)';
  BasePhrTit+cm_F9EquationReduite:P:='Display of the equation of a line (type Y=AX+B or X=A)';
  BasePhrTit+cm_AffichageLongueurSegment:P:='Display of the length of a segment';
	BasePhrTit+cm_AffichageAireTriangle:P:='Display of the area of a triangle';
  BasePhrTit+cm_AffichageAngleGeometrique:P:='Display of the measurement of an angle';
  BasePhrTit+cm_AffichageTexte:P:='Display of a text';
  (*
 PHRASES TITRES DU MENU COMMANDES
  *)
  BasePhrTit+cm_ComCreationIterative:P:='Command for iterative creation';
  BasePhrTit+cm_ComDessin:P:='Command for whole-drawing';
  BasePhrTit+cm_ComDessinParEtapes:P:='Command for step by step drawing';
  BasePhrTit+cm_ComAleatoire:P:='Command for random affectations';
  BasePhrTit+cm_ComPosition:P:='Command for memorised affectations';
  BasePhrTit+cm_ComTrace:P:='Command for entering in trace mode';
	BasePhrTit+cm_ComAffectation:P:='Command for direct affectations';
  BasePhrTit+cm_ComZoomSurPoint:P:='Command for zoom on a point';
  BasePhrTit+cm_ComTraceALaDemande:P:='Command for entering in trace-demand mode';
  BasePhrTit+cm_ComSelection:P:='Command for selection of piloting with the keyboard';
  BasePhrTit+cm_ComRepetition:P:='Command for repetition of some command(s)';
  BasePhrTit+cm_ComNettoyageTraces:P:='Command for exiting trace mode';
  BasePhrTit+cm_ComTableauDeValeurs:P:='Command for showing an array of values';
  (*
 PHRASES TITRES HORS MENU CREER
  *)
  BasePhrTit+cm_Renommer:P:='Rename';
  BasePhrTit+cm_limiteCadre:P:='Clip some drawing inside a frame';
  BasePhrTit+cm_AffecterVariableNumerique:P:='Affect a free numeric variable';
  BasePhrTit+cm_AffecterPointSurPoint:P:='Place a free point on a point';
  BasePhrTit+cm_AffecterPointParCoordonnees:P:='Place a free point by coordinates';
  BasePhrTit+cm_modifierParametresPilotage:P:='Modify piloting parameters';
  BasePhrTit+cm_ModifierDupliquer:P:='Modification/Duplication of an object';
  BasePhrTit+cm_DelaiDeMiseAlheure:P:='Duration between time readings';
  BasePhrTit+cm_Imprimer:P:='Print';    {inutilisé?}
  BasePhrTit+cm_CopierAjuster:P:='Adjusted copy of the picture';
  BasePhrTit+cm_CreerPrototype:P:='Creation of a prototype';

{ PHRASES DE COMMENTAIRES}
  phrComVariableConcernee:P:='Concerned variable : #1';
  phrComDroiteEquation:P:='Use the capital letters X and Y. Exemple: 2X-3Y+5=0';
  phrComSeparateurs:P:='Separate the names by spaces';
  phrComDroiteAvecRepere:P:='To define the coordinate system:';
	phrComInequation:P:='Use the capital letters X and Y. Exemple: 2X-3Y+5<0';
  phrComBarycentre:P:='Exemple: (A,-2) (B,3)';
  phrComComTracesAlaDemande:P:='You will use RETURN to keep a trace';
  phrComPolaire:P:='The parameter will be witten \~q;s:~q\ in the listing';
  phrComImageLimitee:P:='Picture clipped inside the double frame';
	phrComComTableauDeValeurs:P:=' Exemple: (n,0) (x,6)';
  phrComDecoupageAsterisque:P:='The number of points (20 to 1000) will not be used'
  	+chr(13)+'for a function defined by his values.';
	phrComComVueMemorisee:P:='The present view will be saved';
	phrComPlanEquation:P:='Use the capital letters X,Y and Z. Example: 2X-3Y+Z+5=0';
	phrComRotationPointImage:P:='The angle is defined by a diedral';
	phrComComRotationAbsolue:P:='Coordinates of the axial vector:';
	phrComParametresProjection:P:='For a unit vector, orthogonal to the screen:';
	phrComPointsMaillage:P:='Maximum 10000 points (example: 100x100)';

  MotBoutonOk:P:='Ok';
  MotBoutonAide:P:='Help';
  MotBoutonAnnuler:P:='Cancel';
  MotBoutonCopier:P:='Copy';
  MessGoFenetrNomFigure:P:='Figure #1';
  MessGoFenetrFigureChangee:P:='The figure has changed.';
  MessGoFenetrSauvegarde:P:='Save figure ?';
  MessGoFenetrFermerEditeurTexte:P:='You must close the text-editor window.';
  MessGoFenetrAvantdeFermer:P:='Before closing this figure,'+chr(13)+'please close all of its dialog boxes';
  MessGoFenetrChoisirSelectionTrace:P:='No selection presently.'+chr(13)+chr(13)+'(Use Trace-selection menu.)';
  MessGoFenetrTrace:P:='TRACE mode impossible !';
  MessGoFenetrTraceALaDemande:P:='TRACE DEMAND mode impossible !';
	MessGoFenetrPasDeLibreActif:P:='You must choose the object'+chr(13)+'which will be piloted with keyboard.'+chr(13)+''+chr(13)+'(Use the Piloting-with-keyboard menu.)';
  MessGoFenetrModifParamPilotage:P:='Impossible modification!';
  MessGoFenetrImpressionInutile:P:='Printing canceled';
  MessGoFenetrFenetreAImprimerVide:P:='Not any object of figure #1 is drawn.';
  MessGoFenetrImpression:P:='Printing of #1';
  MessGoFenetrAffichagesTropSerres:P:='Too closed displays.'+chr(13)+'Print anyway ?';
	MessGOFenetrZoneAffichagesTropPetite:P:='Display-zone height is too small.'+chr(13)+'Print anyway ?';
  MessGOFenetrObjetsHorsZone:P:='The drawing of some objects will over-flow.'+chr(13)+'Print anyway ?';
  MessGOFenetrNomFichierIncorrect:P:='The name #1 is wrong.';
  MessGOFenetrNomDunFichierDejaOuvert:P:='A figure named #1'+chr(13)+'is soon open.';
  MessGOFenetrFichierExisteDeja:P:='File #1'+chr(13)+'exists. Replace ?';
  MessGOFenetrFichierExisteEtProtege:P:='File #1'+chr(13)+'exits and is protected.';
  MessGOFenetrVerifiezLeLecteur:P:='Verify drive.';
  MessGOFenetrLecteurNonPret:P:='Drive not ready.';
  MessGOFenetrPasAssezDePlace:P:='Disk full.';
  MessGOFenetrEditionImpossible:P:='Cannot edit';
  MotGoFenetrOptionsMenu:P:='Menu options of #1';   {inutilisé?}
  MotGOFenetrErreurEnregistrement:P:='Writing error';
	MotGOFenetrEnregistrement:P:='Saving';
  MotGOFenetrEnregistrementDe:P:='Saving #1';
  MotGoDlgsLecteurNonPret:P:='Drive not ready.';
  MotGoDlgsErreur:P:='Error !';
  MotGoDlgsAucunLecteurPret:P:='Attention ! Not any drive is ready.';
    {A reprendre en 2002}
  MotGoStyleTitre:P:='Styles';
  MotGoStyleFermer:P:='Close';{inutilisé?}
  MotGoStylePoint:P:='Point';    {longueur maxi: 15}
  MotGoStyleLigne:P:='Line ';      {longueur maxi: 15}
  MotGoStyleRepere:P:='Coord.';    {longueur maxi: 15}
  MotGoStyleMotif:P:='Brush';      {longueur maxi: 15}
  MotGoStyleMaillage:P:='Meshing';       {longueur maxi: 15}
  MotGoStyleSelection:P:='Selection';  {longueur maxi: 12}
  MotGoStyleNon:P:='not';           {longueur exacte: 7}
  MotGoStyleDessine:P:='drawn';    {longueur exacte: 7}
  MotGoStyleCouleurCourante:P:=' default color  ';     {longueur exacte: 16}
  MessGoSaisieSaisieIncomplete:P:='Incomplete entry';
  MessGoSaisieAttention:P:='Attention !';
  MotGoSaisieExpression:P:='Expression';
  MotGoInfObjHistorique:P:='History';
  MotGoInfobjHistoInterdit:P:='forbidden';
	MotGoInfobjAccesInterdit:P:='Object with forbidden access';
  MotGoInfobjBloque:P:='Object with forbidden piloting';
  MotGoInfobjProtege:P:='Protected object';
  MotGoInfobjBloqueEtProtege:P:='Protected object with forbidden piloting';
  MotGoInfobjProtegeRappelLimite:P:='Protected object with limited description';
  MotGoInfobjProtegeSaufRedefinition:P:='Protected object but re-definition';
  MotGoInfobjTitreFenInfo:P:='Informations about an object';
  MotGoRappelPasDObjetConcerne:P:='----- Not any object is concerned -----';
  MotGoRappelObjetsPredefinis:P:='----- PRE-DEFINED OBJECTS -----';
  MotGoRappelObjetsConstruits:P:='----- CREATED OBJECTS -----';
  MotGoRappelAffichages:P:='----- DISPLAYS -----';
  MotGoRappelCommandes:P:='----- COMMANDS -----';
	MotGoRappelRappelsUtiles:P:='List of useful descriptions';
  MotEditWndsPasTrouve:P:='not founded.'; {inutilisé?}
  MotEditWndsChercherRemplacer:P:='Find/Replace';  {inutilisé?}
  MotEditWndsRemplacerCetteOccurrence:P:='Replace the occurence ?'; {inutilisé?}
  MotEditWndsSansNom:P:='(un-named)';  {inutilisé?}
  MotEditWndsEnregistrer:P:='Save ?';  {inutilisé?}
  MotEditWndsAChangeEnregistrer:P:='has changed.'+chr(13)+chr(13)+'   To keep modifications,'+chr(13)+'execute this text (Cancel button)'+chr(13)+'or save (Yes button).'+chr(13)+''+chr(13)+'       Save ?';    {inutilisé?}
  MotEditWndsTexteModifie:P:='Modified text';     {inutilisé?}
  MotEditWndsRemplacerSelection:P:='Replace selection?'; {inutilisé?}
  MotEditWndsInsertion:P:='Insertion';  {inutilisé?}
  MotEditWndsTexteAInsererTropLong:P:='The text to insert is too long.'; {inutilisé?}
  MotEditWndsErreurdInsertion:P:='Error during insertion'; {inutilisé?}
  MotEditWndsFichierTropLong:P:='Too large file.'; {inutilisé?}
  MotEditWndsChargementImpossible:P:='Impossible loading';  {inutilisé?}
  MotEditWndsFaireSelection:P:='You must select a part of the text.';  {inutilisé?}
  MotEditWndsErreur:P:='Error';    {inutilisé?}
  MotEditWndsProblemeMemoire:P:='Not enough memory.'; {inutilisé?}
  MotEditWndsFermerCommentaire:P:='Close comments-editor';  {inutilisé?}
  MotEditWndsCommentaireModifie:P:='If you close without updating,'+chr(13)+'the changes will be lost.'+chr(13)+''+chr(13)+'     Close anyway ?';  {inutilisé?}

(************************************************************
***  POUR LES BOUTONS OU COMBO-BOX  (utiles dans GPinterf)***
************************************************************)
	phrQuestionAcreerQuandMeme:P:='Confirm creation ?';
  phrVoulezVousRedefinir:P:='Re-define #1 ?';
  phrOUI:P:='Yes';
  phrNON:P:='No';
  phrLargeurFenetre:P:='width of picture';
  phrLongueurCercle:P:='length of circle #1';
  phrLongueurArc:P:='length of arc #1';
  phrLongueurSegment:P:='length of segment #1';
  phrUniteUoxy:P:='length unit Uoxy';
  phrUniteRepereDroite:P:='length unit of #1';
	phrPilotageBoucle:P:='loop';
  phrPilotageNonBoucle:P:='no loop';
  phrToucheCommandeDejaUtilisee:P:='The key you choosed is presently'+chr(13)+'used for an other command.'+chr(13)+'Want to group commands ?';
  phrAucunSousEntenduObjetApiloter,phrAucun:P:='none';

(***************************************************
 ***  TABLE DE CHAINES POUR LES PHRASES D''ERREUR  **
****************************************************)
{phrases pour objets invalides mais pouvant être créés quand même}
  er_demiDroiteInvalide:P:='Invalid ray: not distinct points.';
  er_MotifNonPrecise:P:='Unknown reason of invalidity.';
  er_PointsConfondus:P:='Points are not distinct.';
  er_PointsAlignes:P:='Points are on the same straight line.';
  er_PointsNonAlignes:P:='Points are not on the same straight line.';
  er_AntecedentInvalide:P:='At least one antecedent is invalid.';
  er_ActCalculImpossible:P:='Some calculation is impossible.';
  er_AucunPointSurCourbe:P:='There is not any valid point on the curve.';
  er_BarycentreInexistant:P:='The sum of the coefficients is zero.';
  er_RapportHomothetieNonNul:P:='The ratio of an homothety may not be zero.';
  er_ActDistanceNegative:P:='A distance may not be negative.';
	er_ActAngleNonDefini:P:='The angle is not defined: not distinct points.';
  er_ActAetBtousDeuxNuls:P:='Coefficients of X and Y'+chr(13)+'may not be both zero.';
  er_ActDroitesNonSecantes:P:='The two lines do not intersect.';
  er_ActDroiteCercleNonSecants:P:='The line and the circle do not intersect.';
  er_ActCerclesNonSecants:P:='The two circles do not intersect.';
  er_PointNonSurDroite:P:='The point is not on the line.';
  er_PointNonSurCercle:P:='The point is not on the circle.';
  er_ActNombreDeSommetsIncorrect:P:='The number of vertices is wrong.';
  er_ActDecoupageIncorrect:P:='The number of points is wrong.';
  er_PointActuellementSurDroite:P:='The point is on the line.';
  er_CentresConfondus:P:='The circles have the same center.';
  er_droiteInvalide:P:='The points are not distinct.';
	er_vecteurNul:P:='Not any vector may be zero.';
  er_cercleDeRayonNul:P:='An arc may not have a zero radius.';
  er_droiteVerticale:P:='The line is parallel to Y-axis.';
  er_premierPoint:P:='The first point is not an intersection point.';
  er_RapportSimilitudeNonNul:P:='A similitude ratio may not be zero.';
  er_AngleSimilitudeNonDefini:P:='The angle of the similitude is not defined.';
  er_VecteurDuRepereNul:P:='A basis vector may not be zero.';
  er_AxesRepereNonConforme:P:='Axes of the coordinate system'+chr(13)+'must be parallel to those of Roxy.';
  er_HauteurLargeurPositives:P:='Height and width must be positive numbers.';
  er_VecteursColineaires:P:='The two vectors are colinear or too small.';
  er_BornesIncorrectes:P:='Wrong limits.';
  er_RayonPositif:P:='A radius must be a positive number.';
  er_UniteDeLongueurNonNul:P:='The vector may not be zero.';
  er_ValeurHorsLimites:P:='A given value is outside the limits.';
  er_IndicePremierTermeIncorrect:P:='The index of the first term is wrong.';
  er_AngleRotationNonDefini:P:='The angle of the rotation is not defined.';
  er_piloteInvalide:P:='The piloting object is invalid.';
  er_piloteIndependant:P:='The object which runs on the locus'+chr(13)+'does not depend of the piloting object.';
  er_RapportHomothetieNonDefini:P:='The ratio of the homothety cannot be calculated:'+chr(13)+'the points are not distinct.';
  er_RapportHomothetieHorsLimites:P:='The value of the ratio'+chr(13)+'is outside of the limits.';
  er_BornesHorsFenetre:P:='Due to the choice of the limits,'+chr(13)+'the graph is outside the window.';
	er_indicePremierNulInvalide:P:='First null term not found.';
  er_ActABCtousTroisNuls:P:='Coefficients of X, Y and Z'+chr(13)+'may not be all zero.';
  er_pourPolygoneEnveloppe:P:='#1 is not a point neither a polygon.';
  er_pourPolyedreEnveloppe:P:='#1 is not a point neither a polygon nor a polyhedron.';
  er_cerclesSecantsEnUnSeulPoint:P:='The circles have only one intersection point.';
  er_droiteCercleSecantsEnUnSeulPoint:P:='The line and the circle have only one intersection point.';
  er_tropDaretes:P:='The number of edges of a polyhedron and of its development must be less than 160';
  er_tropDeCotes:P:='The number of edges of a face or of a polygon must be less than 40.';
  er_sommetsCoplanaires:P:='The vertices are in a same plane.';
	er_tropDeFaces:P:='The number of faces of a polyhedron must be less than 50.';
  er_VecteursCoplanaires:P:='For the coordinate system, the three vectors'+chr(13)+'are coplanar or too small.';
  er_ActDroiteSphereNonSecantes:P:='The line and the sphere do not intersect.';
  er_tropDeSommets:P:='The number of vertices of a polygon or a polyhedron must be less than 80.';
  er_RayonPositifouNul:P:='A radius must be a positive number.';
  er_PlanInvalide:P:='The plane is invalid: the points are on a same line.';
  er_DroitesParalleles:P:='The two lines are parallel.';
  er_VecteurAxial:P:='The axial vector may not be zero.';
  er_DroitesNonCoplanaires:P:='The lines are not in a same plane.';
	er_PlanDroiteNonSecants:P:='The plane and the line do not intersect.';
  er_DroiteParalleleAuPlan:P:='The line is parallel to the plane.';
  er_PlanNonSecants:P:='The planes do not intersect.';
  er_BissectriceNonDefinie:P:='The bisector is not defined: the points are on a same line.';
  er_CentreNonDansPlan:P:='The center is not in the plane.';
  er_PointNonDansPlan:P:='The point is not in the plane.';
  er_PointCentreConfondus:P:='The center and the point are not distinct.';
  er_PointSurAxe:P:='The point is on the axis.';
  er_PlanSphereNonSecants:P:='The plane and the sphere do not intersect.';
  er_PointsNonEquidistantsAxe:P:='The origin and the extremity must be equidistant from the axis.';
  er_PointNonDansPlanPerpendiculaireAxe:P:='The origin and the extremity must be in a same plane perpendicular to the axis.';
  er_planPolyedreNonSecants:P:='The polyhedron and the plane do not intersect.';
  er_polyedreDemiEspaceNonSecants:P:='The polyhedron and the half-space do not intersect.';
	er_polyedresNonSecants:P:='The polyhedrons do not intersect.';
  er_hauteurPositive:P:='The height must be positive.';
  er_patronTropDeSommets:P:='The number of vertices of the development of a polyhedron must be less than 160.';
  er_droitesConfondues:P:='The lines are not distinct.';
  er_demiEspaceNonDefini:P:='The half-space is not defined.';
	er_intersectionVide:P:='The intersection is empty.';
  er_intersectionReduiteAunPoint:P:='There is only one point in the intersection.';
  er_spheresNonSecantes:P:='The spheres do not intersect.';
  er_sommetSurArete:P:='#1 would be on the edge [#2].';
  er_sommetsConfondus:P:='The vertices #1 and #2 would be equal.';
  er_sommetInterieurPolyedre:P:='#1 would be inside the polyhedron'+chr(13)+'#2.';
  er_sommetInterieurPolygone:P:='#1 would be inside the polygon'+chr(13)+'#2.';
  er_sommetInterieurFace:P:='#1 would be inside the face'+chr(13)+'#2.';
  er_OptionImpossibleDeCreer:P:='Creation of non-valid objects forbidden in this figure';

{phrases pour objets ne pouvant pas être créés}
  er_NomIncorrect:P:='Wrong object:'+chr(13)+'#1';
  er_StructureSaturee:P:='Out of memory.';
  er_objetDefiniApartirDeLuiMeme:P:='The object cannot be created'+chr(13)+'using its own definition.';
  er_DefinitionCirculaire:P:='Objects #1 et #2 may not be'+chr(13)+'defined each by the other.';
  er_NomInconnu:P:='The name #1 is unknown.';
  er_NomDejaUtilise:P:='There is soon an object named #1.';
  er_DonneeManquante:P:='Incomplete definition.';
	er_RedefinitionImpossible:P:='Forbidden re-definition for #1.';
  er_PointsDifferentsExiges:P:='Distinct points are needed.';
  er_SommeCoefNulle:P:='The sum of the masses'+chr(13)+'may not be zero.';
  er_RapportHomothetieNonValable:P:='The ratio of the homothety'+chr(13)+'may not be zero.';
  er_RapportSimilitudeNonValable:P:='The ratio of the similitude'+chr(13)+'may not be zero.';
  er_doitResterLibrePourCommande:P:='#1 must stay free, because'+chr(13)+'it is used as free by a command.';
  er_NombreIncorrect:P:='Wrong number.';
  er_DistanceNegative:P:='A distance may not be negative.';
  er_EchelleNonPositive:P:='Not positive scale.';
  er_AngleNonDefini:P:='Undefined angle.';
  er_RepereNonOrthonorme:P:='Coodinate system not orthonormal.';
  er_IncompatibleAvecUnLieu:P:='#1 is used as a piloting object,'+chr(13)+'so it must stay in an interval.';
  er_NombreDeSommetsIncorrect:P:='Wrong number of vertices.';
	er_SommetsConsecutifsIdentiques:P:='Two successive vertices are equal.';
  er_DecoupageIncorrect:P:='Wrong number of points.';
  er_NombreImpairDePoints:P:='There is an odd number of points in the list.';
  er_LigneDejaCreee:P:='#1 cannot be created two times.';
  er_ExtremitesDistinctesExigees:P:='Distinct endpoints are needed.';
  er_TropDeVariables:P:='There are too many variables in some expression.';
  er_SyntaxeIncorrecte:P:='Wrong syntax for some expression.';
  er_TropDeConstantes:P:='There is more than 28 constants in some expression.';
	er_CalculImpossible:P:='Some calculation is impossible.';
  er_AucuneVariableAutorisee:P:='No variable is allowed.';
  er_TropDeCreations:P:='Too many creations.';
  er_BorneManquante:P:='A limit is missing.';
  er_MaxObjets:P:='The number of objects must be less than 250.';
  er_UtiliserVecPourUnVecteur:P:='Write vec(#1) for vector #1.';
  er_operationNonDefinieSurPoints:P:='Some point operation is not defined.';  {inutilisé?}
  er_typesIncompatiblesDansUneOperation:P:='Incompatible types in some operation.';
  er_AmbiguAsurBfoisC:P:='An ambiguous expression as A/B*C'+chr(13)+'must be re-written using parentheses.';
  er_AmbiguAsurBsurC:P:='An ambiguous expression as A/B/C'+chr(13)+'must be re-written using parentheses.';
  er_AmbiguApuissanceBpuissanceC:P:='An ambiguous expression as A^B^C'+chr(13)+'must be re-written using parentheses.';
  er_UtiliserMuPourUneRelation:P:='The µ function is the only that operates on relations.';
	er_ArgumentDeMuDoitEtreRelation:P:='The µ function operates on relations.';
  er_ArgumentDeVecNonValable:P:='Wrong writing for a vector.';
  er_virguleManquanteDansFonctionAdeuxVariables:P:='A comma seems missing (2 variables function?).';
  er_virguleManquanteDansFonctionAtroisVariables:P:='A comma seems missing (3 variables function?).';
  er_virguleHorsFonctionAdeuxVariables:P:='Wrong comma.';
  er_nomDunObjetExistantNeConvenantPas:P:='The object #1 may not be used here.';
  er_ToucheNonValable:P:='The name for the key is wrong.';
  er_toucheReservee:P:='The key is reserved.';
  er_objetNonAccessible:P:='There is an object #1,'+chr(13)+'but its access is forbidden.';
  er_objetNePouvantEtrePilote:P:='This object may not be a piloting object.';
  er_listesIncompatibles:P:='The two lists must have the same number of elements.';
  er_ManqueVariableMuette:P:='The name of the variable must be chosen.';
  er_ObjetNonLibre:P:='The object #1 is not free.';
  er_AffectationImpossible:P:='Impossible affectation.';
  er_ObjetNonModifiable:P:='The object #1 may not be changed.';
  er_RedefinitionImpossibleDroiteGraduee:P:='Impossible re-definition, this line must have a coordinate system.';    {inutilisé?}
  er_PasDePilotagePositif:P:='The step must be a positive number.';
  er_PasDePilotageEntier:P:='The step must be a whole number.';
  er_EquationDeDroiteIncorrecte:P:='This is not an equation of a line.';
	er_EquationDePlanIncorrecte:P:='Wrong equation as equation of a plane.';  
  er_CreationInvalide:P:='The object #1 would be invalid.';
  er_ULAPreciser:P:='A length unit'+chr(13)+'is necessary.';
	er_PressePapierNonDisponible:P:='Clipboard not available.';   {inutilisé?}
  er_PhraseIncorrecte:P:='Wrong phrase.';
  er_Erreur:P:='ERROR';
  er_LigneNonExecutable:P:='Cannot execute that line.';
  er_ObjetNonDessinable:P:='The object #1 is not drawable.';
  er_MotNonReconnu:P:='Unknown word: #1';
  er_ObjetBloque:P:='The piloting of free object #1 is forbidden.';
  er_DroiteNonReperee:P:='Two points or a line with coordinate system'+chr(13)+'are needed, this is not the case for #1.';
  er_ValeurIncorrecte:P:='Wrong value: #1';
  er_UniteDAngleIncorrecte:P:='Wrong angle unit.';
  er_ListeIncorrecte:P:='Wrong list.';
  er_ChoixPas:P:='If the step is parametrised,'+chr(13)+'it cannot be changed by + or -.';
	er_RenommerProtege:P:='You may not rename #1,'+chr(13)+'because it is a protected object.';
  er_PointSurDroite:P:='The point is on the line.';
  er_MajusculeOublieePourX:P:='May be, you have forgotten the capital letter for X.';
  er_MajusculeOublieePourY:P:='May be, you have forgotten the capital letter for Y.';
  er_MajusculeOublieePourZ:P:='May be, you have forgotten the capital letter for Z.';
  er_InequationIncorrecte:P:='Wrong inequation.';
  er_RelationAttendue:P:='The expression #1 is not a relation.';
  er_EquationAttendue:P:='The expression #1 is not an equation of a line.';
  er_InequationAttendue:P:='The expression #1 is not an inequation.';
  er_VecteurAttendu:P:='The expression #1 is not a vector expression.';
	er_NombreAttendu:P:='The expression #1 is not a numeric expression.';
  er_AetBtousdeuxnuls:P:='The coefficients of X and Y'+chr(13)+'may not be both zero.';
  er_ABCtousTroisnuls:P:='The coefficients of X, Y and Z'+chr(13)+'may not be all zero.';
  er_TropDExpressions:P:='There is too many expressions.';
  er_fermeOuvert:P:='A half-plane is closed or open.';
  er_tailleNom:P:='The name of an object may not'+chr(13)+'use more than 4 characters.';
  er_premierCaractere:P:='The first character of the name of an object must be a letter.';
  er_deuxiemeCaractere:P:='The second character of #1 is wrong.';
  er_troisiemeCaractere:P:='The third character of #1 is wrong.';
  er_quatriemeCaractere:P:='The fourth character of #1 is wrong.';
  er_pointOuDroitexouy:P:='x nor y may be the name of a point or a line.';
  er_contientNomDeFonction:P:='The name #1 includes the name of'+chr(13)+'function or operation #2.';
  er_objetNePouvantLaisserDeTraces:P:='#1 cannot leave any trace.';
	er_donneesIncompatibles:P:='Some values are incompatible.';
  er_bornesIdentiques:P:='The limits are identical.';
  er_nomGenantPourLobjet:P:='The name #1 would be used 2 times,'+chr(13)+'with different significations,'+chr(13)+'in the definition of the object #2.';
  er_retraitAffectantProtege:P:='Suppressing #1 would imply'+chr(13)+'the suppression of a protected object.';
  er_numeroMenuIncorrect:P:='#1 is a wrong option menu number.';
  er_selectionTraceNonFaite:P:='Not any selected object.'+chr(13)+'Use at first Trace-selection menu.';
  er_selectionPilotageNonFaite:P:='Not any selected object.'+chr(13)+'Use at first Piloting-selection menu.';
  er_droiteDoitResterGraduee:P:='The line #1 must stay a line with a coordinate system,'+chr(13)+'this is needed by the object #2.';
  er_libreNonAleatoire:P:='The variable #1 cannot be randomely affected.';
  er_antecedentDifferentDuCentre:P:='The antecedent must be different of the center.';
  er_nomDuneSuiteIncorrect:P:='The name of a sequence may use only 1 character;'+chr(13)+'more over, the letter n is forbidden.';
  er_entierNaturelAttendu:P:='Indexes must be whole numbers, from 0 to 30000.';
	er_definitionDuTermedindiceN:P:='For the definition,'+chr(13)+'the expression must begin by #1(n)= .';
  er_confusionAvecNomDuneSuite:P:='The name of the object #2 is wrong'+chr(13)+'because there is a sequence named #1.';
  er_parenthesageFonctionSuite:P:='Place the argument of a function or'+chr(13)+'a sequence inside parentheses.';
  er_suiteRecurrenteDordre1MalDefinie:P:='For the definition of the term of index n,'+chr(13)+'use only #1(n-1).';
  er_suiteRecurrenteDordre2MalDefinie:P:='For the definition of the term of index n,'+chr(13)+'use only #1(n-1) or #1(n-2).';
  er_Impression:P:='Cannot print.';
  er_ProblemeLargeurImpression:P:='Total width is greater'+chr(13)+'than the available width (#1 mm).';
  er_ProblemeHauteurImpression:P:='Total height is greater'+chr(13)+'than the available height (#1 mm).';
  er_manqueNomdeLasuite:P:='Give first the name of the sequence.';
  er_listeRemplacantsDansCommandeIterative:P:='For a correct working of the command,'+chr(13)+'the list of the objects to replace'+chr(13)+'must be included in the list of the objects to reproduce.';
  er_dependanceDirecteDansCommandeIterative:P:='The definition of the object #1 does not use any of'+chr(13)+'the objects to replace nor to reproduce.';
  er_RedefinitionIncompatibleAvecUneCommande:P:='Re-definition of object #1 is incompatible with command #2.';
  er_listesNonDisjointesDansCommandeIterative:P:='The object #1 cannot be replaced and reproduced.';
  er_objetsIncompatiblesDansCommandeIterative:P:='The object #1 cannot replace the object #2.';
  er_dependanceDirecteBisDansCommandeIterative:P:='The object #1 is not used by definition'+chr(13)+'of any of the objects to reproduce.';
  er_repetitionDansUneListe:P:='The object #1 appears 2 times in a list.';
  er_objetNonReproductible:P:='Displays and commands may not be reproduced.';
  er_cadrerAffichage:P:='Displays may not be clipped.';
  er_cadreHS:P:='The frame #1 is invalid at present.';
  er_cadreHorsEcran:P:='The frame #1 has a void intersection with the window.';
  er_objetRappelLimite:P:='There is an object #1, but it cannot be changed.';
	er_pointAuLieuDeDroite:P:='#1 is a point, not a line.';
  er_premierPilote:P:='The first variable must be free.';
  er_fonctionNonParValeurs:P:='#1 is not a by-values-defined function.';
  er_avecSans:P:='#1 not understood: word ''with'' or word ''without'' waited.';
  er_separerAvecEspace:P:='Place a space between distinct objects.';
  er_couleurRVB:P:='Wrong RGB color.';
  er_variablesMuettesDeMemeNom:P:='Some local variables have the same name.';
	er_sommetsNonTousDifferents:P:='The vertex #1 appears two times.';
	er_planDoitResterRepere:P:='The plane #1 must stay a plane with a'+chr(13)+'coordinate system, because of the object #2.';
	er_planNonRepere:P:='You must give three points'+chr(13)+'or a plane with a coordinate system,'+chr(13)+'this is not the case of #1.';
	er_objetNonConvexe:P:='You must give the name of a convex solid.';
	er_NonSolide:P:='You must give the name of a solid.';
	er_sommetsAlignes:P:='The vertices are on a same line.';
	er_sommetsNonCoplanaires:P:='The vertices are not in a same plane.';
	er_planInexistant:P:='#1 is not a plane.';
	er_pasVraimentOblique:P:='In this case, the projection would be orthogonal.';
  er_pilotesDifferents:P:='The two pilots must differ each other.';    
  er_parenthesage:P:='Parenthesis error.';
  er_objetNonRenommable:P:='Object #1 cannot be renamed.';
  er_ProtoTitreEntreCrochets:P:='The title of a prototype must'+chr(13)+'be written inside brackets.';
  er_protoPasDeLigneDeFin:P:='The ending line of the definition'+chr(13)+'of the prototype is missing.';
  er_protoTexteTropLong:P:='The definition of the prototype is too long.';
  er_protoNeFabriqueRien:P:='The prototype does not create any object.';
	er_protoObjetsDonnesEnTete:P:='All the given objects must be'+chr(13)+'at the beginning of the definition of the prototype.';
  er_protoObjetPasDuBonCode:P:='A prototype cannot create #1.';
  er_protoPhraseModeleAbsente:P:='The pattern phrase of the prototype is missing.';
  er_protoErreurDansVec:P:='Error when using vec.';
  er_protoNomInconnu:P:='Unknown name : #1.';
  er_protoPasDeNomEnTetePhraseModele:P:='The name of the object created by the prototype must'+chr(13)+'be written at the beginning of the pattern phrase.';
  er_protoDeuxNomsCollesIncompatibles:P:='But for points, the names'+chr(13)+'of the objects must be separated.';
  er_protoManqueObjetsDonnesDansPhraseModele:P:='The pattern phrase must include'+chr(13)+'the names of all the given objects.';
  er_protoAntecedentMauvaisGenre:P:='The object #1 may not be used as an'+chr(13)+'antecedent in a prototype.';
  er_protoTitreIncorrect:P:='Characters ] [ % are forbidden in the title.';
  er_protoObjetDonneInutilise:P:='The object #1 is not used'+chr(13)+'for the construction of #2.';
  er_protoObjetResultatDonne:P:='The result cannot be a given object.';
  er_protoTropDeVariablesMuettes:P:='The number of local variables cannot be more than 3.';
  er_protoInviteManquante:P:='Invite phrase missing in a prototype.';


  phrInfoAccesInterdit:P:='Forbidden access object';
  phrInfoBloque:P:='Forbidden object for piloting';
  phrInfoProtege:P:='Protected object';
	phrInfoBloqueProtege:P:='Protected object with forbidden piloting';
  phrInfoTit:P:='Information on an object';
  phrInfoPoint:P:='point';
  phrInfoCercle:P:='circle';
  phrInfoArc:P:='arc of circle';
  phrInfoRepere:P:='coordinate system';
  phrInfoNombre:P:='real number';
  phrInfoFonction:P:='function';
  phrInfoFonction2variables:P:='2-variables function';
  phrInfoFonction3variables:P:='3-variables function';
  phrInfoUniteDeLongueur:P:='length unit';
  phrInfoRectangle:P:='rectangle';
	phrInfoPolygone:P:='polygon';
  phrInfoVecteur:P:='vector';
  phrInfoTransformation:P:='transformation';
  phrInfoCourbe:P:='curve';
  phrInfoAffichage:P:='display';
  phrInfoCadre:P:='frame';
  phrInfoCommande:P:='command';
  phrInfoDemiPlan:P:='half-plane';
  phrInfoDroite:P:='line';
  phrInfoDemiDroite:P:='ray';
  phrInfoSegment:P:='segment';
  phrInfoProtegeArappelLimite:P:='Protected object with limited description';
  phrInfoSuite:P:='sequence';
	phrInfoMaillage:P:='meshing';
	phrInfoPlan:P:='plane';
	phrInfoPolygoneConvexe:P:='convex polygon';
	phrInfoPolyedreConvexe:P:='convex polyhedron';
	phrInfoSphere:P:='sphere';
	phrInfoPatronPolyedre:P:='development (net) of a polyhedron';
	phrInfoCylindre:P:='cylinder';
	phrInfoCone:P:='cone';
	phrInfoTroncDeCone:P:='frustum of cone';
	phrInfoCalottespherique:P:='spherical cap';  
  phrInviteDefaut:P:='Antecedent';
  phrInviteResultatDefaut:P:='Result';
  phrAideDefaut:P:='Specific help not written.';

{Phrases supplémentaires oubliées et rajoutées pour version multilingue}
  PhrSuppAide:P:='&Help';
  PhrSuppFichiers:P:='&Files';
  PhrSuppFichierEnLectureSeule:P:='is a read-only file';
	PhrSuppDessinNonCopiable:P:='cannot copy the picture';
  PhrSuppEditeurExpression:P:='Expression editor';
  PhrSuppEditeurTexteMath:P:='Mathematic text-editor';
  PhrSuppEditeurTexteFigure:P:='Text edition';
  PhrSuppEditeurCeTexteEstExecutable:P:='This text has a correct syntax.'+chr(13)+'Replace present figure?';
  PhrSuppEditeurTexteIncorrect:P:='Cannot execute: incorrect syntax.';
  PhrSuppEditeurFichierIncorrect:P:='The text contained in this file'+chr(13)+'is incorrect. Loading anyway?';
  PhrSuppEditeurEnregistrerTexteIncorrect:P:='Text in editor is incorrect.'+chr(13)+'Save-it anyway?';
  PhrSuppEditeurEnregistrerTexteModifie:P:='Text in editor has changed.'+chr(13)+'Close anyway?';
	MotSuppCouleurRVB:P:='RGBColor(';
  PhrSuppObjetsDeLaFigure:P:='Objects of the figure';
  PhrSuppAucunObjet:P:='Not any obect available';
	PhrSuppUneCouleurStandard:P:='A non-standard color will be'+chr(13)+'replaced by a standard color.'+chr(13)+'Replace anyway?';
  PhrSuppTableauDeValeurs:P:='Table of values';
  PhrSuppCopierLeTableau:P:='Copy the table';
  PhrSuppOption:P:='Option';
  PhrSuppVirguleDecimale:P:='Use decimal comma';
  PhrSuppMenusAutorises:P:='Authorized menus';
  PhrSuppMenusInterdits:P:='Forbidden menus';
  PhrSuppFiltrerLesMenus:P:='Modify the menus';
  PhrSuppInviteNomFonction:P:='Name of the function';
  PhrSuppAntecedentImage:P:='Antecedent   Image';
  PhrSuppAjouter:P:='Add';
  PhrSuppAntecedents:P:='   Antecedents';
  PhrSuppImages:P:='    Images';
	PhrSuppAvecInterpolation:P:='With interpolation';
 {Pour FenEditTM et FenEditExpr}
	cm_EditeurTexteMathAppliquer:P:='&Apply';
	cm_EditeurTexteMathCopierLeDessin:P:='Copy the &drawing';
	MotLabelExpressionEnLigne:P:='Not drawn expression';
	MotLabelExpressionDessinee:P:='Drawn expression';
	MotLabelTexteEnLigne:P:='Text with not drawn expressions';
	MotLabelTexteDessine:P:='Text with drawn expressions';
	PhraseExpressionIncorrecte:P:='Wrong syntax; Confirm nevertheless?';
	{pour InfoEtBoutons}
	PhrSuppAlerteEnHaut:P:=',top';
	PhrSuppAlerteEnBas:P:=',bottom';
	PhrSuppAlerteAGauche:P:=',left';
	PhrSuppAlerteADroite:P:=',right';

	PhrSuppEditionCommentaire:P:='Editing comments';

{Pour Geoplace}
  itemNouvelleFigureDuPlan:P:='&New Geoplan figure';
  itemNouvelleFigureDeLespace:P:='N&ew Geospace figure';
	itemOuvrir:P:='&Open';
  itemQuitterGeoplace:P:='&Quit';
  itemOptionsGeoplace:P:='&Options';
  itemLangueGeoplace:P:='&Language';
  itemFrancaisGeoplace:P:='&French';
  itemAnglaisGeoplace:P:='&English';
  itemAllemandGeoplace:P:='&German';
  itemItalienGeoplace:P:='&Italien';
	itemEspagnolGeoplace:P:='&Spanish';
	itemAideGE32PourGeoplace:P:='H&elp for Geospace';
  itemAideGP32PourGeoplace:P:='&Help for Geoplan';
  itemAideGeoplace:P:='He&lp for Geoplan-Geospace';
  itemAproposGeoplace:P:='&About';
  itemFenetreGeoplace:P:='&Window';
  itemCascadeGeoplace:P:='&Cascade';
  itemMosaiqueHGeoplace:P:='Tile (&horizontal)';
  itemMosaiqueVGeoplace:P:='Tile (&vertical)';
	itemBarreDoutilsGeoplace:P:='&Toolbar';
  itemFermerFigureActiveGeoplace:P:='&Close active figure';
  survolBoutonChargerGeoplace:P:='Open (g2w or g3w)';
	survolBoutonSauverGeoplace:P:='Save active figure';
	survolBoutonRappelsGeoplace:P:='Reminder (F2)';
	survolBoutonStyleGeoplace:P:='Drawing styles';
	survolBoutonInferieurGeoplace:P:='Zoom in';
	survolBoutonSuperieurGeoplace:P:='Zoom out';
	survolBoutonLoupeGeoplace:P:='Large display of the names of the points';
	survolBoutonRepereOxyGeoplace:P:='Display standard coordinate system (maj R)';
	survolBoutonLimiteImageGeoplace:P:='Display picture limiting frame';
	survolBoutonBisGeoplace:P:='Repeat the last menu command';
	survolBoutonModifierDupliquerGeoplace:P:='Modify/Duplicate';
	survolBoutonTraceGeoplace:P:='Trace mode';
	survolBoutonTraceAlaDemandeGeoplace:P:='Trace-demand mode';
	survolBoutonFilDeFerGeoplace:P:='Wire mode picture';
	survolBoutonPointillesGeoplace:P:='Dotted hidden parts';
	survolBoutonVuePrecedenteGeoplace:P:='Precedent view (F11)';
	survolBoutonVueSuivanteGeoplace:P:='Next view (F12)';
	survolBoutonProjectionObliqueGeoplace:P:='Oblique projection';
	survolBoutonPlanDeFaceMaintenuGeoplace:P:='Front plane maintained';
	survolBoutonPlanIsoleGeoplace:P:='View of an isolate plane';
  survolBoutonAvanceHistorique:P:='History : next step';
  survolBoutonReculeHistorique:P:='History : previous step';
  survolBoutonAideHistorique:P:='History : help';
  survolBoutonArretHistorique:P:='History : exit';
  figureGeoplanOuGeospace:P:='Geoplan or Geospace figure';
  texteErroneAcorriger:P:='Beware: empty figure for the moment...'
  +chr(13)+'Correct this text, then execute in the editor.';
  itemFermer:P:='&Close'; {utilisé dans GPedit et GEedit}
  itemAutreTexte:P:='A&uxiliary text'; {utilisé dans GPedit et GEedit}
  phrTexteAuxiliaireModifie:P:='The auxiliary text has changed.'+chr(13)
  	+'Do you want to save it?';
  phrTitAidePourPrototype:P:='Help for the prototype';
	phrBtnAideGenerale:P:='General help';
	phrConfiguereImprimante:P:='P&rint setup';
	fermerDialogueAvantChangementDeLangue:P:='Close all dialog boxes'
  	+chr(13)+'before a change of language.';
  itemAssocierGeoplace:P:='&Associate';  
	phrVoulezVousAssocier:P:='Make an association of files'
									 +#13#10+'Geoplan (.g2w) and Geospace (.g3w)'
									 +#13#10+'to this version of Geoplan-Geospace ?';
	phrTitAssocierFichiers:P:='Associate files';
	phrPreferences:P:='&Preferences';
	phrFichierDInitialisations:P:='Initialization file';
	phrOptionsDesMenus:P:='Options of the menus';
	phrAutresChoix:P:='Other options :';
	phrDossierTravailInitial:P:='Initial directory :';
	motBoutonParcourir:P:='Browse';
	phrVoirAideNouvelleFigure:P:='See the Help file for customizing the "New figures".';
	phrOuvrirUneFigureDuPlan:P:='&Open a plane figure';
	phrOuvrirUneFigureDeLespace:P:='O&pen a figure of the space';
  phrFigureGeoplanPourOuvrir:P:='Geoplan figure';
	phrFigureGeospacePourOuvrir:P:='Geospace figure';
	phrFiguresSurFondNoir:P:='&Figures on a black background';
	phrPrefOuvrirFiguresSurFondNoir:P:='Open the figures on a black background';
	phrPrefOuvrirUneSeuleFigureAlaFois:P:='Open only one figure at once';
	phrPrefOuvrirSansBarreDoutils:P:='No toolbar';
	phrPrefSansMessageSauvegarde:P:='Quit without any saving alert';
  phrPrefSansFichierRecent:P:='Do not propose the last opened files';
  phrPrefInterdireMultiLancement:P:='Forbid several instances of Geoplan-Geospace';
	phrOptionsDesMenusAretirer:P:='Options of the menus to remove :';
  phrInfoMonoFenetre:P:='With the current options of Geoplan-Geospace,'+
  	#13#10+'you only can open one figure at once.';
	phrFichierNonValide:P:='Invalid file :';
	phrCopieNonEffectuee:P:='Undone copy of the text.';
	phrHauteurDessinTropGrande:P:='The height of the text is too large.';
  phrEnregistrerUneImage:P:='Sa&ve a picture';
	phrFiltreEnregistrerImage:
  P:='JPEG (*.jpg)|*.jpg|Enhanced metafile (*.emf)|*.emf';

{Pour GP0}
	PhrGP0DessinPassif:P:='GEOPLAN'+chr(13)+'PASSIVE'+chr(13)+'PICTURE';

{GPEdit}
	cm_EditCut:P:='&Cut';
	cm_EditCopy:P:='C&opy';
	cm_EditPaste:P:='&Paste';
	cm_EditClear:P:='C&lear';
	cm_EditUndo:P:='&Undo';
	cm_EditFind:P:='';
	cm_EditReplace:;
	cm_EditFindNext:;

  cm_FileNew:;
  cm_FileOpen:P:='&Open';
  cm_FileSave:P:='&Save';
  cm_FileSaveAs:P:='S&ave as';
  cm_Exit:P:='';

  cm_ToutSelectionner:P:='&Select all';
  cm_Fichier:P:='&File';
  cm_ListeDesPhrases:P:='&List of phrases';
  cm_Redo:P:='&Redo';


{------------FIN TRADUCTION (Phrases de test et de code)------}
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
	phrTestExistence:P:='Test: existence of an object #1';
  phrTestMemesAntecedentsDirects:P:='Test: #1 and #2 have the same direct antecedents';
  phrTestExistenceValeurEgaleA:P:='Test: existence of an object whose value is the value of #1';
	phrTestExistenceValeurEgaleAPrecision:P:='Test: existence of an object whose value is the value of #1 (tolerance: #2)';
  phrTestExistenceEgaleA:P:='Test: existence of an object equal to #1';
  phrTestExistenceEgaleAPrecision:P:='Test: existence of an object equal to #1 (tolerance: #2)';
	phrTestExistenceDeGenre:P:='Test: existence of an object #1 genus #2';
	phrTestEgaliteDesValeursDesFonctions:P:='Test: equality of the values of the functions #1 and #2 on #3,#4';
	phrTestEgaliteDesValeursDesFonctionsPrecision:P:='Test: equality of the values of the functions #1 and #2 on #3,#4 (tolerance: #5)';
	phrTestEgaliteDesFonctions:P:='Test: equality of the functions #1 and #2 on #3,#4';
	phrTestEgaliteDesFonctionsPrecision:P:='Test: equality of the functions #1 and #2 on #3,#4 (tolerance: #5)';
  phrTestEgaliteDesValeursDesSuitesPrecision:P:='Test: equality of the values of the sequences #1 and #2 on #3,#4 (tolerance: #5)';
  phrTestEgaliteDesValeursDesSuites:P:='Test: equality of the values of the sequences #1 and #2 on #3,#4';
  phrTestEgaliteDesSuitesPrecision:P:='Test: equality of the sequences #1 and #2 on #3,#4 (tolerance: #5)';
  phrTestEgaliteDesSuites:P:='Test: equality of the sequences #1 and #2 on #3,#4';
  phrTestEgaliteDesEnsemblesPrecision:P:='Test: equality of the sets #1 and #2 (tolerance: #3)';
  phrTestEgaliteDesEnsembles:P:='Test: equality of the sets #1 and #2';
	phrTestEgaliteDesValeursPrecision:P:='Test: equality of the values of #1 and #2 (tolerance: #3)';
	phrTestEgaliteDesValeurs:P:='Test: equality of the values of #1 and #2';
	phrTestEgaliteDesObjetsPrecision:P:='Test: equality of #1 and #2 (tolerance: #3)';
	phrTestEgaliteDesObjets:P:='Test: equality of #1 and #2';
  phrTestPartieR:P:='Test: #1 is a subset of R';
  phrTestExpressionAlgebrique:P:='Test: #1 is an algebraic expression';
  phrTestExpressionVectorielle:P:='Test: #1 is a vectorial expression';
	phrTestOrdreCroissantDesValeursDesNombres:P:='Test: value of #1 smaller than value of #2';
  phrTestOrdreCroissantDesNombres:P:='Test: #1 smaller than #2';
	phrTestValeurDuPointSurValeurDe:P:='Test: value of point #1 on value of #2';
	phrTestValeurDuPointSurValeurDePrecision:P:='Test: value of point #1 on value of #2 (tolerance: #3)';
	phrTestPointSur:P:='Test: point #1 on #2';
	phrTestPointSurPrecision:P:='Test: point #1 on #2 (tolerance: #3)';
	phrTestParallelismeDesValeursDesDroites:P:='Test: point #1 on #2';
	phrTestParallelismeDesValeursDesDroitesPrecision:P:='Test: parallelism of values of lines #1 and #2 (tolerance: #3)';
	phrTestParallelismeDesDroites:P:='Test: parallelism of lines #1 and #2';
	phrTestParallelismeDesDroitesPrecision:P:='Test: parallelism of lines #1 and #2 (tolerance: #3)';
	phrTestOrthogonaliteDesValeursDesDroites:P:='Test: orthogonality of values of lines #1 and #2';
	phrTestOrthogonaliteDesValeursDesDroitesPrecision:P:='Test: orthogonality of values of lines #1 and #2 (tolerance: #3)';
	phrTestOrthogonaliteDesDroites:P:='Test: orthogonality of lines #1 and #2';
	phrTestOrthogonaliteDesDroitesPrecision:P:='Test: orthogonality of lines #1 and #2 (tolerance: #3)';
	phrTestExistenceAvecAntecedents:P:='Test: existence of an object #1 with #2 as antecedent';
	phrTestExistenceAvecCode:P:='Test: existence of an object #1, #2';
  phrTestExistenceAveccode2:P:='Test: existence of an object #1, #2';

{celle-ci sera prioritaire}
  phrTestObjetAAntecedentsVariables:P:='Test: #1 has some variable antecedents';
  phrTestObjetVariable:P:='Test: #1 variable';


(*END

STRINGTABLE
BEGIN

#pragma PHRASES CODE POUR LES POINTS
*)
BasePhrCode+cm_PointLibre:P:='free point';
BasePhrCode+cm_PointACoordonneesEntieres:P:='free point with integer coordinates';
BasePhrCode+cm_PointDansCadre:P:='free point in a frame';
BasePhrCode+cm_PointMobileSurDroite:P:='free point on a line';
BasePhrCode+cm_PointMobileSurSegment:P:='free point on a segment';
BasePhrCode+cm_PointMobileSurCercle:P:='free point on a circle';
BasePhrCode+cm_PointMobileSurdemiDroite:P:='free point on a ray';
BasePhrCode+cm_PointMobileSurArc:P:='free point on an arc';
BasePhrCode+cm_PointaAbscisseEntiere:P:='free point on a line, with integer abscissa ';

BasePhrCode+cm_PointReperedansPlan:P:='point by coordinates in the plane';
BasePhrCode+cm_PointRepereSurDroite:P:='point by abscissa on a line';
BasePhrCode+cm_PointRepereSurDemiDroite:P:='point by abscissa on a ray';
BasePhrCode+cm_PointRepereSurCercle:P:='point by angle/ox on a circle ';

BasePhrCode+cm_InterDroites:P:='intersection of two lines';
BasePhrCode+cm_InterDC2pts:P:='intersection line-circle (2 points)';
BasePhrCode+cm_InterDC1pt:P:='intersection line-circle (2° point)';
BasePhrCode+cm_InterCC2pts:P:='intersection 2 circles (2 points)';
BasePhrCode+cm_InterCC1pt:P:='intersection 2 circles (2° point)';

BasePhrCode+cm_Milieu:P:='midpoint';
BasePhrCode+cm_CentreDeGravite:P:='centroid';
BasePhrCode+cm_CentreCercleInscrit:P:='incenter';
BasePhrCode+cm_CentreCercleCirconscrit:P:='circumcenter';
BasePhrCode+cm_Orthocentre:P:='orthocenter';
BasePhrCode+cm_CentreCerclePredefini:P:='center of a circle';
BasePhrCode+cm_Barycentre:P:='barycenter of points with masses';

BasePhrCode+cm_ParPredefinie:P:='image by existing transformation';
BasePhrCode+cm_ParSymetrieAxiale:P:='image by reflection';
BasePhrCode+cm_ParSymetrieCentrale:P:='image by central symmetry';
BasePhrCode+cm_ParTranslation:P:='image by translation (vector)';
BasePhrCode+cm_ParTranslationPointImage:P:='image by translation (point-image)';
BasePhrCode+cm_ParRotAngleNum:P:='image by rotation (angle by value)';
BasePhrCode+cm_ParRotAngle3pt:P:='image by rotation (angle 3 points)';
BasePhrCode+cm_ParHomRapport:P:='image by homothety (center-ratio)';
BasePhrCode+cm_ParHomImage:P:='image by homothety (center-point-image)';
BasePhrCode+cm_ParSimilitudeCentreAngleRapport:P:='image by similitude (center-angle-ratio)';
BasePhrCode+cm_ParSimilitudeCentrePointImage:P:='image by similitude (center-point-image)';
BasePhrCode+cm_ParProjection:P:='image by orthogonal projection on a line';
BasePhrCode+cm_ParProjectionSurDroiteParallelementADroite:P:='image by projection on a line with direction of';
(*
#pragma PHRASES CODE POUR LES LIGNES
*)
BasePhrCode+cm_Segments:P:='segment';
BasePhrCode+cm_DemiDroites:P:='ray';

BasePhrCode+cm_Droites2pts:P:='line through two points';
BasePhrCode+cm_Parallele:P:='parallel';
BasePhrCode+cm_Perpendiculaire:P:='perpendicular';
BasePhrCode+cm_Mediatrice:P:='perpendicular bisector';
BasePhrCode+cm_Bissectrice:P:='bisector';
BasePhrCode+cm_DroitePtCoef:P:='line defined by point and slope';
BasePhrCode+cm_DroiteEquation:P:='line defined by an equation';
BasePhrCode+cm_DroiteNommeeDeuxPoints:P:='line with a name, through 2 points';
BasePhrCode+cm_DroiteAvecRepere:P:='line with coordinate system';
BasePhrCode+cm_DroiteImage:P:='line image of a line';
BasePhrCode+cm_DemiDroiteNommee:P:='ray with a name, defined by 2 points';
BasePhrCode+cm_segmentNomme:P:='segment with a name, defined by 2 points';

BasePhrCode+cm_CerCentreRayon:P:='circle defined by center and radius';
BasePhrCode+cm_CerCentrePoint:P:='circle defined by center and a point';
BasePhrCode+cm_CerCirconscrit:P:='circumcircle';
BasePhrCode+cm_CerInscrit:P:='incircle';
BasePhrCode+cm_CerCentreTangente:P:='circle defined by center and tangent line';
BasePhrCode+cm_CerDiametre:P:='circle defined by a diameter';
BasePhrCode+cm_CerImage:P:='circle image of a circle';

BasePhrCode+cm_DemiCercle:P:='semi-circle';
BasePhrCode+cm_ArcDefiniParCercle:P:='arc (2 points on circle)';
BasePhrCode+cm_ArcDefiniParCentre:P:='arc ((center and 2 points)';
BasePhrCode+cm_RectDiagonale:P:='rectangle (diagonale)';
BasePhrCode+cm_RectNumerique:P:='rectangle (coordinates)';
BasePhrCode+cm_PolygoneParSommets:P:='polygon';
BasePhrCode+cm_PolygoneRegulier:P:='regular polygone';

BasePhrCode+cm_CourbeGraphe:P:='graph of an existing 1-variable function';
BasePhrCode+cm_grapheFonction:P:='graph of a 1-variable function';
BasePhrCode+cm_CourbeLieu:P:='locus of a point';
BasePhrCode+cm_CourbeParametree:P:='parametric curve';
BasePhrCode+cm_Polaire:P:='polar curve';
BasePhrCode+cm_GrapheSuite:P:='graph of a sequence';
(*#pragma PHRASES CODE DU MENU TRANSFORMATIONS*)
BasePhrCode+cm_Translation:P:='translation (vector)';
BasePhrCode+cm_TranslationPointImage:P:='translation (point-image)';
BasePhrCode+cm_SymetrieAxiale:P:='reflection';
BasePhrCode+cm_SymetrieCentrale:P:='central symmetry';
BasePhrCode+cm_RotAngleNum:P:='rotation (angle by value)';
BasePhrCode+cm_RotAngle3pt:P:='rotation (angle by 3 points)';
BasePhrCode+cm_HomothetieDefinieParRapport:P:='homothety (center-ratio)';
BasePhrCode+cm_HomothetieDefinieParImage:P:='homothety (center, point-image)';
BasePhrCode+cm_SimilitudeCentreAngleRapport:P:='similitude (center-angle-ratio)';
BasePhrCode+cm_SimilitudeCentrePointImage:P:='similitude (center, point-image)';
BasePhrCode+cm_Composee:P:='composition of 2 transformations';
(*#pragma PHRASES CODE DU MENU NUMERIQUE*)
BasePhrCode+cm_VariableEntiere:P:='free integer variable in an interval';
BasePhrCode+cm_VariableReelle:P:='free real variable in an interval';
BasePhrCode+cm_VariableEntiereLibre:P:='free integer variable';
BasePhrCode+cm_VariableReelleLibre:P:='free real variable';
BasePhrCode+cm_CalculAlgebrique:P:='algebraic calculation';
BasePhrCode+cm_FonctionNumerique:P:='1-variable function';
BasePhrCode+cm_FonctionExpression2var:P:='2-variables function';
BasePhrCode+cm_FonctionExpression3var:P:='3-variables function';
BasePhrCode+cm_fonctionDefinieParValeurs:P:='function defined by values';
BasePhrCode+cm_SuiteNonRecurrente:P:='non-recurrent sequence';
BasePhrCode+cm_SuiteRecurrenteDordre1:P:='recurrent sequence of order 1';
BasePhrCode+cm_SuiteRecurrenteDordre2:P:='recurrent sequence of order 2';
BasePhrCode+cm_CalLongueurSegment:P:='length of a segment';
BasePhrCode+cm_CalRayonCercle:P:='radius of a circle';
BasePhrCode+cm_CalCoefficientDirecteur:P:='slope';
BasePhrCode+cm_CalAireTriangle:P:='area of a triangle';
BasePhrCode+cm_CalDistancePointDroite:P:='distance from a point to a line';
BasePhrCode+cm_CalAbscissePointSurDroite:P:='abscissa of a point on a line';
BasePhrCode+cm_CalAngleGeometrique:P:='geometric angle';
BasePhrCode+cm_CalAngleVecteurs:P:='angle of two vectors';
BasePhrCode+cm_CalProduitScalaire:P:='scalar product';
BasePhrCode+cm_CalAbscissePointDansPlan:P:='X-coordinate of a point';
BasePhrCode+cm_CalOrdonneePointDansPlan:P:='Y-coordinate of a point';
BasePhrCode+cm_CalAbscisseVecteur:P:='X-coordinate of a vector';
BasePhrCode+cm_CalOrdonneeVecteur:P:='Y-coordinate of a vector';
(*
#pragma PHRASES CODE DIVERS CREATIONS
*)
BasePhrCode+cm_Cadre:P:='frame';
BasePhrCode+cm_Repere:P:='coordinate system';
BasePhrCode+cm_UniteDeLongueur:P:='length unit';
BasePhrCode+cm_Calculvectoriel:P:='vector expression';
BasePhrCode+cm_VecteurRepere:P:='vector given by coordinates';
BasePhrCode+cm_DemiPlanDroitePoint:P:='half-plane defined by a line and a point';
BasePhrCode+cm_DemiPlanInequation:P:='half-plane defined by an inequation';
(*#pragma PHRASES CODE DU MENU AFFICHAGES*)
BasePhrCode+cm_F9ScalaireDejaDefini:P:='display of the value of an existing numeric variable';
BasePhrCode+cm_F9CoordonneesPoint:P:='display of the coordinates of a point';
BasePhrCode+cm_F9EquationDroite:P:='display of an equation of a line (type AX+BY=C)';
BasePhrCode+cm_F9EquationReduite:P:='display of the equation of a line (type Y=AX+B or X=A)';
BasePhrCode+cm_AffichageLongueurSegment:P:='display of the length of a segment';
BasePhrCode+cm_AffichageAireTriangle:P:='display of the area of a triangle';
BasePhrCode+cm_AffichageAngleGeometrique:P:='display of the measurement of an angle';
BasePhrCode+cm_affichageTexte:P:='display of a text';
(*#pragma PHRASES CODE DU MENU COMMANDES*)
BasePhrCode+cm_ComCreationIterative:P:='command for iterative creation';
BasePhrCode+cm_ComDessin:P:='command for whole-drawing';
BasePhrCode+cm_ComDessinParEtapes:P:='command for step by step drawing';
BasePhrCode+cm_ComAleatoire:P:='command for random affectations';
BasePhrCode+cm_ComPosition:P:='command for memorised affectations';
BasePhrCode+cm_ComTrace:P:='command for entering in trace mode';
BasePhrCode+cm_ComAffectation:P:='command for direct affectations';
BasePhrCode+cm_ComZoomSurPoint:P:='command for zoom on a point';
BasePhrCode+cm_ComTraceALaDemande:P:='command for entering in trace-demand mode';
BasePhrCode+cm_ComSelection:P:='command for selection of piloting with the keyboard';
BasePhrCode+cm_ComRepetition:P:='command for repetition of some command(s)';
BasePhrCode+cm_ComNettoyageTraces:P:='command for exiting trace mode';
BasePhrCode+cm_comTableauDeValeurs:P:='command for table of values';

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

else P:='phrase number not in the list';
 END {du case NumeroPhrase of};
 Result:=P;
end;
end.





