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
{version delphi du 04-10-2002}
Unit GEMenu;
Interface
Uses Windows,messages,SysUtils,Controls,
	GCconst,GEconst,Basetype,BaseProc,GEatome,GEType,GEensCm,GEmodele,GPGEimpor;

function GEMenuDeLaFigure(numero:integer):hMenu;export;
procedure GEdetruitMenufigure(numero:integer);
procedure ActualiseMenuFigure(fig:PfigureGeospace);
procedure listeOrdonneeDesCm(var nbCm:word;var cm:array350word);export;
procedure listeOptionsInterdites(ensOptions:byteSet;var nbCm:byte;var cm:array350word);
function nomRationnel(cm:word):chaine10;
function cmParNomRationnel(nom:mot):word;
procedure interditCmDeNomRationnel(var nom:mot;var ensOptions:byteSet;var codeErreur:word);
procedure AutoriseCmDeNomRationnel(var nom:mot;var ensOptions:byteSet;var codeErreur:word);
procedure ensembleOptionsDeCM(code:word;var ens:byteSet);
procedure GEcreeMenuFigure(numero:integer); {Pour la langue}
procedure GEAfficheMenu(numero:integer);export;
procedure GEmiseAjourMenus(numero:integer;blocMenus:PblocMenus);export;
procedure GEmiseAjourBoutons(numero:integer;blocBoutons:PblocBoutons);export;
procedure GEdetruitMenufigures;

Implementation
uses GEposte;

procedure ensembleOptionsDeCM(code:word;var ens:byteSet);
begin case code of
{niveau 3}
	cm_PointMobile:ens:=ensCmPointsLibres;
	cm_PointRepere:ens:=ensCmPointsReperes;
	cm_interDroiteCercle:ens:=ensCmIntersectionsDroiteCercle;
	cm_interDroiteSphere:ens:=ensCmIntersectionsDroiteSphere;
	cm_interCercles:ens:=ensCmIntersectionsCercles;
	cm_centre:ens:=ensCmCentres;
	cm_transformes:ens:=ensCmPointsTransformes;
	cm_droite:ens:=ensCmDroites;
  cm_demiDroite:ens:=ensCmDemiDroites;
  cm_segment:ens:=ensCmSegments;
	cm_cercle:ens:=ensCmCercles;
	cm_courbe:ens:=ensCmCourbes;
  cm_maillage:ens:=ensCmMaillages;
	cm_polygoneGE:ens:=ensCmPolygones;
	cm_CalculGeometrique:ens:=ensCmScalairesGeometriques;
	cm_polyedre:ens:=ensCmPolyedres;
	cm_comChangementDeVue:ens:=ensCmComChangementDeVue;
  cm_fonction:ens:=ensCmMenuFonction;
{niveau 2}
	cm_point:ens:=ensCmPoints;
	cm_ligne:ens:=ensCmLignes;
	cm_transformation:ens:=ensCmTransformations;
	cm_plan:ens:=ensCmPlans;
	cm_solide:ens:=ensCmSolides;
	cm_vecteur:ens:=ensCmVecteurs;
	cm_affichage:ens:=ensCmAffichages;
	cm_numerique:ens:=ensCmMenuNumerique;
	cm_commande:ens:=ensCmCommandes;
	cm_filtrer:ens:=ensCmMenuFiltrer;
{niveau 1}
	cm_creer:ens:=ensCmMenuCreer;
	cm_piloter:ens:=ensCmMenuPiloter;
	cm_afficher:ens:=ensCmMenuAfficher;
	cm_divers:ens:=ensCmMenuDivers;
	cm_Editer:ens:=ensCmMenuEditer;
	cm_vue:ens:=ensCmMenuVue;
{options individuelles}
	else if (code<256)and(code in ensCmMenusModifiables) then ens:=[code] else ens:=[];
end;end;
{-----------------------------------------------------------------}
function cmInterdit(code:word;ensembleInterdit:byteSet):boolean;
var ens:byteSet;
begin ensembleOptionsDeCM(code,ens);cmInterdit:=ens-ensembleInterdit=[];end;
{-----------------------------------------------------------------}
function cmPermis(code:word;ensemblePermis:byteSet):boolean;
begin cmPermis:=not cmInterdit(code,ensCmMenusModifiables-ensemblePermis);end;
{-----------------------------------------------------------------}
procedure calculeMenusPermis(ensembleOptions:byteSet;var ensembleMenus:byteSet);
var cm:word;ensemble:byteSet;
begin ensembleMenus:=[];
for cm:=baseSousMenu+1 to MaxMenuModifiableGE do begin
	ensembleOptionsDeCm(cm,ensemble);
	if ensembleOptions*ensemBle<>[] then include(ensembleMenus,lobyte(cm));end;
end;
{-----------------------------------------------------------------}
function nomRationnel(cm:word):chaine10;
begin case cm of
	cm_creer:nomRationnel:='2';
		cm_point:nomRationnel:='2-1';
			cm_PointMobile:nomRationnel:='2-1-1';
				cm_PointLibre:nomRationnel:='2-1-1-1';
				cm_PointMobileDansPlan:nomRationnel:='2-1-1-2';
				cm_PointMobileSurDroite:nomRationnel:='2-1-1-3';
				cm_PointMobileSurDemiDroite:nomRationnel:='2-1-1-4';
				cm_PointMobileSurSegment:nomRationnel:='2-1-1-5';
				cm_PointMobileSurCercle:nomRationnel:='2-1-1-6';
				cm_PointMobileSurArc:nomRationnel:='2-1-1-7';
				cm_PointACoordonneesentieres:nomRationnel:='2-1-1-8';
				cm_PointaAbscisseEntiere:nomRationnel:='2-1-1-9';
				cm_pointLibreDansPolygone:nomRationnel:='2-1-1-10';
				cm_pointLibreSurSphere:nomRationnel:='2-1-1-11';
			cm_PointRepere:nomRationnel:='2-1-2';
				cm_pointRepereEspace:nomRationnel:='2-1-2-1';
				cm_PointRepereDansPlan:nomRationnel:='2-1-2-2';
				cm_PointRepereSurDroite:nomRationnel:='2-1-2-3';
				cm_PointRepereSurDemiDroite:nomRationnel:='2-1-2-4';
			cm_interDroites:nomRationnel:='2-1-3';
			cm_interDroitePlan:nomRationnel:='2-1-4';
			cm_interDroiteCercle:nomRationnel:='2-1-5';
				cm_InterDC2pts:nomRationnel:='2-1-5-1';
				cm_InterDC1pt:nomRationnel:='2-1-5-2';
			cm_interCercles:nomRationnel:='2-1-6';
				cm_InterCC2pts:nomRationnel:='2-1-6-1';
				cm_InterCC1pt:nomRationnel:='2-1-6-2';
			cm_interDroiteSphere:nomRationnel:='2-1-7';
				cm_InterDroiteSphere2pts:nomRationnel:='2-1-7-1';
				cm_InterDroitesphere1pt:nomRationnel:='2-1-7-2';
			cm_milieu:nomRationnel:='2-1-8';
			cm_centre:nomRationnel:='2-1-9';
				cm_CentreDeGravite:nomRationnel:='2-1-9-1';
				cm_CentreCercleInscrit:nomRationnel:='2-1-9-2';
				cm_CentreCercleCirconscrit:nomRationnel:='2-1-9-3';
				cm_Orthocentre:nomRationnel:='2-1-9-4';
				cm_CentreCerclePredefini:nomRationnel:='2-1-9-5';
			cm_barycentre:nomRationnel:='2-1-10';
			cm_transformes:nomRationnel:='2-1-11';
				cm_ParPredefinie:nomRationnel:='2-1-11-1';
				cm_ParSymetrieAxiale:nomRationnel:='2-1-11-2';
				cm_ParSymetrieCentrale:nomRationnel:='2-1-11-3';
				cm_ParSymetriePlane:nomRationnel:='2-1-11-4';
				cm_ParTranslation:nomRationnel:='2-1-11-5';
				cm_ParTranslationPointImage:nomRationnel:='2-1-11-6';
				cm_ParRotationAxeAngle:nomRationnel:='2-1-11-7';
				cm_ParHomRapport:nomRationnel:='2-1-11-8';
				cm_ParHomImage:nomRationnel:='2-1-11-9';
				cm_ParProjectionOrthogonaleSurDroite:nomRationnel:='2-1-11-10';
				cm_ParProjectionOrthogonaleSurPlan:nomRationnel:='2-1-11-11';
				cm_ParProjectionSurPlanParallelementADroite:nomRationnel:='2-1-11-12';
		cm_ligne:nomRationnel:='2-2';
			cm_droite:nomRationnel:='2-2-1';
				cm_Droites2pts:nomRationnel:='2-2-1-1';
				cm_Parallele:nomRationnel:='2-2-1-2';
				cm_droitePerpendiculaireAdroite:nomRationnel:='2-2-1-3';
				cm_droitePerpendiculaireAplan:nomRationnel:='2-2-1-4';
				cm_droiteInterPlans:nomRationnel:='2-2-1-5';
				cm_Bissectrice:nomRationnel:='2-2-1-6';
				cm_DroiteImage:nomRationnel:='2-2-1-7';
				cm_DroiteVecteurDirecteur:nomRationnel:='2-2-1-8';
				cm_DroiteAvecRepere:nomRationnel:='2-2-1-9';
				cm_DroiteNommeeDeuxPoints:nomRationnel:='2-2-1-10';
      cm_DemiDroite:nomRationnel:='2-2-2';
        cm_DemiDroites:nomRationnel:='2-2-2-1';
        cm_DemiDroiteNommee:nomRationnel:='2-2-2-2';
      cm_Segment:nomRationnel:='2-2-3';
        cm_Segments:nomRationnel:='2-2-3-1';
        cm_SegmentNomme:nomRationnel:='2-2-3-2';
			cm_polygoneGE:nomRationnel:='2-2-4';
				cm_PolygoneConvexeParSommets:nomRationnel:='2-2-4-1';
				cm_sectionPlanPolyedre:nomRationnel:='2-2-4-2';
				cm_polygoneImage:nomRationnel:='2-2-4-3';
				cm_polygoneRegulier:nomRationnel:='2-2-4-4';
				cm_polygoneEnveloppe:nomRationnel:='2-2-4-5';
			cm_cercle:nomRationnel:='2-2-5';
				cm_CerPlanCentreRayon:nomRationnel:='2-2-5-1';
				cm_CerPlanCentrePoint:nomRationnel:='2-2-5-2';
				cm_CerAxePoint:nomRationnel:='2-2-5-3';
				cm_CerCirconscrit:nomRationnel:='2-2-5-4';
				cm_CerInscrit:nomRationnel:='2-2-5-5';
				cm_interPlanSphere:nomRationnel:='2-2-5-6';
				cm_cercleInterSpheres:nomRationnel:='2-2-5-7';
			cm_arcAxeOrigineExtremite:nomRationnel:='2-2-6';
			cm_courbe:nomRationnel:='2-2-7';
				cm_CourbeParametree:nomRationnel:='2-2-7-1';
				cm_CourbeLieu:nomRationnel:='2-2-7-2';
				cm_grapheFonction:nomRationnel:='2-2-7-3';
      cm_maillage:nomRationnel:='2-2-8';
				cm_LieuA2pilotes:nomRationnel:='2-2-8-1';
				cm_grapheFonctionA2variables:nomRationnel:='2-2-8-2';
		cm_plan:nomRationnel:='2-3';
			cm_planPointDroite:nomRationnel:='2-3-1';
			cm_planDeuxDroites:nomRationnel:='2-3-2';
			cm_planParallele:nomRationnel:='2-3-3';
			cm_planParalleleA2droites:nomRationnel:='2-3-4';
			cm_planPerpendiculaire:nomRationnel:='2-3-5';
			cm_planMediateur:nomRationnel:='2-3-6';
			cm_planEquation:nomRationnel:='2-3-7';
			cm_planRepere:nomRationnel:='2-3-8';
			cm_planNommeTroisPoints:nomRationnel:='2-3-9';
		cm_transformation:nomRationnel:='2-4';
			cm_SymetriePlane:nomRationnel:='2-4-1';
			cm_SymetrieAxiale:nomRationnel:='2-4-2';
			cm_SymetrieCentrale:nomRationnel:='2-4-3';
			cm_Translation:nomRationnel:='2-4-4';
			cm_TranslationPointImage:nomRationnel:='2-4-5';
			cm_RotAngleNum:nomRationnel:='2-4-6';
			cm_RotAxePointImage:nomRationnel:='2-4-7';
			cm_HomothetieDefinieParRapport:nomRationnel:='2-4-8';
			cm_HomothetieDefinieParImage:nomRationnel:='2-4-9';
			cm_Composee:nomRationnel:='2-4-10';
		cm_numerique:nomRationnel:='2-5';
			cm_VariableReelle:nomRationnel:='2-5-1';
			cm_VariableReelleLibre:nomRationnel:='2-5-2';
			cm_VariableEntiere:nomRationnel:='2-5-3';
			cm_VariableEntiereLibre:nomRationnel:='2-5-4';
			cm_calculGeometrique:nomRationnel:='2-5-5';
				cm_CalRayonCercle:nomRationnel:='2-5-5-1';
				cm_CalDistancePointDroite:nomRationnel:='2-5-5-2';
				cm_CalDistancePointPlan:nomRationnel:='2-5-5-3';
				cm_CalAireTriangle:nomRationnel:='2-5-5-4';
				cm_CalAireConvexe:nomRationnel:='2-5-5-5';
				cm_CalVolumeSolide:nomRationnel:='2-5-5-6';
				cm_CalAngleGeometrique:nomRationnel:='2-5-5-7';
				cm_CalAbscissePointSurDroite:nomRationnel:='2-5-5-8';
				cm_CalAbscissePointEspace:nomRationnel:='2-5-5-9';
				cm_CalOrdonneePointEspace:nomRationnel:='2-5-5-10';
				cm_CalCotePointEspace:nomRationnel:='2-5-5-11';
				cm_CalAbscisseVecteur:nomRationnel:='2-5-5-12';
				cm_CalOrdonneeVecteur:nomRationnel:='2-5-5-13';
				cm_CalCoteVecteur:nomRationnel:='2-5-5-14';
				cm_perimetrePolygone:nomRationnel:='2-5-5-15';
			cm_CalculAlgebrique:nomRationnel:='2-5-6';
			cm_Fonction:nomRationnel:='2-5-7';
				cm_FonctionNumerique:nomRationnel:='2-5-7-1';
        cm_FonctionExpression2var:nomRationnel:='2-5-7-2';
        cm_FonctionExpression3var:nomRationnel:='2-5-7-3';
        cm_fonctionDefinieParValeurs:nomRationnel:='2-5-7-4';
			cm_SuiteNonRecurrente:nomRationnel:='2-5-8';
			cm_SuiteRecurrenteDordre1:nomRationnel:='2-5-9';
			cm_SuiteRecurrenteDordre2:nomRationnel:='2-5-10';
      cm_indicePremierNul:nomRationnel:='2-5-11';
		cm_repere:nomRationnel:='2-6';
		cm_uniteDeLongueur:nomRationnel:='2-7';
		cm_vecteur:nomRationnel:='2-8';
			cm_CalculVectoriel:nomRationnel:='2-8-1';
			cm_VecteurRepere:nomRationnel:='2-8-2';
		cm_solide:nomRationnel:='2-9';
			cm_polyedre:nomRationnel:='2-9-1';
				cm_polyedreConvexe:nomRationnel:='2-9-1-1';
				cm_InterPolyedreDemiEspace:nomRationnel:='2-9-1-2';
				cm_InterPolyedres:nomRationnel:='2-9-1-3';
				cm_polyedreImage:nomRationnel:='2-9-1-4';
				cm_prismeRegulier:nomRationnel:='2-9-1-5';
				cm_pyramideReguliere:nomRationnel:='2-9-1-6';
				cm_polyedreEnveloppe:nomRationnel:='2-9-1-7';
			cm_sphereCentreRayon:nomRationnel:='2-9-2';
			cm_cylindreAxeRayon:nomRationnel:='2-9-3';
			cm_cone:nomRationnel:='2-9-4';
			cm_troncDeCone:nomRationnel:='2-9-5';
			{cm_calotteSpherique:nomRationnel:='2-9-6';}
			cm_patronPolyedre:nomRationnel:='2-9-6';
		cm_affichage:nomRationnel:='2-10';
			cm_F9ScalaireDejaDefini:nomRationnel:='2-10-1';
			cm_affichageLongueurSegment:nomRationnel:='2-10-2';
			cm_F9CoordonneesPoint:nomRationnel:='2-10-3';
			cm_AffichageEquationPlan:nomRationnel:='2-10-4';
      cm_AffichageTexte:nomRationnel:='2-10-5';
		cm_commande:nomRationnel:='2-11';
			cm_ComDessin:nomRationnel:='2-11-1';
			cm_ComDessinParEtapes:nomRationnel:='2-11-2';
			cm_ComTrace:nomRationnel:='2-11-3';
			cm_ComTraceALaDemande:nomRationnel:='2-11-4';
			cm_ComNettoyageTraces:nomRationnel:='2-11-5';
			cm_ComSelection:nomRationnel:='2-11-6';
			cm_ComAffectation:nomRationnel:='2-11-7';
			cm_ComAleatoire:nomRationnel:='2-11-8';
			cm_ComPosition:nomRationnel:='2-11-9';
			cm_comChangementdeVue:nomRationnel:='2-11-10';
				cm_ComVueMemorisee:nomRationnel:='2-11-10-1';
				cm_ComPlanDeFace:nomRationnel:='2-11-10-2';
				cm_ComRotationRelative:nomRationnel:='2-11-10-3';
				cm_ComRotationAbsolue:nomRationnel:='2-11-10-4';
			cm_ComCreationIterative:nomRationnel:='2-11-11';
			cm_ComRepetition:nomRationnel:='2-11-12';
			cm_comTableauDeValeurs:nomRationnel:='2-11-13';
      cm_comProjectionOblique:nomRationnel:='2-11-14';
	cm_piloter:nomRationnel:='3';
		cm_PiloterAuClavier:nomRationnel:='3-1';
		cm_ModifierParametresPilotage:nomRationnel:='3-2';
		cm_Boucler:nomRationnel:='3-3';
		cm_deBoucler:nomRationnel:='3-4';
		cm_AffecterVariableNumerique:nomRationnel:='3-5';
		cm_AffecterPointSurPoint:nomRationnel:='3-6';
		cm_AffecterPointParCoordonnees:nomRationnel:='3-7';
		cm_TempsActif:nomRationnel:='3-8';
		cm_DelaiDeMiseAlheure:nomRationnel:='3-9';
		cm_import:nomRationnel:='3-10';
	cm_afficher:nomRationnel:='4';
		cm_SelectionTraces:nomRationnel:='4-1';
		cm_ModeTrace:nomRationnel:='4-2';
		cm_ModeTraceAlaDemande:nomRationnel:='4-3';
		cm_Rappel:nomRationnel:='4-4';
		cm_Texte:nomRationnel:='4-5';
		cm_Lettres:nomRationnel:='4-6';
		cm_separerLettres:nomRationnel:='4-7';
		cm_oxyDessine:nomRationnel:='4-8';
		cm_ModeDeLoin:nomRationnel:='4-9';
		cm_ZoomIn:nomRationnel:='4-10';
		cm_ZoomOut:nomRationnel:='4-11';
		cm_filDeFer:nomRationnel:='4-12';
		cm_partiesCacheesEnPointille:nomRationnel:='4-13';
		cm_vuePlanIsole:nomRationnel:='4-14';
	cm_divers:nomRationnel:='5';
		cm_Style:nomRationnel:='5-1';
		cm_LimiteCadre:nomRationnel:='5-2';
		cm_Decadrer:nomRationnel:='5-3';
		cm_ModifierDupliquer:nomRationnel:='5-4';
		cm_RepeteCommandeEnCours:nomRationnel:='5-5';
		cm_RetraitObjet:nomRationnel:='5-6';
		cm_Renommer:nomRationnel:='5-7';
		cm_Historique:nomRationnel:='5-8';
		cm_filtrer:nomRationnel:='5-9';
			cm_Bloquer:nomRationnel:='5-9-1';
			cm_Debloquer:nomRationnel:='5-9-2';
			cm_InterdireAcces:nomRationnel:='5-9-3';
			cm_AutoriserAcces:nomRationnel:='5-9-4';
		cm_Proteger:nomRationnel:='5-10';
		cm_DeProteger:nomRationnel:='5-11';
		cm_ModifierMenus:nomRationnel:='5-12';
    cm_creerPrototype:nomRationnel:='5-13';
	cm_Editer:nomRationnel:='6';
		cm_Copier:nomRationnel:='6-1';
		cm_CopierAjuster:nomRationnel:='6-2';
		cm_CopierRappels:nomRationnel:='6-3';
		cm_Editertextefigure:nomRationnel:='6-4';
		cm_EditerCommentaire:nomRationnel:='6-5';
		cm_Annuler:nomRationnel:='6-6';
		cm_AnnulerAnnuler:nomRationnel:='6-7';
		cm_LimiterImage:nomRationnel:='6-8';
	cm_vue:nomRationnel:='7';
		cm_vueInitiale:nomRationnel:='7-1';
		cm_oyzDeFace:nomRationnel:='7-2';
		cm_oxyDeFace:nomRationnel:='7-3';
		cm_ozxDeFace:nomRationnel:='7-4';
		cm_planDeFace:nomRationnel:='7-5';
		cm_vuePrecedente:nomRationnel:='7-6';
		cm_vueSuivante:nomRationnel:='7-7';
		cm_planDeFaceMaintenu:nomRationnel:='7-8';
		cm_projectionOblique:nomRationnel:='7-9';
		cm_parametresProjection:nomRationnel:='7-10';
	else nomRationnel:='';
end;end;
{-----------------------------------------------------------------}
function cmParNomRationnel(nom:mot):word;
var cm:word;
begin for cm:=1 to MaxMenuModifiableGE do 
	if nomRationnel(cm)=nom then begin cmParNomRationnel:=cm;exit;end;
cmParNomRationnel:=0 ;end;
{-----------------------------------------------------------------}
Function ProtoAuMenu(fig:PfigureGeospace):boolean;
var i:byte;
begin with fig^ do begin result:=false;if BlocModeles=nil then exit;
with fig^,PblocModeles(figureMere^.blocModeles)^ do for i:=1 to NbModelesMax do
	 if Modele[i]<>nil then with Modele[i]^ do begin
    with figureDuModele^ do if figurePrototypeInterditAuMenu then continue;
		result:=true;exit;end;
end;end;
{-----------------------------------------------------------------}
function hMenuEnsOptions(EnsOptions:byteSet;fig:PfigureGeospace):hMenu;
var M0,M1,M2,M3:hMenu;ensembleMenus:byteSet;
	Q:array[0..256] of char;
	separateurEnFinDeM1,separateurEnFinDeM2,separateurEnFinDeM3:boolean;
  AvecProto:boolean;

	function texte(cm:word):Pchar;
		begin AffectePcharSelonNumero(cm,Q);texte:=Q ;end;
	procedure retireSeparateurEnfinDeM3;
		begin if (M3>0)and separateurEnFinDeM3 then begin separateurEnFinDeM3:=false;
		deleteMenu(M3,getMenuItemCount(M3)-1,MF_byPosition) ;end;end;
	procedure retireSeparateurEnfinDeM2;
		begin retireSeparateurEnfinDeM3;
		if (M2>0)and separateurEnFinDeM2 then begin separateurEnFinDeM2:=false;
		deleteMenu(M2,getMenuItemCount(M2)-1,MF_byPosition);end;end;
	procedure retireSeparateurEnfinDeM1;
		begin retireSeparateurEnfinDeM2;
		if (M1>0)and separateurEnFinDeM1 then begin separateurEnFinDeM1:=false;
		deleteMenu(M1,getMenuItemCount(M1)-1,MF_byPosition);end;end;
	procedure aj(cm:word);
		begin retireSeparateurEnFinDeM1;M1:=0;
		if not(lobyte(cm) in ensembleMenus) then exit;
		M1:=createPopUpMenu;appendMenu(M0,MF_popUp,M1,texte(cm));end;
	procedure ajSM2(cm:word);
		begin M2:=0;if (M1=0)or not(lobyte(cm) in ensembleMenus) then exit;
		M2:=createPopUpMenu;separateurEnFinDeM1:=false;
		appendMenu(M1,MF_popUp,M2,texte(cm));end;
	procedure ajSM3(cm:word);
		begin M3:=0;if (M2=0)or not(lobyte(cm) in ensembleMenus) then exit;
		M3:=createPopUpMenu;separateurEnFinDeM2:=false;
		appendMenu(M2,MF_popUp,M3,texte(cm));end;
	procedure ajIT2(cm:word);
		begin if (M1>0)and(cm in ensOptions) then begin separateurEnFinDeM1:=false;
		appendMenu(M1,MF_string,cm,texte(cm));end;end;
	procedure ajIT3(cm:word);
		begin if (M2>0)and(cm in ensOptions) then begin separateurEnFinDeM2:=false;
		appendMenu(M2,MF_string,cm,texte(cm));end;end;
	procedure aj______(cm:word);
		begin if (M3>0)and(cm in ensOptions) then begin separateurEnFinDeM3:=false;
		appendMenu(M3,MF_string,cm,texte(cm));end;end;
	procedure aj__(cm:word);
		begin retireSeparateurEnFinDeM2;
    if (cm<baseSousMenu)and(cm<>cm_prototype) then ajIT2(cm) else ajSM2(cm);end;
	procedure aj____(cm:word);
		begin retireSeparateurEnFinDeM3;
		if cm<baseSousMenu then ajIT3(cm) else ajSM3(cm);end;
	function vide(M:hMenu):boolean;
		begin vide:=(M=0)or(getMenuItemCount(M)=0);end;
	procedure aj__separateur;
		begin if vide(M1)or separateurEnFinDeM1 then exit;
		AppendMenu(M1,MF_SEPARATOR,0,NIL);separateurEnFinDeM1:=true;end;
	procedure aj____separateur;
		begin if vide(M2)or separateurEnFinDeM2 then exit;
		AppendMenu(M2,MF_SEPARATOR,0,NIL);separateurEnFinDeM2:=true;end;
	procedure aj______separateur;
		begin if vide(M3)or separateurEnFinDeM3 then exit;
		AppendMenu(M3,MF_SEPARATOR,0,NIL);separateurEnFinDeM3:=true;end;
{..................................}
	procedure ajTousProtos;
	var i:byte;
	begin with fig^,PblocModeles(figureMere^.blocModeles)^ do for i:=1 to NbModelesMax do
	 if Modele[i]<>nil then with Modele[i]^ do begin
    with figureDuModele^ do if figurePrototypeInterditAuMenu then continue;
		strPCopy(Q,copy(phrTitre,1,45));
		appendMenu(M2,MF_string,cm_DebutPrototype+i,Q);
	 end;
	end;
{..................................}

begin calculeMenusPermis(ensOptions,ensembleMenus);
AvecProto:=ProtoAuMenu(fig);
if AvecProto then include(ensembleMenus,lobyte(cm_Prototype));
if ensembleMenus=[] then begin hMenuEnsOptions:=0;exit;end;
M0:=CreatePopUpMenu;M1:=0;
separateurEnFinDeM1:=false;separateurEnFinDeM2:=false;separateurEnFinDeM3:=false;
aj(cm_Creer);
{menu point}
aj__(cm_Point);
aj____(cm_PointMobile);
aj______(cm_PointLibre);
aj______(cm_PointMobileDansPlan);
aj______(cm_PointMobileSurDroite);
aj______(cm_PointMobileSurDemiDroite);
aj______(cm_PointMobileSurSegment);
aj______(cm_PointMobileSurCercle);
aj______(cm_PointMobileSurArc);
aj______(cm_PointACoordonneesentieres);
aj______(cm_PointaAbscisseEntiere);
aj______(cm_pointLibreDansPolygone);
aj______(cm_pointLibreSurSphere);
aj____(cm_PointRepere);
aj______(cm_PointRepereEspace);
aj______(cm_PointRepereDansPlan);
aj______(cm_PointRepereSurDroite);
aj______(cm_PointRepereSurDemiDroite);
aj____(cm_InterDroites);
aj____(cm_InterDroitePlan);
aj____(cm_InterDroiteCercle);
aj______(cm_InterDC2pts);
aj______(cm_InterDC1pt);
aj____(cm_InterCercles);
aj______(cm_InterCC2pts);
aj______(cm_InterCC1pt);
aj____(cm_InterDroitesphere);
aj______(cm_InterDroiteSphere2pts);
aj______(cm_InterDroiteSphere1pt);
aj____(cm_milieu);
aj____(cm_centre);
aj______(cm_CentreDeGravite);
aj______(cm_CentreCercleInscrit);
aj______(cm_CentreCercleCirconscrit);
aj______(cm_Orthocentre);
aj______(cm_CentreCerclePredefini);
aj____(cm_Barycentre);
aj____(cm_Transformes);
aj______(cm_ParPredefinie);
aj______separateur;
aj______(cm_ParSymetrieAxiale);
aj______(cm_ParSymetrieCentrale);
aj______(cm_ParSymetriePlane);
aj______separateur;
aj______(cm_ParTranslation);
aj______(cm_ParTranslationPointImage);
aj______separateur;
aj______(cm_ParRotationAxeAngle);
aj______separateur;
aj______(cm_ParHomRapport);
aj______(cm_ParHomImage);
aj______separateur;
aj______(cm_ParProjectionOrthogonaleSurDroite);
aj______(cm_ParProjectionOrthogonaleSurPlan);
aj______(cm_ParProjectionSurPlanParallelementADroite);
{menu ligne}
aj__(cm_Ligne);
aj____(cm_Droite);
aj______(cm_Droites2pts);
aj______(cm_Parallele);
aj______(cm_droitePerpendiculaireAdroite);
aj______(cm_droitePerpendiculaireAplan);
aj______(cm_droiteInterPlans);
aj______(cm_Bissectrice);
aj______(cm_DroiteImage);
aj______(cm_DroiteVecteurDirecteur);
aj______(cm_DroiteAvecRepere);
aj______(cm_DroiteNommeeDeuxPoints);
aj____(cm_DemiDroite);
aj______(cm_DemiDroites);
aj______(cm_DemiDroiteNommee);
aj____(cm_Segment);
aj______(cm_Segments);
aj______(cm_SegmentNomme);
aj____(cm_PolygoneGE);
aj______(cm_PolygoneConvexeParSommets);
aj______(cm_sectionPlanPolyedre);
aj______(cm_polygoneImage);
aj______(cm_polygoneRegulier);
aj______(cm_polygoneEnveloppe);
aj____(cm_Cercle);
aj______(cm_CerPlanCentreRayon);
aj______(cm_CerPlanCentrePoint);
aj______(cm_CerAxePoint);
aj______(cm_CerCirconscrit);
aj______(cm_CerInscrit);
aj______(cm_interPlanSphere);
aj______(cm_cercleInterSpheres);
aj____(cm_ArcAxeOrigineExtremite);
aj____(cm_Courbe);
aj______(cm_CourbeParametree);
aj______(cm_CourbeLieu);
aj______(cm_grapheFonction);
aj____(cm_maillage);
aj______(cm_lieuA2pilotes);
aj______(cm_grapheFonctionA2variables);
{menu plan}
aj__(cm_plan);
aj____(cm_planPointDroite);
aj____(cm_planDeuxDroites);
aj____(cm_planParallele);
aj____(cm_planParalleleA2droites);
aj____(cm_planPerpendiculaire);
aj____(cm_planMediateur);
aj____(cm_planEquation);
aj____(cm_planRepere);
aj____(cm_planNommeTroisPoints);

{menu transformation}
aj__(cm_Transformation);
aj____(cm_SymetriePlane);
aj____(cm_SymetrieAxiale);
aj____(cm_SymetrieCentrale);
aj____separateur;
aj____(cm_Translation);
aj____(cm_TranslationPointImage);
aj____separateur;
aj____(cm_RotAngleNum);
aj____(cm_RotAxePointImage);
aj____separateur;
aj____(cm_HomothetieDefinieParRapport);
aj____(cm_HomothetieDefinieParImage);
aj____separateur;
aj____(cm_Composee);
{menu numerique}
aj__(cm_Numerique);
aj____(cm_VariableReelle);
aj____(cm_VariableReelleLibre);
aj____separateur;
aj____(cm_VariableEntiere);
aj____(cm_VariableEntiereLibre);
aj____separateur;
aj____(cm_CalculGeometrique);
aj______(cm_CalRayonCercle);
aj______(cm_CalDistancePointDroite);
aj______(cm_CalDistancePointPlan);
aj______(cm_CalAireTriangle);
aj______(cm_CalAireConvexe);
aj______(cm_CalVolumeSolide);
aj______(cm_CalAngleGeometrique);
aj______separateur;
aj______(cm_CalAbscissePointSurDroite);
aj______(cm_CalAbscissePointEspace);
aj______(cm_CalOrdonneePointEspace);
aj______(cm_CalCotePointEspace);
aj______(cm_CalAbscisseVecteur);
aj______(cm_CalOrdonneeVecteur);
aj______(cm_CalCoteVecteur);
aj______(cm_perimetrePolygone);
aj____(cm_CalculAlgebrique);
aj____separateur;
aj____(cm_Fonction);
aj______(cm_FonctionNumerique);
aj______(cm_FonctionExpression2var);
aj______(cm_FonctionExpression3var);
aj______(cm_FonctionDefinieParValeurs);
aj____(cm_SuiteNonRecurrente);
aj____(cm_SuiteRecurrenteDordre1);
aj____(cm_SuiteRecurrenteDordre2);
aj____separateur;
aj____(cm_indicePremierNul);
{autres menus de CREER}
aj__(cm_Repere);
aj__(cm_UniteDeLongueur);
aj__(cm_Vecteur);
aj____(cm_CalculVectoriel);
aj____(cm_VecteurRepere);
aj__separateur;
aj__(cm_solide);
aj____(cm_polyedre);
aj______(cm_polyedreConvexe);
aj______(cm_InterPolyedreDemiEspace);
aj______(cm_InterPolyedres);
aj______(cm_polyedreImage);
aj______(cm_prismeRegulier);
aj______(cm_pyramideReguliere);
aj______(cm_polyedreEnveloppe);
aj____(cm_sphereCentreRayon);
aj____(cm_cylindreAxeRayon);
aj____(cm_cone);
aj____(cm_troncDeCone);
{aj____(cm_calotteSpherique);}
aj____(cm_patronPolyedre);
{le menu prototype éventuel}
if AvecProto then begin	aj__separateur;aj__(cm_prototype);ajTousProtos;end;
{les menus suivants de CREER}
aj__separateur;
aj__(cm_Affichage);
aj____(cm_F9ScalaireDejaDefini);
aj____(cm_affichageLongueurSegment);
aj____(cm_F9CoordonneesPoint);
aj____(cm_AffichageEquationPlan);
aj____(cm_AffichageTexte);
aj__separateur;
aj__(cm_Commande);
aj____(cm_ComDessin);
aj____(cm_ComDessinParEtapes);
aj____(cm_ComTrace);
aj____(cm_ComTraceALaDemande);
aj____(cm_ComNettoyageTraces);
aj____(cm_ComSelection);
aj____separateur;
aj____(cm_ComAffectation);
aj____(cm_ComAleatoire);
aj____(cm_ComPosition);
aj____separateur;
aj____(cm_comChangementDeVue);
aj______(cm_ComVueMemorisee);
aj______(cm_ComPlanDeFace);
aj______(cm_ComRotationRelative);
aj______(cm_ComRotationAbsolue);
aj____separateur;
aj____(cm_ComCreationIterative);
aj____(cm_ComRepetition);
aj____(cm_comTableauDeValeurs);
aj____separateur;
aj____(cm_ComProjectionOblique);

{autres menus}
aj(cm_Piloter);
aj__(cm_PiloterAuClavier);
aj__(cm_ModifierParametresPilotage);
aj__separateur;
aj__(cm_boucler);
aj__(cm_deboucler);
aj__separateur;
aj__(cm_AffecterVariableNumerique);
aj__(cm_AffecterPointSurPoint);
aj__(cm_AffecterPointParCoordonnees);
aj__separateur;
aj__(cm_tempsActif);
aj__(cm_delaiDeMiseAlheure);
aj__separateur;
aj__(cm_import);
aj(cm_Afficher);
aj__(cm_SelectionTraces);
aj__(cm_ModeTrace);
aj__(cm_ModeTraceAlaDemande);
aj__separateur;
aj__(cm_Rappel);
aj__(cm_Texte);
aj__separateur;
aj__(cm_Lettres);
aj__(cm_separerLettres);
aj__(cm_OxyDessine);
aj__(cm_ModeDeLoin);
aj__separateur;
aj__(cm_ZoomIn);
aj__(cm_ZoomOut);
aj__separateur;
aj__(cm_filDeFer);
aj__(cm_partiesCacheesEnPointille);
aj__separateur;
aj__(cm_vuePlanIsole);
aj(cm_Divers);
aj__(cm_Style);
aj__(cm_LimiteCadre);
aj__(cm_Decadrer);
aj__separateur;
aj__(cm_ModifierDupliquer);
aj__(cm_RepeteCommandeEnCours);
aj__(cm_RetraitObjet);
aj__(cm_Renommer);
aj__separateur;
aj__(cm_Historique);
aj__separateur;
aj__(cm_Filtrer);
aj____(cm_Bloquer);
aj____(cm_Debloquer);
aj____(cm_InterdireAcces);
aj____(cm_AutoriserAcces);
aj__(cm_Proteger);
aj__(cm_DeProteger);
aj__(cm_ModifierMenus);
aj__(cm_creerPrototype);
aj(cm_Editer);
aj__(cm_Copier);
aj__(cm_CopierAjuster);
aj__(cm_CopierRappels);
aj__separateur;
aj__(cm_Editertextefigure);
aj__(cm_EditerCommentaire);
aj__separateur;
aj__(cm_Annuler);
aj__(cm_AnnulerAnnuler);
aj__separateur;
aj__(cm_LimiterImage);
aj(cm_vue);
aj__(cm_vueInitiale);
aj__separateur;
aj__(cm_oyzDeFace);
aj__(cm_oxyDeFace);
aj__(cm_ozxDeFace);
aj__(cm_planDeface);
aj__separateur;
aj__(cm_vuePrecedente);
aj__(cm_vueSuivante);
aj__separateur;
aj__(cm_planDeFaceMaintenu);
aj__separateur;
aj__(cm_projectionOblique);
aj__(cm_parametresProjection);
retireSeparateurEnFinDeM1;
AffectePcharSelonNumero(PhrSuppAide,Q);appendMenu(M0,MF_string,cm_aide,Q);
hMenuEnsOptions:=M0;end;
{-----------------------------------------------------------------}
procedure normaliseNomRationnel(var nom:mot);
  procedure remplace(ancien,nouveau:chaine10;var texte:string);
	var i:byte;
	begin repeat i:=pos(ancien,texte);
	if i<>0 then begin delete(texte,i,length(ancien));insert(nouveau,texte,i);end;
	until i=0;end;
begin remplaceMot(nom,'10','A');remplaceMot(nom,'11','B'); remplaceMot(nom,'12','C');
remplaceMot(nom,'13','D');remplaceMot(nom,'14','E');
remplaceMot(nom,'15','F');retireCaracteresMot(nom,['-']);end;
{-----------------------------------------------------------------}
procedure listeOrdonneeDesCm(var nbCm:word;var cm:array350word);
type Pvarloc=^TvarLoc;
		 TvarLoc=record nomRatio:array[1..350] of chaine10;
			nom:mot;end;
var i,j,k:word;varLoc:PvarLoc;
begin new(varLoc);with varLoc^ do begin
{on récolte les cm en normalisant le nom}
nbcm:=0;
for i:=1 to 290 do
	begin nom:=nomRationnel(i);
	if nom='' then continue;normaliseNomRationnel(nom);
	inc(nbCm);cm[nbCm]:=i;nomRatio[nbCm]:=nom;end;
{on met en ordre }
for j:=1 to NbCm-1 do for k:=j+1 to NbCm do if nomRatio[j]>nomRatio[k] then begin
	nom:=nomRatio[k];nomRatio[k]:=nomRatio[j];nomRatio[j]:=nom;
	i:=cm[k];cm[k]:=cm[j];cm[j]:=i;end;
end;dispose(varLoc);end;
{-----------------------------------------------------------------}
procedure listeOptionsInterdites(ensOptions:byteSet;var nbCm:byte;var cm:array350word);
type Pvarloc=^TvarLoc;
		 TvarLoc=record cmTous:array350word;
			nbCmTous:word;
			ens:byteSet;end;
var i:word;varLoc:PvarLoc;
begin new(varLoc);with varLoc^ do begin
listeOrdonneeDesCm(nbCmTous,cmTous);
nbCm:=0;
for i:=1 to nbCmTous do
	if (cmTous[i]<baseSousMenu)and(cmTous[i] in ensCmMenusModifiables) then begin {c'est un item}
		if not(cmTous[i] in ensOptions) then begin
			inc(nbCm);cm[nbcm]:=cmTous[i];end;{on enregistre l'item interdit}
	end else begin{c'est un sous-menu}
		ensembleOptionsDeCm(cmTous[i],ens);
		if ens*ensOptions=[] then begin{toutes les options de ce sous-menu sont interdites}
			inc(nbCm);cm[nbcm]:=cmTous[i];{on enregistre le sous-menu interdit}
			ensOptions:=ensOptions+ens;{les options de ce sous-menu ne sont plus à interdire}
			end;
		end;
end;dispose(varLoc);end;
{-----------------------------------------------------------------}
procedure interditCmDeNomRationnel(var nom:mot;var ensOptions:byteSet;var codeErreur:word);
var cm:word;ens:byteSet;
begin cm:=cmParNomRationnel(nom);
if cm=0 then begin codeErreur:=er_numeroMenuIncorrect;exit;end;
ensembleOptionsDeCm(cm,ens);ensOptions:=ensOptions-ens;end;
{-----------------------------------------------------------------}
procedure AutoriseCmDeNomRationnel(var nom:mot;var ensOptions:byteSet;var codeErreur:word);
var cm:word;ens:byteSet;
begin cm:=cmParNomRationnel(nom);
if cm=0 then begin codeErreur:=er_numeroMenuIncorrect;exit;end;
ensembleOptionsDeCm(cm,ens);ensOptions:=ensOptions+ens;end;
{-----------------------------------------------------------------}
procedure miseAjourBoutons(fig:PfigureGeospace;blocBoutons:PblocBoutons);
var i:byte;
begin with fig^,blocBoutons^ do begin
modeTraceOuAlaDemande:=modeTrace or modeTraceAlaDemande;
ensBoutonsEnabled:=EnsembleOptions;
if modeTraceOuAlaDemande then ensBoutonsEnabled:=ensBoutonsEnabled
	-[cm_style,cm_ZoomIn,cm_ZoomOut,cm_repeteCommandeEnCours,cm_modifierDupliquer];
if modeTrace then exclude(ensBoutonsEnabled,cm_modeTraceAlaDemande);
if modeTraceAlaDemande then exclude(ensBoutonsEnabled,cm_modeTrace);
if historiqueEnCours then ensBoutonsEnabled:=ensBoutonsEnabled
	-[cm_style,cm_modeTraceAlaDemande,cm_modeTrace,cm_repeteCommandeEnCours,cm_modifierDupliquer];
ensBoutonsDown:=[];
if OC[NumRxyz].GD.ADessiner then include(ensBoutonsDown,cm_OxyDessine);
if modeTrace then include(ensBoutonsDown,cm_modeTrace);
if modeTraceAlaDemande then include(ensBoutonsDown,cm_modeTraceAlaDemande);
if CadreImpressionCopieAffiche then include(ensBoutonsDown,cm_LimiterImage);
if AvoirDeLoin then include(ensBoutonsDown,cm_ModeDeLoin);
if tempsActif then include(ensBoutonsDown,cm_tempsActif);
if filDeFer then include(ensBoutonsDown,cm_filDeFer);
if partiesCacheesEnPointille then include(ensBoutonsDown,cm_partiesCacheesEnPointille);
if projectionOblique then include(ensBoutonsDown,cm_projectionOblique);
if vuePlanIsole then include(ensBoutonsDown,cm_vuePlanIsole);
if planDeFaceMaintenu then include(ensBoutonsDown,cm_planDeFaceMaintenu);
if filDeFer then exclude(ensBoutonsEnabled,cm_partiesCacheesEnPointille);
end;end;
{-----------------------------------------------------------------}
procedure miseAjourMenus(fig:PfigureGeospace;blocMenus:PblocMenus);
var i:byte;
begin with fig^,blocMenus^ do begin
modeTraceOuAlaDemande:=modeTrace or modeTraceAlaDemande;
modeHistorique:=historiqueEnCours;
ensItemEnabled:=EnsembleOptions;
if modeTrace or modeTraceAlaDemande then ensItemEnabled:=ensItemEnabled
	-[cm_SelectionTraces,cm_ZoomIn,cm_ZoomOut,cm_CopierRappels,
			cm_EditerTexteFigure,cm_EditerCommentaire,cm_Annuler,cm_AnnulerAnnuler]
  -ensCmMenuCreer-ensCmMenuDivers;
if historiqueEnCours then ensItemEnabled:=ensItemEnabled
	-[cm_SelectionTraces,cm_CopierRappels,
			cm_EditerTexteFigure,cm_EditerCommentaire,cm_Annuler,cm_AnnulerAnnuler]
      -ensCmMenuCreer-ensCmMenuDivers+[cm_historique];  
if modeTrace then exclude(ensItemEnabled,cm_modeTraceAlaDemande);
if modeTraceAlaDemande then exclude(ensItemEnabled,cm_modeTrace);
ensItemChecked:=[];
if OC[NumRxyz].GD.ADessiner then include(ensItemChecked,cm_OxyDessine);
if modeTrace then include(ensItemChecked,cm_modeTrace);
if modeTraceAlaDemande then include(ensItemChecked,cm_modeTraceAlaDemande);
if historiqueEnCours then include(ensItemChecked,cm_historique);
if tempsActif then include(ensItemChecked,cm_tempsActif);
if import then include(ensItemChecked,cm_import);
if CadreImpressionCopieAffiche then include(ensItemChecked,cm_LimiterImage);
if AvoirDeLoin then include(ensItemChecked,cm_ModeDeLoin);
if OkLettres then include(ensItemChecked,cm_Lettres);
if filDeFer then include(ensItemChecked,cm_filDeFer);
if partiesCacheesEnPointille then include(ensItemChecked,cm_partiesCacheesEnPointille);
if projectionOblique then include(ensItemChecked,cm_projectionOblique);
if vuePlanIsole then include(ensItemChecked,cm_vuePlanIsole);
if planDeFaceMaintenu then include(ensItemChecked,cm_planDeFaceMaintenu);
if filDeFer then exclude(ensItemEnabled,cm_partiesCacheesEnPointille);
Nbprotos:=0;baseTagsProto:=cm_debutPrototype;
if blocModeles<>nil then with PblocModeles(blocModeles)^ do
	for i:=1 to NbModelesMax do
	 if Modele[i]<>nil then with Modele[i]^ do begin
     with figureDuModele^ do if figurePrototypeInterditAuMenu then continue;
    if NbProtos=15 then break;
		inc(NbProtos);titreProto[NbProtos]:=phrTitre;
    tagProto[NbProtos]:=cm_debutPrototype+i;
    end;
end;end;
{-----------------------------------------------------------------}
procedure GEmiseAjourMenus(numero:integer;blocMenus:PblocMenus);
begin if existeFigureDeNumero(numero) then
	miseAjourMenus(tableDesFigures[numero],blocMenus);end;
{-----------------------------------------------------------------}
procedure GEmiseAjourBoutons(numero:integer;blocBoutons:PblocBoutons);
begin if existeFigureDeNumero(numero) then
	miseAjourBoutons(tableDesFigures[numero],blocBoutons);end;
{-----------------------------------------------------------------}

procedure ActualiseMenuFigure(fig:PfigureGeospace);
var i:byte;
begin with fig^ do begin
if menuFigure<>0 then begin
	EnsembleGrises:=[];
	Decoche(menuFigure,cm_ModeTrace);
	Decoche(menuFigure,cm_ModeTraceAlaDemande);
	for i:=1 to 255 do if i in EnsembleOptions then degrise(menuFigure,i);
	if modeTrace or ModeTraceALaDemande or historiqueEnCours then begin
		EnsembleGrises:=[cm_creer,cm_Divers,cm_SelectionTraces,cm_ZoomIn,cm_ZoomOut,cm_CopierRappels,
		cm_EditerTexteFigure,cm_EditerCommentaire,cm_Annuler,cm_AnnulerAnnuler];
		if ModeTrace then begin
			Coche(menuFigure,cm_ModeTrace);
			EnsembleGrises:=EnsembleGrises+[cm_ModeTraceAlaDemande];
		end;
		if ModeTraceALaDemande then begin
			Coche(menuFigure,cm_ModeTraceALaDemande);
			EnsembleGrises:=EnsembleGrises+[cm_ModeTrace];
		end;
    if HistoriqueEnCours then begin
			Coche(menuFigure,cm_historique);
			EnsembleGrises:=EnsembleGrises+[cm_ModeTraceAlaDemande,cm_ModeTrace]
      	-[cm_divers,cm_historique];
      grise(menuFigure,cm_filtrer);  
		end;
	end;
	if tempsActif then coche(menuFigure,cm_tempsActif)
		else decoche(MenuFigure,cm_tempsActif);
  if historiqueEnCours then coche(menuFigure,cm_historique)
		else decoche(menuFigure,cm_historique);  
	if import then coche(menuFigure,cm_import)
		else decoche(menuFigure,cm_import);
	if filDeFer then begin
		coche(menuFigure,cm_filDeFer);EnsembleGrises:=EnsembleGrises+[cm_partiesCacheesEnPointille];
	end else decoche(menuFigure,cm_filDeFer);
	if partiesCacheesEnPointille then
		coche(menuFigure,cm_partiesCacheesEnPointille)
		else decoche(menuFigure,cm_partiesCacheesEnPointille);
	if CadreImpressionCopieAffiche then coche(menuFigure,cm_LimiterImage)
		else Decoche(menuFigure,cm_LimiterImage);
  if GPtableDesVariablesPartagees^.versionBridee then ensembleGrises:=
  	ensembleGrises+[cm_copier,cm_copierAjuster,cm_copierRappels];
	for i:=1 to 255 do if i in EnsembleOptions*EnsembleGrises then grise(menuFigure,i);
	{if not annulerPossible then Grise(h,cm_annuler);
	if not annulerAnnulerPossible then Grise(h,cm_annulerAnnuler);}
	with OC[numRxyz].GD do if ADessiner then Coche(menuFigure,cm_OxyDessine)
		else DeCoche(menuFigure,cm_OxyDessine);
	if AvoirDeLoin then Coche(menuFigure,cm_ModeDeLoin)
		else DeCoche(menuFigure,cm_ModeDeLoin);
	if OkLettres then Coche(menuFigure,cm_Lettres)
		else Decoche(menuFigure,cm_Lettres);
	if projectionOblique then coche(menuFigure,cm_projectionOblique)
		else decoche(menuFigure,cm_projectionOblique);
	if vuePlanIsole then coche(menuFigure,cm_vuePlanIsole)
		else decoche(menuFigure,cm_vuePlanIsole);
	if planDeFaceMaintenu then coche(menuFigure,cm_planDeFaceMaintenu)
		else decoche(menuFigure,cm_planDeFaceMaintenu);
  end;
if figureDeGeoplace then PostMessage(fenetre,Wm_User+Wm_AgitSurMenuPrincipal,0,0);
	{pour les menus et boutons de Geoplace}
end;end;
{-----------------------------------------------------------------}
procedure GEdetruitMenufigure(numero:integer);
begin if existeFigureDeNumero(numero) then with tableDesFigures[numero]^
do if menuFigure<>0 then begin nettoieMenu(menuFigure);menuFigure:=0;end;end;
{-----------------------------------------------------------------}
procedure GEdetruitMenufigures;
var numero:integer;
begin for numero:=1 to NumeroFigMax do GEdetruitMenuFigure(numero);end;
{-----------------------------------------------------------------}
procedure GEcreeMenuFigure(numero:integer); {Pour la langue}
var mess:Tmsg;messageEnCours:Tmessage;
begin if not existeFigureDeNumero(numero) then exit;
with tableDesFigures[numero]^ do begin
if menuFigure=0 then begin 
	menuFigure:=hMenuEnsOptions(EnsembleOptions,tableDesFigures[numero]);
	if menufigure=0 then exit;
	actualiseMenuFigure(tableDesFigures[numero]);
	end;
if PeekMessage(mess,fenetre,wm_command,wm_command,pm_remove) then
  with messageEnCours do begin msg:=wm_command;wparam:=mess.wParam;
TraiteMessageGEParNumero(Numero,messageEnCours);end;
end;end;
{-----------------------------------------------------------------}
procedure GEAfficheMenu(numero:integer);
var mess:Tmsg;messageEnCours:Tmessage;
begin if not existeFigureDeNumero(numero) then exit;
with tableDesFigures[numero]^ do begin
if menuFigure=0 then begin menuFigure:=hMenuEnsOptions(EnsembleOptions,tableDesFigures[numero]);
	if menufigure=0 then exit;
	actualiseMenuFigure(tableDesFigures[numero]);end;
TrackPopUpMenu(menuFigure,TPM_RIGHTALIGN or TPM_BOTTOMALIGN,
	Mouse.CursorPos.x,Mouse.CursorPos.y,0,fenetre,NIL);
if PeekMessage(mess,fenetre,wm_command,wm_command,pm_remove) then
  with messageEnCours do begin msg:=wm_command;wparam:=mess.wParam;
TraiteMessageGEParNumero(Numero,messageEnCours);
end;end;end;
{-----------------------------------------------------------------}
function GEMenuDeLaFigure(numero:integer):hMenu;
begin if existeFigureDeNumero(numero) then
result:=tableDesFigures[numero]^.menuFigure else result:=0;
end;
{-----------------------------------------------------------------}
begin end.
