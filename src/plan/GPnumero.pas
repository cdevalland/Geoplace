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
{version du 03-04-2004}
Unit GpNumero;
Interface
uses GCConst,GPconst,GPensCm;

procedure infosSelonCode
	(codeObjet:word;var NbAN,NbCR,NbEX,genre:byte;var phrRap:word);
function NbAnSelonCode(codeObjet:word):byte;
function NbEXselonCode(codeObjet:word):byte;
function NbCRselonCode(codeObjet:word):byte;
function genreSelonCode(codeObjet:word):byte;
function numeroPhrRap(codeObjet:word;ULenPlus:boolean):word;{renvoie 0 si code inconnu}
function codeObjetDePhrRap(numeroPhraseRappel:word):byte;{idem}
function numeroMotGenre(genre:byte):word;
{------------}
implementation

procedure infosSelonCode
	(codeObjet:word;var NbAN,NbCR,NbEX,genre:byte;var phrRap:word);
begin case codeObjet of
{points libres}
cm_PointLibre:begin phrRap:=phrRapPointLibre;
	NbCR:=3;NbAN:=0;NbEX:=1;genre:=ge_point;end;
cm_PointACoordonneesEntieres:begin phrRap:=phrRapPointACoordEntieres;
	NbCR:=5;NbAN:=1;NbEX:=1;genre:=ge_point;end;
cm_PointDansCadre:begin phrRap:=phrRapPointMobileDansCadre;
	NbCR:=5;NbAN:=1;NbEX:=1;genre:=ge_point;end;
cm_PointMobileSurSegment:begin phrRap:=phrRapPointMobileSurSegment;
	NbCR:=4;NbAN:=2;NbEX:=1;genre:=ge_point;end;
cm_PointMobileSurDemiDroite:begin phrRap:=phrRapPointMobileSurDemiDroite;
	NbCR:=4;NbAN:=2;NbEX:=1;genre:=ge_point;end;
cm_PointMobileSurDroite:begin phrRap:=phrRapPointMobileSurDroite;
	NbCR:=4;NbAN:=2;NbEX:=1;genre:=ge_point;end;
cm_PointMobileSurCercle:begin phrRap:=phrRapPointMobileSurCercle;
	NbCR:=4;NbAN:=1;NbEX:=1;genre:=ge_point;end;
cm_PointMobileSurArc:begin phrRap:=phrRapPointMobileSurArc;
	NbCR:=4;NbAN:=1;NbEX:=1;genre:=ge_point;end;
cm_PointaAbscisseEntiere:begin phrRap:=phrRapPointaAbscisseEntiere;
	NbCR:=4;NbAN:=2;NbEX:=1;genre:=ge_point;end;
{points repérés}
cm_PointRepereDansPlan:begin phrRap:=phrRapPointReperePlan;
	NbCR:=4;NbAN:=1;NbEX:=2;genre:=ge_point;end;
cm_PointRepereSurDroite:begin phrRap:=phrRapPointRepereDroite;
	NbCR:=3;NbAN:=2;NbEX:=1;genre:=ge_point;end;
cm_PointRepereSurDemiDroite:begin phrRap:=phrRapPointSurDemiDroite;
	NbCR:=3;NbAN:=2;NbEX:=1;genre:=ge_point;end;
cm_PointRepereSurCercle:begin phrRap:=phrRapPointRepereSurCercle;
	NbCR:=3;NbAN:=1;NbEX:=1;genre:=ge_point;end;
{intersections}
cm_InterDroites:begin phrRap:=phrRapPointInterDroites;
	NbCR:=2;NbAN:=4;NbEX:=0;genre:=ge_point;end;
cm_InterDC2pts:begin phrRap:=phrRapUnPointInterDroiteCercle;
	NbCR:=2;NbAN:=3;NbEX:=0;genre:=ge_point;end;
cm_InterDC1pt:begin phrRap:=phrRapPointInterDroiteCercleAutre;
	NbCR:=2;NbAN:=4;NbEX:=0;genre:=ge_point;end;
cm_InterCC2pts:begin phrRap:=phrRapUnPointInterDeuxCercles;
	NbCR:=2;NbAN:=2;NbEX:=0;genre:=ge_point;end;
cm_InterCC1pt:begin phrRap:=phrRapPointInterDeuxCerclesAutre;
	NbCR:=2;NbAN:=3;NbEX:=0;genre:=ge_point;end;
{milieu, centres, barycentres}
cm_Milieu:begin phrRap:=phrRapMilieu;
	NbCR:=2;NbAN:=2;NbEX:=0;genre:=ge_point;end;
cm_CentreDeGravite:begin phrRap:=phrRapCentreDeGravite;
	NbCR:=2;NbAN:=3;NbEX:=0;genre:=ge_point;end;
cm_CentreCercleInscrit:begin phrRap:=phrRapCentreDuCercleInscrit;
	NbCR:=2;NbAN:=3;NbEX:=0;genre:=ge_point;end;
cm_CentreCercleCirconscrit:begin phrRap:=phrRapCentreDuCercleCirconscrit;
	NbCR:=2;NbAN:=3;NbEX:=0;genre:=ge_point;end;
cm_Orthocentre:begin phrRap:=phrRapOrthocentre;
	NbCR:=2;NbAN:=3;NbEX:=0;genre:=ge_point;end;
cm_CentreCerclePredefini:begin phrRap:=phrRapCentreCercle;
	NbCR:=2;NbAN:=1;NbEX:=0;genre:=ge_point;end;
cm_Barycentre:begin phrRap:=phrRapBarycentre;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_point;end;
{points transformés}
cm_ParTranslation:begin phrRap:=phrRapPointImageParTranslation;
	NbCR:=4;NbAN:=1;NbEX:=1;genre:=ge_point;end;
cm_ParSymetrieAxiale:begin phrRap:=phrRapPointImageParSymetrieAxiale;
	NbCR:=2;NbAN:=3;NbEX:=0;genre:=ge_point;end;
cm_ParSymetrieCentrale:begin phrRap:=phrRapPointImageParSymetrieCentrale;
	NbCR:=2;NbAN:=2;NbEX:=0;genre:=ge_point;end;
cm_ParHomImage:begin phrRap:=phrRapPointImageParHomothetieDonneePar2Points;
	NbCR:=2;NbAN:=4;NbEX:=0;genre:=ge_point;end;
cm_ParHomRapport:begin phrRap:=phrRapPointImageParHomothetieDeRapportDonne;
	NbCR:=3;NbAN:=2;NbEX:=1;genre:=ge_point;end;
cm_ParProjection:begin phrRap:=phrRapPointImageParProjectionOrthogonale;
	NbCR:=2;NbAN:=3;NbEX:=0;genre:=ge_point;end;
cm_ParRotAngleNum:begin phrRap:=phrRapPointImageParRotationAngleMesure;
	NbCR:=3;NbAN:=2;NbEX:=1;genre:=ge_point;end;
cm_ParRotAngle3pt:begin 	phrRap:=phrRapPointImageParRotationAngleTroisPoints;
	NbCR:=2;NbAN:=5;NbEX:=0;genre:=ge_point;end;
cm_ParSimilitudeCentreAngleRapport:begin phrRap:=phrRapParSimilitudeCentreAngleRapport;
	NbCR:=4;NbAN:=2;NbEX:=2;genre:=ge_point;end;
cm_ParSimilitudeCentrePointImage:begin phrRap:=phrRapParSimilitudeCentrePointImage;
	NbCR:=2;NbAN:=4;NbEX:=0;genre:=ge_point;end;
cm_ParPredefinie:begin phrRap:=phrRapPointImageParTransformationPredefinie;
	NbCR:=2;NbAN:=2;NbEX:=0;genre:=ge_point;end;
cm_ParTranslationPointImage:begin phrRap:=phrRapParTranslationPointImage;
	NbCR:=2;NbAN:=3;NbEX:=0;genre:=ge_point;end;
cm_ParProjectionSurDroiteParallelementADroite:begin
  phrRap:=phrRapParProjectionSurDroiteParallelementADroite;
	NbCR:=2;NbAN:=5;NbEX:=0;genre:=ge_point;end;
{segment, demi-droite, droite}
cm_Segments:begin phrRap:=phrRapSegment;
	NbCR:=4;NbAN:=2;NbEX:=0;genre:=ge_segment;end;
cm_SegmentNomme:begin phrRap:=phrRapSegmentNomme;
	NbCR:=4;NbAN:=2;NbEX:=0;genre:=ge_segment;end;
cm_DemiDroites:begin phrRap:=phrRapDemiDroite;
	NbCR:=4;NbAN:=2;NbEX:=0;genre:=ge_demiDroite;end;
cm_DemiDroiteNommee:begin phrRap:=phrRapDemiDroiteNommee;
	NbCR:=4;NbAN:=2;NbEX:=0;genre:=ge_demidroite;end;
cm_Droites2pts:begin phrRap:=phrRapDroite;
	NbCR:=4;NbAN:=2;NbEX:=0;genre:=ge_droite;end;
cm_Parallele:begin phrRap:=phrRapDroiteParallele;
	NbCR:=4;NbAN:=3;NbEX:=0;genre:=ge_droite;end;
cm_Perpendiculaire:begin phrRap:=phrRapDroitePerpendiculaire;
	NbCR:=4;NbAN:=3;NbEX:=0;genre:=ge_droite;end;
cm_Mediatrice:begin phrRap:=phrRapMediatrice;
	NbCR:=4;NbAN:=2;NbEX:=0;genre:=ge_droite;end;
cm_Bissectrice:begin phrRap:=phrRapBissectrice;
	NbCR:=4;NbAN:=3;NbEX:=0;genre:=ge_droite;end;
cm_DroiteImage:begin phrRap:=phrRapDroiteImage;
	NbCR:=4;NbAN:=3;NbEX:=0;genre:=ge_droite;end;
cm_DroitePtCoef:begin phrRap:=phrRapDroiteCoeffDirecteur;
	NbCR:=5;NbAN:=2;NbEX:=1;genre:=ge_droite;end;
cm_DroiteEquation:begin phrRap:=phrRapDroiteEquation;
	NbCR:=7;NbAN:=1;NbEX:=4;genre:=ge_droite;end;
cm_DroiteAvecRepere:begin phrRap:=phrRapDroiteAvecRepere;
	NbCR:=7;NbAN:=1;NbEX:=2;genre:=ge_droite;end;
cm_DroiteNommeeDeuxPoints:begin phrRap:=phrRapDroiteNommeeDeuxPoints;
	NbCR:=4;NbAN:=2;NbEX:=0;genre:=ge_droite;end;
{cercles, arcs}
cm_CerCentreRayon:begin phrRap:=phrRapCercleCentreRayon;
	NbCR:=4;NbAN:=1;NbEX:=1;genre:=ge_cercle;end;
cm_CerCentrePoint:begin phrRap:=phrRapCercleCentrePoint;
	NbCR:=3;NbAN:=2;NbEX:=0;genre:=ge_cercle;end;
cm_CerCirconscrit:begin phrRap:=phrRapCercleCirconscrit;
	NbCR:=3;NbAN:=3;NbEX:=0;genre:=ge_cercle;end;
cm_CerInscrit:begin phrRap:=phrRapCercleInscrit;
	NbCR:=3;NbAN:=3;NbEX:=0;genre:=ge_cercle;end;
cm_CerCentreTangente:begin phrRap:=phrRapCercleCentreTangente;
	NbCR:=3;NbAN:=3;NbEX:=0;genre:=ge_cercle;end;
cm_CerDiametre:begin phrRap:=phrRapCercleDiametre;
	NbCR:=3;NbAN:=2;NbEX:=0;genre:=ge_cercle;end;
cm_CerImage:begin phrRap:=phrRapCercleImage;
	NbCR:=3;NbAN:=2;NbEX:=0;genre:=ge_cercle;end;
cm_DemiCercle:begin phrRap:=phrRapArcDemiCercle;
	NbCR:=9;NbAN:=2;NbEX:=0;genre:=ge_arc;end;
cm_ArcDefiniParCercle:begin phrRap:=phrRapArcDefiniParCercle;
	NbCR:=9;NbAN:=3;NbEX:=0;genre:=ge_arc;end;
cm_ArcDefiniParCentre:begin phrRap:=phrRapArcDefiniParCentre;
	NbCR:=9;NbAN:=3;NbEX:=0;genre:=ge_arc;end;
{courbes}
cm_CourbeLieu:begin phrRap:=phrRapLieu;
	NbCR:=2;NbAN:=2;NbEX:=1;genre:=ge_courbe;end;
cm_CourbeGraphe:begin phrRap:=phrRapCourbeGraphe;
	NbCR:=4;NbAN:=2;NbEX:=3;genre:=ge_courbe;end;
cm_CourbeParametree:begin phrRap:=phrRapCourbeParametree;
	NbCR:=6;NbAN:=1;NbEX:=5;genre:=ge_courbe;end;
cm_Polaire:begin phrRap:=phrRapPolaire;
	NbCR:=5;NbAN:=1;NbEX:=4;genre:=ge_courbe;end;
cm_grapheFonction:begin phrRap:=phrRapGrapheExpression;
	NbCR:=5;NbAN:=1;NbEX:=4;genre:=ge_courbe;end;
cm_GrapheSuite:begin phrRap:=phrRapGrapheSuite;
	NbCR:=4;NbAN:=2;NbEX:=2;genre:=ge_courbe;end;
{rectangles, polygones}
cm_PolygoneParSommets:begin phrRap:=phrRapPolygoneDefiniParSommets;
	NbCR:=0;NbAN:=0{calculé plus tard};NbEX:=0;genre:=ge_polygone;end;
cm_PolygoneRegulier:begin phrRap:=phrRapPolygoneRegulier;
	NbCR:=1;NbAN:=2;NbEX:=1;genre:=ge_polygone;end;
cm_RectDiagonale:begin phrRap:=phrRapRectangleDonneParDiagonale;
	NbCR:=4;NbAN:=2;NbEX:=0;genre:=ge_rectangle;end;
cm_RectNumerique:begin phrRap:=phrRapRectangleDonneParCoordonnees;
	NbCR:=8;NbAN:=1;NbEX:=4;genre:=ge_rectangle;end;
{transformations}
cm_Translation:begin phrRap:=phrRapTranslation;
	NbCR:=6;NbAN:=0;NbEX:=1;genre:=ge_transformation;end;
cm_SymetrieAxiale:begin phrRap:=phrRapSymetrieAxiale;
	NbCR:=6;NbAN:=2;NbEX:=0;genre:=ge_transformation;end;
cm_SymetrieCentrale:begin phrRap:=phrRapSymetrieCentrale;
	NbCR:=6;NbAN:=1;NbEX:=0;genre:=ge_transformation;end;
cm_RotAngleNum:begin phrRap:=phrRapRotAngleNum;
	NbCR:=7;NbAN:=1;NbEX:=1;genre:=ge_transformation;end;
cm_RotAngle3pt:begin phrRap:=phrRapRotAngle3Points;
	NbCR:=6;NbAN:=4;NbEX:=0;genre:=ge_transformation;end;
cm_HomothetieDefinieParRapport:begin phrRap:=phrRapHomothetieDefinieParRapport;
	NbCR:=6;NbAN:=1;NbEX:=1;genre:=ge_transformation;end;
cm_HomothetieDefinieParImage:begin phrRap:=phrRapHomothetieDefinieParImage;
	NbCR:=6;NbAN:=3;NbEX:=0;genre:=ge_transformation;end;
cm_SimilitudeCentreAngleRapport:begin phrRap:=phrRapSimilitudeCentreAngleRapport;
	NbCR:=8;NbAN:=1;NbEX:=2;genre:=ge_transformation;end;
cm_SimilitudeCentrePointImage:begin phrRap:=phrRapSimilitudeCentrePointImage;
	NbCR:=6;NbAN:=3;NbEX:=0;genre:=ge_transformation;end;
cm_Composee:begin phrRap:=phrRapComposee;
	NbCR:=6;NbAN:=2;NbEX:=0;genre:=ge_transformation;end;
cm_TranslationPointImage:begin phrRap:=phrRapTranslationPointImage;
	NbCR:=6;NbAN:=2;NbEX:=0;genre:=ge_transformation;end;
{scalaires}
cm_VariableMuette:begin phrRap:=phrRapVariableMuette;
	NbCR:=1;NbAN:=0;NbEX:=0;genre:=ge_scalaire;end;
cm_VariableEntiere:begin phrRap:=phrRapVariableEntiere;
	NbCR:=5;NbAN:=0;NbEX:=3;genre:=ge_scalaire;end;
cm_VariableEntiereLibre:begin phrRap:=phrRapVariableEntiereLibre;
	NbCR:=2;NbAN:=0;NbEX:=1;genre:=ge_scalaire;end;
cm_VariableReelleLibre:begin phrRap:=phrRapVariableReelleLibre;
	NbCR:=2;NbAN:=0;NbEX:=1;genre:=ge_scalaire;end;
cm_VariableReelle:begin phrRap:=phrRapVariableReelle;
	NbCR:=5;NbAN:=0;NbEX:=3;genre:=ge_scalaire;end;
cm_CalLongueurSegment:begin phrRap:=phrRapCalLongueurSegment;
	NbCR:=1;NbAN:=2;NbEX:=0;genre:=ge_scalaire;end;
cm_CalRayonCercle:begin phrRap:=phrRapCalRayonCercle;
	NbCR:=1;NbAN:=1;NbEX:=0;genre:=ge_scalaire;end;
cm_CalAireTriangle:begin phrRap:=phrRapCalAireTriangle;
	NbCR:=1;NbAN:=3;NbEX:=0;genre:=ge_scalaire;end;
cm_CalCoefficientDirecteur:begin phrRap:=phrRapCalCoefficientDirecteur;
	NbCR:=1;NbAN:=3;NbEX:=0;genre:=ge_scalaire;end;
cm_CalDistancePointDroite:begin phrRap:=phrRapCalDistancePointDroite;
	NbCR:=1;NbAN:=3;NbEX:=0;genre:=ge_scalaire;end;
cm_CalProduitScalaire:begin phrRap:=phrRapCalProduitScalaire;
	NbCR:=5;NbAN:=0;NbEX:=2;genre:=ge_scalaire;end;
cm_CalAbscissePointSurDroite:begin phrRap:=phrRapCalAbscissePointSurDroite;
	NbCR:=1;NbAN:=3;NbEX:=0;genre:=ge_scalaire;end;
cm_CalAngleGeometrique:begin phrRap:=phrRapCalAngleGeometrique;
	NbCR:=1;NbAN:=3;NbEX:=0;genre:=ge_scalaire;end;
cm_CalAngleVecteurs:begin phrRap:=phrRapCalAngleVecteurs;
	NbCR:=5;NbAN:=0;NbEX:=2;genre:=ge_scalaire;end;
cm_CalAbscissePointDansPlan:begin phrRap:=phrRapCalAbscissePointouVecteur;
	NbCR:=1;NbAN:=2;NbEX:=0;genre:=ge_scalaire;end;
cm_CalOrdonneePointDansPlan:begin phrRap:=phrRapCalOrdonneePointOuVecteur;
	NbCR:=1;NbAN:=2;NbEX:=0;genre:=ge_scalaire;end;
cm_CalAbscisseVecteur:begin phrRap:=phrRapCalAbscissePointOuVecteur;
	NbCR:=3;NbAN:=1;NbEX:=1;genre:=ge_scalaire;end;
cm_CalOrdonneeVecteur:begin phrRap:=phrRapCalOrdonneePointOuVecteur;
	NbCR:=3;NbAN:=1;NbEX:=1;genre:=ge_scalaire;end;
cm_CalculAlgebrique:begin phrRap:=phrRapCalculAlgebrique;
	NbCR:=1;NbAN:=0;NbEX:=1;genre:=ge_scalaire;end;
cm_indicePremierNul:begin phrRap:=phrRapIndicePremierNul;
	NbCR:=1;NbAN:=1;NbEX:=0;genre:=ge_scalaire;end;
{cadres, repères, vecteurs, unités, fonctions, demi-plans, suites}
cm_Cadre:begin phrRap:=phrRapCadre;
	NbCR:=4;NbAN:=2;NbEX:=0;genre:=ge_cadre;end;
cm_Repere:begin phrRap:=phrRapRepere;
	NbCR:=12;NbAN:=1;NbEX:=4;genre:=ge_repere;end;
cm_CalculVectoriel:begin phrRap:=phrRapCalculAlgebrique;
	NbCR:=2;NbAN:=0;NbEX:=1;genre:=ge_vecteur;end;
cm_VecteurRepere:begin phrRap:=phrRapVecteurRepere;
	NbCR:=4;NbAN:=1;NbEX:=2;genre:=ge_vecteur;end;
cm_UniteDeLongueur:begin phrRap:=phrRapUniteDeLongueur;
	NbCR:=3;NbAN:=0;NbEX:=1;genre:=ge_uniteDeLongueur;end;
cm_FonctionNumerique:begin phrRap:=phrRapFonction;
	NbCR:=1;NbAN:=0;NbEX:=1;genre:=ge_fonction;end;
cm_FonctionExpression2var:begin phrRap:=phrRapFonction2var;
	NbCR:=1;NbAN:=0;NbEX:=1;genre:=ge_fonctionA2variables;end;
cm_FonctionExpression3var:begin phrRap:=phrRapFonction3var;
	NbCR:=1;NbAN:=0;NbEX:=1;genre:=ge_fonctionA3variables;end;
cm_demiPlanDroitePoint:begin phrRap:=phrRapDemiPlanDroitePoint;
	NbCR:=4;NbAN:=3;NbEX:=0;genre:=ge_demiPlan;end;
cm_demiPlanInequation:begin phrRap:=phrRapDemiPlanInequation;
	NbCR:=7;NbAN:=1;NbEX:=4;genre:=ge_demiPlan;end;
cm_suiteNonRecurrente:begin phrRap:=phrRapSuiteNonRecurrente;
	NbCR:=2;NbAN:=0;NbEX:=2;genre:=ge_suite;end;
cm_suiteRecurrenteDordre1:begin phrRap:=phrRapSuiteRecurrenteDordre1;
	NbCR:=6;NbAN:=0;NbEX:=3;genre:=ge_suite;end;
cm_suiteRecurrenteDordre2:begin phrRap:=phrRapSuiteRecurrenteDordre2;
	NbCR:=8;NbAN:=0;NbEX:=4;genre:=ge_suite;end;
cm_fonction1variableParPrototype:begin phrRap:=phrRapFonction;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_fonction;end;
cm_fonction2variablesParPrototype:begin phrRap:=phrRapFonction;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_fonctionA2variables;end;
cm_fonction3variablesParPrototype:begin phrRap:=phrRapFonction;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_fonctionA3variables;end;
cm_fonctionDefinieParValeurs:begin phrRap:=phrRapFonctionDefinieParValeurs;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_fonction;end;
  {affichages}
cm_F9ScalaireDejaDefini:begin phrRap:=phrRapAffichageScalaireDejaDefini;
	NbCR:=3;NbAN:=1;NbEX:=1;genre:=ge_affichage;end;
cm_F9CoordonneesPoint:begin phrRap:=phrRapAffichageCoordonneesPoint;
	NbCR:=5;NbAN:=2;NbEX:=1;genre:=ge_affichage;end;
cm_F9equationdroite:begin phrRap:=phrRapAffichageEquationDeDroite;
	NbCR:=6;NbAN:=3;NbEX:=1;genre:=ge_affichage;end;
cm_F9equationReduite:begin phrRap:=phrRapAffichageEquationDeDroiteReduite;
	NbCR:=6;NbAN:=3;NbEX:=1;genre:=ge_affichage;end;
cm_AffichageLongueurSegment:begin  phrRap:=phrRapAffichageLongueurSegment;
	NbCR:=4;NbAN:=2;NbEX:=1;genre:=ge_affichage;end;
cm_AffichageAireTriangle:begin  phrRap:=phrRapAffichageAireTriangle;
	NbCR:=4;NbAN:=3;NbEX:=1;genre:=ge_affichage;end;
cm_AffichageAngleGeometrique:begin  phrRap:=phrRapAffichageAngleGeometrique;
	NbCR:=4;NbAN:=3;NbEX:=1;genre:=ge_affichage;end;
cm_AffichageTexte:begin  phrRap:=phrRapAffichageTexte;
	NbCR:=2;NbAN:=0;NbEX:=0;genre:=ge_affichage;end;
{commandes}
cm_ComDessin:begin phrRap:=phrRapComDessin;
	NbCR:=0;NbAN:=0{calculé plus tard};NbEX:=0;genre:=ge_commande;end;
cm_ComDessinParEtapes:begin phrRap:=phrRapComDessinParEtapes;
	NbCR:=0;NbAN:=0{calculé plus tard};NbEX:=0;genre:=ge_commande;end;
cm_ComAffectation:begin phrRap:=phrRapComAffectation;
	NbCR:=0;NbAN:=0{calculé plus tard};NbEX:=0;genre:=ge_commande;end;
cm_ComAleatoire:begin phrRap:=phrRapComAleatoire;
	NbCR:=0;NbAN:=0{calculé plus tard};NbEX:=0;genre:=ge_commande;end;
cm_ComPosition:begin phrRap:=phrRapComPosition;
	NbCR:=0{calculé plus tard};NbAN:=0{calculé plus tard};NbEX:=0;genre:=ge_commande;end;
cm_ComTrace:begin phrRap:=phrRapComTrace;
	NbCR:=0;NbAN:=0{calculé plus tard};NbEX:=0;genre:=ge_commande;end;
cm_ComTraceAlaDemande:begin phrRap:=phrRapComTraceAlaDemande;
	NbCR:=0;NbAN:=0{calculé plus tard};NbEX:=0;genre:=ge_commande;end;
cm_ComCreationIterative:begin phrRap:=phrRapComCreationIterative;
	NbCR:=0;NbAN:=0{calculé plus tard};NbEX:=0;genre:=ge_commande;end;
cm_ComZoomSurPoint:begin phrRap:=phrRapComZoomSurPoint;
	NbCR:=1;NbAN:=1;NbEX:=1;genre:=ge_commande;end;
cm_ComSelection:begin phrRap:=phrRapComselection;
	NbCR:=0;NbAN:=1;NbEX:=0;genre:=ge_commande;end;
cm_ComRepetition:begin phrRap:=phrRapComRepetition;
	NbCR:=3;NbAN:=0{calculé plus tard};NbEX:=2;genre:=ge_commande;end;
cm_ComNettoyageTraces:begin phrRap:=phrRapComNettoyageTraces;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_commande;end;
cm_comTableauDeValeurs:begin phrRap:=phrRapComTableauDeValeurs;
	NbCR:=3;NbAN:=0;NbEX:=3;{augmentés plus tard du nombre de colonnes}genre:=ge_commande;end;
{objetsDonnesDansMacro}
cm_pointDonne:begin phrRap:=phrRapPointDonne;
	NbCR:=2;NbAN:=0;NbEX:=0;genre:=ge_point;end;
cm_droiteDonnee:begin phrRap:=phrRapDroiteDonnee;
	NbCR:=6;NbAN:=0;NbEX:=0;genre:=ge_droite;end;{CR5,CR6 pour si repérée}
cm_demiDroiteDonnee:begin phrRap:=phrRapDemiDroiteDonnee;
	NbCR:=4;NbAN:=0;NbEX:=0;genre:=ge_demiDroite;end;
cm_cercleDonne:begin phrRap:=phrRapCercleDonne;
	NbCR:=3;NbAN:=0;NbEX:=0;genre:=ge_cercle;end;
cm_arcDonne:begin phrRap:=phrRapArcDonne;
	NbCR:=9;NbAN:=0;NbEX:=0;genre:=ge_arc;end;
cm_reelDonne:begin phrRap:=phrRapReelDonne;
	NbCR:=1;NbAN:=0;NbEX:=0;genre:=ge_scalaire;end;
cm_vecteurDonne:begin phrRap:=phrRapVecteurDonne;
	NbCR:=2;NbAN:=0;NbEX:=0;genre:=ge_vecteur;end;
cm_repereDonne:begin phrRap:=phrRapRepereDonne;
	NbCR:=10;NbAN:=0;NbEX:=0;genre:=ge_repere;end;
cm_uniteDeLongueurDonnee:begin phrRap:=phrRapUniteDeLongueurDonnee;
	NbCR:=1;NbAN:=0;NbEX:=0;genre:=ge_uniteDeLongueur;end;
cm_transformationDonnee:begin phrRap:=phrRapTransformationDonnee;
	NbCR:=6;NbAN:=0;NbEX:=0;genre:=ge_transformation;end;
cm_fonctionDonnee:begin phrRap:=phrRapFonctionDonnee;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_fonction;end;
cm_suiteDonnee:begin phrRap:=phrRapSuiteDonnee;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_suite;end;
cm_fonction2variablesDonnee:begin phrRap:=phrRapFonction2variablesDonnee;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_fonctionA2variables;end;
cm_fonction3variablesDonnee:begin phrRap:=phrRapFonction3variablesDonnee;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_fonctionA3variables;end;
{dans le plan complexe}
cm_pointRepereAffixe:begin phrRap:=phrRapPointRepereParAffixe;
	NbCR:=2;NbAN:=0;NbEX:=1;genre:=ge_point;end;
cm_vecteurRepereAffixe:begin phrRap:=phrRapVecteurDaffixeDonnee;
	NbCR:=2;NbAN:=0;NbEX:=1;genre:=ge_vecteur;end;
cm_affixePoint:begin phrRap:=phrRapAffixeDunPoint;
	NbCR:=2;NbAN:=1;NbEX:=0;genre:=ge_complexe;end;
cm_affixeVecteur:begin phrRap:=phrRapAffixeDunVecteur;
	NbCR:=2;NbAN:=0;NbEX:=1;genre:=ge_complexe;end;
cm_expressionComplexe:begin phrRap:=phrRapExpressionComplexe;
	NbCR:=2;NbAN:=0;NbEX:=1;genre:=ge_complexe;end;
cm_FonctionDeCdansC:begin phrRap:=phrRapFonctionDeCdansC;
	NbCR:=1;NbAN:=0;NbEX:=1;genre:=ge_fonctionDeCdansC;end;
cm_complexeDonne:begin phrRap:=phrRapComplexeDonne;
	NbCR:=2;NbAN:=0;NbEX:=0;genre:=ge_complexe;end;
cm_fonctionDeCdansCdonnee:begin phrRap:=phrRapFonctionDeCdansCdonnee;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_fonctionDeCdansC;end;
cm_VariableComplexeMuette:begin phrRap:=phrRapVariableComplexeMuette;
	NbCR:=2;NbAN:=0;NbEX:=0;genre:=ge_complexe;end;
cm_fonctionDeCdansCParPrototype:begin phrRap:=phrRapFonctionDeCdansC;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_fonctionDeCdansC;end;
end;end;
{-----------------------------------------------------------------}
function numeroPhrRap(codeObjet:word;ULenPlus:boolean):word;
var NbAN,NbCR,NbEX,genre:byte;phrRap,cm:word;
begin infosSelonCode(codeObjet,NbAN,NbCR,NbEX,genre,phrRap);
if (codeObjet in ensCmAvecUniteDeLongueurPossible) and ULenPlus then
	dec(phrRap);numeroPhrRap:=phrRap;end;
{-----------------------------------------------------------------}
function NbANselonCode(codeObjet:word):byte;
var NbAN,NbCR,NbEX,genre:byte;phrRap,cm:word;
begin infosSelonCode(codeObjet,NbAN,NbCR,NbEX,genre,phrRap);
NbANselonCode:=NbAN;end;
{-----------------------------------------------------------------}
function NbEXselonCode(codeObjet:word):byte;
var NbAN,NbCR,NbEX,genre:byte;phrRap,cm:word;
begin infosSelonCode(codeObjet,NbAN,NbCR,NbEX,genre,phrRap);
NbEXselonCode:=NbEX;end;
{-----------------------------------------------------------------}
function NbCRselonCode(codeObjet:word):byte;
var NbAN,NbCR,NbEX,genre:byte;phrRap,cm:word;
begin infosSelonCode(codeObjet,NbAN,NbCR,NbEX,genre,phrRap);
NbCRselonCode:=NbCR;end;
{-----------------------------------------------------------------}
function genreSelonCode(codeObjet:word):byte;
var NbAN,NbCR,NbEX,genre:byte;phrRap,cm:word;
begin infosSelonCode(codeObjet,NbAN,NbCR,NbEX,genre,phrRap);
genreSelonCode:=genre;end;
{-----------------------------------------------------------------}
function codeObjetDePhrRap(numeroPhraseRappel:word):byte;
begin case numeroPhraseRappel of
{points libres}
phrRapPointLibre:codeObjetDePhrRap:=cm_PointLibre;
phrRapPointACoordEntieres:codeObjetDePhrRap:=cm_PointACoordonneesEntieres;
phrRapPointMobileDansCadre:codeObjetDePhrRap:=cm_PointDansCadre;
phrRapPointMobileSurSegment:codeObjetDePhrRap:=cm_PointMobileSurSegment;
phrRapPointMobileSurDemiDroite:codeObjetDePhrRap:=cm_PointMobileSurDemiDroite;
phrRapPointMobileSurDroite:codeObjetDePhrRap:=cm_PointMobileSurDroite;
phrRapPointMobileSurCercle:codeObjetDePhrRap:=cm_PointMobileSurCercle;
phrRapPointMobileSurArc:codeObjetDePhrRap:=cm_PointMobileSurArc;
phrRapPointaAbscisseEntiere,phrRapBisPointaAbscisseEntiere:codeObjetDePhrRap:=cm_PointaAbscisseEntiere;
{points repérés, intersections}
phrRapPointReperePlan,phrRapPointReperePlanUL:codeObjetDePhrRap:=cm_PointRepereDansPlan;
phrRapPointRepereDroite,phrRapPointRepereDroiteUL:codeObjetDePhrRap:=cm_PointRepereSurDroite;
phrRapPointSurDemiDroite:codeObjetDePhrRap:=cm_PointRepereSurDemiDroite;
phrRapPointRepereSurCercle,phrRapPointRepereSurCercleUL:
	codeObjetDePhrRap:=cm_PointRepereSurCercle;
phrRapPointInterDroites:codeObjetDePhrRap:=cm_InterDroites;
phrRapUnPointInterDroiteCercle:codeObjetDePhrRap:=cm_InterDC2pts;
phrRapPointInterDroiteCercleAutre:codeObjetDePhrRap:=cm_InterDC1pt;
phrRapUnPointInterDeuxCercles:codeObjetDePhrRap:=cm_InterCC2pts;
phrRapPointInterDeuxCerclesAutre:codeObjetDePhrRap:=cm_InterCC1pt;
{milieu, centres, barycentres}
phrRapMilieu:codeObjetDePhrRap:=cm_Milieu;
phrRapCentreDeGravite:codeObjetDePhrRap:=cm_CentreDeGravite;
phrRapCentreDuCercleInscrit:codeObjetDePhrRap:=cm_CentreCercleInscrit;
phrRapCentreDuCercleCirconscrit:codeObjetDePhrRap:=cm_CentreCercleCirconscrit;
phrRapOrthocentre:codeObjetDePhrRap:=cm_Orthocentre;
phrRapCentreCercle:codeObjetDePhrRap:=cm_CentreCerclePredefini;
phrRapBarycentre,phrRapBarycentreUL:codeObjetDePhrRap:=cm_Barycentre;
{points transformés}
phrRapPointImageParTranslation,phrRapPointImageParTranslationUL:
	codeObjetDePhrRap:=cm_ParTranslation;
phrRapPointImageParSymetrieAxiale:codeObjetDePhrRap:=cm_ParSymetrieAxiale;
phrRapPointImageParSymetrieCentrale:codeObjetDePhrRap:=cm_ParSymetrieCentrale;
phrRapBisPointImageParHomothetieDonneePar2Points,
	phrRapPointImageParHomothetieDonneePar2Points:
	codeObjetDePhrRap:=cm_ParHomImage;
phrRapPointImageParHomothetieDeRapportDonne,
	phrRapPointImageParHomothetieDeRapportDonneUL:codeObjetDePhrRap:=cm_ParHomRapport;
phrRapPointImageParProjectionOrthogonale:codeObjetDePhrRap:=cm_ParProjection;
phrRapPointImageParRotationAngleMesure,phrRapPointImageParRotationAngleMesureUL:
	codeObjetDePhrRap:=cm_ParRotAngleNum;
phrRapPointImageParRotationAngleTroisPoints:codeObjetDePhrRap:=cm_ParRotAngle3pt;
phrRapParSimilitudeCentreAngleRapport,phrRapParSimilitudeCentreAngleRapportUL:
	codeObjetDePhrRap:=cm_ParSimilitudeCentreAngleRapport;
phrRapParSimilitudeCentrePointImage:codeObjetDePhrRap:=cm_ParSimilitudeCentrePointImage;
phrRapPointImageParTransformationPredefinie:
	codeObjetDePhrRap:=cm_ParPredefinie;
phrRapParTranslationPointimage:
	codeObjetDePhrRap:=cm_ParTranslationPointImage;
phrRapParProjectionSurDroiteParallelementADroite:
  codeObjetDePhrRap:=cm_ParProjectionSurDroiteParallelementADroite;
{segment, demi-droite, droite}
phrRapSegment:codeObjetDePhrRap:=cm_Segments;
phrRapSegmentNomme:codeObjetDePhrRap:=cm_SegmentNomme;
phrRapDemiDroite:codeObjetDePhrRap:=cm_DemiDroites;
phrRapDemiDroiteNommee:codeObjetDePhrRap:=cm_DemiDroiteNommee;
phrRapDroite:codeObjetDePhrRap:=cm_Droites2pts;
phrRapDroiteParallele:codeObjetDePhrRap:=cm_Parallele;
phrRapDroitePerpendiculaire:codeObjetDePhrRap:=cm_Perpendiculaire;
phrRapMediatrice:codeObjetDePhrRap:=cm_Mediatrice;
phrRapBissectrice:codeObjetDePhrRap:=cm_Bissectrice;
phrRapDroiteImage:codeObjetDePhrRap:=cm_DroiteImage;
phrRapDroiteCoeffDirecteur,phrRapDroiteCoeffDirecteurUL:
	codeObjetDePhrRap:=cm_DroitePtCoef;
phrRapDroiteEquation,phrRapDroiteEquationUL:codeObjetDePhrRap:=cm_DroiteEquation;
phrRapDroiteAvecRepere,phrRapDroiteAvecRepereUL:codeObjetDePhrRap:=cm_DroiteAvecRepere;
phrRapDroiteNommeeDeuxPoints:codeObjetDePhrRap:=cm_DroiteNommeeDeuxPoints;
{cercles, arcs}
phrRapCercleCentreRayon:codeObjetDePhrRap:=cm_CerCentreRayon;
phrRapCercleCentrePoint:codeObjetDePhrRap:=cm_CerCentrePoint;
phrRapCercleCirconscrit:codeObjetDePhrRap:=cm_CerCirconscrit;
phrRapCercleInscrit:codeObjetDePhrRap:=cm_CerInscrit;
phrRapCercleCentreTangente:codeObjetDePhrRap:=cm_CerCentreTangente;
phrRapCercleDiametre:codeObjetDePhrRap:=cm_CerDiametre;
phrRapCercleImage:codeObjetDePhrRap:=cm_CerImage;
phrRapArcDemiCercle:codeObjetDePhrRap:=cm_DemiCercle;
phrRapArcDefiniParCercle:codeObjetDePhrRap:=cm_ArcDefiniParCercle;
phrRapArcDefiniParCentre:codeObjetDePhrRap:=cm_ArcDefiniParCentre;
{rectangles, polygones, courbes, demi-plans}
phrRapLieu,phrRapLieuUL:codeObjetDePhrRap:=cm_CourbeLieu;
phrRapCourbeGraphe,phrRapCourbeGrapheUL:codeObjetDePhrRap:=cm_CourbeGraphe;
phrRapGrapheExpression,phrRapGrapheExpressionUL:codeObjetDePhrRap:=cm_grapheFonction;
phrRapCourbeParametree,phrRapCourbeParametreeUL:codeObjetDePhrRap:=cm_CourbeParametree;
phrRapPolaire,phrRapPolaireUL:codeObjetDePhrRap:=cm_Polaire;
phrRapGrapheSuite,phrRapGrapheSuiteUL:codeObjetDePhrRap:=cm_Graphesuite;
phrRapPolygoneDefiniParSommets:codeObjetDePhrRap:=cm_PolygoneParSommets;
phrRapPolygoneRegulier,phrRapPolygoneRegulierUL:codeObjetDePhrRap:=cm_PolygoneRegulier;
phrRapRectangleDonneParDiagonale:codeObjetDePhrRap:=cm_RectDiagonale;
phrRapRectangleDonneParCoordonnees,phrRapRectangleDonneParCoordonneesUL:
	codeObjetDePhrRap:=cm_RectNumerique;
phrRapDemiPlanDroitePoint:codeObjetDePhrRap:=cm_DemiPlanDroitePoint;
phrRapDemiPlanInequation,phrRapDemiPlanInequationUL:
	codeObjetDePhrRap:=cm_DemiPlanInequation;

{transformations}
phrRapTranslation,phrRapTranslationUL:codeObjetDePhrRap:=cm_Translation;
phrRapTranslationPointimage:
	codeObjetDePhrRap:=cm_TranslationPointImage;
phrRapSymetrieAxiale:codeObjetDePhrRap:=cm_SymetrieAxiale;
phrRapSymetrieCentrale:codeObjetDePhrRap:=cm_SymetrieCentrale;
phrRapRotAngleNum,phrRapRotAngleNumUL:codeObjetDePhrRap:=cm_RotAngleNum;
phrRapRotAngle3points:codeObjetDePhrRap:=cm_RotAngle3Pt;
phrRapHomothetieDefinieParRapport,phrRapHomothetieDefinieParRapportUL:
	codeObjetDePhrRap:=cm_HomothetieDefinieParRapport;
phrRapHomothetieDefinieParImage:codeObjetDePhrRap:=cm_HomothetieDefinieParImage;
phrRapSimilitudeCentreAngleRapport,phrRapSimilitudeCentreAngleRapportUL:
	codeObjetDePhrRap:=cm_SimilitudeCentreAngleRapport;
phrRapSimilitudeCentrePointImage:codeObjetDePhrRap:=cm_SimilitudeCentrePointImage;
phrRapComposee:codeObjetDePhrRap:=cm_Composee;
{scalaires}
phrRapVariableEntiere,phrRapVariableEntiereUL:codeObjetDePhrRap:=cm_VariableEntiere;
phrRapVariableReelle,phrRapVariableReelleUL:codeObjetDePhrRap:=cm_VariableReelle;
phrRapVariableEntiereLibre:codeObjetDePhrRap:=cm_VariableEntiereLibre;
phrRapVariableReelleLibre:codeObjetDePhrRap:=cm_VariableReelleLibre;
phrRapCalLongueurSegment:codeObjetDePhrRap:=cm_CalLongueurSegment;
phrRapCalRayonCercle:codeObjetDePhrRap:=cm_CalRayonCercle;
phrRapCalAireTriangle:codeObjetDePhrRap:=cm_CalAireTriangle;
phrRapCalCoefficientDirecteur:codeObjetDePhrRap:=cm_CalCoefficientDirecteur;
phrRapCalDistancePointDroite:codeObjetDePhrRap:=cm_CalDistancePointDroite;
phrRapCalProduitScalaire:codeObjetDePhrRap:=cm_CalProduitScalaire;
phrRapCalAbscissePointSurDroite:codeObjetDePhrRap:=cm_CalAbscissePointSurDroite;
phrRapCalAngleGeometrique:codeObjetDePhrRap:=cm_CalAngleGeometrique;
phrRapCalAngleVecteurs,phrRapCalAngleVecteursUL:codeObjetDePhrRap:=cm_CalAngleVecteurs;
phrRapCalAbscissePointOuVecteur,phrRapCalAbscissePointOuVecteurUL:
	codeObjetDePhrRap:=cm_CalAbscissePointDansPlan;
phrRapCalOrdonneePointOuVecteur,phrRapCalOrdonneePointOuVecteurUL:
	codeObjetDePhrRap:=cm_CalOrdonneePointDansPlan;
phrRapCalculAlgebrique,phrRapCalculAlgebriqueUL:codeObjetDePhrRap:=cm_CalculAlgebrique;
phrRapIndicePremierNul:codeObjetDePhrRap:=cm_indicePremierNul;
{cadres, repères, vecteurs, unités, fonctions}
phrRapCadre:codeObjetDePhrRap:=cm_Cadre;
phrRapRepere,phrRapRepereUL:codeObjetDePhrRap:=cm_Repere;
phrRapSuiteNonRecurrente,phrRapSuiteNonRecurrenteUL:codeObjetDePhrRap:=cm_suiteNonRecurrente;
phrRapSuiteRecurrenteDordre1,phrRapSuiteRecurrenteDordre1UL:codeObjetDePhrRap:=cm_suiteRecurrenteDordre1;
phrRapSuiteRecurrenteDordre2,phrRapSuiteRecurrenteDordre2UL:codeObjetDePhrRap:=cm_suiteRecurrenteDordre2;
{phrRapCalculVectoriel,phrRapCalculVectorielUL:codeObjetDePhrRap:=cm_CalculVectoriel;}
phrRapVecteurRepere,phrRapVecteurRepereUL:codeObjetDePhrRap:=cm_VecteurRepere;
phrRapUniteDeLongueur,phrRapUniteDeLongueurUL:codeObjetDePhrRap:=cm_UniteDeLongueur;
phrRapFonction,phrRapFonctionUL:codeObjetDePhrRap:=cm_FonctionNumerique;
phrRapFonction2var,phrRapFonction2varUL:codeObjetDePhrRap:=cm_FonctionExpression2var;
phrRapFonction3var,phrRapFonction3varUL:codeObjetDePhrRap:=cm_FonctionExpression3var;
phrRapFonctionDefinieParValeurs:codeObjetDePhrRap:=cm_FonctionDefinieParValeurs;
{affichages}
phrRapAffichageScalaireDejaDefini:codeObjetDePhrRap:=cm_F9ScalaireDejaDefini;
phrRapAffichageCoordonneesPoint:codeObjetDePhrRap:=cm_F9CoordonneesPoint;
phrRapAffichageEquationDeDroite:codeObjetDePhrRap:=cm_F9Equationdroite;
phrRapAffichageEquationDeDroiteReduite:codeObjetDePhrRap:=cm_F9EquationReduite;
phrRapAffichageLongueurSegment:codeObjetDePhrRap:=cm_AffichageLongueurSegment;
phrRapAffichageAireTriangle:codeObjetDePhrRap:=cm_AffichageAireTriangle;
phrRapAffichageAngleGeometrique:codeObjetDePhrRap:=cm_AffichageAngleGeometrique;
phrRapAffichageTexte:codeObjetDePhrRap:=cm_AffichageTexte;
{commandes}
phrRapComDessin:codeObjetDePhrRap:=cm_ComDessin;
phrRapComDessinParEtapes:codeObjetDePhrRap:=cm_ComDessinParEtapes;
phrRapComAffectation:codeObjetDePhrRap:=cm_ComAffectation;
phrRapComAleatoire:codeObjetDePhrRap:=cm_ComAleatoire;
phrRapComPosition:codeObjetDePhrRap:=cm_ComPosition;
phrRapComTrace:codeObjetDePhrRap:=cm_ComTrace;
phrRapComTraceAlaDemande:codeObjetDePhrRap:=cm_ComTraceAlaDemande;
phrRapComCreationIterative:codeObjetDePhrRap:=cm_ComCreationIterative;
phrRapComZoomSurPoint:codeObjetDePhrRap:=cm_ComZoomSurPoint;
phrRapComSelection:codeObjetDePhrRap:=cm_ComSelection;
phrRapComRepetition,phrRapComRepetitionUL:codeObjetDePhrRap:=cm_ComRepetition;
phrRapComNettoyageTraces:codeObjetDePhrRap:=cm_ComNettoyageTraces;
phrRapComTableauDeValeurs:codeObjetDePhrRap:=cm_comTableauDeValeurs;
{objets donnés dans les macros}
phrRapPointDonne:codeObjetDePhrRap:=cm_pointDonne;
phrRapDroiteDonnee:codeObjetDePhrRap:=cm_DroiteDonnee;
phrRapDemiDroiteDonnee:codeObjetDePhrRap:=cm_DemiDroiteDonnee;
phrRapCercleDonne:codeObjetDePhrRap:=cm_CercleDonne;
phrRapArcDonne:codeObjetDePhrRap:=cm_ArcDonne;
phrRapReelDonne:codeObjetDePhrRap:=cm_ReelDonne;
phrRapVecteurDonne:codeObjetDePhrRap:=cm_VecteurDonne;
phrRapRepereDonne:codeObjetDePhrRap:=cm_RepereDonne;
phrRapUniteDeLongueurDonnee,phrRapBisUniteDeLongueurDonnee:codeObjetDePhrRap:=cm_UniteDeLongueurDonnee;
phrRapTransformationDonnee:codeObjetDePhrRap:=cm_transformationDonnee;
phrRapFonctionDonnee:codeObjetDePhrRap:=cm_fonctionDonnee;
phrRapSuiteDonnee:codeObjetDePhrRap:=cm_suiteDonnee;
phrRapFonction2variablesDonnee:codeObjetDePhrRap:=cm_fonction2variablesDonnee;
phrRapFonction3variablesDonnee:codeObjetDePhrRap:=cm_fonction3variablesDonnee;
phrRapVariableMuette:codeObjetDePhrRap:=cm_variableMuette;
{dans le plan complexe}
phrRapPointRepereParAffixe:codeObjetDePhrRap:=cm_pointRepereAffixe;
phrRapVecteurDaffixeDonnee:codeObjetDePhrRap:=cm_vecteurRepereAffixe;
phrRapAffixeDunPoint:codeObjetDePhrRap:=cm_affixePoint;
phrRapAffixeDunVecteur:codeObjetDePhrRap:=cm_affixeVecteur;
phrRapExpressionComplexe:codeObjetDePhrRap:=cm_expressionComplexe;
phrRapFonctionDeCdansC:codeObjetDePhrRap:=cm_FonctionDeCdansC;
phrRapComplexeDonne:codeObjetDePhrRap:=cm_complexeDonne;
phrRapFonctionDeCdansCdonnee:codeObjetDePhrRap:=cm_fonctionDeCdansCdonnee;
phrRapVariableComplexeMuette:codeObjetDePhrRap:=cm_variableComplexeMuette;
else result:=0;
end;end;
{-----------------------------------------------------------------}
function numeroMotGenre(genre:byte):word;
begin case genre of
	ge_point:numeroMotGenre:=phrInfoPoint;
	ge_droite:numeroMotGenre:=phrInfoDroite;
  ge_demiDroite:numeroMotGenre:=phrInfoDemidroite;
  ge_segment:numeroMotGenre:=phrInfoSegment;
	ge_cercle:numeroMotGenre:=phrInfoCercle;
	ge_arc:numeroMotGenre:=phrInfoArc;
	ge_repere:numeroMotGenre:=phrInfoRepere;
	ge_scalaire:numeroMotGenre:=phrInfoNombre;
	ge_fonction:numeroMotGenre:=phrInfoFonction;
	ge_uniteDeLongueur:numeroMotGenre:=phrInfoUniteDeLongueur;
	ge_rectangle:numeroMotGenre:=phrInfoRectangle;
	ge_polygone:numeroMotGenre:=phrInfoPolygone;
	ge_vecteur:numeroMotGenre:=phrInfoVecteur;
	ge_transformation:numeroMotGenre:=phrInfoTransformation;
	ge_courbe:numeroMotGenre:=phrInfoCourbe;
	ge_affichage:numeroMotGenre:=phrInfoAffichage;
	ge_cadre:numeroMotGenre:=phrInfoCadre;
	ge_commande:numeroMotGenre:=phrInfoCommande;
	ge_demiPlan:numeroMotGenre:=phrInfoDemiPlan;
	ge_suite:numeroMotGenre:=phrInfoSuite;
  ge_fonctionA2variables:numeroMotGenre:=phrInfoFonction2variables;
  ge_fonctionA3variables:numeroMotGenre:=phrInfoFonction3variables;
  ge_complexe:numeroMotGenre:=phrInfoNombreComplexe;
  ge_fonctionDeCdansC:numeroMotGenre:=phrInfoFonctionDeCdansC;
  else result:=0;
	end;end;
{-----------------------------------------------------------------}
function GPnumeroAide(code,nuModele:byte):byte;
begin if nuModele<>0 then begin result:=cm_prototype;exit;end;
result:=code;
end;
{-----------------------------------------------------------------}
begin end.