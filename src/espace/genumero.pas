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
{version Delphi du 12-09-2002}
Unit GeNumero;
Interface
uses GCconst,Geconst,GeensCm;

procedure infosSelonCode
	(codeObjet:byte;var NbAN,NbCR,NbEX,genre:byte;var phrRap:word);
function NbAnSelonCode(codeObjet:byte):byte;
function NbEXselonCode(codeObjet:byte):byte;
function NbCRselonCode(codeObjet:byte):byte;
function genreSelonCode(codeObjet:byte):byte;
function numeroPhrRap(codeObjet:byte;ULenPlus:boolean):word;{renvoie 0 si code inconnu}
function codeObjetDePhrRap(numeroPhraseRappel:word):byte;{idem}
function numeroMotGenre(genre:byte):word;
{------------}
implementation

procedure infosSelonCode
	(codeObjet:byte;var NbAN,NbCR,NbEX,genre:byte;var phrRap:word);
begin case codeObjet of
{points libres}
cm_PointLibre:begin phrRap:=phrRapPointLibre;
	NbCR:=4;NbAN:=0;NbEX:=1;genre:=ge_point;end;
cm_PointACoordonneesEntieres:begin phrRap:=phrRapPointACoordEntieres;
	NbCR:=7;NbAN:=1;NbEX:=1;genre:=ge_point;end;
cm_PointMobileSurSegment:begin phrRap:=phrRapPointMobileSurSegment;
	NbCR:=5;NbAN:=2;NbEX:=1;genre:=ge_point;end;
cm_PointMobileSurDemiDroite:begin phrRap:=phrRapPointMobileSurDemiDroite;
	NbCR:=5;NbAN:=2;NbEX:=1;genre:=ge_point;end;
cm_PointMobileSurDroite:begin phrRap:=phrRapPointMobileSurDroite;
	NbCR:=5;NbAN:=2;NbEX:=1;genre:=ge_point;end;
cm_PointMobileDansPlan:begin phrRap:=phrRapPointMobileDansPlan;
	NbCR:=6;NbAN:=3;NbEX:=1;genre:=ge_point;end;
cm_PointMobileSurCercle:begin phrRap:=phrRapPointMobileSurCercle;
	NbCR:=5;NbAN:=1;NbEX:=1;genre:=ge_point;end;
cm_PointMobileSurArc:begin phrRap:=phrRapPointMobileSurArc;
	NbCR:=5;NbAN:=1;NbEX:=1;genre:=ge_point;end;
cm_PointaAbscisseEntiere:begin phrRap:=phrRapPointaAbscisseEntiere;
	NbCR:=5;NbAN:=2;NbEX:=1;genre:=ge_point;end;
cm_PointLibreDansPolygone:begin phrRap:=phrRapPointLibreDansPolygone;
	NbCR:=6;NbAN:=1;NbEX:=1;genre:=ge_point;end;
cm_PointLibreSurSphere:begin phrRap:=phrRapPointLibreSurSphere;
	NbCR:=6;NbAN:=1;NbEX:=1;genre:=ge_point;end;
{points repérés}
cm_pointRepereEspace:begin phrRap:=phrRapPointRepereEspace;
	NbCR:=6;NbAN:=1;NbEX:=3;genre:=ge_point;end;
cm_PointRepereDansPlan:begin phrRap:=phrRapPointReperePlan;
	NbCR:=5;NbAN:=3;NbEX:=2;genre:=ge_point;end;
cm_PointRepereSurDroite:begin phrRap:=phrRapPointRepereDroite;
	NbCR:=4;NbAN:=2;NbEX:=1;genre:=ge_point;end;
cm_PointRepereSurDemiDroite:begin phrRap:=phrRapPointSurDemiDroite;
	NbCR:=4;NbAN:=2;NbEX:=1;genre:=ge_point;end;
{intersections}
cm_InterDroites:begin phrRap:=phrRapPointInterDroites;
	NbCR:=3;NbAN:=4;NbEX:=0;genre:=ge_point;end;
cm_InterDroitePlan:begin phrRap:=phrRapInterDroitePlan;
	NbCR:=3;NbAN:=5;NbEX:=0;genre:=ge_point;end;
cm_InterDC2pts:begin phrRap:=phrRapUnPointInterDroiteCercle;
	NbCR:=3;NbAN:=3;NbEX:=0;genre:=ge_point;end;
cm_InterDC1pt:begin phrRap:=phrRapPointInterDroiteCercleAutre;
	NbCR:=3;NbAN:=4;NbEX:=0;genre:=ge_point;end;
cm_InterCC2pts:begin phrRap:=phrRapUnPointInterDeuxCercles;
	NbCR:=3;NbAN:=2;NbEX:=0;genre:=ge_point;end;
cm_InterCC1pt:begin phrRap:=phrRapPointInterDeuxCerclesAutre;
	NbCR:=3;NbAN:=3;NbEX:=0;genre:=ge_point;end;
cm_InterDroiteSphere2pts:begin phrRap:=phrRapInterDroiteSphere2pts;
	NbCR:=3;NbAN:=3;NbEX:=0;genre:=ge_point;end;
cm_InterDroiteSphere1pt:begin phrRap:=phrRapInterDroiteSphere1pt;
	NbCR:=3;NbAN:=4;NbEX:=0;genre:=ge_point;end;
{milieu, centres, barycentres}
cm_Milieu:begin phrRap:=phrRapMilieu;
	NbCR:=3;NbAN:=2;NbEX:=0;genre:=ge_point;end;
cm_CentreDeGravite:begin phrRap:=phrRapCentreDeGravite;
	NbCR:=3;NbAN:=3;NbEX:=0;genre:=ge_point;end;
cm_CentreCercleInscrit:begin phrRap:=phrRapCentreDuCercleInscrit;
	NbCR:=3;NbAN:=3;NbEX:=0;genre:=ge_point;end;
cm_CentreCercleCirconscrit:begin phrRap:=phrRapCentreDuCercleCirconscrit;
	NbCR:=3;NbAN:=3;NbEX:=0;genre:=ge_point;end;
cm_Orthocentre:begin phrRap:=phrRapOrthocentre;
	NbCR:=3;NbAN:=3;NbEX:=0;genre:=ge_point;end;
cm_CentreCerclePredefini:begin phrRap:=phrRapCentreCercle;
	NbCR:=3;NbAN:=1;NbEX:=0;genre:=ge_point;end;
cm_Barycentre:begin phrRap:=phrRapBarycentre;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_point;end;
{points transformés}
cm_ParTranslation:begin phrRap:=phrRapPointImageParTranslation;
	NbCR:=6;NbAN:=1;NbEX:=1;genre:=ge_point;end;
cm_ParTranslationPointImage:begin phrRap:=phrRapParTranslationPointImage;
	NbCR:=3;NbAN:=3;NbEX:=0;genre:=ge_point;end;
cm_ParSymetrieAxiale:begin phrRap:=phrRapPointImageParSymetrieAxiale;
	NbCR:=3;NbAN:=3;NbEX:=0;genre:=ge_point;end;
cm_ParSymetrieCentrale:begin phrRap:=phrRapPointImageParSymetrieCentrale;
	NbCR:=3;NbAN:=2;NbEX:=0;genre:=ge_point;end;
cm_ParRotationAxeAngle:begin phrRap:=phrRapPointImageParRotationAxeAngle;
	NbCR:=4;NbAN:=3;NbEX:=1;genre:=ge_point;end;
cm_ParHomImage:begin phrRap:=phrRapPointImageParHomothetieDonneePar2Points;
	NbCR:=3;NbAN:=4;NbEX:=0;genre:=ge_point;end;
cm_ParHomRapport:begin phrRap:=phrRapPointImageParHomothetieDeRapportDonne;
	NbCR:=4;NbAN:=2;NbEX:=1;genre:=ge_point;end;
cm_ParProjectionOrthogonaleSurDroite:begin
	phrRap:=phrRapPointImageParProjectionOrthogonaleSurDroite;
	NbCR:=3;NbAN:=3;NbEX:=0;genre:=ge_point;end;
cm_ParSymetriePlane:begin phrRap:=phrRapPointImageParSymetriePlane;
	NbCR:=3;NbAN:=4;NbEX:=0;genre:=ge_point;end;
cm_ParProjectionOrthogonaleSurPlan:begin phrRap:=phrRapPointImageParProjectionOrthogonalesurPlan;
	NbCR:=3;NbAN:=4;NbEX:=0;genre:=ge_point;end;
cm_ParPredefinie:begin phrRap:=phrRapPointImageParTransformationPredefinie;
	NbCR:=3;NbAN:=2;NbEX:=0;genre:=ge_point;end;
cm_ParProjectionSurPlanParallelementADroite:begin phrRap:=phrRapPointImageParProjectionSurPlanParallelementADroite;
	NbCR:=3;NbAN:=6;NbEX:=0;genre:=ge_point;end;
{segment, demi-droite, droite}
cm_Segments:begin phrRap:=phrRapSegment;
	NbCR:=6;NbAN:=2;NbEX:=0;genre:=ge_segment;end;
cm_SegmentNomme:begin phrRap:=phrRapSegmentNomme;
	NbCR:=6;NbAN:=2;NbEX:=0;genre:=ge_segment;end;
cm_DemiDroites:begin phrRap:=phrRapDemiDroite;
	NbCR:=6;NbAN:=2;NbEX:=0;genre:=ge_demiDroite;end;
cm_DemiDroiteNommee:begin phrRap:=phrRapDemiDroiteNommee;
	NbCR:=6;NbAN:=2;NbEX:=0;genre:=ge_demidroite;end;
cm_Droites2pts:begin phrRap:=phrRapDroite;
	NbCR:=6;NbAN:=2;NbEX:=0;genre:=ge_droite;end;
cm_Parallele:begin phrRap:=phrRapDroiteParallele;
	NbCR:=6;NbAN:=3;NbEX:=0;genre:=ge_droite;end;
cm_droitePerpendiculaireAdroite:begin phrRap:=phrRapDroitePerpendiculaire;
	NbCR:=6;NbAN:=3;NbEX:=0;genre:=ge_droite;end;
cm_droitePerpendiculaireAplan:begin phrRap:=phrRapDroitePerpendiculaireAplan;
	NbCR:=6;NbAN:=4;NbEX:=0;genre:=ge_droite;end;
cm_droiteInterPlans:begin phrRap:=phrRapDroiteInterPlans;
	NbCR:=6;NbAN:=6;NbEX:=0;genre:=ge_droite;end;
cm_Bissectrice:begin phrRap:=phrRapBissectrice;
	NbCR:=6;NbAN:=3;NbEX:=0;genre:=ge_droite;end;
cm_DroiteImage:begin phrRap:=phrRapDroiteImage;
	NbCR:=6;NbAN:=3;NbEX:=0;genre:=ge_droite;end;
cm_DroiteVecteurDirecteur:begin phrRap:=phrRapDroiteVecteurDirecteur;
	NbCR:=6;NbAN:=1;NbEX:=1;genre:=ge_droite;end;
cm_DroiteAvecRepere:begin phrRap:=phrRapDroiteAvecRepere;
	NbCR:=12;NbAN:=1;NbEX:=4;genre:=ge_droite;end;
cm_DroiteNommeeDeuxPoints:begin phrRap:=phrRapDroiteNommeeDeuxPoints;
	NbCR:=6;NbAN:=2;NbEX:=0;genre:=ge_droite;end;
{cercles, arcs}
cm_CerPlanCentreRayon:begin phrRap:=phrRapCerclePlanCentreRayon;
	NbCR:=11;NbAN:=4;NbEX:=1;genre:=ge_cercle;end;
cm_CerPlanCentrePoint:begin phrRap:=phrRapCerclePlanCentrePoint;
	NbCR:=10;NbAN:=5;NbEX:=0;genre:=ge_cercle;end;
cm_CerAxePoint:begin phrRap:=phrRapCercleAxePoint;
	NbCR:=10;NbAN:=3;NbEX:=0;genre:=ge_cercle;end;
cm_CerCirconscrit:begin phrRap:=phrRapCercleCirconscrit;
	NbCR:=10;NbAN:=3;NbEX:=0;genre:=ge_cercle;end;
cm_CerInscrit:begin phrRap:=phrRapCercleInscrit;
	NbCR:=10;NbAN:=3;NbEX:=0;genre:=ge_cercle;end;
cm_interPlanSphere:begin phrRap:=phrRapInterPlanSphere;
	NbCR:=10;NbAN:=4;NbEX:=0;genre:=ge_cercle;end;
cm_ArcAxeOrigineExtremite:begin phrRap:=phrRapArcAxeOrigineExtremite;
	NbCR:=11;NbAN:=4;NbEX:=0;genre:=ge_arc;end;
cm_cercleInterSpheres:begin phrRap:=phrRapCercleInterSpheres;
	NbCR:=10;NbAN:=2;NbEX:=0;genre:=ge_cercle;end;
{courbes}
cm_CourbeLieu:begin phrRap:=phrRapLieu;
	NbCR:=2;NbAN:=2;NbEX:=1;genre:=ge_courbe;end;
cm_CourbeParametree:begin phrRap:=phrRapCourbeParametree;
	NbCR:=7;NbAN:=1;NbEX:=6;genre:=ge_courbe;end;
cm_grapheFonction:begin phrRap:=phrRapGrapheFonction;
	NbCR:=5;NbAN:=3;NbEX:=4;genre:=ge_courbe;end;
{maillages}
cm_grapheFonctionA2variables:begin phrRap:=phrRapGrapheFonctionA2variables;
	NbCR:=6;NbAN:=2;NbEx:=6;genre:=ge_maillage;end;
cm_lieuA2pilotes:begin phrRap:=phrRapLieuA2pilotes;
	NbCR:=2;NbAN:=3;NbEx:=2;genre:=ge_maillage;end;

{plans}
cm_planParallele:begin phrRap:=phrRapPlanParallele;
	NbCR:=4;NbAN:=4;NbEX:=0;genre:=ge_plan;end;
cm_planPerpendiculaire:begin phrRap:=phrRapPlanPerpendiculaire;
	NbCR:=4;NbAN:=3;NbEX:=0;genre:=ge_plan;end;
cm_PlanMediateur:begin phrRap:=phrRapPlanMediateur;
	NbCR:=4;NbAN:=2;NbEX:=0;genre:=ge_plan;end;
cm_planEquation:begin phrRap:=phrRapPlanEquation;
	NbCR:=8;NbAN:=1;NbEX:=5;genre:=ge_plan;end;
cm_planRepere:begin phrRap:=phrRapPlanRepere;
	NbCR:=13;NbAN:=1;NbEX:=2;genre:=ge_plan;end;
cm_planParalleleA2droites:begin phrRap:=phrRapPlanParalleleA2droites;
	NbCR:=4;NbAN:=5;NbEX:=0;genre:=ge_plan;end;
cm_planNommeTroisPoints:begin phrRap:=phrRapPlanNommeTroisPoints;
	NbCR:=4;NbAN:=3;NbEX:=0;genre:=ge_plan;end;
cm_planPointDroite:begin phrRap:=phrRapPlanPointDroite;
	NbCR:=4;NbAN:=3;NbEX:=0;genre:=ge_plan;end;
cm_planDeuxDroites:begin phrRap:=phrRapPlanDeuxDroites;
	NbCR:=4;NbAN:=4;NbEX:=0;genre:=ge_plan;end;
{transformations}
cm_Translation:begin phrRap:=phrRapTranslation;
	NbCR:=12;NbAN:=0;NbEX:=1;genre:=ge_transformation;end;
cm_TranslationPointImage:begin phrRap:=phrRapTranslationPointImage;
	NbCR:=12;NbAN:=2;NbEX:=0;genre:=ge_transformation;end;
cm_SymetrieAxiale:begin phrRap:=phrRapSymetrieAxiale;
	NbCR:=12;NbAN:=2;NbEX:=0;genre:=ge_transformation;end;
cm_SymetriePlane:begin phrRap:=phrRapSymetriePlane;
	NbCR:=12;NbAN:=3;NbEX:=0;genre:=ge_transformation;end;
cm_SymetrieCentrale:begin phrRap:=phrRapSymetrieCentrale;
	NbCR:=12;NbAN:=1;NbEX:=0;genre:=ge_transformation;end;
cm_RotAngleNum:begin phrRap:=phrRapRotAngleNum;
	NbCR:=13;NbAN:=2;NbEX:=1;genre:=ge_transformation;end;
cm_RotAxePointImage:begin phrRap:=phrRapRotAxePointImage;
	NbCR:=12;NbAN:=4;NbEX:=0;genre:=ge_transformation;end;
cm_HomothetieDefinieParRapport:begin phrRap:=phrRapHomothetieDefinieParRapport;
	NbCR:=12;NbAN:=1;NbEX:=1;genre:=ge_transformation;end;
cm_HomothetieDefinieParImage:begin phrRap:=phrRapHomothetieDefinieParImage;
	NbCR:=12;NbAN:=3;NbEX:=0;genre:=ge_transformation;end;
cm_Composee:begin phrRap:=phrRapComposee;
	NbCR:=12;NbAN:=2;NbEX:=0;genre:=ge_transformation;end;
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

cm_CalRayonCercle:begin phrRap:=phrRapCalRayonCercle;
	NbCR:=1;NbAN:=1;NbEX:=0;genre:=ge_scalaire;end;
cm_CalAireTriangle:begin phrRap:=phrRapCalAireTriangle;
	NbCR:=1;NbAN:=3;NbEX:=0;genre:=ge_scalaire;end;
cm_CalDistancePointPlan:begin phrRap:=phrRapCalDistancePointPlan;
	NbCR:=1;NbAN:=4;NbEX:=0;genre:=ge_scalaire;end;
cm_CalDistancePointDroite:begin phrRap:=phrRapCalDistancePointDroite;
	NbCR:=1;NbAN:=3;NbEX:=0;genre:=ge_scalaire;end;
cm_CalAireConvexe:begin phrRap:=phrRapCalAireConvexe;
	NbCR:=1;NbAN:=1;NbEX:=0;genre:=ge_scalaire;end;
cm_CalAbscissePointSurDroite:begin phrRap:=phrRapCalAbscissePointSurDroite;
	NbCR:=1;NbAN:=3;NbEX:=0;genre:=ge_scalaire;end;
cm_CalAngleGeometrique:begin phrRap:=phrRapCalAngleGeometrique;
	NbCR:=1;NbAN:=3;NbEX:=0;genre:=ge_scalaire;end;
cm_CalVolumeSolide:begin phrRap:=phrRapCalVolumeSolide;
	NbCR:=1;NbAN:=1;NbEX:=0;genre:=ge_scalaire;end;
cm_CalAbscissePointEspace:begin phrRap:=phrRapCalAbscissePoint;
	NbCR:=1;NbAN:=2;NbEX:=0;genre:=ge_scalaire;end;
cm_CalOrdonneePointEspace:begin phrRap:=phrRapCalOrdonneePoint;
	NbCR:=1;NbAN:=2;NbEX:=0;genre:=ge_scalaire;end;
cm_calCotePointEspace:begin phrRap:=phrRapCalCotePoint;
	NbCR:=1;NbAN:=2;NbEX:=0;genre:=ge_scalaire;end;
cm_CalAbscisseVecteur:begin phrRap:=phrRapCalAbscisseVecteur;
	NbCR:=4;NbAN:=1;NbEX:=1;genre:=ge_scalaire;end;
cm_CalOrdonneeVecteur:begin phrRap:=phrRapCalOrdonneeVecteur;
	NbCR:=4;NbAN:=1;NbEX:=1;genre:=ge_scalaire;end;
cm_CalCoteVecteur:begin phrRap:=phrRapCalCoteVecteur;
	NbCR:=4;NbAN:=1;NbEX:=1;genre:=ge_scalaire;end;
cm_CalculAlgebrique:begin phrRap:=phrRapCalculAlgebrique;
	NbCR:=1;NbAN:=0;NbEX:=1;genre:=ge_scalaire;end;
cm_perimetrePolygone:begin phrRap:=phrRapPerimetrePolygone;
	NbCR:=1;NbAN:=1;NbEX:=0;genre:=ge_scalaire;end;
{repères, vecteurs, unités, fonctions, demi-plans}
cm_Repere:begin phrRap:=phrRapRepere;
	NbCR:=12;NbAN:=1;NbEX:=3;genre:=ge_repere;end;
cm_CalculVectoriel:begin phrRap:=phrRapCalculAlgebrique;
	NbCR:=3;NbAN:=0;NbEX:=1;genre:=ge_vecteur;end;
cm_VecteurRepere:begin phrRap:=phrRapVecteurRepere;
	NbCR:=6;NbAN:=1;NbEX:=3;genre:=ge_vecteur;end;
cm_UniteDeLongueur:begin phrRap:=phrRapUniteDeLongueur;
	NbCR:=4;NbAN:=0;NbEX:=1;genre:=ge_uniteDeLongueur;end;
cm_FonctionNumerique:begin phrRap:=phrRapFonction;
	NbCR:=1;NbAN:=0;NbEX:=1;genre:=ge_fonction;end;
cm_FonctionExpression2var:begin phrRap:=phrRapFonction2var;
	NbCR:=1;NbAN:=0;NbEX:=1;genre:=ge_fonctionA2variables;end;
cm_FonctionExpression3var:begin phrRap:=phrRapFonction3var;
	NbCR:=1;NbAN:=0;NbEX:=1;genre:=ge_fonctionA3variables;end;  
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
cm_indicePremierNul:begin phrRap:=phrRapIndicePremierNul;
	NbCR:=1;NbAN:=1;NbEX:=0;genre:=ge_scalaire;end;
  {objetsOpacifiables}
cm_PolygoneConvexeParSommets:begin phrRap:=phrRapPolygoneConvexeDefiniParSommets;
	NbCR:=0;NbAN:=0{calculé plus tard};NbEX:=0;genre:=ge_polygoneConvexe;end;
cm_PolyedreConvexe:begin phrRap:=phrRapPolyedreConvexe;
	NbCR:=0;NbAN:=0{calculé plus tard};NbEX:=0;genre:=ge_polyedreConvexe;end;
cm_InterPolyedreDemiEspace:begin phrRap:=phrRapInterPolyedreDemiEspace;
	NbCR:=0;NbAN:=5;NbEX:=0;genre:=ge_polyedreConvexe;end;
cm_InterPolyedres:begin phrRap:=phrRapInterPolyedres;
	NbCR:=0;NbAN:=2;NbEX:=0;genre:=ge_polyedreConvexe;end;
cm_polyedreImage:begin phrRap:=phrRapPolyedreImage;
	NbCR:=0;NbAN:=2;NbEX:=0;genre:=ge_polyedreConvexe;end;
cm_prismeRegulier:begin phrRap:=phrRapPrismeRegulier;
	NbCR:=3;NbAN:=3;NbEX:=2;genre:=ge_polyedreConvexe;end;
cm_pyramideReguliere:begin phrRap:=phrRapPyramideReguliere;
	NbCR:=3;NbAN:=3;NbEX:=2;genre:=ge_polyedreConvexe;end;
cm_PolyedreEnveloppe:begin phrRap:=phrRapPolyedreEnveloppe;
	NbCR:=0;NbAN:=0{calculé plus tard};NbEX:=0;genre:=ge_polyedreConvexe;end;
cm_sectionPlanPolyedre:begin phrRap:=phrRapSectionPlanPolyedre;
	NbCR:=0;NbAN:=4;NbEX:=0;genre:=ge_polygoneConvexe;end;
cm_polygoneImage:begin phrRap:=phrRapPolygoneImage;
	NbCR:=0;NbAN:=2;NbEX:=0;genre:=ge_polygoneConvexe;end;
cm_polygoneRegulier:begin phrRap:=phrRapPolygoneRegulier;
	NbCR:=1;NbAN:=3;NbEX:=1;genre:=ge_polygoneConvexe;end;
cm_PolygoneEnveloppe:begin phrRap:=phrRapPolygoneEnveloppe;
	NbCR:=0;NbAN:=0{calculé plus tard};NbEX:=0;genre:=ge_polygoneConvexe;end;
cm_sphereCentreRayon:begin phrRap:=phrRapSphereCentreRayon;
	NbCR:=5;NbAN:=1;NbEX:=1;genre:=ge_sphere;end;
cm_cylindreAxeRayon:begin phrRap:=phrRapCylindreAxeRayon;
	NbCR:=1;NbAN:=2;NbEX:=1;genre:=ge_cylindre;end;
cm_cone:begin phrRap:=phrRapCone;
	NbCR:=1;NbAN:=2;NbEX:=1;genre:=ge_cone;end;
cm_troncDeCone:begin phrRap:=phrRapTroncDeCone;
	NbCR:=2;NbAN:=2;NbEX:=2;genre:=ge_troncDeCone;end;
cm_calotteSpherique:begin phrRap:=phrRapCalotteSpherique;
	NbCR:=0;NbAN:=5;NbEX:=0;genre:=ge_calotteSpherique;end;
cm_patronPolyedre:begin phrRap:=PhrRapPatronPolyedre;
	NbCR:=1;NbAN:=1;NbEX:=1;genre:=ge_patronPolyedre;end;
{affichages}
cm_F9ScalaireDejaDefini:begin phrRap:=phrRapAffichageScalaireDejaDefini;
	NbCR:=3;NbAN:=1;NbEX:=1;genre:=ge_affichage;end;
cm_affichageLongueurSegment:begin phrRap:=phrRapAffichageLongueurSegment;
	NbCR:=4;NbAN:=2;NbEX:=1;genre:=ge_affichage;end;
cm_F9CoordonneesPoint:begin phrRap:=phrRapAffichageCoordonneesPoint;
	NbCR:=6;NbAN:=2;NbEX:=1;genre:=ge_affichage;end;
cm_AffichageEquationPlan:begin phrRap:=phrRapAffichageEquationPlan;
	NbCR:=7;NbAN:=4;NbEX:=1;genre:=ge_affichage;end;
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
cm_ComSelection:begin phrRap:=phrRapComselection;
	NbCR:=0;NbAN:=1;NbEX:=0;genre:=ge_commande;end;
cm_ComRepetition:begin phrRap:=phrRapComRepetition;
	NbCR:=3;NbAN:=0{calculé plus tard};NbEX:=2;genre:=ge_commande;end;
cm_ComVueMemorisee:begin phrRap:=phrRapComVueMemorisee;
	NbCR:=3;NbAN:=0;NbEX:=0;genre:=ge_commande;end;
cm_ComPlanDeFace:begin phrRap:=phrRapComPlanDeFace;
	NbCR:=4;NbAN:=3;NbEX:=1;genre:=ge_commande;end;
cm_ComRotationRelative:begin phrRap:=phrRapComRotationRelative;
	NbCR:=5;NbAN:=0;NbEX:=2;genre:=ge_commande;end;
cm_ComRotationAbsolue:begin phrRap:=phrRapComRotationAbsolue;
	NbCR:=8;NbAN:=0;NbEX:=4;genre:=ge_commande;end;
cm_ComNettoyageTraces:begin phrRap:=phrRapComNettoyageTraces;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_commande;end;
cm_ComProjectionOblique:begin phrRap:=phrRapComProjectionOblique;
	NbCR:=2;NbAN:=0;NbEX:=2;genre:=ge_commande;end;
cm_comTableauDeValeurs:begin phrRap:=phrRapComTableauDeValeurs;
	NbCR:=3;NbAN:=0;NbEX:=3;{augmentés plus tard du nombre de colonnes}genre:=ge_commande;end;
{objetsDonnesDansMacro}
cm_pointDonne:begin phrRap:=phrRapPointDonne;
	NbCR:=3;NbAN:=0;NbEX:=0;genre:=ge_point;end;
cm_droiteDonnee:begin phrRap:=phrRapDroiteDonnee;
	NbCR:=9;NbAN:=0;NbEX:=0;genre:=ge_droite;end;
cm_demiDroiteDonnee:begin phrRap:=phrRapDemiDroiteDonnee;
	NbCR:=6;NbAN:=0;NbEX:=0;genre:=ge_demiDroite;end;
cm_cercleDonne:begin phrRap:=phrRapCercleDonne;
	NbCR:=10;NbAN:=0;NbEX:=0;genre:=ge_cercle;end;
cm_arcDonne:begin phrRap:=phrRapArcDonne;
	NbCR:=11;NbAN:=0;NbEX:=0;genre:=ge_arc;end;
cm_reelDonne:begin phrRap:=phrRapReelDonne;
	NbCR:=1;NbAN:=0;NbEX:=0;genre:=ge_scalaire;end;
cm_vecteurDonne:begin phrRap:=phrRapVecteurDonne;
	NbCR:=3;NbAN:=0;NbEX:=0;genre:=ge_vecteur;end;
cm_repereDonne:begin phrRap:=phrRapRepereDonne;
	NbCR:=12;NbAN:=0;NbEX:=0;genre:=ge_repere;end;
cm_uniteDeLongueurDonnee:begin phrRap:=phrRapUniteDeLongueurDonnee;
	NbCR:=1;NbAN:=0;NbEX:=0;genre:=ge_uniteDeLongueur;end;
cm_transformationDonnee:begin phrRap:=phrRapTransformationDonnee;
	NbCR:=12;NbAN:=0;NbEX:=0;genre:=ge_transformation;end;
cm_fonctionDonnee:begin phrRap:=phrRapFonctionDonnee;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_fonction;end;
cm_suiteDonnee:begin phrRap:=phrRapSuiteDonnee;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_suite;end;
cm_fonction2variablesDonnee:begin phrRap:=phrRapFonction2variablesDonnee;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_fonctionA2variables;end;
cm_fonction3variablesDonnee:begin phrRap:=phrRapFonction3variablesDonnee;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_fonctionA3variables;end;
cm_planDonne:begin phrRap:=phrRapPlanDonne;
	NbCR:=13;NbAN:=0;NbEX:=0;genre:=ge_plan;end;
cm_polyedreDonne:begin phrRap:=phrRapPolyedreDonne;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_polyedreConvexe;end;
cm_sphereDonnee:begin phrRap:=phrRapSphereDonnee;
	NbCR:=4;NbAN:=0;NbEX:=0;genre:=ge_sphere;end;
cm_coneDonne:begin phrRap:=phrRapConeDonne;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_cone;end;
cm_cylindreDonne:begin phrRap:=phrRapCylindreDonne;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_cylindre;end;
cm_troncDeConeDonne:begin phrRap:=phrRapTroncDeConeDonne;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_troncDeCone;end;
cm_polygoneConvexeDonne:begin phrRap:=phrRapPolygoneConvexeDonne;
	NbCR:=0;NbAN:=0;NbEX:=0;genre:=ge_polygoneConvexe;end;
end;end;
{-----------------------------------------------------------------}
function numeroPhrRap(codeObjet:byte;ULenPlus:boolean):word;
var NbAN,NbCR,NbEX,genre:byte;phrRap:word;
begin infosSelonCode(codeObjet,NbAN,NbCR,NbEX,genre,phrRap);
if (codeObjet in ensCmAvecUniteDeLongueurPossible) and ULenPlus then
	dec(phrRap);numeroPhrRap:=phrRap;end;
{-----------------------------------------------------------------}
function NbANselonCode(codeObjet:byte):byte;
var NbAN,NbCR,NbEX,genre:byte;phrRap:word;
begin infosSelonCode(codeObjet,NbAN,NbCR,NbEX,genre,phrRap);
NbANselonCode:=NbAN;end;
{-----------------------------------------------------------------}
function NbEXselonCode(codeObjet:byte):byte;
var NbAN,NbCR,NbEX,genre:byte;phrRap:word;
begin infosSelonCode(codeObjet,NbAN,NbCR,NbEX,genre,phrRap);
NbEXselonCode:=NbEX;end;
{-----------------------------------------------------------------}
function NbCRselonCode(codeObjet:byte):byte;
var NbAN,NbCR,NbEX,genre:byte;phrRap:word;
begin infosSelonCode(codeObjet,NbAN,NbCR,NbEX,genre,phrRap);
NbCRselonCode:=NbCR;end;
{-----------------------------------------------------------------}
function genreSelonCode(codeObjet:byte):byte;
var NbAN,NbCR,NbEX,genre:byte;phrRap:word;
begin infosSelonCode(codeObjet,NbAN,NbCR,NbEX,genre,phrRap);
genreSelonCode:=genre;end;
{-----------------------------------------------------------------}
function codeObjetDePhrRap(numeroPhraseRappel:word):byte;
begin case numeroPhraseRappel of
{points libres}
phrRapPointLibre:result:=cm_PointLibre;
phrRapPointACoordEntieres:result:=cm_PointACoordonneesEntieres;
phrRapPointMobileDansPlan:result:=cm_PointMobileDansPlan;
phrRapPointMobileSurSegment:result:=cm_PointMobileSurSegment;
phrRapPointMobileSurDemiDroite:result:=cm_PointMobileSurDemiDroite;
phrRapPointMobileSurDroite:result:=cm_PointMobileSurDroite;
phrRapPointMobileSurCercle:result:=cm_PointMobileSurCercle;
phrRapPointMobileSurArc:result:=cm_PointMobileSurArc;
phrRapBisPointaAbscisseEntiere,phrRapPointaAbscisseEntiere:result:=cm_PointaAbscisseEntiere;
phrRapPointLibreDansPolygone:result:=cm_PointLibreDansPolygone;
phrRapPointLibreSurSphere:result:=cm_PointLibreSurSphere;
{points repérés, intersections}
phrRapPointRepereEspace,phrRapPointRepereEspaceUL:result:=cm_PointRepereEspace;
phrRapPointReperePlan,phrRapPointReperePlanUL:result:=cm_PointRepereDansPlan;
phrRapPointRepereDroite,phrRapPointRepereDroiteUL:result:=cm_PointRepereSurDroite;
phrRapPointSurDemiDroite:result:=cm_PointRepereSurDemiDroite;
phrRapPointInterDroites:result:=cm_InterDroites;
phrRapInterDroitePlan:result:=cm_InterDroitePlan;
phrRapUnPointInterDroiteCercle:result:=cm_InterDC2pts;
phrRapPointInterDroiteCercleAutre:result:=cm_InterDC1pt;
phrRapUnPointInterDeuxCercles:result:=cm_InterCC2pts;
phrRapPointInterDeuxCerclesAutre:result:=cm_InterCC1pt;
phrRapInterDroiteSphere2pts:result:=cm_interDroitesphere2pts;
phrRapInterDroiteSphere1pt:result:=cm_interDroitesphere1pt;
{milieu, centres, barycentres}
phrRapMilieu:result:=cm_Milieu;
phrRapCentreDeGravite:result:=cm_CentreDeGravite;
phrRapCentreDuCercleInscrit:result:=cm_CentreCercleInscrit;
phrRapCentreDuCercleCirconscrit:result:=cm_CentreCercleCirconscrit;
phrRapOrthocentre:result:=cm_Orthocentre;
phrRapCentreCercle:result:=cm_CentreCerclePredefini;
phrRapBarycentre,phrRapBarycentreUL:result:=cm_Barycentre;
{points transformés}
phrRapPointImageParTranslation,phrRapPointImageParTranslationUL:
	result:=cm_ParTranslation;
phrRapParTranslationPointImage:result:=cm_ParTranslationPointImage;
phrRapPointImageParSymetrieAxiale:result:=cm_ParSymetrieAxiale;
phrRapPointImageParSymetrieCentrale:result:=cm_ParSymetrieCentrale;
phrRapPointImageParHomothetieDonneePar2Points:result:=cm_ParHomImage;
phrRapPointImageParHomothetieDeRapportDonne,
	phrRapPointImageParHomothetieDeRapportDonneUL:result:=cm_ParHomRapport;
phrRapPointImageParProjectionOrthogonaleSurDroite:
	result:=cm_ParProjectionOrthogonaleSurDroite;
phrRapPointImageParRotationAxeAngle,phrRapPointImageParRotationAxeAngleUL:
	result:=cm_ParRotationAxeAngle;
phrRapPointImageParSymetriePlane:result:=cm_ParSymetriePlane;
phrRapPointImageParProjectionOrthogonaleSurPlan:
	result:=cm_ParProjectionOrthogonaleSurPlan;
phrRapPointImageParTransformationPredefinie:
	result:=cm_ParPredefinie;
phrRapPointImageParProjectionSurPlanParallelementADroite:
	result:=cm_ParProjectionSurPlanParallelementADroite;

{segment, demi-droite, droite}
phrRapSegment:result:=cm_Segments;
phrRapSegmentNomme:codeObjetDePhrRap:=cm_SegmentNomme;
phrRapDemiDroite:result:=cm_DemiDroites;
phrRapDroite:result:=cm_Droites2pts;
phrRapDroiteParallele:result:=cm_Parallele;
phrRapDroitePerpendiculaire:result:=cm_droitePerpendiculaireAdroite;
phrRapDroitePerpendiculaireAplan:result:=cm_droitePerpendiculaireAplan;
phrRapDroiteInterPlans:result:=cm_droiteInterPlans;
phrRapPlanMediateur:result:=cm_PlanMediateur;
phrRapBissectrice:result:=cm_Bissectrice;
phrRapDroiteImage:result:=cm_DroiteImage;
phrRapDroiteVecteurDirecteur,phrRapDroiteVecteurDirecteurUL:
	result:=cm_DroiteVecteurDirecteur;
phrRapDroiteAvecRepere,phrRapDroiteAvecRepereUL:result:=cm_DroiteAvecRepere;
phrRapDroiteNommeeDeuxPoints:result:=cm_DroiteNommeeDeuxPoints;
phrRapDemiDroiteNommee:codeObjetDePhrRap:=cm_DemiDroiteNommee;
{cercles, arcs}
phrRapCerclePlanCentreRayon:result:=cm_CerPlanCentreRayon;
phrRapCerclePlanCentrePoint:result:=cm_CerPlanCentrePoint;
phrRapCercleCirconscrit:result:=cm_CerCirconscrit;
phrRapCercleInscrit:result:=cm_CerInscrit;
phrRapCercleAxePoint:result:=cm_CerAxePoint;
phrRapInterPlanSphere:result:=cm_interPlanSphere;
phrRapArcAxeOrigineExtremite:result:=cm_ArcAxeOrigineExtremite;
phrRapCercleInterSpheres:result:=cm_cercleInterSpheres;
{courbes}
phrRapLieu,phrRapLieuUL:result:=cm_CourbeLieu;
phrRapCourbeParametree,phrRapCourbeParametreeUL:result:=cm_CourbeParametree;
phrRapGraphefonction,phrRapGrapheFonctionUL:result:=cm_grapheFonction;
{maillages}
phrRapGrapheFonctionA2variables,phrRapGrapheFonctionA2variablesUL:
  result:=cm_grapheFonctionA2variables;
phrRapLieuA2pilotes,phrRapLieuA2pilotesUL:result:=cm_lieuA2pilotes;
{plans}
phrRapPlanParallele:result:=cm_planParallele;
phrRapPlanPerpendiculaire:result:=cm_planPerpendiculaire;
phrRapPlanEquation,phrRapPlanEquationUL:result:=cm_planEquation;
phrRapPlanRepereUL,phrRapPlanRepere:result:=cm_planRepere;
phrRapPlanParalleleA2droites:result:=cm_planParalleleA2droites;
phrRapPlanNommeTroisPoints:result:=cm_planNommeTroisPoints;
phrRapPlanPointDroite:result:=cm_planPointDroite;
phrRapPlanDeuxDroites:result:=cm_planDeuxDroites;
{transformations}
phrRapTranslation,phrRapTranslationUL:result:=cm_Translation;
phrRapTranslationPointImage:result:=cm_TranslationPointImage;
phrRapSymetrieAxiale:result:=cm_SymetrieAxiale;
phrRapSymetriePlane:result:=cm_SymetriePlane;
phrRapSymetrieCentrale:result:=cm_SymetrieCentrale;
phrRapRotAngleNum,phrRapRotAngleNumUL:result:=cm_RotAngleNum;
phrRapRotAxePointImage:result:=cm_RotAxePointImage;
phrRapHomothetieDefinieParRapport,phrRapHomothetieDefinieParRapportUL:
	result:=cm_HomothetieDefinieParRapport;
phrRapHomothetieDefinieParImage:result:=cm_HomothetieDefinieParImage;
phrRapComposee:result:=cm_Composee;
{scalaires}
phrRapVariableEntiere,phrRapVariableEntiereUL:result:=cm_VariableEntiere;
phrRapVariableReelle,phrRapVariableReelleUL:result:=cm_VariableReelle;
phrRapVariableEntiereLibre:result:=cm_VariableEntiereLibre;
phrRapVariableReelleLibre:result:=cm_VariableReelleLibre;
phrRapCalRayonCercle:result:=cm_CalRayonCercle;
phrRapCalAireTriangle:result:=cm_CalAireTriangle;
phrRapCalDistancePointPlan:result:=cm_CalDistancePointPlan;
phrRapCalDistancePointDroite:result:=cm_CalDistancePointDroite;
phrRapCalAireConvexe:result:=cm_CalAireConvexe;
phrRapCalAbscissePointSurDroite:result:=cm_CalAbscissePointSurDroite;
phrRapCalAngleGeometrique:result:=cm_CalAngleGeometrique;
phrRapCalVolumeSolide:result:=cm_CalVolumeSolide;
phrRapCalAbscissePoint:result:=cm_CalAbscissePointEspace;
phrRapCalOrdonneePoint:result:=cm_CalOrdonneePointEspace;
phrRapCalCotePoint:result:=cm_calCotePointEspace;
phrRapCalAbscisseVecteur,phrRapCalAbscisseVecteurUL:result:=cm_CalAbscisseVecteur;
phrRapCalOrdonneeVecteur,phrRapCalOrdonneeVecteurUL:result:=cm_CalOrdonneeVecteur;
phrRapCalCoteVecteur,phrRapCalCoteVecteurUL:result:=cm_CalCoteVecteur;
phrRapPerimetrePolygone:result:=cm_perimetrePolygone;
phrRapCalculAlgebrique,phrRapCalculAlgebriqueUL:result:=cm_CalculAlgebrique;
phrRapIndicePremierNul:codeObjetDePhrRap:=cm_indicePremierNul;
{ repères, vecteurs, unités, fonctions}
phrRapRepere,phrRapRepereUL:result:=cm_Repere;
phrRapSuiteNonRecurrente,phrRapSuiteNonRecurrenteUL:result:=cm_suiteNonRecurrente;
phrRapSuiteRecurrenteDordre1,phrRapSuiteRecurrenteDordre1UL:result:=cm_suiteRecurrenteDordre1;
phrRapSuiteRecurrenteDordre2,phrRapSuiteRecurrenteDordre2UL:result:=cm_suiteRecurrenteDordre2;
phrRapVecteurRepere,phrRapVecteurRepereUL:result:=cm_VecteurRepere;
phrRapUniteDeLongueur,phrRapUniteDeLongueurUL:result:=cm_UniteDeLongueur;
phrRapFonction,phrRapFonctionUL:result:=cm_FonctionNumerique;
phrRapFonction2var,phrRapFonction2varUL:codeObjetDePhrRap:=cm_FonctionExpression2var;
phrRapFonction3var,phrRapFonction3varUL:codeObjetDePhrRap:=cm_FonctionExpression3var;
phrRapFonctionDefinieParValeurs:result:=cm_FonctionDefinieParValeurs;
{objets opacifiables}
phrRapPolygoneConvexeDefiniParSommets:result:=cm_PolygoneConvexeParSommets;
phrRapPolyedreConvexe:result:=cm_PolyedreConvexe;
phrRapInterPolyedreDemiEspace:result:=cm_InterPolyedreDemiEspace;
phrRapInterPolyedres:result:=cm_InterPolyedres;
phrRapPolyedreImage:result:=cm_polyedreImage;
phrRapPrismeRegulier:result:=cm_prismeRegulier;
phrRapPyramideReguliere:result:=cm_pyramideReguliere;
phrRapPolyedreEnveloppe:result:=cm_PolyedreEnveloppe;
phrRapSectionPlanPolyedre:result:=cm_SectionPlanPolyedre;
phrRapPolygoneImage:result:=cm_polygoneImage;
phrRapPolygoneRegulier,phrRapPolygoneRegulierUL:result:=cm_polygoneRegulier;
phrRapPolygoneEnveloppe:result:=cm_polygoneEnveloppe;
phrRapSphereCentreRayon:result:=cm_SphereCentreRayon;
phrRapCylindreAxeRayon:result:=cm_cylindreAxeRayon;
phrRapCone:result:=cm_cone;
phrRapTroncDeCone:result:=cm_troncDeCone;
phrRapCalotteSpherique:result:=cm_calotteSpherique;
phrRapPatronpolyedre,phrRapPatronPolyedreUL:result:=cm_patronPolyedre;
{affichages}
phrRapAffichageScalaireDejaDefini:result:=cm_F9ScalaireDejaDefini;
phrRapAffichageLongueurSegment:result:=cm_affichageLongueurSegment;
phrRapAffichageCoordonneesPoint:result:=cm_F9CoordonneesPoint;
phrRapAffichageEquationPlan:result:=cm_AffichageEquationPlan;
phrRapAffichageTexte:codeObjetDePhrRap:=cm_AffichageTexte;
{commandes}
phrRapComDessin:result:=cm_ComDessin;
phrRapComDessinParEtapes:result:=cm_ComDessinParEtapes;
phrRapComAffectation:result:=cm_ComAffectation;
phrRapComAleatoire:result:=cm_ComAleatoire;
phrRapComPosition:result:=cm_ComPosition;
phrRapComVueMemorisee:result:=cm_ComVueMemorisee;
phrRapComPlandeFace:result:=cm_ComPlanDeFace;
phrRapComRotationRelative,phrRapComRotationRelativeUL:
	result:=cm_ComRotationRelative;
phrRapComRotationAbsolue,phrRapComRotationAbsolueUL:
	result:=cm_ComRotationAbsolue;
phrRapComTrace:result:=cm_ComTrace;
phrRapComTraceAlaDemande:result:=cm_ComTraceAlaDemande;
phrRapComCreationIterative:result:=cm_ComCreationIterative;
phrRapComSelection:result:=cm_ComSelection;
phrRapComRepetition,phrRapComRepetitionUL:result:=cm_ComRepetition;
phrRapComNettoyageTraces:result:=cm_ComNettoyageTraces;
phrRapComProjectionOblique,phrRapComProjectionObliqueUL:result:=cm_comProjectionOblique;
phrRapComTableauDeValeurs:result:=cm_comTableauDeValeurs;
{objets donnés dans les macros}
phrRapPointDonne:result:=cm_pointDonne;
phrRapDroiteDonnee:result:=cm_DroiteDonnee;
phrRapDemiDroiteDonnee:codeObjetDePhrRap:=cm_DemiDroiteDonnee;
phrRapCercleDonne:result:=cm_CercleDonne;
phrRapArcDonne:result:=cm_ArcDonne;
phrRapReelDonne:result:=cm_ReelDonne;
phrRapVecteurDonne:result:=cm_VecteurDonne;
phrRapRepereDonne:result:=cm_RepereDonne;
phrRapUniteDeLongueurDonnee,phrRapBisUniteDeLongueurDonnee:result:=cm_UniteDeLongueurDonnee;
phrRapTransformationDonnee:result:=cm_transformationDonnee;
phrRapFonctionDonnee:result:=cm_fonctionDonnee;
phrRapSuiteDonnee:result:=cm_suiteDonnee;
phrRapFonction2variablesDonnee:result:=cm_fonction2variablesDonnee;
phrRapFonction3variablesDonnee:result:=cm_fonction3variablesDonnee;
phrRapVariableMuette:result:=cm_variableMuette;
phrRapPlanDonne:result:=cm_planDonne;
phrRapPolyedreDonne:result:=cm_polyedreDonne;
phrRapSphereDonnee:result:=cm_sphereDonnee;
phrRapConeDonne:result:=cm_coneDonne;
phrRapCylindreDonne:result:=cm_cylindreDonne;
phrRapTroncDeConeDonne:result:=cm_troncDeConeDonne;
phrRapPolygoneConvexeDonne:result:=cm_polygoneConvexeDonne;
else result:=0;
end;end;
{-----------------------------------------------------------------}
function numeroMotGenre(genre:byte):word;
begin case genre of
	ge_point:result:=phrInfoPoint;
	ge_droite:result:=phrInfoDroite;
  ge_demiDroite:result:=phrInfoDemiDroite;
  ge_segment:result:=phrInfoSegment;
	ge_cercle:result:=phrInfoCercle;
	ge_arc:result:=phrInfoArc;
	ge_repere:result:=phrInfoRepere;
	ge_scalaire:result:=phrInfoNombre;
	ge_fonction:result:=phrInfoFonction;
  ge_suite:result:=phrInfoSuite;
	ge_uniteDeLongueur:result:=phrInfoUniteDeLongueur;
	ge_polygoneConvexe:result:=phrInfoPolygoneConvexe;
	ge_vecteur:result:=phrInfoVecteur;
	ge_transformation:result:=phrInfoTransformation;
	ge_courbe:result:=phrInfoCourbe;
	ge_affichage:result:=phrInfoAffichage;
	ge_commande:result:=phrInfoCommande;
	ge_plan:result:=phrInfoplan;
	ge_polyedreConvexe:result:=phrInfoPolyedreConvexe;
	ge_sphere:result:=phrInfoSphere;
	ge_patronPolyedre:result:=phrInfoPatronPolyedre;
	ge_cylindre:result:=phrInfoCylindre;
	ge_cone:result:=phrInfoCone;
	ge_troncDeCone:result:=phrInfoTroncDeCone;
	ge_calottespherique:result:=phrInfoCalotteSpherique;
  ge_fonctionA2variables:result:=phrInfoFonction2variables;
  ge_fonctionA3variables:result:=phrInfoFonction3variables;
  ge_maillage:result:=phrInfoMaillage;
        else result:=0;
	end;end;
{-----------------------------------------------------------------}
begin end.