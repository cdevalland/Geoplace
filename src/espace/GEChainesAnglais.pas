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
{16-11-02 MLH}
Unit GEChainesAnglais;
interface
Uses GCconst,GEconst,GPGEimpor;
Function ChaineSelonNumeroAnglais(NumeroPhrase:word):string; 

implementation
Function ChaineSelonNumeroAnglais(NumeroPhrase:word):string;
var P:string;
BEGIN
Case NumeroPhrase of
  {Une phrase par langue pour Figure Geospace}
	phrFigureGeospaceFrancais:P:='Figure Géospace';
  phrFigureGeospaceAnglais:P:='Geospace figure (English)';
  phrFigureGeospaceAllemand:P:='Geospace Figur (Deutsch)';
  phrFigureGeospaceItalien:P:='Geospace Figura (Italiano)';

	phrGrosAlias:P:='At the place of #1, large display: #2';
	phralias:P:='At the place of #1, display: #2';

	phrRapPointLibre:P:='#1 free point in space';
	phrRapPointMobileDansPlan:P:='#2 free point in plane #1';
	phrRapPointMobileSurSegment:P:='#2 free point on segment #1';
	phrRapPointMobileSurDroite:P:='#2 free point on line #1';
	phrRapPointMobileSurCercle:P:='#2 free point on circle #1';
	phrRapPointACoordEntieres:P:='#2 free point with integer coordinates (coordinate system #1)';
	phrRapPointMobileSurDemiDroite:P:='#2 free point on ray #1';
	phrRapPointMobileSurArc:P:='#2 free point on arc #1';
	phrRapPointaAbscisseEntiere:P:='#2 free point with integer abscissa in the coordinate system of the line #1';
	phrRapPointLibreDansPolygone:P:='#2 free point in polygon #1';
	phrRapPointLibreSurSphere:P:='#2 free point on sphere #1';

	phrRapPointRepereDroiteUL:P:='#3 point with abscissa #2 in coordinate system #1 (length unit #4)';
	phrRapPointRepereDroite:P:='#3 point with abscissa #2 in coordinate system #1';
	phrRapPointReperePlanUL:P:='#4 point with coordinates (#2,#3) in coordinate system #1 (length unit #5)';
	phrRapPointReperePlan:P:='#4 point with coordinates (#2,#3) in coordinate system #1';
	phrRapPointRepereEspaceUL:P:='#5 point with coordinates (#2,#3,#4) in coordinate system #1 (length unit #6)';
	phrRapPointRepereEspace:P:='#5 point with coordinates (#2,#3,#4) in coordinate system #1';
	phrRapPointSurDemiDroite:P:='#4 point on ray #2, distance to origin #3 (unit #1)';
	phrRapMilieu:P:='#2 midpoint of segment #1';

	phrRapInterDroitePlan:P:='#3 intersection point of line #1 and plane #2';
	phrRapPointInterDroites:P:='#3 intersection point of lines #1 and #2';
	phrRapUnPointInterDroiteCercle:P:='#4 intersection point #1 of line #2 and circle #3';
	phrRapUnPointInterDeuxCercles:P:='#4 intersection point #1 of circles #2 and #3';
	phrRapPointInterDroiteCercleAutre:P:='#4 intersection point of line #1 and circle #2 other than #3';
	phrRapPointInterDeuxCerclesAutre:P:='#4 intersection point of circles #1 and #2 other than #3';
	phrRapInterDroiteSphere2pts:P:='#4 intersection point #1 of line #2 and sphere #3';
	phrRapInterDroiteSphere1pt:P:='#4 intersection point of line #1 and sphere #2 other than #3';

	phrRapCentreDeGravite:P:='#2 centroid of triangle #1';
	phrRapCentreDuCercleCirconscrit:P:='#2 circumcenter of triangle #1';
	phrRapCentreDuCercleInscrit:P:='#2 incenter of triangle #1';
	phrRapOrthocentre:P:='#2 orthocenter of triangle #1';
	phrRapCentreCercle:P:='#2 center of circle #1';
	phrRapBarycentreUL:P:='#2 barycenter of #1 (length unit #3)';
	phrRapBarycentre:P:='#2 barycenter of #1';

	phrRapPointImageParTransformationPredefinie:P:='#3 image of point #2 by transformation #1';{"point" pour éviter inclusion de phrases}
	phrRapPointImageParTranslationUL:P:='#3 image of #2 by translation of vector #1 (length unit #4)';
	phrRapPointImageParTranslation:P:='#3 image of #2 by translation of vector #1';
	phrRapPointImageParSymetrieCentrale:P:='#3 image of #2 by symmetry with center #1';
	phrRapPointImageParSymetrieAxiale:P:='#3 image of #2 by symmetry with axis #1';
	phrRapPointImageParProjectionOrthogonaleSurDroite:P:='#3 image of #2 by orthogonal projection on line #1';
	phrRapPointImageParHomothetieDeRapportDonneUL:P:='#4 image of #3 by homothety with center #1 and ratio #2 (length unit #5)';
	phrRapPointImageParHomothetieDeRapportDonne:P:='#4 image of #3 by homothety with center #1 and ratio #2';
	phrRapPointImageParHomothetieDonneePar2Points:P:='#5 image of #4 by homothety with center #1 transforming #2 into #3';
	phrRapPointImageParRotationAxeAngleUL:P:='#5 image of #4 by rotation with axis #2 and angle #3 (#1) (length unit #6)';
	phrRapPointImageParRotationAxeAngle:P:='#5 image of #4 by rotation with axis #2 and angle #3 (#1)';
	phrRapPointImageParSymetriePlane:P:='#3 image of #2 by symmetry through plane #1';
	phrRapPointImageParProjectionOrthogonaleSurPlan:P:='#3 image of #2 by orthogonal projection on plane #1';
	phrRapParTranslationPointImage:P:='#4 image of #3 by homothety transforming #1 into #2';
	phrRapPointImageParProjectionSurPlanParallelementADroite:P:='#4 image of #3 by projection on plane #1 with direction #2';

	phrRapSegment:P:='Segment #1';
	phrRapDemiDroite:P:='Ray #1';
	phrRapDroite:P:='Line #1';
	phrRapDroiteParallele:P:='#3 parallel line to line #2 through point #1';
	phrRapDroitePerpendiculaireAplan:P:='#3 perpendicular line to plane #2 through point #1';
	phrRapDroitePerpendiculaire:P:='#3 perpendicular line to line #2 through point #1';
	phrRapDroiteInterPlans:P:='#3 intersection line of planes #1 and #2';
	phrRapDroitevecteurDirecteurUL:P:='#3 line through #1 with direction of vector #2 (length unit #4)';
	phrRapDroiteVecteurDirecteur:P:='#3 line through #1 with direction of vector #2';
	phrRapBissectrice:P:='#2 bisector line of angle #1';
	phrRapDroiteImage:P:='#3 image of line #1 by transformation #2';
	phrRapDroiteAvecRepereUL:P:='#5 line with coordinate system (#1,#2) graduation step #3 limited to [#4] (length unit #6)';
	phrRapDroiteAvecRepere:P:='#5 line with coordinate system (#1,#2) graduation step #3 limited to  [#4]';
  phrRapDroiteNommeeDeuxPoints:P:='#2 line (#1)';
  phrRapDemiDroiteNommee:P:='#3 ray with origin #1 through #2';
  phrRapSegmentNomme:P:='#2 segment [#1]';

	phrRapCerclePlanCentrePoint:P:='#4 circle with center #2 through point #3 in plane #1';
	phrRapCercleAxePoint:P:='#3 circle with axis #1 through point #2';
	phrRapCercleCirconscrit:P:='#2 circumcircle of triangle #1';
	phrRapCercleInscrit:P:='#2 incircle of triangle #1';
	phrRapCerclePlanCentreRayon:P:='#5 circle with center #3 and radius #4 in plane #2 (length unit #1)';
	phrRapInterPlanSphere:P:='#3 section of sphere #1 by plane #2';
	phrRapCercleInterSpheres:P:='#3 intersection of spheres #1 and #2';

	phrRapArcAxeOrigineExtremite:P:='#4 arc of circle with axis #1, origin #2 and endpoint #3';

	phrRapPlanParallele:P:='#3 plane through #1 parallel to plane #2';
	phrRapPlanPerpendiculaire:P:='#3 plane through #1 perpendicular to line #2';
	phrRapPlanEquationUL:P:='#3 plane with equation #2 (coordinate system #1) (length unit #4)';
	phrRapPlanEquation:P:='#3 plane with equation #2 (coordinate system #1)';
	phrRapPlanMediateur:P:='#2 perpendicular plane bisector of #1';
	phrRapPlanRepereUL:P:='#4 plane with coordinate system (#1,#2,#3) (length unit #5)';
	phrRapPlanRepere:P:='#4 plane with coordinate system (#1,#2,#3)';
	phrRapPlanParalleleA2droites:P:='#4 plane through #1 and parallel to lines #2 and #3';
	phrRapPlanNommeTroisPoints:P:='#2 plane (#1)';
	phrRapPlanPointDroite:P:='#3 plane containing point #1 and line #2';
	phrRapPlanDeuxDroites:P:='#3 plane containing lines #1 and #2';

	phrRapLieuUL:P:='#4 locus of point #2, pilot #1 (#3 points) (length unit #5)';
	phrRapLieu:P:='#4locus of point #2, pilot #1 (#3 points)';
	phrRapCourbeParametreeUL:P:='#8 curve, parametric form: X=#3, Y=#4, Z=#5, #2 in [#6] (#7 points, coordinate system #1) (length unit #9)';
	phrRapCourbeParametree:P:='#8 curve, parametric form: X=#3, Y=#4, Z=#5, #2 in [#6] (#7 points, coordinate system #1)';
	phrRapGrapheFonctionUL:P:='#5 curve with equation Y=#2, X in [#3] (#4 points, coordinate system #1) (length unit #6)';
	phrRapGrapheFonction:P:='#5 curve with equation Y=#2, X in [#3] (#4 points, coordinate system #1)';

	phrRapGrapheFonctionA2variablesUL:P:='#7 graph of #2 on [#3] x [#5] (#4 x #6 points, coordinate system #1) (length unit #8)';
	phrRapGrapheFonctionA2variables:P:='#7 graph of #2 on [#3] x [#5] (#4 x #6 points, coordinate system #1)';
	phrRapLieuA2pilotesUL:P:='#6 locus of point #5, pilots #1 and #3 (#2 x #4 points) (length unit #7)';
	phrRapLieuA2pilotes:P:='#6 locus of point #5, pilots #1 and #3 (#2 x #4 points)';

	phrRapTranslationUL:P:='#2 translation of vector #1 (length unit #3)';
	phrRapTranslation:P:='#2 translation of vector #1';
	phrRapComposee:P:='#3 result of composition: #1 followed by #2';
	phrRapSymetrieCentrale:P:='#2 central symmetry with center #1';
	phrRapSymetrieAxiale:P:='#2 axis symmetry with axis #1';
	phrRapSymetriePlane:P:='#2 symmetry through the plane #1';
	phrRapHomothetieDefinieParRapportUL:P:='#3 homothety with center #1 and ratio #2 (length unit #4)';
	phrRapHomothetieDefinieParRapport:P:='#3 homothety with center #1 and ratio #2';
	phrRapHomothetieDefinieParImage:P:='#4 homothety with center #1 transforming #2 into #3';
	phrRapRotAngleNumUL:P:='#4 rotation with axis #2 and angle #3 (#1) (length unit #5)';
	phrRapRotAngleNum:P:='#4 rotation with axis #2 and angle #3 (#1)';
	phrRapRotAxePointImage:P:='#4 rotation with axis #1 transforming #2 into #3';
	phrRapTranslationPointImage:P:='#3 translation transforming #1 into #2';

	phrRapComDessin:P:='#3 (key #2) whole drawing of #1';
	phrRapComDessinParEtapes:P:='#3 (key #2) step drawing of #1';
	phrRapComAleatoire:P:='#3 (key #2) random affectation(s) of #1';
	phrRapComPosition:P:='#3 (key #2) memory of position(s) of #1';
	phrRapComVueMemorisee:P:='#2 (key #1) memory of view';
	phrRapComPlanDeFace:P:='#4 (key #3) view with front plane #1 in #2 step(s)';
	phrRapComRotationRelativeUL:P:='#5 (key #4) relative rotation with angle #3 (#1) directed by #2 (length unit #6)';
	phrRapComRotationRelative:P:='#5 (key #4) relative rotation with angle #3 (#1) directed by #2';
	phrRapComRotationAbsolueUL:P:='#7 (key #6) absolute rotation with angle #5 (#1) directed by (#2,#3,#4) (length unit #8)';
	phrRapComRotationAbsolue:P:='#7 (key #6) absolute rotation with angle #5 (#1) directed by (#2,#3,#4)';
	phrRapComTrace:P:='#3 (key #2) enter trace mode for #1';
	phrRapComTraceALaDemande:P:='#3 (key #2) enter trace-demand mode for #1';
	phrRapComSelection:P:='#3 (key #2) selection of #1 for keyboard piloting';
	phrRapComAffectation:P:='#4 (key #3) values(s) of #2 given to #1';
	phrRapComRepetitionUL:P:='#5 (key #4) repeat #2 times: #1 (waiting #3 ms) (length unit #6)';
	phrRapComRepetition:P:='#5 (key #4) repeat #2 times: #1 (waiting #3 ms)';
	phrRapComNettoyageTraces:P:='#2 (key #1) exiting trace mode';
	phrRapComCreationIterative:P:='#5 (key #4) iteration: #1 replacing #2 respectively by #3';
	phrRapComProjectionOblique:P:='#4 (key #3) oblique projection with parameters #1, #2';
	phrRapComProjectionObliqueUL:P:='#4 (key #3) oblique projection with parameters #1, #2 (length unit #5)';
  phrRapComTableauDeValeurs:P:='#6 (key #5) table of values of #1 from #2 (step #3) (#4 rows)';

	phrRapCalDistancePointPlan:P:='#4 distance from point #2 to plane #3 (length unit #1)';
	phrRapCalDistancePointDroite:P:='#4 distance from point #2 to line #3 (length unit #1)';
	phrRapCalRayonCercle:P:='#3 radius of #2 (length unit #1)';
	phrrapCalVolumeSolide:P:='#3 volume of solid #2 (length unit #1)';
	phrRapCalAngleGeometrique:P:='#3 measure of angle #2 in #1';
	phrRapCalAireConvexe:P:='#3 area of convex polygon #2 (length unit #1)';
	phrRapCalAireTriangle:P:='#3 area of triangle #2 (length unit #1)';
	phrRapCalAbscissePointSurDroite:P:='#3 abscissa of point #1 (coordinate system #2}';
	phrRapCalAbscissePoint:P:='#3 X-coordinate of point #2 (coordinate system #1)';
	phrRapCalOrdonneePoint:P:='#3 Y-coordinate of point #2 (coordinate system #1)';
	phrRapCalCotePoint:P:='#3 Z-coordinate of point #2 (coordinate system #1)';
	phrRapCalAbscisseVecteurUL:P:='#3 X-coordinate of vector #2 (coordinate system #1) (length unit #4)';
	phrRapCalAbscisseVecteur:P:='#3 X-coordinate of vector #2 (coordinate system #1)';
	phrRapCalOrdonneeVecteurUL:P:='#3 Y-coordinate of vector #2 (coordinate system #1) (length unit #4)';
	phrRapCalOrdonneeVecteur:P:='#3 Y-coordinate of vector #2 (coordinate system #1)';
	phrRapCalCoteVecteurUL:P:='#3 Z-coordinate of vector #2 (coordinate system #1) (length unit #4)';
	phrRapCalCoteVecteur:P:='#3 Z-coordinate of vector #2 (coordinate system #1)';
	phrRapPerimetrePolygone:P:='#3 perimeter of polygon #2 (length unit #1)';

	phrRapRepereUL:P:='#5 coordinate system (#1,#2,#3,#4) (length unit #6)';
	phrRapRepere:P:='#5 coordinate system (#1,#2,#3,#4)';
	phrRapUniteDeLongueurUL:P:='#2 length unit (unit vector #1) (length unit #3)';
	phrRapUniteDeLongueur:P:='#2 length unit (unit vector #1)';
	phrRapVecteurRepere:P:='#5 (#2,#3,#4) (coordinate system #1)';
  phrRapFonction3varUL:P:='#5 function:(#1,#2,#3)|->#4 (length unit #6)';
	phrRapFonction3var:P:='#5 function: (#1,#2,#3)|->#4';
  phrRapFonction2varUL:P:='#4 function:(#1,#2)|->#3 (length unit #5)';
	phrRapFonction2var:P:='#4 function: (#1,#2)|->#3';
	phrRapFonctionUL:P:='#3 function:#1|->#2 (length unit #4)';
	phrRapFonction:P:='#3 function: #1|->#2';
  phrRapFonctionDefinieParValeurs:P:='#2 function defined by values (#1 interpolation)';
	phrRapPolygoneConvexeDefiniParSommets:P:='#2 convex polygon with vertices #1';
	phrRapPolygoneImage:P:='#3 image of the polygon #1 by the transformation #2';
	phrRapPolygoneRegulierUL:P:='#4 regular polygon with axis #1, vertex #2, and #3 edges (length unit #5)';
	phrRapPolygoneRegulier:P:='#4 regular polygon with axis #1, vertex #2, and #3 edges';
	phrRapPolygoneEnveloppe:P:='#2 convex hull (polygon) of #1';
	phrRapPolyedreConvexe:P:='#2 convex polyhedron with vertices #1';
	phrRapInterPolyedreDemiEspace:P:='#4 intersection of the polyhedron #3 and the half-space (#1,#2)';
	phrRapInterPolyedres:P:='#3 intersection of the polyhedron #1 and #2';
	phrRapPolyedreImage:P:='#3 image of the polyhedron #1 by the transformation #2';
	phrRapSectionPlanPolyedre:P:='#3 section of the polyhedron #1 by the plane #2';
	phrRapPrismeRegulier:P:='#6 regular prism with axis #2, height #3, basis with vertex #4 and with #5 edges (length unit #1)';
	phrRapPyramideReguliere:P:='#6 regular pyramid with axis #2, height #3, basis with vertex #4  and with #5 edges (length unit #1)';
	phrRapPolyedreEnveloppe:P:='#2 convex hull (polyhedron) of #1';
	phrRapSphereCentreRayon:P:='#4 sphere with center #2 and radius #3 (length unit #1)';
	phrRapPatronPolyedreUL:P:='#3 development of polyhedron #1, opening coefficient #2 (length unit #4)';
	phrRapPatronPolyedre:P:='#3 development of polyhedron #1, opening coefficient #2';
	phrRapCylindreAxeRayon:P:='#4 cylinder with radius #3 and segment #2 as axis (length unit #1)';
	phrRapCone:P:='#5 cone with vertex #2, basis with center #3 and radius #4 (length unit #1)';
	phrRapTroncDeCone:P:='#6 cone frustum with basis (#2, #3) and (#4, #5) (length unit #1)';
	phrRapCalotteSpherique:P:='#4 intersection of the sphere #3 and the half-espace (#1,#2)';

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
	phrRapAffichageLongueurSegment:P:='#3 display of length of segment #2 (length unit #1)';
	phrRapAffichageCoordonneesPoint:P:='#4 display of coordinates of point #2 (coordinate system #1) (#3 décimal places)';
	phrRapAffichageEquationPlan:P:='#4 display of an equation for plane #2 (coordinate system #1) (#3 decimal places)';
  phrRapAffichageTexte:P:='#2 display of text: #1';

	phrRapVecteurRepereUL:P:='#5 (#2,#3,#4) (coordinate system #1) (length unit #6)';
	phrRapCalculAlgebriqueUL:P:='#2 = #1 (length unit #3)';
	phrRapCalculAlgebrique:P:='#2 = #1';

	phrRapPointo:P:='#1 origin of coordinate system #2';
	phrRapDroiteox:P:='#1 X-axis of coordinate system #2';
	phrRapDroiteoy:P:='#1 Y-axis of coordinate system #2';
	phrRapDroiteoz:P:='#1 Z-axis of coordinate system #2';
	phrRapRepereRxyz:P:='#1 direct orthonormal coordinate system';
	phrRapVecteuri:P:='#1 first basis vector of coordinate system #2';
	phrRapVecteurj:P:='#1 second basis vector of coordinate system #2';
	phrRapVecteurk:P:='#1 third basis vector of coordinate system #2';
	phrRapUnite:P:='#1 length unit of coordinate system #2';
	phrRapTime:P:='#1 time (in seconds)';
	phrRapIndisponible:P:='(*) forbidden as pilot';
	phrRapNonValide:P:='xx invalid object (at present)';
	phrRapTitre:P:=' : Reminder';{inutilisé?}

  phrRapPointDonne:P:='#1 given point';
	phrRapDroiteDonnee :P:='#1 given line';
  phrRapDemiDroiteDonnee:P:='#1 given ray';
	phrRapCercleDonne:P:='#1 given circle';
  phrRapArcDonne:P:='#1 given arc';
	phrRapReelDonne:P:='#1 given real';
	phrRapVecteurDonne:P:='#1 given vector';
	phrRapRepereDonne:P:='#1 given coordinate system';
	phrRapUniteDeLongueurDonnee:P:='#1 given length unit';
  phrRapBisUniteDeLongueurDonnee:P:='#1 given length unit';
	phrRapTransformationDonnee:P:='#1 given transformation';
  phrRapFonctionDonnee :P:='#1 given function';
  phrRapSuiteDonnee :P:='#1 given sequence';
  phrRapVariableMuette:P:='#1 local variable';
  phrRapFonction2VariablesDonnee :P:='#1 given two-variables function';
  phrRapFonction3VariablesDonnee :P:='#1 given three-variables function';
  phrRapPlanDonne :P:='#1 given plane';
  phrRapPolyedreDonne :P:='#1 given polyhedron';
  phrRapSphereDonnee :P:='#1 given sphere';
	phrRapConeDonne :P:='#1 given cone';
  phrRapCylindreDonne :P:='#1 given cylinder';
  phrRapTroncDeConeDonne :P:='#1 given frustum of cone';
	phrRapPolygoneConvexeDonne :P:='#1 given convex polygon';
  phrRapSegmentDonne:P:='#1 given segment';

	phrObjetLibre1param:P:='Free object #1, parameter: #2';
	phrObjetLibre2param:P:='Free object #1, parameters: #2, #3';
	phrObjetLibre3param:P:='Free object #1, parameters: #2, #3, #4';
	phrObjetLibrevaleur:P:='Free object #1, value: #2';
	phrObjetDessinable:P:='Drawing of #1: #2';
	phrUxyzParRapportAFenetre:P:='Uxyz with the smallest dimension of the window as unit: #1';
	phrOrientationRxyz:P:='Rotations of Rxyz: vertical: #1 horizontal: #2 frontal: #3';
	phrPositionRxyz:P:='Parameters of position of Rxyz: #1, #2';
	phrNumeroVersion:P:='Number of version: #1';
	phrTitre:P:='Title: #1';
	phrLibreActif:P:='Free active object for keyboard: #1';
	phrHauteurZoneAffichage:P:='Height of zone for displays: #1';
	phrObjetsLibresBloques:P:='Free blocked objects: #1';
	phrObjetsAccesInterdit:P:='Not accessible objects: #1';
	phrObjetsProteges:P:='Protected objects: #1';
	phrDessinLimite:P:='Drawings clipped in convex #1: #2';
	phrPilotageEnBoucle:P:='Loop piloting for: #1';
	phrAffichageEnGrosCaracteres:P:='Large font display';
	phrNomDesPointsNonAffiches:P:='Names of points not displayed';
	phrPositionDeLAffichage:P:='Position of the display #1: (#2,#3)';
	phrParametresComPosition:P:='Parameters for #1: #2';
	phrCommentaire:P:='Comments';
	phrOptionsInterdites:P:='Forbidden menu options: #1';
	phrPasDePilotage:P:='Step of keyboard piloting for #1: #2 (#3)';
	phrDelaiDeMiseAlheure:P:='Time, update every #1 ms';
	phrRepereParDefaut:P:='Default coordinate system: #1';
	phrUniteDeLongueurParDefaut:P:='Default length unit: #1';
	phrAnglesEnDegresParDefaut:P:='Default angle unit: degree';
	phrChangementDeCadrageInterdit:P:='Forbidden change of framing';
	phrFilDeFer:P:='Wire mode display';
	phrPartiesCacheesEnPointille:P:='Dotted hidden parts';
	phrRepereRxyzAffiche:P:='Show coordinate system Rxyz';
	phrLimiteImage:P:='Double frame clipping the picture (for printing or copy): (#1 , #2) >> (#3 , #4) using window dimensions';
	phrParametresImpression:P:='Printing parameters: #1, #2 matching to #3 mm';
	phrParametresCopieAjustee:P:='Adjusted copy parameters: #1, #2 matching to #3 mm';
	phrProjectionOblique:P:='Oblique projection';
	phrParametresProjection:P:='Parameters of oblique projection: #1, #2';
	phrPlanDeFaceParDefaut:P:='Default front plane: #1 in #2 steps';
	phrPlanIsoleParDefaut:P:='Isolated default plane: #1';
	phrPlanIsole:P:='Isolated plane: #1';
	phrPlanDeFaceMaintenu:P:='Front plane maintained';
	phrFinDeLaFigure:P:='End of the figure';
	phrChangementDeVueInterdit:P:='Forbidden change of view';
  phrParametresLimiteImage:P:='Parameters of clipping double frame: #1, #2 matching to #3 mm';
  phrSelectionTrace:P:='Trace selection: #1';
  phrSuiteSelectionTrace:P:='Trace selection (continuation): #1';
  phrValeursPour:P:='Values for #1: #2';
  phrPrefCopieImpression:P:='Preferences for printing or adjusted copy :';
	phrLargeurParDefaut:P:='Reference unit : #1 equals #2 mm';
 	phrTypeDeCopieParDefaut:P:='Type of copy : #1';

{#pragma Phrases liées aux prototypes}
	phrDebutDe:P:='Beginning of #1';
	phrFinDe:P:='End of #1';
	phrDescriptionInterface:P:='Interface description';

{phrases programmeur devant être écrites initialement dans le texte}
  phrProtegerSaufRedefinition:P:='Protect #1 but re-definition';
  phrObjetsARappelLimite:P:='Protected objects with limited descriptions: #1';
	phrExportationInterdite:P:='Forbidden export';
  phrPointLibreColle:P:='Point #1 must glue to point #2';
  phrCouleurDeFond:P:='Ground color: #1';
	phrInterdireCreationDesHS:P:='Forbid creation of invalid objects';
	phrAutoriserCreationDesHS:P:='Allow creation of invalid objects';
	phrDemarrerAffichageEnGrosCaracteres:P:='Start with large font display';
	phrDemarrerModeTrace:P:='Start with activated trace mode';
	phrDemarrerModeTraceALaDemande:P:='Start with activated trace-demand mode';
	phrDemarrerExecuterCommande:P:='Start with #1 time(s) execution(s) of the command(s) associated with key #2';
	phrDemarrerExecuterCommandeNom:P:='Start with #1 time(s) execution(s) of the command(s) #2';
	phrDemarrerTempsActif:P:='Start with active timer';
	phrDemarrerEnAffichantLeCommentaire:P:='Start with open comments-window';
  phrPrototypePriveDeMenu:P:='Prototype not available by menu';{PS}

{phrases utiles seulement en programmation extérieure}
	phrSupprimer:P:='Suppress #1';
	phrAutoriserAcces:P:='Allow access to #1';
	phrDeproteger:P:='Unprotect #1';
	phrDebloquer:P:='Unblock #1';
	phrRenommer:P:='Rename #1: #2';
	phrAffecterVariableNumerique:P:='Affect free numeric variable #1, value: #2';
	phrAffecterPointSurPoint:P:='Affect free point #1, value: #2';
	phrAffecterPointparCoordonnees:P:='Affect free point #1, coordinates: (#2,#3,#4) in coordinate system #5';
	phrHistorique:P:='History';
	phrAutoriserPiloter:P:='Allow piloting #1';
	phrModeTrace:P:='Trace mode';
	phrModeTraceALaDemande:P:='Trace-demand mode';
	phrSortirModeTrace:P:='Exiting trace mode';
	phrAnnulerAnnuler:P:='Redo';
	phrAnnuler:P:='Undo';
	phrExecuterCommande:P:='Execute #1 time(s) the command(s) associated with key #2';
 	phrExecuterCommandeNom :P:='Execute #1 time(s) the command(s) #2';
	phrImportationActive:P:='Active import';
	phrImportationInactive:P:='Inactive import';
	phrChangementDeCadrageAutorise:P:='Allow framing';
	phrDessiner:P:='Draw #1';
	phrGommer:P:='Undraw #1';
	phrAutoriserOptions:P:='Allow options: #1';
	phrMettrePlanDeFace:P:='Front view of plane #1 in #2 steps';
	phrNePlusIsolerUnPlan:P:='No more isolate a plane';
	phrProjectionOrthogonale:P:='Orthogonal projection';
	phrModeOpaque:P:='Opaque mode';
	phrRepereRxyzNonAffiche:P:='Hide coordinate system Rxyz';
	phrPasDeRotationClavier:P:='Step for rotation using keybord (degrees): #1';
	phrPlanDeFaceNonMaintenuDeFace:P:='Stop maintaining front plane';
	phrModeOpaqueAvecPointille:P:='Dotted';
	phrNomDesPointsAffiches:P:='Names of points displayed';
	phrExportationAutorisee:P:='Allow export';
	phrTempsActif:P:='Active timer';
	phrTempsInactif:P:='Inactive timer';
	phrChangementDeVueAutorise:P:='Allow view change';
	phrImportationRotationsActive:P:='Active importation of rotations for Rxyz';
	phrImportationRotationsInactive:P:='Inactive importation of rotations for Rxyz';
	phrExportationRotationsActive:P:='Active exportation of rotations for Rxyz';
	phrExportationRotationsInactive:P:='Inactive exportation of rotations for Rxyz';
  phrSupprimerAntecedents:P:='Suppress for #1 images of: #2';
  phrChangerDessin:P:='Change drawing of #1, particularities: #2';

{#pragma phrases pour fourniture de texte}
  phrTexteFigure:P:='Text of the figure';
  phrLigneCreation:P:='Creation phrase of #1';
  phrLigneCreationAuDelaDe:P:='Creation phrases after #1';
  phrDernierLibreBouge:P:='Name of the last moved free object';
	phrNomPilotableAuClavier:P:='Name of object piloted by keyboard';

	phrBisObjetDessinable:P:='Objet dessinable #1, particularités: #2';
	phrBisSphere:P:='#4 sphère de centre #2 et de rayon #3 (unité #1)';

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
	MotMarqueNonDessinee:P:='undrawed mark';
	MotNomNonDessine:P:='undrawed name';
	MotTirete:P:='dashed';
	MotTraitEpais:P:='thick drawing';
  MotNonGradue:P:='without graduation';
	MotChiffre:P:='with numeric marks';
	MotQuadrille:P:='with squaring';
  MotOpaque:P:='opaque';
	MothHorizontal:P:='horizontal hash';
	MothVertical:P:='vertical hash';
	MothDiagonal:P:='45°-hash';
	MothDiagonalInverse:P:='-45°-hash';
	MotNonDessine:P:='undrawn';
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
	MotRelatifUxyz:P:='/ Uxyz';
	MotEnBoucle:P:='loop piloting';
	MotRelatifRepereDroite:P:='/ coordinate system of the line';
	MotOuvert:P:='open';
	MotFerme:P:='closed';
	MotDessine:P:='drawn';
	MotPointsNonLies:P:='not linked points';
	MotPointsFins:P:='small points';
	MotMarqueFine:P:='small mark';
	MotMarqueEpaisse:P:='thick mark';
	motNomAuDessus:P:='name above';
	motNomAuDessous:P:='name below';
	motNomAdroite:P:='name at right';
	motNomAgauche:P:='name at left';
	motLargeurImage:P:='width of the picture';
	motUniteUxyz:P:='length unit Uxyz';
	MotNoirEtBlanc:P:='black and white';
	MotCouleur:P:='color';
	MotPoint:P:='point';
	MotDemiDroite:P:='ray';
	MotDroite:P:='line';
	MotSegment:P:='segment';
	MotCourbe:P:='curve';
	MotCercle:P:='circle';
	MotArc:P:='arc of circle';
	MotRepere:P:='coordinate system';
	MotNombreReel:P:='real number';
	Motvecteur:P:='vector';
	MotFonction:P:='function';
	MotTransformation:P:='transformation';
	MotPlan:P:='plane';
	MotPolygoneConvexe:P:='convex polygon';
  MotAffichage:P:='display';
  MotSphere:P:='sphere';
  MotCone:P:='cone';
  MotAvec:P:='with';
  MotSans:P:='witout';
  MotTroncDeCone:P:='furstum of cone';
  MotCylindre:P:='cylinder';
  MotPolyedreConvexe:P:='convex polyhedron';
  MotSuite:P:='sequence';
  MotMain:P:='hand';
	MotUniteDeLongueur:P:='length unit';
	MotCommande:P:='command';
	MotFonctionA2Variables:P:='2-variables function';
	MotFonctionA3Variables:P:='3-variables function';
	MotPatronPolyedre:P:='development of polyhedron';
  MotCalotteSpherique:P:='calotte sphérique';{PS actuellement inutilisé}
  MotVectoriseCouleur:P:='vectorised - colour';{type de copie :}
  MotVectoriseNoirEtBlanc:P:='vectorised - black and white';{type de copie :}
  MotPointParPointCouleur:P:='bitmap - colour';{type de copie :}
  MotPointLiePilote1:P:='level lines of the first parameter';
  MotPointLiePilote2:P:='level lines of the second parameter';
{
#pragma  *****************************************
#pragma  ***  TABLE DE CHAINES POUR LES MENUS  ***
#pragma  *****************************************
}
	cm_Creer:P:='&Create';
		cm_Point:P:='&Point';
			cm_PointMobile:P:='&Free point';
				cm_PointLibre:P:='&In space';
				cm_PointACoordonneesEntieres:P:='&With integer coordinates';
				cm_PointMobileSurSegment:P:='On a &segment';
				cm_PointMobileSurdemiDroite:P:='On a &ray';
				cm_PointMobileSurDroite:P:='On a &line';
				cm_PointMobileSurCercle:P:='On a &circle';
				cm_PointMobileSurArc:P:='On an &arc';
				cm_PointaAbscisseEntiere:P:='Wi&th integer abscissa';
				cm_PointMobileDansPlan:P:='On a &plane';
				cm_pointLibreDansPolygone:P:='In a p&olygon';
				cm_pointLibreSurSphere:P:='On a sp&here';
			cm_pointRepere:P:='&Point by coordinate(s)';
				cm_pointRepereEspace:P:='In &space';
				cm_PointReperedansPlan:P:='On a &plane';
				cm_PointRepereSurDroite:P:='On a &line';
				cm_PointRepereSurDemiDroite:P:='On a &ray';
			cm_InterDroites:P:='&Intersection 2 lines';
			cm_interDroitePlan:P:='I&ntersection line-plane';
			cm_InterDroiteCercle:P:='In&tersection line-circle';{sous-menu dans les GPchaines}
 			cm_InterCercles:P:='Int&ersection 2 circles';{sous-menu dans les GPchaines}
			cm_InterDroiteSphere:P:='Inte&rsection line-sphere';
				cm_InterDroiteSphere2pts:P:='&2 points';
				cm_InterDroiteSphere1pt:P:='&Second point';
			cm_Milieu:P:='&Midpoint';
			cm_Centre:P:='&Center (various)';{sous-menu dans les GPchaines}
			cm_Barycentre:P:='&Barycenter';
			cm_Transformes:P:='Im&age point by';
				cm_ParPredefinie:P:='&Existing transformation';
				cm_ParSymetrieAxiale:P:='&Symmetry through a line';
				cm_ParSymetrieCentrale:P:='S&ymmetry through a point';
				cm_ParTranslation:P:='&Translation (vector)';
				cm_ParTranslationPointImage:P:='Trans&lation (point-image)';
				cm_parRotationAxeAngle:P:='&Rotation (axis-angle)';
				cm_ParHomRapport:P:='&Homothety (center-ratio)';
				cm_ParHomImage:P:='H&omothety (center-point-image)';
				cm_ParSymetriePlane:P:='Sy&mmetry through a plane';
				cm_ParProjectionOrthogonaleSurPlan:P:='Orthogo&nal projection on a plane';
				cm_ParProjectionOrthogonaleSurDroite:P:='Ortho&gonal projection on a line';
				cm_parProjectionSurPlanParallelementADroite :P:='&Projection on a plane with direction of';
{#pragma -----------------------------------------------------------}
		cm_Ligne:P:='&Line';
			cm_Droite:P:='Straight &line(s)';
				cm_Droites2pts:P:='&Through 2 points';
				cm_Parallele:P:='&Parallel';
				cm_droitePerpendiculaireAplan:P:='P&erpendicular to a plane';
				cm_droitePerpendiculaireAdroite:P:='Pe&rpendicular to a line';
				cm_droiteInterPlans:P:='Intersection of &2 planes';
				cm_Bissectrice:P:='&Bisector line';
				cm_DroiteImage:P:='&Image of a line';
				cm_DroiteVecteurDirecteur:P:='P&oint and vector';
				cm_DroiteAvecRepere:P:='&With a coordinate system';
        cm_droiteNommeeDeuxPoints:P:='&Named, by 2 points';
			cm_DemiDroite:P:='&Ray(s)';{sous-menu dans les GPchaines}
      cm_segment:P:='&Segment(s)';{sous-menu dans les GPchaines}
			cm_polygoneGE:P:='Convex &polygon';
				cm_PolygoneConvexeParSommets:P:='By &vertices';
				cm_sectionPlanPolyedre:P:='&Section of a polyhedron by a plane';
				cm_polygoneImage:P:='&Image of a polygon';
				cm_polygoneRegulier:P:='&Regular polygon';
				cm_polygoneEnveloppe:P:='Convex &hull';
			cm_Cercle:P:='&Circle';
				cm_CerPlanCentreRayon:P:='&By plane, center and radius';
				cm_cerAxePoint:P:='By &axis and a point';
				cm_CerPlancentrePoint:P:='B&y plane, center and a point';
				cm_CerCirconscrit:P:='&Circumcircle';
				cm_CerInscrit:P:='&Incircle';
				cm_interPlanSphere:P:='&Section of a sphere by a plane';
				cm_cercleInterSpheres:P:='I&ntersection of 2 spheres';
			cm_ArcAxeOrigineExtremite:P:='&Arc';
			cm_Courbe:P:='C&urve';
				cm_courbeParametree:P:='&Parametric';
				cm_CourbeLieu:P:='&Locus of a point';
				cm_grapheFonction:P:='&Graph of a function';
			cm_maillage:P:='&Meshing';
				cm_grapheFonctionA2variables:P:='&Graph of a 2-variables function';
				cm_lieuA2pilotes:P:='&Locus of a point with 2 pilots';
{#pragma -----------------------------------------------------------}
	cm_Plan:P:='&Plane';
		cm_PlanParallele:P:='&Parallel to a plane';
		cm_PlanPerpendiculaire:P:='P&erpendicular to a line';
		cm_PlanMediateur:P:='Pe&rpendicular bisector';
		cm_planEquation:P:='By an e&quation';
		cm_planRepere:P:='&With a coordinate system';
		cm_planParalleleA2droites:P:='P&arallel to 2 lines';
		cm_planNommeTroisPoints:P:='&Named, by 3 points';
		cm_planPointdroite:P:='&By a point and a line';
		cm_planDeuxDroites:P:='B&y 2 lines';
{#pragma -----------------------------------------------------------}
	cm_Transformation:P:='&Transformation';
		cm_SymetriePlane:P:='&Symmetry through a plane';
		cm_SymetrieAxiale:P:='S&ymmetry through a line';
		cm_SymetrieCentrale:P:='Sy&mmetry through a point';
		cm_Translation:P:='&Translation (vector)';
		cm_TranslationPointImage:P:='T&ranslation (point-image)';
		cm_RotAngleNum:P:='R&otation (axis-angle)';
		cm_RotAxePointImage:P:='Rot&ation (axis and 2 points)';
		cm_HomothetieDefinieParRapport:P:='&Homothety (center-ratio)';
		cm_HomothetieDefinieParImage:P:='Homoth&ety (center-point-image)';
		cm_Composee:P:='&Composition of 2 transformations';
{#pragma -----------------------------------------------------------}
		cm_Numerique:P:='&Numeric';
			cm_VariableEntiere:P:='Fr&ee integer variable in an interval';
			cm_VariableReelle:P:='&Free real variable in an interval';
			cm_VariableEntierelibre:P:='Free &integer variable';
			cm_VariableReelleLibre:P:='F&ree real variable';
			cm_CalculGeometrique:P:='&Geometric measurement';
				cm_CalRayonCercle:P:='&Radius of a circle';
				cm_CalAireTriangle:P:='&Area of a triangle';
				cm_CalDistancePointDroite:P:='&Distance point-line';
				cm_CalDistancePointPlan:P:='D&istance point-plane';
				cm_CalAireConvexe:P:='Ar&ea of a convex polygon';
				cm_CalAngleGeometrique:P:='&Geometric angle';
				cm_CalVolumeSolide:P:='&Volume of a solid';
				cm_CalAbscissePointSurDroite:P:='A&bscissa of a point on a line';
				cm_CalAbscissePointEspace:P:='&X-coordinate of a point in space';
				cm_CalOrdonneePointEspace:P:='&Y-coordinate of a point in space';
				cm_calCotePointEspace:P:='&Z-coordinate of a point in space';
				cm_CalAbscisseVecteur:P:='X-&coordinate of a vector';
				cm_CalOrdonneeVecteur:P:='Y-c&oordinate of a vector';
				cm_CalCoteVecteur:P:='Z-coordina&te of a vector';
				cm_perimetrePolygone:P:='&Perimeter of a polygon';
			cm_CalculAlgebrique:P:='&Algebraic calculation';
      cm_Fonction:P:='F&unction';{sous-menu dans les GPchaines}
			cm_suiteNonRecurrente:P:='&Non-recurrent sequence';
			cm_suiteRecurrenteDordre1:P:='Recurrent sequence of order &1';
			cm_suiteRecurrenteDordre2:P:='Recurrent sequence of order &2';
      cm_indicePremierNul:P:='Inde&x of the first null term of a sequence';
{#pragma -----------------------------------------------------------}
		cm_Repere:P:='&Coordinate system';
		cm_UniteDeLongueur:P:='&Length unit';
		cm_Vecteur:P:='&Vector';
			cm_Calculvectoriel:P:='&Vector expression';
			cm_VecteurRepere:P:='&By coordinates';
{#pragma -----------------------------------------------------------}
		cm_solide:P:='&Solid';
			cm_polyedre:P:='Convex &polyhedron';
				cm_polyedreConvexe:P:='By &vertices';
				cm_InterPolyedreDemiEspace:P:='&Intersection polyhedron/half-space';
				cm_InterPolyedres:P:='I&ntersection of 2 polyhedrons';
				cm_polyedreImage:P:='I&mage of a polyhedron';
				cm_prismeRegulier:P:='&Regular prism';
				cm_pyramideReguliere:P:='R&egular pyramid';
				cm_polyedreEnveloppe:P:='Convex &hull';
			cm_sphereCentreRayon:P:='&Sphere';
			cm_cylindreAxeRayon:P:='&Cylinder';
			cm_cone:P:='C&one';
			cm_troncDeCone:P:='&Frustum of a cone';
			cm_calotteSpherique:P:='Spherical c&ap';
			cm_patronPolyedre:P:='&Development of a polyhedron';
{#pragma -----------------------------------------------------------}
		cm_Affichage:P:='&Display';
			cm_F9ScalaireDejaDefini:P:='&Existing numeric variable';
			cm_affichageLongueurSegment:P:='&Length of a segment';
			cm_F9CoordonneesPoint:P:='&Coordinates of a point';
			cm_AffichageEquationPlan:P:='E&quation of a plane';
      cm_affichageTexte:P:='&Text';
{#pragma -----------------------------------------------------------}
		cm_Commande:P:='Co&mmand';
			cm_ComCreationIterative:P:='&Iterative creation';
			cm_ComDessin:P:='&Whole-drawing';
			cm_ComDessinParEtapes:P:='&Step-drawing';
			cm_ComTrace:P:='&Trace';
      cm_ComAffectation:P:='&Direct affectations';
      cm_ComPosition:P:='&Memorised affectations';
  		cm_ComAleatoire:P:='&Random affectations';
			cm_comChangementDeVue:P:='&Change of view';
				cm_ComVueMemorisee:P:='By &memory';
				cm_comPlanDeFace:P:='By &choice of a front plane';
				cm_comRotationRelative:P:='By &relative rotation';
				cm_comRotationAbsolue:P:='By &absolute rotation';
			cm_ComTraceALaDemande:P:='Tr&ace-demand';
			cm_ComSelection:P:='S&election for piloting with keyboard';
			cm_ComRepetition:P:='&Command repetition';
			cm_ComNettoyageTraces:P:='E&xiting trace mode';
			cm_comProjectionOblique:P:='&Oblique projection';
      cm_comTableauDeValeurs:P:='Table of &values';
{#pragma -----------------------------------------------------------}
	cm_Piloter:P:='&Piloting';{sous-menu dans les GPchaines}
{#pragma -----------------------------------------------------------}
	cm_Afficher:P:='&Showing';
		cm_SelectionTraces:P:='&Trace selection';
		cm_ModeTrace:P:='T&race mode (flip-flop)';
		cm_ModeTraceAlaDemande:P:='Tr&ace-demand mode (flip-flop)';
		cm_Rappel:P:='R&eminder (F2)';
		cm_Texte:P:='&Comments (F3)';
		cm_Lettres:P:='&Display the names of the points (maj N)';
		cm_SeparerLettres:P:='&Split the names of the points (maj S)';
		cm_OxyDessine:P:='D&isplay Rxyz coordinate system  (maj R)';
		cm_FilDeFer:P:='&Wire mode display';
		cm_PartiesCacheesEnPointille :P:='D&otted hidden parts';
		cm_ModeDeLoin:P:='T&hick drawing (flip-flop)';
		cm_ZoomIn:P:='&Larger (>)';
		cm_ZoomOut:P:='S&maller (<)';
		cm_vuePlanIsole:P:='Isolate &plane';
{#pragma -----------------------------------------------------------}
  cm_Divers:P:='O&ther';
		cm_Style:P:='&Drawing styles';
    cm_LimiteCadre:P:='&Clipping';
    cm_Decadrer:P:='&Unclipping';
    cm_ModifierDupliquer:P:='&Modify/Duplicate (Ctrl M)';
    cm_RepeteCommandeEnCours:P:='&Repeat (Ctrl B)';
    cm_RetraitObjet:P:='&Suppress';
    cm_Renommer:P:='R&ename';
    cm_Historique:P:='&History';
    cm_Filtrer:P:='&Filter';{sous-menu dans les GPchaines}
    cm_Proteger:P:='&Protect';
		cm_DeProteger:P:='U&nprotect';
    cm_ModifierMenus:P:='Mo&dify menus';
    cm_creerPrototype:P:='Cre&ate a prototype';
{#pragma -----------------------------------------------------------}
  cm_Editer:P:='&Edit';{sous-menu dans les GPchaines}
{#pragma -----------------------------------------------------------}
	cm_Vue:P:='&Views';
		cm_vueInitiale:P:='&Initial view (CTRL-F1)';
		cm_oyzDeFace:P:='&Standard view with oyz as front plane (F7)';
		cm_oxyDeFace:P:='S&tandard view with oxy as front plane (F8)';
		cm_ozxDeFace:P:='St&andard view with ozx as front plane (F9)';
		cm_planDeFace:P:='&View with another front plane';
		cm_planDeFaceMaintenu:P:='&Front plane maintained';
		cm_vuePrecedente:P:='&Precedent view (F11)';
		cm_vueSuivante:P:='&Next view (F12)';
		cm_projectionOblique:P:='&Oblique projection';
		cm_parametresProjection:P:='O&blique projection parameters';
{#pragma -----------------------------------------------------------}
  cm_Prototype:P:='&Object from prototype';

{************************************************************************
***  TABLE DE CHAINES POUR LES PHRASES D''INVITE ***}
	phrInvCote:P:='Z-coordinate:';
	phrInvPolyedreAntecedent:P:='Polyhedron (to be transformed):';
	phrInvPolyedreImage:P:='Image polyhedron :';
	phrInvNomDeLaCalotte:P:='Name of the spherical cap:';
	phrInvNomDuPerimetre:P:='Name of the perimeter:';
	phrInvPremiereSphere:P:='First sphere:';
	phrInvDeuxiemeSphere:P:='Second sphere:';
	phrInvPremierPlan:P:='First plane:';
	phrInvDeuxiemePlan:P:='Second plane:';
	phrInvPlanPassantPar:P:='Plane containing:';
	phrInvNomDuPlan:P:='Name of the plane:';
	phrInvDeuxiemePolyedre:P:='Second polyhedron:';
	phrInvPolygoneAntecedent:P:='Antecedent polygon:';
	phrInvPolygoneImage:P:='Image polygon:';
	phrInvVecteurDirecteur:P:='Directing vector:';
	phrInvTroisiemeVecteur:P:='Third vector:';
	phrInvNomDuPlanAvecRepere:P:='Plane (3 points or with coordinate system):';
	phrInvPlanAmettreDeFace:P:='Front plane:';
	phrInvNomIntersection:P:='Name of the intersection:';
	phrInvPremierPolyedre:P:='First polyhedron:';
	phrInvNomDuPolyedre:P:='Name of the polyhedron:';
	phrInvBornesPourLeDessin:P:='Limits for drawing:';
	phrInvEtPerpendiculaireAuPlan:P:='and perpendicular to the plane:';
	phrInvEtParalleleAuPlan:P:='and parallel to the plane:';
	phrInvExpressionDeLaCoteZ:P:='Expression of the Z-coordinate:';
	phrInvPointDuPremierDemiPlan:P:='Point in the first half-plane:';
	phrInvPointDuDeuxiemeDemiPlan:P:='Point in the second half-plane:';
	phrInvNomDuConvexe:P:='Name of the convex solid:';
	phrInvNomDeLaSphere:P:='Name of the sphere:';
	phrInvNomDuVolume:P:='Name of the volume:';
	phrInvNomDuSolide:P:='Name of the solid:';
	phrInvPlanFrontiere:P:='Boarding plane:';
	phrInvPointDuDemiEspace:P:='Point in the half-space:';
	phrInvNomDeLaCote:P:='Name of the coordinate:';
	phrInvVecteurAxial:P:='Axial vector:';
	phrInvAbscisseVersLavant:P:='X-coordinate (+ forwards):';
	phrInvOrdonneeVersLaDroite:P:='Y-coordinate (+ to right):';
	phrInvCoteVersLeHaut:P:='Z-coordinate (+ upwards):';
	phrInvNombreDetapes:P:='Number of steps (1 to 50):';
	phrInvCoefficientDouverture:P:='Opening coefficient (0 to 1):';
	phrInvNomDuPatron:P:='Name of the development:';
	phrInvSegmentAxial:P:='Axis (segment):';
	phrInvNomDuCylindre:P:='Name of the cylinder:';
  phrInvPlanTroisPoints:P:='Plane (3 points):';
	phrInvAbscisseDuProjete:P:='X-coordinate of the projection (-2 to 2):';
	phrInvOrdonneeDuProjete:P:='Y-coordinate of the projection (-2 to 2):';
	phrInvSommetDuCone:P:='Vertex of the cone:';
	phrInvCentreDeLaBase:P:='Center of the basis:';
	phrInvRayonDeLaBase:P:='Radius of the basis:';
	phrInvNomDuCone:P:='Name of the cone:';
	phrInvCentreDeLaBase1:P:='Center of the basis 1:';
	phrInvCentreDeLaBase2:P:='Center of the basis 2:';
	phrInvRayonDeLaBase1:P:='Radius of the basis 1:';
	phrInvRayonDeLaBase2:P:='Radius of the basis 2:';
	phrInvNomDuTroncDeCone:P:='Name of the frustum of cone:';
	phrInvNomDuPrisme:P:='Name of the prism:';
	phrInvNomDeLaPyramide:P:='Name of the pyramid:';
	phrInvUnSommetDeLaBase:P:='Name of a vertex of the basis:';
	phrInvListePourPolyedreEnveloppe:P:='List of the points, polygons or polyhedrons:';
	phrInvListePourPolygoneEnveloppe:P:='List of the points or polygons:';
	phrInvNombreDeValeurs:P:='Number of values:';
	phrInvBornesPourLaVariable1:P:='Limits for the variable 1:';
	phrInvBornesPourLaVariable2:P:='Limits for the variable 2:';
	phrInvNomDuPremierPilote :P:='Name of the first pilot:';
	phrInvNomDuSecondPilote:P:='Name of the second pilot:';
  phrInvNomDuLieu:P:='Name of the locus:';
  phrUniteUxyz:P:='length unit Uxyz';

{TABLE DE CHAINES POUR LES TITRES ET COMMENTAIRES}

{PHRASES TITRES POUR LES POINTS}
	BasePhrTit+cm_PointLibre:P:='Free point in space';
	BasePhrTit+cm_PointMobileDansPlan:P:='Free point in a plane';
	BasePhrTit+cm_PointLibreDansPolygone:P:='Free point in a polygon';
	BasePhrTit+cm_PointLibreSurSphere:P:='Free point on a sphere';

	BasePhrTit+cm_PointRepereEspace:P:='Point by coordinates in space';
	BasePhrTit+cm_PointReperedansPlan:P:='Point by coordinates in a plane';
	BasePhrTit+cm_PointRepereSurDroite:P:='Point by abscissa on a line';
	BasePhrTit+cm_PointRepereSurDemiDroite:P:='Point by abscissa on a ray';

	BasePhrTit+cm_InterDroitePlan:P:='Intersection of a line and a plane';
	BasePhrTit+cm_InterDroiteSphere2pts:P:='Intersection line-sphere (2 points)';
	BasePhrTit+cm_InterDroiteSphere1pt:P:='Intersection line-sphere (second point)';

	BasePhrTit+cm_ParSymetriePlane:P:='Images by symmetry through a plane';
	BasePhrTit+cm_ParRotationAxeAngle:P:='Images by rotation (axis-angle)';
	BasePhrTit+cm_ParProjectionOrthogonaleSurDroite:P:='Images by orthogonal projection on a line';
	BasePhrTit+cm_ParProjectionOrthogonaleSurPlan:P:='Images par orthogonal projection on a plane';
	BasePhrTit+cm_ParProjectionSurPlanParallelementADroite:P:='Images by projection on a plane with direction of a line';

{PHRASES TITRES POUR LES LIGNES}
	BasePhrTit+cm_Parallele:P:='Line parallel to a line';
	BasePhrTit+cm_DroitePerpendiculaireAdroite:P:='Line perpendicular to a line';
	BasePhrTit+cm_DroitePerpendiculaireAplan:P:='Line perpendicular to a plane';
	BasePhrTit+cm_DroiteInterPlans:P:='Intersection line of 2 planes';
	BasePhrTit+cm_DroiteVecteurDirecteur:P:='Line defined by point and vector';
	BasePhrTit+cm_CerPlanCentreRayon:P:='Circle defined by center, plane and radius';
	BasePhrTit+cm_CerAxePoint:P:='Circle defined by axis and a point';
	BasePhrTit+cm_CerPlanCentrePoint:P:='Circle defined by plane, center and a point';
	BasePhrTit+cm_InterPlanSphere:P:='Intersection of a sphere and a plane';
	BasePhrTit+cm_CercleInterSpheres:P:='Intersection of two spheres';
	BasePhrTit+cm_ArcAxeOrigineExtremite:P:='Arc of circle';
	BasePhrTit+cm_PolygoneConvexeParSommets:P:='Convex polygon defined by its vertices';
	BasePhrTit+cm_SectionPlanPolyedre:P:='Section of a polyhedron by a plane';
	BasePhrTit+cm_PolygoneImage:P:='Polygon image of a polygon';
	BasePhrTit+cm_PolygoneRegulier:P:='Regular polygon';
	BasePhrTit+cm_PolygoneEnveloppe:P:='Convex hull (polygon)';
	BasePhrTit+cm_grapheFonctionA2variables:P:='Graph of a 2-variables function';
	BasePhrTit+cm_lieuA2pilotes:P:='Locus of a point with 2 pilots';

{PHRASES TITRES POUR LES PLANS}
	BasePhrTit+cm_PlanParallele:P:='Parallel plane';
	BasePhrTit+cm_PlanPerpendiculaire:P:='Perpendicular plane';
	BasePhrTit+cm_PlanEquation:P:='Plane defined by an equation';
	BasePhrTit+cm_PlanRepere:P:='Plane with a coordinate system';
	BasePhrTit+cm_PlanMediateur:P:='Perpendicular bisector plane';
	BasePhrTit+cm_PlanParalleleA2droites:P:='Plane parallel to two lines';
	BasePhrTit+cm_PlanNommeTroisPoints:P:='Plane with a name, defined by 3 points';
	BasePhrTit+cm_PlanPointDroite:P:='Plane defined by a point and a line';
	BasePhrTit+cm_PlanDeuxDroites:P:='Plane defined by two lines';

{PHRASES TITRES POUR LES TRANSFORMATIONS}
	BasePhrTit+cm_SymetriePlane:P:='Symmetry through a plane';
	BasePhrTit+cm_RotAngleNum:P:='Rotation (axis-angle)';
	BasePhrTit+cm_RotAxePointImage:P:='Rotation (axis and 2 points)';

{PHRASES TITRES POUR LE NUMERIQUE}
	BasePhrTit+cm_CalDistancePointPlan:P:='Distance from a point to a plane';
	BasePhrTit+cm_CalVolumeSolide:P:='Volume of a solid';
	BasePhrTit+cm_CalAireConvexe:P:='Area of a convex solid';
	BasePhrTit+cm_CalAbscissePointEspace:P:='X-coordinate of a point in space';
	BasePhrTit+cm_CalOrdonneePointEspace:P:='Y-coordinate of a point in space';
	BasePhrTit+cm_CalCotePointEspace:P:='Z-coordinate of a point in space';
	BasePhrTit+cm_CalCoteVecteur:P:='Z-coordinate of a vector';
	BasePhrTit+cm_PerimetrePolygone:P:='Perimeter of a polygon';

{PHRASES TITRES POUR LES SOLIDES}
	BasePhrTit+cm_PolyedreConvexe:P:='Convex polyhedron';
	BasePhrTit+cm_InterPolyedreDemiEspace:P:='Intersection polyhedron/half-space';
	BasePhrTit+cm_PolyedreImage:P:='Image of a polyhedron';
	BasePhrTit+cm_InterPolyedres:P:='Intersection of two polyhedrons';
	BasePhrTit+cm_SphereCentreRayon:P:='Sphere defined by center and radius';
	BasePhrTit+cm_PatronPolyedre:P:='Development of a polyhedron';
	BasePhrTit+cm_CylindreAxeRayon:P:='Cylinder defined by axis and radius';
	BasePhrTit+cm_Cone:P:='Cone defined by vertex and basis';
	BasePhrTit+cm_TroncDeCone:P:='Furstum of cone defined by the radii and centers of the two basis';
	BasePhrTit+cm_CalotteSpherique:P:='Intersection sphere/half-space';
	BasePhrTit+cm_PrismeRegulier:P:='Regular prism';
	BasePhrTit+cm_PyramideReguliere:P:='Regular pyramid';
	BasePhrTit+cm_PolyedreEnveloppe:P:='Polyhedral convex hull';

{PHRASES TITRES POUR LES AFFICHAGES}
	BasePhrTit+cm_AffichageEquationPlan:P:='Display of an equation of a plane';

{PHRASES TITRES POUR LES COMMANDES}
	BasePhrTit+cm_ComVueMemorisee:P:='Command for saving a view';
	BasePhrTit+cm_ComPlanDeFace:P:='Command for a front plane';
	BasePhrTit+cm_ComRotationRelative:P:='Command for relative rotation of the picture';
	BasePhrTit+cm_ComRotationAbsolue:P:='Command for absolute rotation of the picture';
	BasePhrTit+cm_ComProjectionOblique:P:='Command for oblique projection';

{PHRASES TITRES POUR LES AUTRES MENUS}
	BasePhrTit+cm_LimiteCadre:P:='Clip some drawing inside a convex';
	BasePhrTit+cm_ParametresProjection:P:='Parameters for oblique projection';
	BasePhrTit+cm_PlanDeFace:P:='Choosing the front plane';
	BasePhrTit+cm_VuePlanIsole:P:='Isolate a plane';

{^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^}
{PHRASES DE TEST}
	phrTestExistenceDeGenre:P:='Test: existence of an object #1 genus #2';
	phrTestExistenceAvecAntecedents:P:='Test: existence of an object #1 with #2 as antecedent';
  phrTestExistenceValeurEgaleA:P:='Test: existence of an object whose value is the value of #1';
  phrTestExistenceValeurEgaleAPrecision:P:='Test: existence of an object whose value is the value of #1 (tolerance: #2)';
  phrTestExistenceEgaleA:P:='Test: existence of an object equal to #1';
  phrTestExistenceEgaleAPrecision:P:='Test: existence of an object equal to #1 (tolerance: #2)';
	phrTestExistenceAvecCode:P:='Test: existence of an object #1, #2';
	phrTestExistence:P:='Test: existence of an object #1';
  phrTestMemesAntecedentsDirects:P:='Test: #1 and #2 have the same direct antecedents';
  phrTestEgaliteDesValeursDesFonctions:P:='Test: equality of the values of the functions #1 and #2 on #3,#4';
	phrTestEgaliteDesValeursDesFonctionsPrecision:P:='Test: equality of the values of the functions #1 and #2 on #3,#4 (tolerance: #5)';
	phrTestEgaliteDesFonctions:P:='Test: equality of the functions #1 and #2 on #3,#4';
	phrTestEgaliteDesFonctionsPrecision:P:='Test: equality of the functions #1 and #2 on #3,#4 (tolerance: #5)';
  phrTestEgaliteDesValeursDesSuitesPrecision:P:='Test: equality of the values of the sequences #1 and #2 on #3,#4 (tolerance: #5)';
  phrTestEgaliteDesValeursDesSuites:P:='Test: equality of the values of the sequences #1 and #2 on #3,#4';
  phrTestEgaliteDesSuitesPrecision:P:='Test: equality of the sequences #1 and #2 on #3,#4 (tolerance: #5)';
  phrTestEgaliteDesSuites:P:='Test: equality of the sequences #1 and #2 on #3,#4';
	phrTestEgaliteDesValeursPrecision:P:='Test: equality of the values of #1 and #2 (tolerance: #3)';
	phrTestEgaliteDesValeurs:P:='Test: equality of values of #1 and #2';
	phrTestEgaliteDesObjetsPrecision:P:='Test: equality of #1 and #2 (tolerance: #3)';
	phrTestEgaliteDesObjets:P:='Test: equality of #1 and #2';
  phrTestOrdreCroissantDesValeursDesNombres:P:='Test: value of #1 smaller than value of #2';
  phrTestOrdreCroissantDesNombres:P:='Test: #1 smaller than #2';
	phrTestValeurDuPointSurValeurDe:P:='Test: value of point #1 on value of #2';
	phrTestValeurDuPointSurValeurDePrecision:P:='Test: value of point #1 on value of #2 (tolerance: #3)';
	phrTestPointSur:P:='Test: point #1 on #2';
	phrTestPointSurPrecision:P:='Test: point #1 on #2 (tolerance: #3)';
	phrTestParallelismeDesValeursDesDroites:P:='Test: parallelism of values of lines #1 and #2';
	phrTestParallelismeDesValeursDesDroitesPrecision:P:='Test: parallelism of values of lines #1 and #2 (tolerance: #3)';
	phrTestParallelismeDesDroites:P:='Test: parallelism of lines #1 and #2';
	phrTestParallelismeDesDroitesPrecision:P:='Test: parallelism of lines #1 and #2 (tolerance: #3)';
	phrTestOrthogonaliteDesValeursDesDroites:P:='Test: orthogonality of values of lines #1 and #2';
	phrTestOrthogonaliteDesValeursDesDroitesPrecision:P:='Test: orthogonality of values of lines #1 and #2 (tolerance: #3)';
	phrTestOrthogonaliteDesDroites:P:='Test: orthogonality lines #1 and #2';
	phrTestOrthogonaliteDesDroitesPrecision:P:='Test: orthogonality lines #1 and #2 (tolerance: #3)';
	phrTestCoplanariteDesValeursDesDroitesPrecision:P:='Test: coplanarity of values of lines #1 and #2 (tolerance: #3)';
	phrTestCoplanariteDesValeursDesDroites:P:='Test: coplanarity of values of lines #1 and #2';
	phrTestCoplanariteDesDroitesPrecision:P:='Test: coplanarity of lines #1 and #2 (tolerance: #3)';
	phrTestCoplanariteDesDroites:P:='Test: coplanarity of lines #1 and #2';
  phrTestValeursDesDroitesSecantesPrecision:P:='Test: values of lines #1 and #2 intersect (tolerance: #3)';
  phrTestValeursDesDroitesSecantes:P:='Test: values of lines #1 and #2 intersect';
  phrTestDroitesSecantesPrecision:P:='Test: lines #1 and #2 intersect (tolerance: #3)';
  phrTestDroitesSecantes:P:='Test: lines #1 and #2 intersect';
  phrTestValeurDeDroiteDansValeurDePlan:P:='Test: value of line #1 in value of plane #2';
  phrTestValeurDeDroiteDansValeurDePlanPrecision:P:='Test: value of line #1 in value of plane #2 (tolerance: #3)';
  phrTestDroiteDansPlan:P:='Test: line #1 in plane #2';
  phrTestDroiteDansPlanPrecision:P:='Test: line #1 in plane #2 (tolerance: #3)';
  phrTestValeurDeDroiteParalleleAValeurDePlan:P:='Test: value of line #1 parallel to value of plane #2';
  phrTestValeurDeDroiteParalleleAValeurDePlanPrecision:P:='Test: value of line #1 parallel to value of plane #2 (tolerance: #3)';
  phrTestDroiteParalleleAPlanPrecision:P:='Test: line #1 parallel to plane #2 (tolerance: #3)';
  phrTestDroiteParalleleAPlan:P:='Test: line #1 parallel to plane #2';
  phrTestValeurDeDroitePerpendiculaireAValeurDePlan:P:='Test: value of line #1 perpendicular to value of plane #2';
  phrTestValeurDeDroitePerpendiculaireAValeurDePlanPrecision:P:='Test: value of line #1 perpendicular to value of plane #2 (tolerance: #3)';
  phrTestDroitePerpendiculaireAPlan:P:='Test: line #1 perpendicular to plane #2';
	phrTestDroitePerpendiculaireAPlanPrecision:P:='Test: line #1 perpendicular to plane #2 (tolerance: #3)';
  phrTestParallelismeDesValeursDesPlans:P:='Test: parallelism of values of planes #1 and #2';
  phrTestParallelismeDesValeursDesPlansPrecision:P:='Test: parallelism of values of planes #1 and #2 (tolerance: #3)';
  phrTestParallelismeDesPlans:P:='Test: parallelism planes #1 and #2';
  phrTestParallelismeDesPlansPrecision:P:='Test: parallelism planes #1 and #2 (tolerance: #3)';
  phrTestObjetAAntecedentsVariables:P:='Test: #1 has some variable antecedents';
  phrTestObjetVariable:P:='Test: #1 variable';
  phrTestValeurDuCercleDansValeurDuPlanPrecision:P:='Test: value of circle #1 in value of plane #2 (tolerance: #3)';
  phrTestValeurDuCercleDansValeurDuPlan:P:='Test: value of circle #1 in value of plane #2';
  phrTestCercleDansPlanPrecision:P:='Test: circle #1 in plane #2 (tolerance: #3)';
  phrTestCercleDansPlan:P:='Test: circle #1 in plane #2';
  phrTestValeurDuCercleSurValeurDeSpherePrecision:P:='Test: value of circle #1 on value of sphere #2 (tolerance: #3)';
	phrTestValeurDuCercleSurValeurDeSphere:P:='Test: value of circle #1 on value of sphere #2';
  phrTestCercleSurSpherePrecision:P:='Test: circle #1 on sphere #2 (tolerance: #3)';
  phrTestCercleSurSphere:P:='Test: circle #1 on sphere #2';
  phrTestValeurDuPolygoneInclusDansValeurDuPolygonePrecision:P:='Test: vertices of value of polygon #1 in set of vertices of value of polygon #2 (tolerance: #3)';
  phrTestValeurDuPolygoneInclusDansValeurDuPolygone:P:='Test: vertices of value of polygon #1 in set of vertices of value of polygon #22';
  phrTestPolygoneInclusDansPolygonePrecision:P:='Test: vertices of polygon #1 in set of vertices of polygon #2 (tolerance: #3)';
  phrTestPolygoneInclusDansPolygone:P:='Test: vertices of polygon #1 in set of vertices of polygon #2';
  phrTestExpressionAlgebrique:P:='Test: #1 is an algebraic expression';
  phrTestExpressionVectorielle:P:='Test: #1 is a vectorial expression';

{PHRASES CODES POUR LES POINTS}
  BasePhrCode+cm_PointLibre:P:='free point in space';
	BasePhrCode+cm_PointMobileDansPlan:P:='free point in a plane';
	BasePhrCode+cm_PointLibreDansPolygone:P:='free point inside a polygon';
  BasePhrCode+cm_PointLibreSurSphere:P:='free point on a sphere';
	BasePhrCode+cm_PointRepereEspace:P:='point by coordinates in space';
	BasePhrCode+cm_PointReperedansPlan:P:='point by coordinates in a plane';
	BasePhrCode+cm_InterDroitePlan:P:='intersection of a line and a plane';
	BasePhrCode+cm_InterDroiteSphere2pts:P:='intersection line-sphere (2 points)';
	BasePhrCode+cm_InterDroiteSphere1pt:P:='intersection line-sphere (second point)';
	BasePhrCode+cm_ParSymetrieAxiale:P:='image by symmetry through a line';
	BasePhrCode+cm_ParSymetrieCentrale:P:='image by symmetry through a point';
 	BasePhrCode+cm_ParSymetriePlane:P:='image by symmetry through a plane';
	BasePhrCode+cm_ParRotationAxeAngle:P:='image by rotation (axis-angle)';
 	BasePhrCode+cm_ParProjectionOrthogonaleSurPlan:P:='image by orthogonal projection on a plane';
	BasePhrCode+cm_ParProjectionSurPlanParallelementADroite:P:='image by projection on a line with direction of a line';
{PHRASES CODES POUR LES LIGNES}
	BasePhrCode+cm_Parallele:P:='line parallel to a line';
	BasePhrCode+cm_Perpendiculaire:P:='line perpendicular to a line';
	BasePhrCode+cm_DroitePerpendiculaireAplan:P:='line perpendicular to a plane';
	BasePhrCode+cm_DroiteInterPlans:P:='intersection line of 2 planes';
 	BasePhrCode+cm_DroiteVecteurDirecteur:P:='line defined by point and vector';
	BasePhrCode+cm_CerPlanCentreRayon:P:='circle defined by center, plane and radius';
	BasePhrCode+cm_CerAxePoint:P:='circle defined by axis and a point';
	BasePhrCode+cm_CerPlanCentrePoint:P:='circle defined by plane, center and a point';
	BasePhrCode+cm_InterPlanSphere:P:='intersection of a sphere and a plane';
	BasePhrCode+cm_CercleInterSpheres:P:='intersection of two spheres';
	BasePhrCode+cm_ArcAxeOrigineExtremite:P:='arc of circle';
	BasePhrCode+cm_PolygoneConvexeParSommets:P:='convex polygon defined by its vertices';
	BasePhrCode+cm_SectionPlanPolyedre:P:='section of a polyhedron by a plane';
	BasePhrCode+cm_PolygoneImage:P:='polygon image of a polygon';
	BasePhrCode+cm_PolygoneRegulier:P:='regular polygon';
	BasePhrCode+cm_PolygoneEnveloppe:P:='convex hull (polygon)';
{PHRASES CODES POUR LES PLANS}
	BasePhrCode+cm_PlanParallele:P:='parallel plane';
	BasePhrCode+cm_PlanPerpendiculaire:P:='perpendicular plane';
	BasePhrCode+cm_PlanEquation:P:='plane defined by an equation';
	BasePhrCode+cm_PlanRepere:P:='plane with a coordinate system';
	BasePhrCode+cm_PlanMediateur:P:='perpendicular bisector plane';
	BasePhrCode+cm_PlanParalleleA2droites:P:='plane parallel to two lines';
	BasePhrCode+cm_PlanNommeTroisPoints:P:='plane with a name, defined by 3 points';
	BasePhrCode+cm_PlanPointDroite:P:='plane defined by a point and a line';
	BasePhrCode+cm_PlanDeuxDroites:P:='plane defined by two lines';
{PHRASES CODES POUR LES TRANSFORMATIONS}
	BasePhrCode+cm_SymetriePlane:P:='symmetry through a plane';
	BasePhrCode+cm_RotAngleNum:P:='rotation (axis-angle)';
	BasePhrCode+cm_RotAxePointImage:P:='rotation (axis and 2 points)';
{PHRASES CODES POUR LE NUMERIQUE}
	BasePhrCode+cm_CalDistancePointPlan:P:='distance from a point to a plane';
	BasePhrCode+cm_CalVolumeSolide:P:='volume of a solid';
	BasePhrCode+cm_CalAireConvexe:P:='area of a convex solid';
	BasePhrCode+cm_CalAbscissePointEspace:P:='X-coordinate of a point in space';
	BasePhrCode+cm_CalOrdonneePointEspace:P:='Y-coordinate of a point in space';
	BasePhrCode+cm_CalCotePointEspace:P:='Z-coordinate of a point in space';
	BasePhrCode+cm_CalCoteVecteur:P:='Z-coordinate of a vector';
	BasePhrCode+cm_PerimetrePolygone:P:='perimeter of a polygon';
{PHRASES CODES POUR LES SOLIDES}
	BasePhrCode+cm_PolyedreConvexe:P:='convex polyhedron';
	BasePhrCode+cm_InterPolyedreDemiEspace:P:='intersection polyhedron/half-space';
	BasePhrCode+cm_PolyedreImage:P:='image of a polyhedron';
	BasePhrCode+cm_InterPolyedres:P:='intersection of two polyhedrons';
	BasePhrCode+cm_SphereCentreRayon:P:='sphere defined by center and radius';
	BasePhrCode+cm_PatronPolyedre:P:='development of a polyhedron';
	BasePhrCode+cm_CylindreAxeRayon:P:='cylinder defined by axis and radius';
	BasePhrCode+cm_Cone:P:='cone defined by vertex and basis';
	BasePhrCode+cm_TroncDeCone:P:='furstum of cone defined by the radii and centers of the two basis';
	BasePhrCode+cm_CalotteSpherique:P:='intersection sphere/half-space';
	BasePhrCode+cm_PrismeRegulier:P:='regular prism';
	BasePhrCode+cm_PyramideReguliere:P:='regular pyramid';
	BasePhrCode+cm_PolyedreEnveloppe:P:='polyhedral convex hull';
{PHRASES CODES POUR LES AFFICHAGES}
	BasePhrCode+cm_AffichageEquationPlan:P:='display of an equation of a plane';
{PHRASES CODES POUR LES COMMANDES}
	BasePhrCode+cm_ComVueMemorisee:P:='command for saving a view';
	BasePhrCode+cm_ComPlanDeFace:P:='command for a front plane';
	BasePhrCode+cm_ComRotationRelative:P:='command for relative rotation of the picture';
	BasePhrCode+cm_ComRotationAbsolue:P:='command for absolute rotation of the picture';
	BasePhrCode+cm_ComProjectionOblique:P:='command for oblique projection';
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
 else P:=GPphraseDeNumero(numeroPhrase);
 END {du case NumeroPhrase of};
 Result:=P;
end;
end.

