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
{version du 19-12-2002}
unit GEEdit;
interface

uses
	Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
	StdCtrls, ComCtrls, Menus,GCconst,GEConst,Basetype,BaseProc,GEType,GEfrigo,GETexFig,
  GEmodele,GEctExpr,GEExeTex,GEmenu,GEcreObj,GEDesFig,GEClose,GEpreMob,GEnumero,
  GEatome,ExtCtrls,GPGEImpor,GEpredes;

type
	TFenetreEditeur = class(TForm)
		MainMenu1: TMainMenu;
    Appliquer: TMenuItem;
    Copier: TMenuItem;
    Charger: TMenuItem;
    Enregistrer: TMenuItem;
    Editer: TMenuItem;
    Annuler: TMenuItem;
    Couper: TMenuItem;
    Coller: TMenuItem;
		Supprimer: TMenuItem;
    Selectionnertout: TMenuItem;
    Fichier: TMenuItem;
		Enregistrersous: TMenuItem;
    Memo: TRichEdit;
    AideEtPhrases: TMenuItem;
    Aide1: TMenuItem;
    ListeDesPhrases: TMenuItem;
    Splitter1: TSplitter;
    ArborescenceDesPhrases: TTreeView;{Le treeview}
    Memo2: TMemo;
    Imprimer: TMenuItem;
    PanelAutreTexte: TPanel;
    labelNomAutreTexte: TLabel;
    MemoAutreTexte: TRichEdit;
    AutreTexte: TMenuItem;
    OuvrirAutreTexte: TMenuItem;
    FermerAutreTexte: TMenuItem;
    FermerEditeur: TMenuItem;
    EnregistrerAutreTexte: TMenuItem;
    EnregistrerSousAutreTexte: TMenuItem;
    ImprimerAutreTexte: TMenuItem;
    AppliquerAutreTexte: TMenuItem;
    separateur: TMenuItem;
		procedure AppliquerClick(Sender: TObject);
		procedure CopierClick(Sender: TObject);
		procedure ChargerClick(Sender: TObject);
		procedure EnregistrerClick(Sender: TObject);
		procedure AnnulerClick(Sender: TObject);
		procedure SelectionnertoutClick(Sender: TObject);
		procedure SupprimerClick(Sender: TObject);
		procedure CollerClick(Sender: TObject);
    procedure CouperClick(Sender: TObject);
    procedure EnregistrersousClick(Sender: TObject);
    procedure MemoChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure MemoKeyPress(Sender: TObject; var Key: Char);
    procedure ImprimerClick(Sender: TObject);
    procedure ArborescenceDesPhrasesMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ListedesphrasesClick(Sender: TObject);
    procedure Aide1Click(Sender: TObject);
    procedure OuvrirAutreTexteClick(Sender: TObject);
    procedure FermerAutreTexteClick(Sender: TObject);
    procedure FermerEditeurClick(Sender: TObject);
    procedure MemoAutreTexteChange(Sender: TObject);
    procedure MemoSelectionChange(Sender: TObject);
	public
	 FigureDemandeuse:PFigureGeospace;
	 NumeroFigureDemandeuse:byte;
   ligneErreur:integer;
   memoModifie,memoAuxiliaireModifie:boolean;
   nomFichierAutreTexte:string;
   bout:string;
   sousBoiteOuvrante:boolean;
   function ligneCurseur:integer;
   procedure insereMot(ch:mot);
	end;

procedure GEAfficheEditeurFigure(NumeroFig:smallint);stdcall;
procedure focusFenetreEditeur;
procedure fermeFenetreEditeur;
procedure ReCreeFigureDapresTexte(fig:PfigureGeospace;texte:Pchar;
	var reussi:boolean;var ligneErreur:integer;AvecMessageBox:boolean);
 {AvecMessageBox est à true quand l'appel vient de l'éditeur et à false quand l'appel vient de
 executeLigne (en fait texte)}

implementation
uses GEfenFig;
{$R *.DFM}
var FenetreEditeur:TFenetreEditeur;

procedure ReCreeFigureDapresTexte(fig:PfigureGeospace;texte:Pchar;
	var reussi:boolean;var ligneErreur:integer;AvecMessageBox:boolean);
var stockFocus:Hwnd;P,Q: array[0..256]of char;
begin with fig^ do begin
GEdetruitMenuFigure(numeroFigure);
frigoFigure(fig);blocModeles:=nil;{car le pointeur a été recopié et non dédoublé
et la procédure reinitfigure ne doit pas le détruire}
reInitFigure(fig);
executerPhrasesDifferees:=false;
ligneErreur:=executeTexteFigure(fig,texte,1);
executerPhrasesDifferees:=true;
reussi:=ligneErreur=0;
stockFocus:=getFocus; messageBoxAppele:=true;
AffectePcharSelonNumero(PhrSuppEditeurCeTexteEstExecutable,P);
AffectePcharSelonNumero(MessGoSaisieAttention,Q);
if AvecMessageBox and (fenetre<>0) then reussi:=reussi and
	(MessageBox(0,P,Q,mb_YesNo or MB_ICONEXCLAMATION or MB_DEFBUTTON2 or MB_taskModal)<>ID_NO);
messageBoxAppele:=false;setFocus(stockFocus);
if reussi then begin
  rotVerticaleInit:=rotVerticale;rotHorizontaleInit:=rotHorizontale;rotFrontaleInit:=rotFrontale;
  frigoProvisoire[profondeurFrigo]^.figureMere:=frigoProvisoire[profondeurFrigo];
	metAuFrigo(fig,frigoProvisoire[profondeurFrigo]);
	if frigoProvisoire[profondeurFrigo]^.blocModeles<>nil then disposeBlocModeles(frigoProvisoire[profondeurFrigo]);
  detruitFrigo;
  if delaiTempsModifie then begin delaiTempsModifie:=false;
		if tempsActif and (fenetreCourrier<>0) then begin killTimer(fenetreCourrier,timer_Id);
			setTimer(fenetreCourrier,timer_Id,delaiTemps,nil);
      end;end;
  if import and (blocImportFig=nil) then newBlocImport(fig);
  disposeBlocDessin(blocAdessiner);newBlocDessin(blocAdessiner);
  disposeDessinTournable(dessinTournable);newDessinTournable(dessinTournable);
  AppliqueNouveauCadre(fig);
  if fig^.paragrapheAexecutionDifferee<>nil then
    	postMessage(GPtableDesVariablesPartagees.fenetreMereDeGE32,wm_User+wm_fenetreDLL,0,65536*fig^.numeroFigure+id_executionDifferee);
  actualiseMenuFigure(fig);
  figureModifiee:=true;
  actualiserTexteSelonFig(numeroFigure,true);end
else begin
  GEdetruitMenuFigure(numeroFigure);recupereFrigoLocal(fig);
  if not avecMessageBox then {demande en provenance de visual basic}
		info(PhraseDeNumero(PhrSuppEditeurTexteIncorrect),nomFigure);
	end;
exportePosition(fig);
end;end;
{-----------------------------------------------------------------}
Procedure RemplitArborescence(var A:TTreeView);
{le TreeView est initialisé avec les 'T(identificateurs)' des chaines à voir.
On remplace ces 'T(identificateurs)' par les chaines correspndantes nettoyées; cf GPEdit.pas}
var index:integer;
 procedure T(NumeroPhrase:integer);
 var NomChaine,Chaine:string;i:integer;
	begin
	NomChaine:=A.Items[index].Text;Chaine:=PhrasedeNumero(NumeroPhrase);
	{cas particulier la phrase couleur de fond: on écrit: "Couleur de fond: couleur RVB("}
	if numeroPhrase=phrCouleurDeFond then begin delete(chaine,pos('#',chaine),2);
		 chaine:=chaine+phraseDeNumero(MotSuppCouleurRVB);end;
	for i:=length(Chaine) downto 1 do if Chaine[i]='&' then delete(Chaine,i,1);{pour les chaines de menus}
	for i:=length(Chaine) downto 1 do if Chaine[i]='#' then begin delete(Chaine,i,2);insert(' ? ',Chaine,i);end;{remplace '#n' par ' ? '}
	if pos('T(Mot',NomChaine)=1 then A.Items[index].Text:='...'+Chaine+'...'{mot: encadrer de '...': cf ArborescenceDesPhrasesMouseDown}
	else A.Items[index].Text:=Chaine;
	inc(index)
	end;
begin A.font.height:=8;
 index:=0;
{!!! respecter la hiérarchie avec des tabs: PAS D'ESPACES, QUE DES TABS!!!}
{Pour créer le fichier texte pour le treeview, copier l'abre-ci dessous dans un fichier texte}
//Par F11 sous Delphi ouvrir l'inspecteur d'objets, ouvrir (deuxième F11 si necessaire) celui du Treeview
//Sélectionner Items, cliquer sur le bouton: ouverture d'une boîte de dialogue, charger le fichier texte
T(PhrOuvreListePhrasesCreationPourTreeview);
	T(cm_Point);
		T(cm_PointMobile);
			T(phrRapPointLibre);
			T(phrRapPointMobileDansPlan);
			T(phrRapPointMobileSurDroite);
			T(phrRapPointMobileSurDemiDroite);
			T(phrRapPointMobileSurSegment);
			T(phrRapPointMobileSurCercle);
			T(phrRapPointMobileSurArc);
			T(phrRapPointACoordEntieres);
			T(phrRapPointaAbscisseEntiere);
			T(phrRapPointLibreDansPolygone);
			T(phrRapPointLibreSurSphere);
		T(cm_pointRepere);
			T(phrRapPointRepereEspaceUL);
			T(phrRapPointRepereEspace);
			T(phrRapPointReperePlanUL);
			T(phrRapPointReperePlan);
			T(phrRapPointRepereDroiteUL);
			T(phrRapPointRepereDroite);
			T(phrRapPointSurDemiDroite);
		T(phrRapPointInterDroites);
		T(phrRapInterDroitePlan);
		T(cm_InterDroiteCercle);
			T(phrRapUnPointInterDroiteCercle);
			T(phrRapPointInterDroiteCercleAutre);
		T(cm_InterCercles);
			T(phrRapUnPointInterDeuxCercles);
			T(phrRapPointInterDeuxCerclesAutre);
		T(cm_InterDroiteSphere);
			T(phrRapInterDroiteSphere2pts);
			T(phrRapInterDroiteSphere1pt);
		T(phrRapMilieu);
		T(cm_Centre);
			T(phrRapCentreDeGravite);
			T(phrRapCentreDuCercleInscrit);
			T(phrRapCentreDuCercleCirconscrit);
			T(phrRapOrthocentre);
			T(phrRapCentreCercle);
		T(phrRapBarycentreUL);
		T(phrRapBarycentre);
		T(cm_Transformes);
			T(phrRapPointImageParTransformationPredefinie);
			T(phrRapPointImageParSymetrieAxiale);
			T(phrRapPointImageParSymetrieCentrale);
			T(phrRapPointImageParSymetriePlane);
			T(phrRapPointImageParTranslationUL);
			T(phrRapPointImageParTranslation);
			T(phrRapParTranslationPointImage);
			T(phrRapPointImageParRotationAxeAngleUL);
			T(phrRapPointImageParRotationAxeAngle);
			T(phrRapPointImageParHomothetieDeRapportDonneUL);
			T(phrRapPointImageParHomothetieDeRapportDonne);
			T(phrRapPointImageParHomothetieDonneePar2Points);
			T(phrRapPointImageParProjectionOrthogonaleSurDroite);
			T(phrRapPointImageParProjectionOrthogonaleSurPlan);
			T(phrRapPointImageParProjectionSurPlanParallelementADroite);
	T(cm_Ligne);
		T(cm_Droite);
			T(phrRapDroite);
			T(phrRapDroiteParallele);
			T(phrRapDroitePerpendiculaire);
			T(phrRapDroitePerpendiculaireAplan);
			T(phrRapDroiteInterPlans);
			T(phrRapBissectrice);
			T(phrRapDroiteImage);
			T(phrRapDroitevecteurDirecteurUL);
			T(phrRapDroiteVecteurDirecteur);
			T(phrRapDroiteAvecRepereUL);
			T(phrRapDroiteAvecRepere);
			T(phrRapDroiteNommeeDeuxPoints);
		T(cm_DemiDroite);
			T(phrRapDemiDroite);
			T(phrRapDemiDroiteNommee);
		T(cm_Segment);
			T(phrRapSegment);
			T(phrRapSegmentNomme);
		T(cm_polygoneGE);
			T(phrRapPolygoneConvexeDefiniParSommets);
			T(phrRapSectionPlanPolyedre);
			T(phrRapPolygoneImage);
			T(phrRapPolygoneRegulierUL);
			T(phrRapPolygoneRegulier);
			T(phrRapPolygoneEnveloppe);
		T(cm_Cercle);
			T(phrRapCerclePlanCentreRayon);
			T(phrRapCerclePlanCentrePoint);
			T(phrRapCercleAxePoint);
			T(phrRapCercleCirconscrit);
			T(phrRapCercleInscrit);
			T(phrRapInterPlanSphere);
			T(phrRapCercleInterSpheres);
		T(phrRapArcAxeOrigineExtremite);
		T(cm_Courbe);
			T(phrRapCourbeParametreeUL);
			T(phrRapCourbeParametree);
			T(phrRapLieuUL);
			T(phrRapLieu);
			T(phrRapGrapheFonctionUL);
			T(phrRapGrapheFonction);
		T(cm_maillage);
			T(phrRapGrapheFonctionA2variablesUL);
			T(phrRapGrapheFonctionA2variables);
			T(phrRapLieuA2pilotesUL);
			T(phrRapLieuA2pilotes);
	T(cm_Plan);
		T(phrRapPlanPointDroite);
		T(phrRapPlanDeuxDroites);
		T(phrRapPlanParallele);
		T(phrRapPlanParalleleA2droites);
		T(phrRapPlanPerpendiculaire);
		T(phrRapPlanMediateur);
		T(phrRapPlanEquationUL);
		T(phrRapPlanEquation);
		T(phrRapPlanRepereUL);
		T(phrRapPlanRepere);
		T(phrRapPlanNommeTroisPoints);
	T(cm_Transformation);
		T(phrRapSymetriePlane);
		T(phrRapSymetrieAxiale);
		T(phrRapSymetrieCentrale);
		T(phrRapTranslationUL);
		T(phrRapTranslation);
		T(phrRapTranslationPointImage);
		T(phrRapRotAngleNumUL);
		T(phrRapRotAngleNum);
		T(phrRapRotAxePointImage);
		T(phrRapHomothetieDefinieParRapportUL);
		T(phrRapHomothetieDefinieParRapport);
		T(phrRapHomothetieDefinieParImage);
		T(phrRapComposee);
	T(cm_Numerique);
		T(phrRapVariableReelleUL);
		T(phrRapVariableReelle);
		T(phrRapVariableReelleLibre);
		T(phrRapVariableEntiereUL);
		T(phrRapVariableEntiere);
		T(phrRapVariableEntiereLibre);
		T(cm_CalculGeometrique);
			T(phrRapCalRayonCercle);
			T(phrRapCalDistancePointDroite);
			T(phrRapCalDistancePointPlan);
			T(phrRapCalAireTriangle);
			T(phrRapCalAireConvexe);
			T(phrrapCalVolumeSolide);
			T(phrRapCalAngleGeometrique);
			T(phrRapCalAbscissePointSurDroite);
			T(phrRapCalAbscissePoint);
			T(phrRapCalOrdonneePoint);
			T(phrRapCalCotePoint);
			T(phrRapCalAbscisseVecteurUL);
			T(phrRapCalAbscisseVecteur);
			T(phrRapCalOrdonneeVecteurUL);
			T(phrRapCalOrdonneeVecteur);
			T(phrRapCalCoteVecteurUL);
			T(phrRapCalCoteVecteur);
			T(phrRapPerimetrePolygone);
		T(phrRapCalculAlgebriqueUL);
		T(phrRapCalculAlgebrique);
		T(cm_Fonction);
			T(phrRapFonction);
			T(phrRapFonctionUL);
			T(phrRapFonction2varUL);
			T(phrRapFonction2var);
			T(phrRapFonction3varUL);
			T(phrRapFonction3var);
			T(phrRapFonctionDefinieParValeurs);
			T(phrValeursPour);
		T(phrRapSuiteNonRecurrenteUL);
		T(phrRapSuiteNonRecurrente);
		T(phrRapSuiteRecurrenteDordre1UL);
		T(phrRapSuiteRecurrenteDordre1);
		T(phrRapSuiteRecurrenteDordre2UL);
		T(phrRapSuiteRecurrenteDordre2);
		T(phrRapIndicePremierNul);
	T(cm_Repere);
		T(phrRapRepereUL);
		T(phrRapRepere);
	T(cm_UniteDeLongueur);
		T(phrRapUniteDeLongueurUL);
		T(phrRapUniteDeLongueur);
	T(cm_Vecteur);
		T(phrRapCalculAlgebriqueUL);
		T(phrRapCalculAlgebrique);
		T(phrRapVecteurRepereUL);
		T(phrRapVecteurRepere);
	T(cm_solide);
		T(cm_polyedre);
			T(phrRapPolyedreConvexe);
			T(phrRapInterPolyedreDemiEspace);
			T(phrRapInterPolyedres);
			T(phrRapPolyedreImage);
			T(phrRapPrismeRegulier);
			T(phrRapPyramideReguliere);
			T(phrRapPolyedreEnveloppe);
		T(phrRapSphereCentreRayon);
		T(phrRapCylindreAxeRayon);
		T(phrRapCone);
		T(phrRapTroncDeCone);
		T(phrRapPatronPolyedreUL);
		T(phrRapPatronPolyedre);
	T(cm_Affichage);
		T(phrRapAffichageScalaireDejaDefini);
		T(phrRapAffichageLongueurSegment);
		T(phrRapAffichageCoordonneesPoint);
		T(phrRapAffichageEquationPlan);
		T(phrRapAffichageTexte);
	T(cm_Commande);
		T(phrRapComDessin);
		T(phrRapComDessinParEtapes);
		T(phrRapComTrace);
		T(phrRapComTraceALaDemande);
		T(phrRapComNettoyageTraces);
		T(phrRapComSelection);
		T(phrRapComAffectation);
		T(phrRapComAleatoire);
		T(phrRapComPosition);
		T(cm_comChangementDeVue);
			T(phrRapComVueMemorisee);
			T(phrRapComPlanDeFace);
			T(phrRapComRotationRelativeUL);
			T(phrRapComRotationRelative);
			T(phrRapComRotationAbsolueUL);
			T(phrRapComRotationAbsolue);
			T(phrRapComProjectionObliqueUL);
			T(phrRapComProjectionOblique);
		T(phrRapComCreationIterative);
		T(phrRapComRepetitionUL);
		T(phrRapComRepetition);
		T(phrRapComTableauDeValeurs);
T(cm_creerPrototype);
	T(phrRapPointDonne);
	T(phrRapDroiteDonnee);
	T(phrRapDemiDroiteDonnee);
	T(phrRapCercleDonne);
	T(phrRapArcDonne);
	T(phrRapReelDonne);
	T(phrRapVecteurDonne);
	T(phrRapRepereDonne);
	T(phrRapUniteDeLongueurDonnee);
	T(phrRapTransformationDonnee);
	T(phrRapFonctionDonnee);
	T(phrRapSuiteDonnee);
	T(phrRapVariableMuette);
	T(phrRapFonction2VariablesDonnee);
	T(phrRapFonction3VariablesDonnee);
	T(phrRapPlanDonne);
	T(phrRapPolyedreDonne);
	T(phrRapSphereDonnee);
	T(phrRapConeDonne);
	T(phrRapCylindreDonne);
	T(phrDebutDe);
	T(phrFinDe);
	T(phrDescriptionInterface);
	T(phrPrototypePriveDeMenu);
	T(phrInviteDefaut);
	T(phrInviteResultatDefaut);
	T(phrAideDefaut);
T(PhrOuvreListePhrasesParametresPourTreeview);
	T(phrObjetLibre1param);
	T(phrObjetLibre2param);
	T(phrObjetLibre3param);
	T(phrObjetDessinable);
	T(phrPositionDeLAffichage);
	T(phrParametresComPosition);
	T(phrHauteurZoneAffichage);
	T(phrDessinLimite);
	T(phrNomDesPointsNonAffiches);
	T(phrSelectionTrace);
	T(phrSuiteSelectionTrace);
	T(phrObjetsLibresBloques);
	T(phrObjetsProteges);
	T(phrObjetsAccesInterdit);
	T(phrOptionsInterdites);
	T(phrPlanIsole);
	T(phrPlanDeFaceMaintenu);
	T(phrDelaiDeMiseAlheure);
	T(phrRepereParDefaut);
	T(phrUniteDeLongueurParDefaut);
	T(phrAnglesEnDegresParDefaut);
	T(phrPlanDeFaceParDefaut);
	T(phrPlanIsoleParDefaut);
	T(PhrFigureGeospacePourTreeview);
	T(phrNumeroVersion);
	T(phrFinDeLaFigure);
	T(phrUxyzParRapportAFenetre);
	T(phrOrientationRxyz);
	T(phrPositionRxyz);
	T(phrRepereRxyzAffiche);
	T(phrImportationActive);
	T(phrCommentaire);
	T(phrFilDeFer);
	T(phrPartiesCacheesEnPointille);
	T(phrProjectionOblique);
	T(phrParametresProjection);
	T(cm_Piloter);
		T(phrLibreActif);
		T(phrPilotageEnBoucle);
		T(phrPasDePilotage);
		T(MotRelatifFenetre);
		T(MotRelatifArc);
		T(MotRelatifCercle);
		T(MotRelatifSegment);
		T(MotRelatifRepereDemiDroite);
		T(MotRelatifRepereDroite);
		T(MotRelatifUxyz);
		T(MotModifiable);
		T(MotNonModifiable);
		T(MotEnBoucle);
	T(PhrOuvreListePhrasesEditerImprimerPourTreeview);
		T(PhrLimiteImage);
		T(phrPrefCopieImpression);
		T(phrLargeurParDefaut);
		T(phrTypeDeCopieParDefaut);
T(PhrOuvreListeElementsDePhrasePourTreeview);
	T(MotBlanc);
	T(MotNoir);
	T(MotGris);
	T(MotGrisFonce);
	T(MotRose);
	T(MotRoseFonce);
	T(MotRouge);
	T(MotRougeFonce);
	T(MotCiel);
	T(MotCielFonce);
	T(MotBleu);
	T(MotBleuFonce);
	T(MotJaune);
	T(MotJauneFonce);
	T(MotVert);
	T(MotVertFonce);
	T(MotSuppCouleurRVB);
	T(MotMarqueNonDessinee);
	T(MotMarqueFine);
	T(MotMarqueEpaisse);
	T(MotNomAuDessus);
	T(MotNomAuDessous);
	T(MotNomAdroite);
	T(MotNomAgauche);
	T(MotNomNonDessine);
	T(MotTirete);
	T(MotTraitEpais);
	T(MotNonGradue);
	T(MotChiffre);
	T(MotQuadrille);
	T(MothHorizontal);
	T(MothVertical);
	T(MothDiagonal);
	T(MothDiagonalInverse);
	T(MotOpaque);
	T(MotNonDessine);
	T(MotDessine);
	T(MotPointsLies);
	T(MotPointsNonLies);
	T(MotPointsFins);
	T(MotEspace);
	T(MotAucuneSousEntenduTouche);
	T(MotDegre);
	T(MotRadian);
	T(MotLargeurImage);
	T(MotNoirEtBlanc);
	T(MotCouleur);
	T(MotVectoriseCouleur);
	T(MotVectoriseNoirEtBlanc);
	T(MotPointParPointCouleur);
	T(MotPointLiePilote1);
	T(MotPointLiePilote2);
T(PhrOuvreListeAutresPhrasesPourTreeview);
	T(phrChangementDeCadrageInterdit);
	T(phrChangementDeVueInterdit);
	T(phrProtegerSaufRedefinition);
	T(phrObjetsARappelLimite);
	T(phrExportationInterdite);
	T(phrPointLibreColle);
	T(phrInterdireCreationDesHS);
	T(phrAutoriserCreationDesHS);
	T(phralias);
	T(phrGrosAlias);
	T(phrCouleurDeFond);
 	T(phrImportationRotationsActive);
	T(phrExportationRotationsActive);
	T(phrDemarrerExecuterCommande);
	T(phrDemarrerExecuterCommandeNom);
	T(phrDemarrerTempsActif);
	T(phrDemarrerEnAffichantLeCommentaire);
	T(phrDemarrerAffichageEnGrosCaracteres);
	T(phrDemarrerModeTrace);
	T(phrDemarrerModeTraceALaDemande);
end;
{-----------------------------------------------------------------}
function TFenetreEditeur.ligneCurseur:integer;
var position,numLigne:integer;
begin with memo do begin position:=0;numLigne:=0;selStart:=selStart;
while position+length(lines[numLigne])<selStart do begin
  inc(position,length(lines[numLigne])+2);
  inc(numLigne);
	end;
result:=numLigne;
end;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.AppliquerClick(Sender: TObject);
var StoCouleurFond:TColorRef;reussi:boolean;
    SkipChars,i:integer;memoL:TrichEdit;
begin if sender=appliquerAutreTexte then memoL:=memoAutreTexte else memoL:=memo;
with memoL do begin
ligneErreur:=0;
reussi:=true;
StoCouleurFond:=FigureDemandeuse.CouleurFond;
RecreeFigureDapresTexte(FigureDemandeuse,Pchar(Lines.Text),reussi,ligneErreur,true);
FigureDemandeuse.CouleurFond:=StoCouleurFond;
if not reussi and (ligneErreur<>0) then begin
  SkipChars:=0;
  if ligneErreur>1 then for i:=0 to ligneErreur-2 do
  	inc(Skipchars,Length(Lines[i])+2);
  memoL.SetFocus;
  SelStart:=SkipChars;
  SelLength:=length(Lines[ligneErreur-1]);
	end;
if reussi then  GPtableDesVariablesPartagees^.demandeFermetureFenetreAnnexe(fenetreEditeur.handle);
end;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.CopierClick(Sender: TObject);
begin Memo.CopyToClipBoard;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.ChargerClick(Sender: TObject);
var NomComplet,ch:string;texteFigure:Pchar;FichierLu:boolean;
begin NomComplet:=nomDuFichierACharger('*.g3w|*.g3w',GPphraseSansEtCommercial(itemOuvrir));
if nomComplet<>'' then begin
	getmem(texteFigure,tailleMaxTexteFigure+1);
	fichierLu:=chargeTexte(nomComplet,texteFigure,tailleMaxTexteFigure)=0;
	if not(GEtexteExecutable(texteFigure)=0) then begin
  	ch:=nomComplet+#13#10+PhraseDeNumero(PhrSuppEditeurFichierIncorrect);
		if YesNoCancel(ch,PhraseDeNumero(MessGoSaisieAttention),2)<> id_yes then
        begin FreeMem(TexteFigure,TailleMaxTexteFigure+1);Exit;end;
  	end;
	if fichierLu then Memo.Lines.Text:=TexteFigure;
	FreeMem(TexteFigure,TailleMaxTexteFigure+1);
end;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.EnregistrerClick(Sender: TObject);
var memoL:TrichEdit;
begin if sender=enregistrerAutreTexte then begin memoL:=memoAutreTexte;
 bout:=nomFichierAutreTexte;end
else begin memoL:=memo;bout:=figureDemandeuse^.nomFichierComplet;end;
if not FileExists(bout) then
	begin EnregistrerSousClick(Sender);exit;end;
if not(GEtexteExecutable(Pchar(MemoL.Lines.text))=0) then
	if MessageDlg(PhraseDeNumero(PhrSuppEditeurEnregistrerTexteIncorrect),
				mtConfirmation, mbYesNoCancel, 0) <> idYes then Exit;
GPenregistreTexte(Pchar(MemoL.Lines.text),bout);
end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.EnregistrersousClick(Sender: TObject);
var memoL:TrichEdit;
begin if sender=enregistrerAutreTexte then begin memoL:=memoAutreTexte;end
else begin memoL:=memo;end;
if not(GEtexteExecutable(Pchar(MemoL.Lines.text))=0) then
	if MessageDlg(PhraseDeNumero(PhrSuppEditeurEnregistrerTexteIncorrect),
				mtConfirmation, mbYesNoCancel, 0) <> idYes then Exit;
EnregistreTexteSous(Pchar(MemoL.Lines.text),'g3w');end;
{-----------------------------------------------------------------}
procedure GEAfficheEditeurFigure(NumeroFig:smallint);stdcall;
var TexteFigure:Pchar;
begin if not existeFigureDeNumero(numeroFig) then exit;
with GPtableDesVariablesPartagees^,TableDesFigures[NumeroFig]^  do begin
if not autoriseOuvertureFenetreAnnexe(fenetreCourrier,numeroFig) then exit;
if texteFaux<>nil then begin texteFigure:=texteFaux;
end else begin GetMem(TexteFigure,TailleMaxTexteFigure+1);
	RemplitTexteFigure(TableDesFigures[NumeroFig],TexteFigure);
  end;
FenetreEditeur:=TFenetreEditeur.Create(Application);
with FenetreEditeur do 	begin memoModifie:=false;
  Copier.Caption:=PhrasedeNumero(cm_EditCopy);
  Charger.Caption:=GPphrasedeNumero(itemOuvrir);
  Enregistrer.Caption:=PhrasedeNumero(cm_FileSave);
  Editer.Caption:=PhrasedeNumero(cm_Editer);
  Annuler.Caption:=PhrasedeNumero(cm_Annuler);
  Couper.Caption:=PhrasedeNumero(cm_EditCut);
  Coller.Caption:=PhrasedeNumero(cm_EditPaste);
  Supprimer.Caption:=PhrasedeNumero(cm_EditClear);
  Enregistrersous.Caption:=PhrasedeNumero(cm_FileSaveAs);
  Appliquer.Caption:=PhrasedeNumero(cm_ExecuterTexte);
  Imprimer.Caption:=PhrasedeNumero(cm_PrintTexteEditeur);
  Selectionnertout.Caption:=PhrasedeNumero(cm_ToutSelectionner);
  Fichier.Caption:=PhrasedeNumero(cm_Fichier);
  Aide1.Caption:=PhrasedeNumero(cm_AideEditeur);
  Listedesphrases.Caption:=PhrasedeNumero(cm_ListeDesPhrases);
  AutreTexte.caption:=GPphraseDeNumero(itemAutreTexte);
  ouvrirAutreTexte.caption:=charger.caption;
  fermerEditeur.caption:=GPphraseDeNumero(itemFermer);
  fermerAutreTexte.caption:=fermerEditeur.caption;
  EnregistrerAutreTexte.caption:=enregistrer.caption;
  EnregistrerSousAutreTexte.caption:=enregistrerSous.caption;
  ImprimerAutreTexte.caption:=imprimer.caption;
  AppliquerAutreTexte.caption:=appliquer.caption;
	Memo.Lines.Text:=TexteFigure;FreeMem(TexteFigure,TailleMaxTexteFigure+1);
	FigureDemandeuse:=TableDesFigures[NumeroFig];
  NumeroFigureDemandeuse:=NumeroFig;
	Caption:=FigureDemandeuse^.NomFigure+PhraseDeNumero(PhrSuppEditeurTexteFigure);
	Left:=0;Top:=0;Width:=620;height:=400;
  memo.align:=alClient;
  splitter1.visible:=false;
  arborescenceDesPhrases.visible:=false;
  memoModifie:=false;memoAuxiliaireModifie:=false;
  codeFenetreAnnexe:=cf_geEdit;
	handleFenetreAnnexe:=handle;
  RemplitArborescence(arborescenceDesPhrases);
  memo.selStart:=0;
  installeFenetreAnnexe(numeroFig,handle);
  if GPtableDesVariablesPartagees^.versionBridee then begin
    Enregistrer.enabled:=false;
    Couper.enabled:=false;
    Copier.enabled:=false;
    Selectionnertout.enabled:=false;
    EnregistrerSous.enabled:=false;
    Imprimer.enabled:=false;
    EnregistrerAutreTexte.enabled:=false;
    EnregistrerSousAutreTexte.enabled:=false;
  	end;
  Show;
  if texteFaux<>nil then begin texteFaux:=nil;
   	{mémoire déjà libérée en tant que texteFigure ci-dessus}
    AppliquerClick(nil);end;
end;end;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.AnnulerClick(Sender: TObject);
begin if memoAutreTexte.focused then memoAutreTexte.undo else Memo.undo;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.SelectionnertoutClick(Sender: TObject);
begin if memoAutreTexte.focused then memoAutreTexte.selectAll else
Memo.selectAll;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.SupprimerClick(Sender: TObject);
begin if memoAutreTexte.focused then memoAutreTexte.ClearSelection else
Memo.ClearSelection;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.CollerClick(Sender: TObject);
begin if memoAutreTexte.focused then memoAutreTexte.pasteFromClipBoard else
Memo.pasteFromClipBoard;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.CouperClick(Sender: TObject);
begin if memoAutreTexte.focused then memoAutreTexte.cutToClipBoard else
Memo.cutToClipBoard;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.MemoChange(Sender: TObject);
begin memoModifie:=true;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin with GPtableDesVariablesPartagees^ do begin
if fermetureParFenetreMere then begin canClose:=true;exit;end;
canClose:=not memoModifie or(MessageDlg(PhraseDeNumero
	(PhrSuppEditeurEnregistrerTexteModifie),mtConfirmation, mbYesNoCancel, 0) = idYes);
if canClose and memoAuxiliaireModifie then begin
  case MessageDlg(GPPhraseDeNumero(PhrTexteAuxiliaireModifie),mtConfirmation, mbYesNoCancel, 0) of
    idYes:enregistrerClick(enregistrerAutreTexte);
    idNo:begin canclose:=true;memoAuxiliaireModifie:=false;end;
    idCancel:canClose:=false;
    end;
  canClose:=not memoAuxiliaireModifie;
  end;
if canClose then demandeFermetureFenetreAnnexe(handle);
end;end;
{-----------------------------------------------------------------}
procedure focusFenetreEditeur;
begin if fenetreEditeur<>nil then
fenetreEditeur.show;
end;
{-----------------------------------------------------------------}
procedure fermeFenetreEditeur;
begin if fenetreEditeur=nil then exit;cacheFiche(fenetreEditeur);
fenetreEditeur.free;fenetreEditeur:=nil;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.MemoKeyPress(Sender: TObject; var Key: Char);
begin  if Key=#1 then with sender as TrichEdit do selectAll;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.ImprimerClick(Sender: TObject);
var i:integer;
begin if sender=imprimerAutreTexte then memoAutreTexte.print(nomFichierAutreTexte)
else begin
  with memo.lines do for i:=0 to count do strings[i]:='     '+strings[i];
	memo.print(figureDemandeuse^.nomFigure);
  with memo.lines do for i:=0 to count do strings[i]:=copy(strings[i],6,length(strings[i])-5);
end;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.insereMot(ch:mot);
begin with memo do begin
if length(text)-selLength+length(bout)>maxLength then exit;
memo2.text:=ch;memo2.SelectAll;memo2.CopyToClipboard;
pasteFromClipBoard;end;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.ArborescenceDesPhrasesMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin with ArborescenceDesPhrases do begin
if (getNodeAt(X,Y)=nil)or(getNodeAt(X,Y).count>0) then exit;
if getNodeAt(X,Y)<>selected then exit;
if selected.text[1]='%' then exit;
bout:=selected.text;
if pos('%',bout)>0 then delete(bout,pos('%',bout),length(bout)-pos('%',bout)+1);
if pos('...',bout)=1 then begin delete(bout,1,3);delete(bout,length(bout)-2,3);insereMot(bout);end
	else memo.lines.insert(ligneCurseur,bout);
end;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.ListedesphrasesClick(Sender: TObject);
begin if listeDesPhrases.checked then begin listeDesPhrases.checked:=false;
  arborescenceDesPhrases.visible:=false;
  splitter1.visible:=false;
  memo.align:=alClient;
end else begin fermerAutreTexteClick(nil);
  if memoAuxiliaireModifie then exit;
  listeDesPhrases.checked:=true;
  memo.align:=alLeft;
  if clientWidth<500 then begin left:=0;clientWidth:=600;end;
  memo.width:=clientWidth-250;
  splitter1.left:=memo.width+1;
  arborescenceDesPhrases.left:=splitter1.left+splitter1.width+1;
  splitter1.visible:=true;
  arborescenceDesPhrases.visible:=true;
	end;
  {arborescenceDesPhrases.SaveToFile('D:\GEdelfi\GElistPhr.txt');}
end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.Aide1Click(Sender: TObject);
begin AppelAideGE32(handle,HELP_CONTEXT,cm_EditerTexteFigure);end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.OuvrirAutreTexteClick(Sender: TObject);
var NomComplet,ch:string;texteFigure:Pchar;FichierLu:boolean;
begin NomComplet:=nomDuFichierACharger('*.g3w|*.g3w',GPphraseSansEtCommercial(itemOuvrir));
if nomComplet<>'' then begin
	getmem(texteFigure,tailleMaxTexteFigure+1);
	fichierLu:=chargeTexte(nomComplet,texteFigure,tailleMaxTexteFigure)=0;
	if not(GEtexteExecutable(texteFigure)=0) then begin
  	ch:=nomComplet+#13#10+PhraseDeNumero(PhrSuppEditeurFichierIncorrect);
		if YesNoCancel(ch,PhraseDeNumero(MessGoSaisieAttention),2)<> id_yes then
        begin FreeMem(TexteFigure,TailleMaxTexteFigure+1);Exit;end;
  	end;
	if fichierLu then MemoAutreTexte.Lines.Text:=TexteFigure;
	FreeMem(TexteFigure,TailleMaxTexteFigure+1);
  if not fichierLu then exit;
  memoAutreTexte.selStart:=0;
  if listeDesPhrases.checked then listeDesPhrasesClick(nil);
  memo.align:=alLeft;
  if clientWidth<500 then begin left:=0;clientWidth:=600;end;
  memo.width:=clientWidth div 2;
  splitter1.left:=memo.width+1;
  panelAutreTexte.left:=splitter1.left+splitter1.width+1;
  ch:=nomComplet;if length(ch)>50 then ch:='...'+copy(ch,length(ch)-48+1,48);
  labelNomAutreTexte.caption:=ch;
  LabelNomAutreTexte.hint:=nomComplet;
  nomFichierAutreTexte:=nomComplet;
  splitter1.visible:=true;
  panelAutreTexte.visible:=true;
  fermerAutreTexte.enabled:=true;
  if not GPtableDesVariablesPartagees^.versionBridee then enregistrerAutreTexte.enabled:=true;
  if not GPtableDesVariablesPartagees^.versionBridee then enregistrerSousAutreTexte.enabled:=true;
  if not GPtableDesVariablesPartagees^.versionBridee then imprimerAutreTexte.enabled:=true;
  AppliquerAutreTexte.enabled:=true;
  memoAuxiliaireModifie:=false;
end;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.fermerAutreTexteClick(Sender: TObject);
begin if not panelAutreTexte.visible then exit;
if memoAuxiliaireModifie then begin
  case MessageDlg(GPPhraseDeNumero(PhrTexteAuxiliaireModifie),mtConfirmation, mbYesNoCancel, 0) of
    idYes:begin enregistrerClick(enregistrerAutreTexte);memoAuxiliaireModifie:=false;end;
    idNo:memoAuxiliaireModifie:=false;
    idCancel:exit;
    end;
  end;
panelAutreTexte.visible:=false;splitter1.visible:=false; memo.align:=alClient;
fermerAutreTexte.enabled:=false;
enregistrerAutreTexte.enabled:=false;
enregistrerSousAutreTexte.enabled:=false;
imprimerAutreTexte.enabled:=false;
AppliquerAutreTexte.enabled:=false;
end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.FermerEditeurClick(Sender: TObject);
begin close;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.MemoAutreTexteChange(Sender: TObject);
begin memoAuxiliaireModifie:=true;end;
{-----------------------------------------------------------------}
procedure TFenetreEditeur.MemoSelectionChange(Sender: TObject);
begin
if GPtableDesVariablesPartagees^.versionBridee then with sender as TrichEdit do selLength:=0;
end;

initialization
FenetreEditeur:=nil;
end.
