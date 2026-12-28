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
{version du 13-03-2002}
unit Gfenetre;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses
	LCLIntf, LCLType, LMessages,SysUtils,Classes,Graphics,Controls,Forms,Dialogs,StdCtrls,Menus,
	GCconst,basetype,BaseProc,GPEimpor,Preferences, ExtCtrls, ComCtrls,
  ToolWin, ImgList, Buttons,printers, Types, WinCompat, ExportTikz, DialogueTikz;
type
	TFenetreFigureGeoplace = class(TForm)
		MenuDeLaFigure: TMainMenu;
    Creer1: TMenuItem;
    Piloter1: TMenuItem;
    Afficher1: TMenuItem;
    Divers1: TMenuItem;
    Editer1: TMenuItem;
    Vues1: TMenuItem;
    Point1: TMenuItem;
    Ligne1: TMenuItem;
    Plan1: TMenuItem;
    Transformation1: TMenuItem;
    Numrique1: TMenuItem;
    Repere: TMenuItem;
    UniteDeLongueur: TMenuItem;
    Vecteur1: TMenuItem;
    Demiplan1: TMenuItem;
    Solide1: TMenuItem;
    N1: TMenuItem;
    Affichage1: TMenuItem;
    N2: TMenuItem;
    Commande1: TMenuItem;
    PiloterClavier: TMenuItem;
    ModifierPara: TMenuItem;
    Boucler: TMenuItem;
    Deboucler: TMenuItem;
    sepCurseurs: TMenuItem;{portage}
    AfficherCurseurs: TMenuItem;
    RetirerCurseurs: TMenuItem;
    N3: TMenuItem;
    AffecterNombre: TMenuItem;
    affecterPointSurPoint: TMenuItem;
    PlacerParCoord: TMenuItem;
    N4: TMenuItem;
    TempsActif: TMenuItem;
    delaiTemps: TMenuItem;
    N5: TMenuItem;
    Importer: TMenuItem;
    Variable3: TMenuItem;
    Variable4: TMenuItem;
    Variable1: TMenuItem;
    Variable2: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    Calculgomtrique1: TMenuItem;
    Calculalgebrique: TMenuItem;
    N8: TMenuItem;
    FonctionNumerique: TMenuItem;
    N9: TMenuItem;
    Cadre: TMenuItem;
    pointLibre: TMenuItem;
    libre1: TMenuItem;
    LibreDansPlanGE: TMenuItem;
    CoordEntiereGP: TMenuItem;
    DansCadreGP: TMenuItem;
    surSegmentGP: TMenuItem;
    surDroiteGE: TMenuItem;
    surdemidroite1: TMenuItem;
    sursegmentGE: TMenuItem;
    surdroiteGP: TMenuItem;
    surcercle1: TMenuItem;
    surarc1: TMenuItem;
    CoordEntiereGE: TMenuItem;
    aAbscisseentiere1: TMenuItem;
    danspolygoneGE: TMenuItem;
    surSphereGE: TMenuItem;
    Pointrepere1: TMenuItem;
    repereEspace: TMenuItem;
    reperePlan1: TMenuItem;
    surdroite1: TMenuItem;
    surdemidroite2: TMenuItem;
    repereCercleGP: TMenuItem;
    intersection2droites1: TMenuItem;
    interdroiteplan: TMenuItem;
    interdroitecercle1: TMenuItem;
    N2points1: TMenuItem;
    autre1: TMenuItem;
    intercercles1: TMenuItem;
    N2points2: TMenuItem;
    autre2: TMenuItem;
    interdroitesphere: TMenuItem;
    N2points3: TMenuItem;
    autre3: TMenuItem;
    milieu1: TMenuItem;
    Centre1: TMenuItem;
    gravite1: TMenuItem;
    inscrit1: TMenuItem;
    circonscrit1: TMenuItem;
    orthocentre1: TMenuItem;
    predefini1: TMenuItem;
    Barycentre1: TMenuItem;
    pointimagepar1: TMenuItem;
    transformationdejacree1: TMenuItem;
    N10: TMenuItem;
    symtrieaxiale1: TMenuItem;
    symtriecentrale1: TMenuItem;
    parSymetriePlane: TMenuItem;
    N11: TMenuItem;
    Translationvecteur1: TMenuItem;
    Translationpointimage1: TMenuItem;
    N12: TMenuItem;
    Rotationaxeangle: TMenuItem;
    N13: TMenuItem;
    Homothetiecentrerapport1: TMenuItem;
    Homothetiepointimage1: TMenuItem;
    N14: TMenuItem;
    Rotationanglemesure: TMenuItem;
    rotationangle3pt: TMenuItem;
    N15: TMenuItem;
    ParSimilitudecentreanglerapport: TMenuItem;
    parSimilitudecentrepointimage: TMenuItem;
    N16: TMenuItem;
    projectionorthogonalesurdroite1: TMenuItem;
    projectionorthogonalesurplan: TMenuItem;
    projectionsurplanparalleleadroite: TMenuItem;
    Projectionsurdroiteparalleleadroite: TMenuItem;
    Droites1: TMenuItem;
    definiePar2pts1: TMenuItem;
    Parallele1: TMenuItem;
    perpendiculaireadroite1: TMenuItem;
    perpendiculaireaplan: TMenuItem;
    interplans: TMenuItem;
    Mediatrice: TMenuItem;
    Bissectrice1: TMenuItem;
    droiteimage1: TMenuItem;
    pointetdirecteur1: TMenuItem;
    definieparequation: TMenuItem;
    avecrepere1: TMenuItem;
    nommee2pts: TMenuItem;
    segment: TMenuItem;
    Polygoneconvexe: TMenuItem;
    dfiniparsessommets1: TMenuItem;
    sectiondunpolydreparunplan1: TMenuItem;
    polygoneimage1: TMenuItem;
    PolygoneRegulierGE: TMenuItem;
    Polygoneenveloppe1: TMenuItem;
    Cercle1: TMenuItem;
    plancentreetrayon1: TMenuItem;
    plancentreetpoint1: TMenuItem;
    axeetpoint: TMenuItem;
    Circonscrit2: TMenuItem;
    Inscrit2: TMenuItem;
    CercleCentreTangente: TMenuItem;
    CercleDiametre: TMenuItem;
    CercleImage: TMenuItem;
    Sectionsphereplan: TMenuItem;
    InterSpheres: TMenuItem;
    ArcAxeExtremites: TMenuItem;
    Arc1: TMenuItem;
    DemiCercle: TMenuItem;
    ArcExtrmits1: TMenuItem;
    ArcExtrmitscentre1: TMenuItem;
    Courbe1: TMenuItem;
    parametreeGE: TMenuItem;
    Lieu1: TMenuItem;
    GraphePredefinie: TMenuItem;
    GrapheFonction: TMenuItem;
    ParametreeGP: TMenuItem;
    GrapheEnPolaire: TMenuItem;
    GrapheSuite: TMenuItem;
    Rectangle: TMenuItem;
    pardiagonale1: TMenuItem;
    parcoordonnes1: TMenuItem;
    Polygone: TMenuItem;
    dfiniparsommets1: TMenuItem;
    polygoneRegulierGP: TMenuItem;
    planPointDroite: TMenuItem;
    planDeuxDroites: TMenuItem;
    planParallele: TMenuItem;
    planParalleleA2droites: TMenuItem;
    planPerpendiculaire: TMenuItem;
    PlanMediateur: TMenuItem;
    planEquation: TMenuItem;
    planRepere: TMenuItem;
    planNommeTroisPoints: TMenuItem;
    Symetrieplane: TMenuItem;
    Symetrieaxiale: TMenuItem;
    Symetriecentrale: TMenuItem;
    N17: TMenuItem;
    TranslationVecteur: TMenuItem;
    TranslationPointImage: TMenuItem;
    N18: TMenuItem;
    RotAngleNum: TMenuItem;
    RotAngle3pt: TMenuItem;
    N19: TMenuItem;
    HomothetieDefinieParRapport: TMenuItem;
    HomothetieDefinieParImage: TMenuItem;
    N20: TMenuItem;
    SimilitudeCentreAngleRapport: TMenuItem;
    SimilitudeCentrepointimage: TMenuItem;
    N21: TMenuItem;
    Composee: TMenuItem;
    SuiteNonRecurrente: TMenuItem;
    SuiteRecurrenteDordre1: TMenuItem;
    SuiteRecurrenteDordre2: TMenuItem;
    CalLongueurSegment: TMenuItem;
    CalRayonCercle: TMenuItem;
    DistPointDroiteGE: TMenuItem;
    CoefDirDistPtPlan: TMenuItem;
    calAireTriangle: TMenuItem;
    DistpointdroiteGP: TMenuItem;
    ProdScalAireConvexe: TMenuItem;
    calVolumeSolide: TMenuItem;
    CalAnglegeometrique: TMenuItem;
    calAngleVecteurs: TMenuItem;
    N22: TMenuItem;
    CalAbscissepointsurdroite: TMenuItem;
    calAbscissePoint: TMenuItem;
    calOrdonneePoint: TMenuItem;
    calCotePoint: TMenuItem;
    CalAbscisseVecteur: TMenuItem;
    calOrdonneevecteur: TMenuItem;
    calCoteVecteur: TMenuItem;
    Perimetrepolygone: TMenuItem;
    Calculvectoriel: TMenuItem;
    vecteurRepere: TMenuItem;
    DemiPlanDroitePoint: TMenuItem;
    demiPlanInequation: TMenuItem;
    Polyedre1: TMenuItem;
    polyedreParSommets: TMenuItem;
    interPolyedreDemiEspace: TMenuItem;
    interpolyedres: TMenuItem;
    prismeRegulier: TMenuItem;
    PyramideReguliere: TMenuItem;
    polyedreEnveloppe: TMenuItem;
    SphereCentreRayon: TMenuItem;
    CylindreAxeRayon: TMenuItem;
    Cone: TMenuItem;
    TroncdeCone: TMenuItem;
    Patronpolyedre: TMenuItem;
    AffichageScalaire: TMenuItem;
    LongueurSegmentGE: TMenuItem;
    CoordonneesPoint: TMenuItem;
    EquationDroitePlan: TMenuItem;
    EquationReduite: TMenuItem;
    LongueurSegmentGP: TMenuItem;
    AireTriangle: TMenuItem;
    MesureAngle: TMenuItem;
    AffichageTexte: TMenuItem;
    comDessin: TMenuItem;
    comDessinParEtapes: TMenuItem;
    comTrace: TMenuItem;
    comTraceAlaDemande: TMenuItem;
    comSortieTrace: TMenuItem;
    comSelection: TMenuItem;
    N23: TMenuItem;
    comAffectation: TMenuItem;
    comAleatoire: TMenuItem;
    comPosition: TMenuItem;
    comZoomSurPoint: TMenuItem;
    N24: TMenuItem;
    Changementdevue: TMenuItem;
    comVueMemorisee: TMenuItem;
    comPlanDeFace: TMenuItem;
    comRotationRelative: TMenuItem;
    comRotationAbsolue: TMenuItem;
    N25: TMenuItem;
    comCreationIterative: TMenuItem;
    comRepetition: TMenuItem;
    N26: TMenuItem;
    comProjectionOblique: TMenuItem;
    N27: TMenuItem;
    SelectionTrace: TMenuItem;
    ModeTrace: TMenuItem;
    ModeTraceAlaDemande: TMenuItem;
    N28: TMenuItem;
    Rappel: TMenuItem;
    Commentaire: TMenuItem;
    N29: TMenuItem;
    NomsAffiches: TMenuItem;
    separerNoms: TMenuItem;
    repereAffiche: TMenuItem;
    modeDeLoin: TMenuItem;
    N30: TMenuItem;
    Agrandir: TMenuItem;
    Reduire: TMenuItem;
    cadrageInitial: TMenuItem;
    N31: TMenuItem;
    Fildefer: TMenuItem;
    Pointilles: TMenuItem;
    N32: TMenuItem;
    PlanIsole: TMenuItem;
    Style: TMenuItem;
    Limiter: TMenuItem;
    Nepluslimiter: TMenuItem;
    N33: TMenuItem;
    ModifierDupliquer: TMenuItem;
    repeter: TMenuItem;
    Supprimer: TMenuItem;
    Renommer: TMenuItem;
    N34: TMenuItem;
    Historique: TMenuItem;
    N35: TMenuItem;
    Filtrer1: TMenuItem;
    Interdirepiloter: TMenuItem;
    Autoriserpiloter: TMenuItem;
    Interdireacces: TMenuItem;
    Autoriseracces: TMenuItem;
    Proteger: TMenuItem;
    Deproteger: TMenuItem;
    ModifierMenus: TMenuItem;
    CreerPrototype: TMenuItem;
    Copier: TMenuItem;
    CopieAjuster: TMenuItem;
    ItemTikz: TMenuItem;{portage : Editer → Copier la figure en TikZ, figures du plan seulement}
    CopierRappels: TMenuItem;
    N36: TMenuItem;
    EditerTexteFigure: TMenuItem;
    EditerCommentaire: TMenuItem;
    N37: TMenuItem;
    Annuler: TMenuItem;
    AnnulerAnnuler: TMenuItem;
    N38: TMenuItem;
    LimiterImage: TMenuItem;
    Vueinitiale: TMenuItem;
    N39: TMenuItem;
    oyzdeface: TMenuItem;
    oxydeface: TMenuItem;
    ozxdeface: TMenuItem;
    plandeface: TMenuItem;
    N40: TMenuItem;
    Vueprecedente: TMenuItem;
    Vuesuivante: TMenuItem;
    N41: TMenuItem;
    Plandefacemaintenu: TMenuItem;
    N42: TMenuItem;
    Projectionoblique: TMenuItem;
    ParametresProjection: TMenuItem;
    N43: TMenuItem;
    N44: TMenuItem;
    Objetselonprototype: TMenuItem;
    Proto1: TMenuItem;
    Proto2: TMenuItem;
    Proto3: TMenuItem;
    Proto4: TMenuItem;
    Proto5: TMenuItem;
    Proto6: TMenuItem;
    Proto7: TMenuItem;
    Proto8: TMenuItem;
    Proto9: TMenuItem;
    Proto10: TMenuItem;
    Proto11: TMenuItem;
    Proto12: TMenuItem;
    Proto13: TMenuItem;
    Proto14: TMenuItem;
    Proto15: TMenuItem;
    comTableaudevaleurs: TMenuItem;
    FonctionDefinieParValeurs: TMenuItem;
    N45: TMenuItem;
    indicePremierNul: TMenuItem;
    DemiDroite: TMenuItem;
    DemiDroites: TMenuItem;
    DemiDroiteNommee: TMenuItem;
    polyedreImage: TMenuItem;
    segments: TMenuItem;
    segmentNomme: TMenuItem;
    MenuFonction: TMenuItem;
    FonctionExpression2var: TMenuItem;
    fonctionExpression3var: TMenuItem;
    DialogueSauverSous: TSaveDialog;
    PanelHistorique: TPanel;
    ImageList1: TImageList;
    boutonHavance: TBitBtn;
    BoutonHrecule: TBitBtn;
    BoutonHaide: TBitBtn;
    boutonHarret: TBitBtn;
    sepAvantComplexes: TMenuItem;
    sousMenuComplexes: TMenuItem;
    PointAffixe: TMenuItem;
    vecteurAffixe: TMenuItem;
    affixePoint: TMenuItem;
    affixeVecteur: TMenuItem;
    expressionComplexe: TMenuItem;
    fonctionDeCdansC: TMenuItem;
		procedure FormResize(Sender: TObject);
		procedure FormDestroy(Sender: TObject);
		procedure FormCreate(Sender: TObject);
    procedure traiteMenu(Sender: TObject);
		procedure FormClose(Sender: TObject; var Action: TCloseAction);
		procedure FormPaint(Sender: TObject);
		procedure FormMouseDown(Sender: TObject; Button: TMouseButton;
			Shift: TShiftState; X, Y: Integer);
		procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X,
			Y: Integer);
		procedure FormMouseUp(Sender: TObject; Button: TMouseButton;
			Shift: TShiftState; X, Y: Integer);
		procedure FormKeyDown(Sender: TObject; var Key: Word;
			Shift: TShiftState);
		procedure FormKeyPress(Sender: TObject; var Key: Char);
		procedure FormKeyUp(Sender: TObject; var Key: Word;
			Shift: TShiftState);
		procedure WMTimer(var Message: TMessage); message WM_TIMER;
		procedure WMMDIActivate(var Message: Tmessage); message WM_MDIACTIVATE;
	  procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
		function traiteMessage:boolean;
    procedure FormDblClick(Sender: TObject);
    procedure DialogueSauverSousTypeChange(Sender: TObject);
    procedure FormMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
	private
		cumulMolette:integer;{portage : crans de molette pas encore traités (pavés tactiles)}
		procedure transmetMessage(var Message:Tmessage);
		procedure WMimportationAintegrer(var message: Tmessage);
    	message wm_user+wm_importationAintegrer;
    procedure WMagitSurMenuPrincipal(var message: Tmessage);
    	message wm_user+wm_agitSurMenuPrincipal;
    procedure WMtexteFauxAcorriger(var message: Tmessage);
    	message wm_user+wm_texteFauxAcorriger;
    procedure WMlancerImpression(var message: Tmessage);
    	message wm_user+wm_lancerImpression;
		procedure detruitFigure;
		function nomSimplifie:string;
    procedure WMCommand(var Message: TMessage); message WM_COMMAND;
    function figureModifiee:boolean;
    procedure WMEraseBkgnd(var m: TWMEraseBkgnd); message WM_ERASEBKGND;
		{ Déclarations privées}
	public
		messageEnCours:tmessage;
		Numero:integer;
		figureDuPlan:boolean;
		figureInitialementVide:boolean;
		figureExemple:boolean;{portage : ouverte par Fichier > Exemples, « Enregistrer » demande un nom (voir GfenPrin)}
		fenetreParent:hwnd;
	 	nomCompletDeLaFigure:string;
    procedure InstallationDesPhrasesDeMenuEtAutres;
    procedure actualiseMenus;
    procedure InstallationDesTags;
    procedure installeTitre(menu:TmenuItem);
    function figureAproposerDeSauver:boolean;
    function sauverImageSous:boolean;
    procedure ItemTikzClick(Sender:TObject);
    function sauveFigure:boolean;
		function sauverSous:boolean;
		function fermetureAutorisee:boolean;
    procedure imprimerLaFigure;
    procedure metAjourFenetre;
	end;

{portage : le MDI est remplacé par des onglets (phase 8). La fenêtre de figure est
 placée dans un conteneur de la fenêtre principale dès sa création, avant que son
 handle ne soit transmis au moteur ; la fenêtre principale est prévenue des activations
 et des fermetures par les deux procédures ci-dessous.}
type TnotificationFigure=procedure(fille:TFenetreFigureGeoplace) of object;

var Gfenetre_nomDuFichier:string;futureFigureDuPlan,monoFenetre:boolean;
	fermeturePourChargement:boolean;{cas monoFenetre}
  Gfenetre_conteneur:TWinControl;{portage : parent de la prochaine fenêtre de figure}
  Gfenetre_surActivation,Gfenetre_surFermeture:TnotificationFigure;

implementation
{$R *.lfm}

var copieDialogueSauverSous:TsaveDialog;

{*** fonctions et procédures privées ***}
procedure TFenetreFigureGeoplace.WMEraseBkgnd(var m : TWMEraseBkgnd);
begin m.Result := LRESULT(False);end;{inutile d'effacer avant de repeindre}

function TFenetreFigureGeoplace.traiteMessage;
begin
if figureDuPlan then result:=TraiteMessageGPParNumero(Numero,messageEnCours)
else result:=TraiteMessageGEParNumero(Numero,messageEnCours);
end;

procedure TFenetreFigureGeoplace.transmetMessage(var Message:Tmessage);
begin
if figureDuPlan then TraiteMessageGPParNumero(Numero,Message)
else TraiteMessageGEParNumero(Numero,Message);
end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.WMCommand(var Message: TMessage);
begin transmetMessage(Message);end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.metAjourFenetre;
begin if figureDuPlan then GPmetAjourFenetre(Numero)
		else GEmetAjourFenetre(Numero);end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.detruitFigure;
begin if numero>0 then if figureDuPlan then GPdetruitFigureMeme(Numero)
		else GEdetruitFigureMeme(Numero);numero:=0;end;
{-----------------------------------------------------------------}
function TFenetreFigureGeoplace.nomSimplifie:string;
var nomLoc:string;
begin nomLoc:=caption;
if figureInitialementVide then begin
  if figureDuPlan then result:='Geoplan_'+chaine(numero)
  else result:='Geospace_'+chaine(numero);exit;end;
if pos('.',nomLoc)>0 then begin repeat delete(nomLoc,length(nomLoc),1)
	until nomLoc[length(nomLoc)]='.';delete(nomLoc,length(nomLoc),1);end;
if pos(':',nomLoc)>0 then delete(nomLoc,1,pos(':',nomLoc));
while pos(PathDelim,nomLoc)>0 do delete(nomLoc,1,pos(PathDelim,nomLoc));{portage : séparateur de chemin \ -> PathDelim}
result:=nomLoc;
end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.WMimportationAintegrer(var message:Tmessage);
begin if figureDuPlan then GPimporteMouvement(numero) else GEimporteMouvement(numero);end;
{-----------------------------------------------------------------}
function TfenetreFigureGeoplace.sauveFigure:boolean;
var nomLoc:string;reussi:boolean;
begin if figureInitialementVide or figureExemple then begin result:=sauverSous;exit;end;
nomLoc:=nomCompletDeLaFigure+#0;
if figureDuPlan then reussi:=GPsauveFigure(numero,@nomLoc[1])=0
	else reussi:=GEsauveFigure(numero,@nomLoc[1])=0;
if not reussi then result:=sauverSous else result:=true;
end;
{-----------------------------------------------------------------}
function TfenetreFigureGeoplace.sauverSous:boolean;
var nomLoc:string;
begin if figureDuPlan then nomLoc:=GPsauveFigureSous(numero,nomSimplifie)
	else nomLoc:=GEsauveFigureSous(numero,nomSimplifie);
if nomLoc<>'' then begin nomCompletDeLaFigure:=nomLoc;caption:=nomLoc;
	figureInitialementVide:=false;figureExemple:=false;end;
result:=nomLoc<>'';end;
{-----------------------------------------------------------------}
function TfenetreFigureGeoplace.sauverImageSous:boolean;
var reussi:boolean;nomLoc,filtre:ANSIstring;i:integer;
begin dialogueSauverSous.DefaultExt:='jpg';
filtre:=GPphraseDeNumero(phrFiltreEnregistrerImage);
{portage : le dessin TikZ, dernier choix de la liste, n'existe que pour les figures du plan}
if not figureDuPlan then begin i:=pos('|*.tex',filtre);
	if i>0 then begin i:=LastDelimiter('|',copy(filtre,1,i-1));filtre:=copy(filtre,1,i-1);end;end;
dialogueSauverSous.Filter:=FiltreToutesCasses(filtre);
dialogueSauverSous.FilterIndex:=1;
dialogueSauverSous.fileName:='';
dialogueSauverSous.title:=GPphraseSansEtCommercial(phrEnregistrerUneImage);
copieDialogueSauverSous:=dialogueSauverSous;
repeat reussi:=dialogueSauverSous.execute;
	if not reussi then begin result:=false;
  	copieDialogueSauverSous:=nil;exit;end;
	nomLoc:=dialogueSauverSous.fileName+#0;
	if figureDuPlan then reussi:=GPenregistreImageFigure(numero,@nomLoc[1])
		else reussi:=GEenregistreImageFigure(numero,@nomLoc[1]);
	if not reussi then infoIcon(GPphraseDeNumero(MotGoFenetrErreurEnregistrement),
			GPphraseDeNumero(MotGoDlgsErreur),mb_iconExclamation);
until reussi;
result:=reussi;
copieDialogueSauverSous:=nil;end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.ItemTikzClick(Sender:TObject);
{portage : code TikZ de la figure, pour le presse-papiers}
var largeur,hauteur:double;options:TOptionsTikz;langue:word;
begin langue:=GPtableDesVariablesPartagees^.langueEnCours;
GPtailleTikz(numero,largeur,hauteur);if (largeur<=0)or(hauteur<=0) then exit;
if DemandeOptionsTikz(largeur,hauteur,langue,options) then
	AfficheCodeTikz(GPcodeTikz(numero,options),langue);end;
{-----------------------------------------------------------------}
function TFenetreFigureGeoplace.figureModifiee:boolean;
begin if figureDuPlan then result:=GPfigureModifiee(numero)<>0
else result:=GEfigureModifiee(numero)<>0;end;
{-----------------------------------------------------------------}
function TFenetreFigureGeoplace.figureAproposerDeSauver:boolean;
begin
result:=figureModifiee
	and not (ch_sansSauvegarde in GPtableDesVariablesPartagees.pref_autresChoix)
  and not GPtableDesVariablesPartagees^.versionBridee
  and not((op_enregistrer in GPtableDesVariablesPartagees.pref_ensembleOptionsAretirer)
    and (op_enregistrerSous in GPtableDesVariablesPartagees.pref_ensembleOptionsAretirer));
end;
{-----------------------------------------------------------------}
function TfenetreFigureGeoplace.fermetureAutorisee:boolean;
var titre,texte:string;
begin
{portage : les fenêtres annexes de la figure (Styles, Rappels, tableau de valeurs, commentaires,
 dialogue de construction...) sont fermées d'office, comme le fait le programme quand on en ouvre
 une autre. Seules les fenêtres où une saisie en cours serait perdue (éditeur du texte de la
 figure, éditeur des commentaires, fonction définie par valeurs) gardent le message d'origine.}
with GPtableDesVariablesPartagees^ do
	if (codeFenetreAnnexe<>0)and (numero=numFigProprietaireDialogue)
  and(handleFenetreFigure=handle)
  and not (codeFenetreAnnexe in [cf_gpEdit,cf_geEdit,cf_gpEditCom,cf_geEditCom,cf_gpValFon,cf_geValFon])
  then demandeFermetureFenetreAnnexe(handleFenetreFigure);
with GPtableDesVariablesPartagees^ do
	if (codeFenetreAnnexe<>0)and (numero=numFigProprietaireDialogue)
  and(handleFenetreFigure=handle) then begin
  titre:=GPphraseDeNumero(MessGoSaisieAttention);
  texte:=GPphraseDeNumero(MessGoFenetrAvantdeFermer);
  infoIcon(texte,titre,mb_iconExclamation);
  result:=false;exit;end;
if not figureAproposerDeSauver then begin result:=true;exit;end;
titre:=nomSimplifie+' : '+GPphraseDeNumero(MessGoFenetrFigureChangee);
texte:=GPphraseDeNumero(MessGoFenetrSauvegarde);
if fermeturePourChargement then texte:=GPphraseDeNumero(phrInfoMonoFenetre)+#13#10+texte;
case YesNoCancel(texte,titre,1) of
	id_no:result:=true;
	id_cancel:result:=false;
	else result:=sauveFigure;
	end;
end;
{-----------------------------------------------------------------}

{*** méthodes de réponse aux évènements ***}


procedure TFenetreFigureGeoplace.WMTimer(var Message: TMessage);
begin transmetMessage(Message);end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.FormResize(Sender: TObject);
begin panelHistorique.left:=clientWidth-panelHistorique.Width;
messageEnCours.msg:=wm_size;traiteMessage;end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.FormDestroy(Sender: TObject);
begin detruitFigure;end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.InstallationDesPhrasesDeMenuEtAutres;
{pour tenir compte de la langue}
begin
{installation des phrases de titre}
installeTitre(creer1);installeTitre(piloter1);installeTitre(Afficher1);
installeTitre(Divers1);installeTitre(Editer1);installeTitre(Vues1);
if ItemTikz<>nil then begin {portage : commande nouvelle, sans numéro ni phrase d'origine}
  ItemTikz.caption:=IntituleMenuTikz(GPtableDesVariablesPartagees^.langueEnCours);
  ItemTikz.OnClick:=ItemTikzClick;end;
{survol des boutons de l'historique}
BoutonHavance.hint:=GPphraseDeNumero(survolBoutonAvanceHistorique);
BoutonHrecule.hint:=GPphraseDeNumero(survolBoutonReculeHistorique);
BoutonHaide.hint:=GPphraseDeNumero(survolBoutonAideHistorique);
BoutonHarret.hint:=GPphraseDeNumero(survolBoutonArretHistorique);
end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.InstallationDesTags;
begin {les tag servent à choisir l'option et à charger la phrase de menu}
{le menu créer points}
libre1.tag:=cm_pointLibre;
aAbscisseEntiere1.tag:=cm_pointAabscisseEntiere;
coordEntiereGP.tag:=cm_pointAcoordonneesEntieres;
coordEntiereGE.tag:=cm_pointAcoordonneesEntieres;
surSegmentGP.tag:=cm_pointMobileSurSegment;
surSegmentGE.tag:=cm_pointMobileSurSegment;
surDemiDroite1.tag:=cm_pointMobileSurDemiDroite;
surDroiteGP.tag:=cm_pointMobileSurDroite;
surDroiteGE.tag:=cm_pointMobileSurDroite;
surCercle1.tag:=cm_pointMobileSurCercle;
surArc1.tag:=cm_pointMobileSurArc;
DansCadreGP.tag:=cm_pointDansCadre;
libreDansPlanGE.tag:=cm_pointMobileDansPlan;
dansPolygoneGE.tag:=cm_pointLibreDansPolygone;
surSphereGE.tag:=cm_pointLibreSurSphere;
repereEspace.tag:=cm_pointRepereEspace;
reperePlan1.tag:=cm_pointRepereDansPlan;
surDroite1.tag:=cm_pointRepereSurDroite;
surDemiDroite2.tag:=cm_pointRepereSurDemiDroite;
repereCercleGP.tag:=cm_pointRepereSurCercle;
intersection2droites1.tag:=cm_interDroites;
N2points1.tag:=cm_interDC2pts;
autre1.tag:=cm_interDC1pt;
N2points2.tag:=cm_interCC2pts;
autre2.tag:=cm_interCC1pt;
interDroitePlan.tag:=cm_interDroitePlan;
N2points3.tag:=cm_interDroiteSphere2pts;
autre3.tag:=cm_interDroiteSphere1pt;
milieu1.tag:=cm_milieu;
gravite1.tag:=cm_centreDeGravite;
inscrit1.tag:=cm_centreCercleInscrit;
circonscrit1.tag:=cm_centreCercleCirconscrit;
orthocentre1.tag:=cm_orthocentre;
predefini1.tag:=cm_centreCerclePredefini;
barycentre1.tag:=cm_barycentre;
translationVecteur1.tag:=cm_parTranslation;
translationPointImage1.tag:=cm_parTranslationPointImage;
symtrieAxiale1.tag:=cm_parSymetrieAxiale;
symtrieCentrale1.tag:=cm_parSymetrieCentrale;
homothetieCentreRapport1.tag:=cm_parHomRapport;
homothetiePointImage1.tag:=cm_parHomImage;
transformationDejaCree1.tag:=cm_parPredefinie;
rotationAxeAngle.tag:=cm_ParRotationAxeAngle;
rotationAngleMesure.tag:=cm_parRotAngleNum;
rotationAngle3pt.tag:=cm_parRotAngle3pt;
parSimilitudeCentreAngleRapport.tag:=cm_parSimilitudeCentreAngleRapport;
parSimilitudeCentrePointImage.tag:=cm_parSimilitudeCentrePointImage;
parSymetriePlane.tag:=cm_parSymetriePlane;
projectionOrthogonaleSurDroite1.tag:=cm_parProjectionOrthogonaleSurDroite;
projectionOrthogonaleSurPlan.tag:=cm_parProjectionOrthogonaleSurPlan;
projectionSurPlanParalleleAdroite.tag:=cm_parProjectionSurPlanParallelementAdroite;
projectionSurDroiteParalleleAdroite.tag:=cm_parProjectionSurDroiteParallelementAdroite;
{le menu créer lignes}
segments.tag:=cm_segments;
segmentNomme.tag:=cm_segmentNomme;
demiDroites.tag:=cm_demiDroites;
demiDroiteNommee.tag:=cm_demiDroiteNommee;
definiePar2pts1.tag:=cm_droites2pts;
parallele1.tag:=cm_parallele;
perpendiculaireAdroite1.tag:=cm_perpendiculaire;
perpendiculaireAplan.tag:=cm_droitePerpendiculaireAplan;
mediatrice.tag:=cm_mediatrice;
pointEtDirecteur1.tag:=cm_droitePtCoef;
definieParEquation.tag:=cm_droiteEquation;
bissectrice1.tag:=cm_bissectrice;
droiteImage1.tag:=cm_droiteImage;
avecRepere1.tag:=cm_droiteAvecRepere;
interPlans.tag:=cm_droiteInterPlans;
nommee2pts.tag:=cm_droiteNommeeDeuxPoints;
planCentreEtRayon1.tag:=cm_cerCentreRayon;
planCentreEtPoint1.tag:=cm_cerCentrePoint;
axeEtPoint.tag:=cm_cerAxePoint;
circonscrit2.tag:=cm_cerCirconscrit;
inscrit2.tag:=cm_CerInscrit;
cercleCentreTangente.tag:=cm_cerCentreTangente;
CercleDiametre.tag:=cm_cerDiametre;
cercleImage.tag:=cm_cerImage;
sectionSpherePlan.tag:=cm_interPlanSphere;
interSpheres.tag:=cm_cercleInterSpheres;
demiCercle.tag:=cm_demiCercle;
arcExtrmits1.tag:=cm_arcDefiniParCercle;
arcExtrmitsCentre1.tag:=cm_arcDefiniParCentre;
arcAxeExtremites.tag:=cm_arcAxeOrigineExtremite;
dfiniParSesSommets1.tag:=cm_polygoneConvexeParSommets;
dfiniParSommets1.tag:=cm_polygoneParSommets;
polygoneRegulierGE.tag:=cm_polygoneRegulier;
polygoneRegulierGP.tag:=cm_polygoneRegulier;
sectionDunPolydreParUnPlan1.tag:=cm_sectionPlanPolyedre;
polygoneImage1.tag:=cm_polygoneImage;
polygoneEnveloppe1.tag:=cm_polygoneEnveloppe;
if figureDuPlan then rectangle.tag:=cm_rectangle-baseSousMenu
	else rectangle.tag:=cm_maillage-baseSousMenu;
if figureDuPlan then parDiagonale1.tag:=cm_rectDiagonale
	else parDiagonale1.tag:=cm_lieuA2pilotes;
if figureDuPlan then parCoordonnes1.tag:=cm_rectNumerique
	else parCoordonnes1.tag:=cm_grapheFonctionA2variables;
graphePredefinie.tag:=cm_courbeGraphe;
grapheFonction.tag:=cm_grapheFonction;
lieu1.tag:=cm_courbeLieu;
parametreeGE.tag:=cm_courbeParametree;
parametreeGP.tag:=cm_courbeParametree;
grapheEnPolaire.tag:=cm_polaire;
grapheSuite.tag:=cm_grapheSuite;
{le menu creer plan}
planMediateur.tag:=cm_planMediateur;
planEquation.tag:=cm_planEquation;
planParallele.tag:=cm_planParallele;
planPerpendiculaire.tag:=cm_planPerpendiculaire;
planRepere.tag:=cm_planRepere;
planParalleleA2droites.tag:=cm_planParalleleA2droites;
planNommeTroisPoints.tag:=cm_planNommeTroisPoints;
planPointDroite.tag:=cm_planPointDroite;
planDeuxDroites.tag:=cm_planDeuxDroites;
{le menu creer transformation}
translationVecteur.tag:=cm_translation;
translationPointImage.tag:=cm_translationPointImage;
symetrieAxiale.tag:=cm_symetrieAxiale;
symetrieCentrale.tag:=cm_symetrieCentrale;
symetriePlane.tag:=cm_symetriePlane;
HomothetieDefinieParRapport.tag:=cm_homothetieDefinieParRapport;
HomothetieDefinieParImage.tag:=cm_homothetieDefinieParImage;
rotAngleNum.tag:=cm_rotAngleNum;
rotAngle3pt.tag:=cm_rotAngle3pt;{=cm_rotAxePointImage}
similitudeCentreAngleRapport.tag:=cm_similitudeCentreAngleRapport;
similitudeCentrePointImage.tag:=cm_similitudeCentrePointImage;
composee.tag:=cm_composee;
{le menu créer numérique}
variable1.tag:=cm_variableReelle;{réel borné}
variable2.tag:=cm_variableReelleLibre;{réel non borné}
variable3.tag:=cm_variableEntiere;{entier borné}
variable4.tag:=cm_variableEntiereLibre;{entier non borné}
calculAlgebrique.tag:=cm_calculAlgebrique;
calLongueurSegment.tag:=cm_calLongueurSegment;
calRayonCercle.tag:=cm_calRayonCercle;
calAireTriangle.tag:=cm_calAireTriangle;
distPointDroiteGP.tag:=cm_calDistancePointDroite;
CoefDirDistPtPlan.tag:=cm_calDistancePointPlan;{=cm_calCoefficientDirecteur}
prodScalAireConvexe.tag:=cm_calAireConvexe;{=cm_calProduitScalaire}
calVolumeSolide.tag:=cm_calVolumeSolide;
perimetrePolygone.tag:=cm_perimetrePolygone;
distPointDroiteGE.tag:=cm_calDistancePointDroite;
calAbscissepointSurDroite.tag:=cm_calAbscissepointSurDroite;
calAngleGeometrique.tag:=cm_calAngleGeometrique;
calAngleVecteurs.tag:=cm_calAngleVecteurs;
calAbscissePoint.tag:=cm_calAbscissePointEspace;{ou plan}
calOrdonneePoint.tag:=cm_calOrdonneePointEspace;{ou plan}
calCotePoint.tag:=cm_calCotePointEspace;
calAbscisseVecteur.tag:=cm_calAbscisseVecteur;
calOrdonneeVecteur.tag:=cm_calOrdonneeVecteur;
calCoteVecteur.tag:=cm_calCoteVecteur;
fonctionNumerique.tag:=cm_fonctionNumerique;
fonctionExpression2var.tag:=cm_fonctionExpression2var;
fonctionExpression3var.tag:=cm_fonctionExpression3var;
fonctionDefinieParValeurs.tag:=cm_fonctionDefinieParValeurs;
suiteNonRecurrente.tag:=cm_suiteNonRecurrente;
suiteRecurrenteDordre1.tag:=cm_suiteRecurrenteDordre1;
suiteRecurrenteDordre2.tag:=cm_suiteRecurrenteDordre2;
indicePremierNul.tag:=cm_indicePremierNul;
{divers du menu créer}
repere.tag:=cm_repere;
uniteDeLongueur.tag:=cm_uniteDeLongueur;
calculVectoriel.tag:=cm_calculVectoriel;
vecteurRepere.tag:=cm_vecteurRepere;
objetSelonPrototype.tag:=cm_prototype;
cadre.tag:=cm_cadre;
demiPlanDroitePoint.tag:=cm_demiPlanDroitePoint;
demiPlanInequation.tag:=cm_demiPlanInequation;
{le menu créer solides}
polyedreParSommets.tag:=cm_polyedreConvexe;
interPolyedres.tag:=cm_interPolyedres;
interPolyedreDemiEspace.tag:=cm_interPolyedreDemiEspace;
polyedreImage.tag:=cm_polyedreImage;
prismeRegulier.tag:=cm_prismeRegulier;
pyramideReguliere.tag:=cm_pyramideReguliere;
polyedreEnveloppe.tag:=cm_polyedreEnveloppe;
cylindreAxeRayon.tag:=cm_cylindreAxeRayon;
troncDeCone.tag:=cm_troncDeCone;
cone.tag:=cm_cone;
sphereCentreRayon.tag:=cm_sphereCentreRayon;
patronPolyedre.tag:=cm_patronPolyedre;
{menu creer Affichage}
affichageScalaire.tag:=cm_F9scalaireDejaDefini;
coordonneesPoint.tag:=cm_F9coordonneesPoint;
equationDroitePlan.tag:=cm_F9EquationDroite;{=cm_affichageEquationPlan}
equationReduite.tag:=cm_F9equationReduite;
longueurSegmentGP.tag:=cm_affichageLongueurSegment;
longueurSegmentGE.tag:=cm_affichageLongueurSegment;
aireTriangle.tag:=cm_affichageAireTriangle;
mesureAngle.tag:=cm_affichageAngleGeometrique;
{menu creer commandes}
comCreationIterative.tag:=cm_comCreationIterative;
comDessin.tag:=cm_comDessin;
comDessinParEtapes.tag:=cm_comDessinParEtapes;
comRepetition.tag:=cm_comRepetition;
comTrace.tag:=cm_comTrace;
comTraceAlaDemande.tag:=cm_ComTraceAlaDemande;
comSelection.tag:=cm_comSelection;
comAffectation.tag:=cm_comAffectation;
comPosition.tag:=cm_comPosition;
comAleatoire.tag:=cm_comAleatoire;
comZoomSurPoint.tag:=cm_comZoomSurPoint;
comSortieTrace.tag:=cm_comNettoyageTraces;
comRotationAbsolue.tag:=cm_comRotationAbsolue;
comVueMemorisee.tag:=cm_comVueMemorisee;
comRotationRelative.tag:=cm_comRotationRelative;
comPlanDeFace.tag:=cm_comPlanDeFace;
comProjectionOblique.tag:=cm_comProjectionOblique;
affichageTexte.tag:=cm_affichageTexte;
comTableauDeValeurs.tag:=cm_comTableauDeValeurs;
{menu complexes}
sousMenuComplexes.tag:=cm_dansPlanComplexe-baseSousMenu;
pointAffixe.tag:=cm_pointRepereAffixe;

vecteurAffixe.tag:=cm_vecteurRepereAffixe;
affixePoint.tag:=cm_affixePoint;
affixeVecteur.tag:=cm_affixeVecteur;
expressionComplexe.tag:=cm_expressionComplexe;
fonctionDeCdansC.tag:=cm_fonctionDeCdansC;
{menu piloter}
affecterNombre.tag:=cm_affecterVariableNumerique;
affecterPointSurPoint.tag:=cm_affecterPointSurPoint;
placerParCoord.tag:=cm_affecterPointParCoordonnees;
piloterClavier.tag:=cm_piloterAuClavier;
boucler.tag:=cm_boucler;
deboucler.tag:=cm_deboucler;
afficherCurseurs.tag:=cm_afficherCurseurs;
retirerCurseurs.tag:=cm_retirerCurseurs;
tempsActif.tag:=cm_tempsActif;
delaiTemps.tag:=cm_delaiDeMiseAlHeure;
modifierPara.tag:=cm_modifierParametresPilotage;
importer.tag:=cm_import;
{menu Afficher}
rappel.tag:=cm_rappel;
commentaire.tag:=cm_texte;
nomsAffiches.tag:=cm_lettres;
modeTrace.tag:=cm_modeTrace;
modeTraceAlaDemande.tag:=cm_modeTraceAlaDemande;
selectionTrace.tag:=cm_selectionTraces;
separerNoms.tag:=cm_separerLettres;
agrandir.tag:=cm_zoomIn;
reduire.tag:=cm_zoomOut;
modeDeLoin.tag:=cm_modeDeLoin;
repereAffiche.tag:=cm_oxyDessine;
cadrageInitial.tag:=cm_cadrageInitial;
filDeFer.tag:=cm_filDeFer;
pointilles.tag:=cm_partiesCacheesEnPointille;
planIsole.tag:=cm_vuePlanIsole;
{menu divers}
repeter.tag:=cm_repeteCommandeEnCours;
style.tag:=cm_style;
limiter.tag:=cm_limiteCadre;
nePlusLimiter.tag:=cm_decadrer;
renommer.tag:=cm_renommer;
modifierDupliquer.tag:=cm_modifierDupliquer;
supprimer.tag:=cm_retraitObjet;
historique.tag:=cm_historique;
creerPrototype.tag:=cm_creerPrototype;
proteger.tag:=cm_proteger;
deproteger.tag:=cm_deproteger;
modifierMenus.tag:=cm_modifierMenus;
interdirePiloter.tag:=cm_bloquer;
autoriserPiloter.tag:=cm_debloquer;
interdireacces.tag:=cm_interdireAcces;
autoriserAcces.tag:=cm_autoriserAcces;
{menu editer}
annuler.tag:=cm_annuler;
copierRappels.tag:=cm_copierRappels;
editerTexteFigure.tag:=cm_editerTexteFigure;
editerCommentaire.tag:=cm_editerCommentaire;
limiterImage.tag:=cm_limiterImage;
annulerannuler.tag:=cm_annulerAnnuler;
copier.tag:=cm_copier;
copieAjuster.tag:=cm_copierAjuster;
{menu vues}
oxydeFace.tag:=cm_oxyDeFace;
oyzdeFace.tag:=cm_oyzDeFace;
ozxdeFace.tag:=cm_ozxDeFace;
plandeFace.tag:=cm_planDeFace;
vueInitiale.tag:=cm_vueInitiale;
vuePrecedente.tag:=cm_vuePrecedente;
vueSuivante.tag:=cm_vueSuivante;
planDeFaceMaintenu.tag:=cm_planDeFaceMaintenu;
projectionOblique.tag:=cm_projectionOblique;
parametresProjection.tag:=cm_parametresProjection;
{boutons de l'historique}
boutonHavance.tag:=cm_boutonAvanceHistorique;
boutonHrecule.tag:=cm_boutonReculeHistorique;
boutonHaide.tag:=cm_boutonAideHistorique;
boutonHarret.tag:=cm_Historique;
end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.FormCreate(Sender: TObject);
var i:integer;
begin fenetreParent:=0;figureDuPlan:=futureFigureDuPlan;
if monoFenetre then borderIcons:=[];
if Gfenetre_conteneur<>nil then begin {portage : onglets au lieu du MDI}
  BorderStyle:=bsNone;Parent:=Gfenetre_conteneur;Align:=alClient;
  Menu:=nil;{le menu de la figure est fusionné dans celui de la fenêtre principale}
  end;
{tri des menus entre le plan et l'espace}
if figureDuPlan then begin
	Vues1.visible:=false;
  Plan1.visible:=false;
	Solide1.visible:=false;
  N43.visible:=false;
  libreDansplanGE.visible:=false;
  surDroiteGE.visible:=false;
  surSegmentGE.visible:=false;
  coordEntiereGE.visible:=false;
  dansPolygoneGE.visible:=false;
  surSphereGE.visible:=false;
  repereEspace.visible:=false;
  interDroitePlan.visible:=false;
  interDroiteSphere.visible:=false;
  parSymetriePlane.visible:=false;
  rotationAxeAngle.visible:=false;
  N13.visible:=false;
  projectionOrthogonaleSurPlan.visible:=false;
  projectionSurPlanParalleleAdroite.visible:=false;
  perpendiculaireAplan.visible:=false;
  interPlans.visible:=false;
  polygoneConvexe.visible:=false;
  AxeEtPoint.visible:=false;
  sectionSpherePlan.visible:=false;
  InterSpheres.visible:=false;
  ArcAxeExtremites.visible:=false;
  parametreeGE.visible:=false;
  symetriePlane.visible:=false;
  distPointDroiteGE.visible:=false;
  calVolumeSolide.visible:=false;
  calCotePoint.visible:=false;
  calCoteVecteur.visible:=false;
  perimetrePolygone.visible:=false;
  longueurSegmentGE.visible:=false;
  changementDeVue.visible:=false;
  N25.visible:=false;
  N26.visible:=false;
  comProjectionOblique.visible:=false;
  N31.visible:=false;
  N32.visible:=false;
  filDeFer.visible:=false;
  pointilles.visible:=false;
  planIsole.visible:=false;
  end
else begin
	Cadre.visible:=false;
  N1.visible:=false;
	DemiPlan1.visible:=false;
	CoordEntiereGP.visible:=false;
  DansCadreGP.visible:=false;
  surSegmentGP.visible:=false;
  surDroiteGP.visible:=false;
  repereCercleGP.visible:=false;
  rotationAngleMesure.visible:=false;
  rotationAngle3pt.visible:=false;
  N15.visible:=false;
  parSimilitudeCentreAngleRapport.visible:=false;
  parSimilitudeCentrePointImage.visible:=false;
  N16.visible:=false;
  projectionSurDroiteParalleleAdroite.visible:=false;
  mediatrice.visible:=false;
  definieParEquation.visible:=false;
  cercleDiametre.visible:=false;
  cercleImage.visible:=false;
  cercleCentreTangente.visible:=false;
  Arc1.visible:=false;
  graphePredefinie.visible:=false;
  parametreeGP.visible:=false;
  grapheEnPolaire.visible:=false;
  GrapheSuite.visible:=false;
{  Rectangle.visible:=false; }
  polygone.visible:=false;
  similitudeCentreAngleRapport.visible:=false;
  similitudeCentrePointImage.visible:=false;
  N21.visible:=false;
  calLongueurSegment.visible:=false;
  distPointDroiteGP.visible:=false;
  calAngleVecteurs.visible:=false;
  longueurSegmentGP.visible:=false;
  EquationReduite.visible:=false;
  AireTriangle.visible:=false;
  MesureAngle.visible:=false;
  comZoomSurPoint.visible:=false;
  cadrageInitial.visible:=false;
  N45.visible:=false;
  sepAvantComplexes.visible:=false;
  sousMenuComplexes.visible:=false;
  end;
if figureDuPlan then begin {portage}
  ItemTikz:=TMenuItem.Create(self);
  Editer1.Insert(Editer1.IndexOf(copieAjuster)+1,ItemTikz);end;
installationDesTags;
installationDesPhrasesDeMenuEtAutres;
{chargement de la figure}
if figureDuPlan then Numero:=
	creeFigureGPPourFenetreExterne(handle,@Gfenetre_nomDuFichier[1],colorToRGB(color))
else Numero:=creeFigureGEPourFenetreExterne(handle,@Gfenetre_nomDuFichier[1],colorToRGB(color));
end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.WMMDIActivate(var Message: Tmessage);
begin PostMessage(fenetreParent,Wm_User+Wm_AgitSurMenuPrincipal,0,0);
If Message.Wparam=3724{fenêtre inactivée} then begin
	end
else begin
	end;
inherited;
end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.FormClose(Sender: TObject; var Action: TCloseAction);
begin detruitFigure;
if assigned(Gfenetre_surFermeture) then begin {portage : la fenêtre principale libère la fenêtre et son onglet}
  Action:=caHide;Gfenetre_surFermeture(self);end
else Action := caFree;end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.FormPaint(Sender: TObject);
begin if figureDuPlan then repeintFigureGPparNumero(numero,canvas.handle)
else repeintFigureGEparNumero(numero,canvas.handle);end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.FormMouseDown(Sender: TObject; Button: TMouseButton;
	Shift: TShiftState; X, Y: Integer);
begin if assigned(Gfenetre_surActivation) then Gfenetre_surActivation(self);{portage}
with messageEnCours do begin if not Active and CanFocus then setFocus;
case button of MbLeft:msg:=WM_LBUTTONDOWN;MbRight:msg:=WM_RBUTTONDOWN;end;
LParamLo:=Word(X);LParamHi:=Word(Y);end;traiteMessage;end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.FormMouseMove(Sender: TObject; Shift: TShiftState; X,Y: Integer);
var survol:integer;curseurVoulu:TCursor;
begin if (ssLeft in Shift)	or (ssRight in Shift) then with messageEnCours
do begin msg:=WM_MOUSEMOVE;LParamLo:=Word(X);LParamHi:=Word(Y);
traiteMessage;exit;end;
{portage : au survol, curseur annonçant ce qu'un clic déplacerait : pince ouverte (main pincée,
index levé) sur un point mobile, double flèche sur la cloison ou un bord du cadre d'impression}
if numero<=0 then exit;
if figureDuPlan then survol:=elementDeplacableSurvoleGP(numero,X,Y)
else survol:=elementDeplacableSurvoleGE(numero,X,Y);
case survol of
	1:curseurVoulu:=CurseurGeoplace('PINCEOUVERTE');
	2:curseurVoulu:=crSizeNS;
	3:curseurVoulu:=crSizeWE;
	4:curseurVoulu:=crSizeAll;
	else curseurVoulu:=crDefault;
	end;
if Cursor<>curseurVoulu then Cursor:=curseurVoulu;
end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.FormMouseUp(Sender: TObject; Button: TMouseButton;	Shift: TShiftState; X, Y: Integer);
begin with messageEnCours do begin
case button of MbLeft:msg:=WM_LBUTTONUP; 	 MbRight:msg:=WM_RBUTTONUP;  end;
LParamLo:=Word(X);LParamHi:=Word(Y);traiteMessage;end;end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.FormKeyDown(Sender: TObject; var Key: Word;
	Shift: TShiftState);
begin with messageEnCours do begin msg:=WM_KEYDOWN;WParam:=Key;end;
traiteMessage;end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.FormKeyPress(Sender: TObject; var Key: Char);
begin with messageEnCours do begin msg:=WM_CHAR;WParam:=Ord(Key);end;
{if Key='a' then pixelsPerInch:=48 else}
traiteMessage;end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.FormKeyUp(Sender: TObject; var Key: Word;
	Shift: TShiftState);
begin with messageEnCours do begin msg:=WM_KEYUP;WParam:=Key;end;
traiteMessage;
end;
{-----------------------------------------------------------------}
procedure TfenetreFigureGeoplace.installeTitre(menu:TmenuItem);
var i:integer;
begin with menu do begin if (caption='-') or not visible then exit;
if count>0 then for i:=0 to count-1 do installeTitre(items[i]);
if tag>0 then begin if (count>0)and(tag<>cm_prototype) then begin
    if figureDuPlan then caption:=GPPhraseDeNumero(tag+baseSousMenu)
		else caption:=GEPhraseDeNumero(tag+baseSousMenu);end
	else begin if figureDuPlan then caption:=GPPhraseDeNumero(tag)
		else caption:=GEPhraseDeNumero(tag);end;
  end;
if count=0 then onclick:=traiteMenu;
end;end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.traiteMenu(Sender: TObject);
begin with messageEnCours do begin msg:=wm_first+wm_command;
with Sender as Tcomponent do wparam:=tag;traiteMessage;end;end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.FormCloseQuery(Sender: TObject;
	var CanClose: Boolean);
begin canClose:={GPtableDesVariablesPartagees^.versionBridee or}
fermeturePourChargement or fermetureautorisee;end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.WMAgitSurMenuPrincipal(var message:Tmessage);
begin PostMessage(fenetreParent,Wm_User+Wm_AgitSurMenuPrincipal,0,0);
{la procedure actualiseMenus sera déclenchée par Geoplace lui-même}
end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.WMTexteFauxAcorriger(var message:Tmessage);
begin figureInitialementVide:=true;
infoIcon(GPphraseDeNumero(texteErroneAcorriger),
	GPphraseDeNumero(MotEditWndsErreur)+' !',mb_iconExclamation);
with messageEnCours do begin msg:=wm_first+wm_command;
	wparam:=cm_editerTexteFigure;traiteMessage;end;
end;
{-----------------------------------------------------------------}
procedure imprimeFigureGeoplaceLocal;
{toutes les données sont supposées se trouver dans la table des variables partagées}
var rectLocal:Trect;largeurRect,hauteurRect:integer;
	MyFormat:word;Adata:Thandle;Apalette:Hpalette;
begin with GPtableDesVariablesPartagees^ do begin
if bitMapAimprimerCopier=nil then exit;
with printer do begin  title:='Géoplace';
  beginDoc;
  {portage LCL : largeur imprimable en mm = PageWidth/XDPI*25,4}
  largeurRect:=round(pageWidth*largeurImageVoulueEnMM/(pageWidth/XDPI*25.4));
  hauteurRect:=round(hauteurAimprimerCopier/largeurAimprimerCopier*largeurRect);
  rectLocal.left:=(pageWidth-largeurRect) div 2;
  if rectLocal.left>200 then rectLocal.left:=200;
  rectLocal.top:=(pageHeight-hauteurRect) div 2;
  if rectLocal.top>200 then rectLocal.top:=200;
  rectLocal.right:=rectLocal.left+largeurRect;
  rectLocal.bottom:=rectLocal.top+	hauteurRect;
  canvas.stretchDraw(rectLocal,bitMapAimprimerCopier);
  canvas.pen.color:=noirFR;canvas.pen.style:=psSolid;canvas.pen.width:=1;
	canvas.brush.style:=bsClear;
  canvas.rectangle(rectLocal.left,rectLocal.top,rectlocal.right,rectlocal.bottom);
  endDoc;
  end;
bitmapAimprimerCopier.free;bitmapAimprimerCopier:=nil;
end;end;
{-----------------------------------------------------------------}
procedure GPmetAjourPrinterLocal;
begin with GPtableDesVariablesPartagees^ do begin
{portage LCL : HORZSIZE/VERTSIZE et PHYSICALOFFSETX/Y remplacés par XDPI/YDPI et la marge du papier}
largeurPapierMaxEnMM:=round(25.4/printer.XDPI
	*(printer.PageWidth-2*printer.PaperSize.PaperRect.WorkRect.Left));
hauteurPapierMaxEnMM:=round(25.4/printer.YDPI
	*(printer.PageHeight-2*printer.PaperSize.PaperRect.WorkRect.Top));
end;end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.WMLancerImpression(var message:Tmessage);
begin with GPtableDesVariablesPartagees^ do begin
imprimeFigureGeoplace;end;end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.ActualiseMenus;
var blocMenus:PblocMenus;
  procedure actualiseChecked(menu:TmenuItem);
  var i:integer;
  begin with blocMenus^,menu do begin if not visible or(tag=0) then exit;
  if count=0 then checked:=tag in ensItemChecked
  	else for i:=0 to count-1 do actualiseChecked(Items[i]);
  end;end;
  procedure actualiseEnabled(menu:TmenuItem);
  var tousGrises:boolean;i:integer;menuTraite:TMenuItem;
  begin menuTraite:=menu;{portage : dans « with menu », « menu » désigne la propriété TMenuItem.Menu de la LCL}
  with blocMenus^,menu do begin if caption='-' then exit;
  if tag=cm_prototype then begin visible:=NbProtos>0;
    N44.visible:=visible;
    if not visible then exit;
    for i:=0 to count-1 do items[i].visible:=i<NbProtos;
    for i:=0 to count-1 do if i<NbProtos then begin items[i].tag:=TagProto[i+1];
      items[i].caption:=titreProto[i+1];
      end;
  	exit;end;
  if not visible or(tag=0) then exit;
  if count=0 then enabled:=tag in ensItemEnabled
  	else begin tousGrises:=true;
    for i:=0 to count-1 do begin actualiseEnabled(Items[i]);
    	if items[i].visible and items[i].enabled and(items[i].tag>0)
      	and(items[i].caption<>'-') then tousGrises:=false;end;
    enabled:=not tousGrises or(menuTraite=creer1)or(menuTraite=Divers1);
    end;
  end;end;
   procedure actualiseEnabledChef(menu:TmenuItem);
  var i:integer;
  begin with blocMenus^,menu do if visible then
  for i:=0 to count-1 do actualiseEnabled(Items[i]);end;
begin new(blocMenus);with blocMenus^ do begin
if figureDuPlan then GPmiseAjourMenus(numero,blocMenus)
	else GEmiseAjourMenus(numero,blocMenus);
if GPtableDesVariablesPartagees^.versionBridee then
  ensItemEnabled:=ensItemEnabled-[cm_copierRappels,cm_copier,cm_copierAjuster];
actualiseEnabledChef(creer1);actualiseEnabledChef(piloter1);
actualiseEnabledChef(Afficher1);actualiseEnabledChef(Divers1);
actualiseEnabledChef(Editer1);
if ItemTikz<>nil then begin {mêmes conditions que la copie d'image}
  ItemTikz.visible:=copieAjuster.visible;ItemTikz.enabled:=copieAjuster.enabled;end;
if not figureDuPlan then actualiseEnabledChef(vues1);
actualiseChecked(divers1);
actualiseChecked(piloter1);actualiseChecked(Afficher1);actualiseChecked(Editer1);
panelHistorique.visible:=modeHistorique;
if not figureDuPlan then actualiseChecked(vues1);
end;dispose(blocMenus);end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.FormDblClick(Sender: TObject);
{portage : un double-clic sur un objet ouvre sa boîte de modification ; ailleurs, il affiche
le menu de la figure, comme dans l'original}
var P:TPoint;
begin if GPtableDesVariablesPartagees^.codeFenetreAnnexe<>0 then exit;
P:=ScreenToClient(Mouse.CursorPos);
if figureDuPlan then begin if not GPModifieObjetSouris(numero,P.X,P.Y) then gpafficheMenu(numero);end
else if not GEModifieObjetSouris(numero,P.X,P.Y) then GEafficheMenu(numero);end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.ImprimerLaFigure;
begin with messageEnCours do begin msg:=wm_first+wm_command;wparam:=cm_imprimer;end;
GPmetAjourPrinter;traiteMessage;end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.DialogueSauverSousTypeChange(Sender: TObject);
begin if copieDialogueSauverSous<>nil then with copiedialogueSauverSous do begin
case filterIndex of 2:defaultExt:='svg';3:defaultExt:='emf';4:defaultExt:='tex';else defaultExt:='jpg';end;{portage : SVG ajouté}
end;end;
{-----------------------------------------------------------------}
procedure TFenetreFigureGeoplace.FormMouseWheel(Sender: TObject;
  Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
{portage : la molette agit comme les menus Agrandir (vers l'avant) et Réduire (vers soi),
un cran par commande ; rien si le menu est masqué ou désactivé (préférences, figure).}
const crantMolette=120;{WHEEL_DELTA de Windows : un cran de molette}
var commande:TMenuItem;

	function utilisable(m:TMenuItem):boolean;
	begin result:=true;
	while m<>nil do begin if not (m.visible and m.enabled) then exit(false);m:=m.parent;end;end;

begin handled:=true;
cumulMolette:=cumulMolette+WheelDelta;
while abs(cumulMolette)>=crantMolette do begin
	if cumulMolette>0 then begin commande:=agrandir;dec(cumulMolette,crantMolette);end
	else begin commande:=reduire;inc(cumulMolette,crantMolette);end;
	if utilisable(commande) then traiteMenu(commande);
	end;
end;

initialization
fermeturePourChargement:=false;monoFenetre:=false;
copieDialogueSauverSous:=nil;
Gfenetre_conteneur:=nil;Gfenetre_surActivation:=nil;Gfenetre_surFermeture:=nil;
end.
