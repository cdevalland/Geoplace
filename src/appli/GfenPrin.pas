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
{version du 30-06-2002}
unit GfenPrin;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface

uses LCLIntf, LCLType, LMessages, SysUtils, Classes, Graphics, Forms, Controls, Menus,
	StdCtrls, Buttons, ExtCtrls, ComCtrls, StdActns,
	ActnList, ToolWin, ImgList,GCconst,basetype,BaseProc,GPEimpor,Preferences,
  Dialogs, Types, Math, Gfenetre, SurfaceBGRA, InstanceUnique, WinCompat, Releve, LazUTF8, ChoixInteresp, Verification, LazFileUtils;

type
	TFenetrePrincipale = class(TForm)
    MenuPrincipal: TMainMenu;
		Fichier: TMenuItem;
		FermeFigure: TMenuItem;
		Fenetre: TMenuItem;
		Aide: TMenuItem;
		N1: TMenuItem;
    QuitterGeoplace: TMenuItem;
		WindowCascadeItem: TMenuItem;
		WindowTileItem: TMenuItem;
		HelpAboutItem: TMenuItem;
		Enregistrer: TMenuItem;
		EnregistrerSous: TMenuItem;
		ActionList1: TActionList;
		FileExit1: TAction;
		ChargerPlan: TAction;
		WindowCascade1: TAction;
		WindowTileHorizontal1: TAction;
		HelpAbout1: TAction;
		WindowTileVertical1: TAction;
		fileclose1:TAction;
		WindowTileItem2: TMenuItem;
    BarreDeBoutons: TToolBar;
    BoutonSauver: TToolButton;
		Nouvellefigureduplan: TMenuItem;
		Nouvellefiguredelespace: TMenuItem;
		AideGeoplanW: TMenuItem;
		AideGeospacW: TMenuItem;
    BoutonChargerPlan: TToolButton;
    BoutonStyle: TToolButton;
    ImagesBoutons: TImageList;
    BoutonRappels: TToolButton;
    BoutonInferieur: TToolButton;
    BoutonSuperieur: TToolButton;
    BoutonLoupe: TToolButton;
    BoutonLimiteImage: TToolButton;
    BoutonBis: TToolButton;
    BoutonModifierDupliquer: TToolButton;
    BoutonTrace: TToolButton;
    BoutonTraceAlaDemande: TToolButton;
    BoutonFilDeFer: TToolButton;
    BoutonPointilles: TToolButton;
    BoutonVuePrecedente: TToolButton;
    BoutonVueSuivante: TToolButton;
    BoutonProjectionOblique: TToolButton;
    BoutonPlanDeFaceMaintenu: TToolButton;
    BoutonPlanIsole: TToolButton;
    Imprimer1: TMenuItem;
    configImpr: TMenuItem;
    BoutonRepereOxy: TToolButton;
    OuvrirPlan: TMenuItem;
    menuOptions: TMenuItem;
    MenuLangue: TMenuItem;
    menuFrancais: TMenuItem;
    menuAllemand: TMenuItem;
		menuAnglais: TMenuItem;
    AideGeoplace: TMenuItem;
    MenuItalien: TMenuItem;
    ItemAssocier: TMenuItem;
    Preference: TMenuItem;
    FigureSurFondNoir: TMenuItem;
    BoutonChargerEspace: TToolButton;
    OuvrirEspace: TMenuItem;
    Barredoutils1: TMenuItem;
    Panel1: TPanel;
    RichEditMessage: TMemo;
    SepRecent: TMenuItem;
    Recent1: TMenuItem;
    Recent2: TMenuItem;
    Recent3: TMenuItem;
    Recent4: TMenuItem;
    EnregistreImage: TMenuItem;
    Timer1: TTimer;
		procedure ChargerPlanExecute(Sender: TObject);
		procedure HelpAbout1Execute(Sender: TObject);
		procedure FileExit1Execute(Sender: TObject);
		procedure AideGeoplanWClick(Sender: TObject);
		procedure AideGeospacWClick(Sender: TObject);
		procedure NouvellefigureduplanClick(Sender: TObject);
		procedure NouvellefiguredelespaceClick(Sender: TObject);
		procedure SauverlaFigureExecute(Sender: TObject);
		procedure SauverSousExecute(Sender: TObject);
		procedure reponseBoutonOuItemStandard(Sender: Tobject);
    procedure Imprimer(Sender: TObject);
    procedure configImprClick(Sender: TObject);
    procedure Barredoutils1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure menuLangueVoulueClick(Sender: TObject);
    procedure AideGeoplaceClick(Sender: TObject);
    procedure FermeFigureClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ToucheFenetreAnnexe(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ItemAssocierClick(Sender: TObject);
    procedure PreferenceClick(Sender: TObject);
    procedure FigureSurFondNoirClick(Sender: TObject);
    procedure OuvrirEspaceClick(Sender: TObject);
    procedure Recent1Click(Sender: TObject);
    procedure EnregistreImageClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure Timer1Timer(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
	private
    {portage : onglets et mosaïque à la place du MDI (phase 8)}
    ZoneFigures:TPanel;{contient un cadre par figure, sans jamais en changer le parent}
    OngletsFigures:TTabControl;{onglets, un par cadre de ZoneFigures}
    CadresFigures:TList;{les TCadreFigure, dans l'ordre des onglets}
    FFigureActive:TfenetreFigureGeoplace;
    ModeFenetres:integer;{0 : onglets ; 1 : mosaïque horizontale ; 2 : mosaïque verticale}
    ItemLissage:TMenuItem;{portage : anticrénelage des figures (phase 7)}
    ItemExemples:TMenuItem;{portage : Fichier → Exemples, figures livrées avec le programme}
    ItemInteresp:TMenuItem;{portage : Fichier → Jeu de recherches d'intersections (situations d'Interesp)}
    boutonsAactualiser:boolean;
    sansFichierRecent,avecMessage:boolean;
    largeurMessage,hauteurMessage:integer;
    fichierRecent,futurFichierRecent:array[1..NbFichiersRecentMax]of string;
    fichierParametreBis:string;{si explorateur avec Geoplace déjà ouvert}
    geoplace_fermetureEnCours:boolean;
    function FigureActive:TfenetreFigureGeoplace;
    function NombreDeFigures:integer;
    function FigureNumero(i:integer):TfenetreFigureGeoplace;
    procedure ActiveFigure(fille:TfenetreFigureGeoplace);
    procedure DonneFocusFigure(Data:PtrInt);
    procedure FigureFermee(fille:TfenetreFigureGeoplace);
    procedure LibereCadre(Data:PtrInt);
    procedure DisposeFigures;
    procedure OngletsFiguresChange(Sender:TObject);
    procedure OngletsFiguresMouseUp(Sender:TObject;Button:TMouseButton;Shift:TShiftState;X,Y:Integer);
    procedure ZoneFiguresResize(Sender:TObject);
    procedure EnteteFigureClick(Sender:TObject);
    procedure ChoixOnglets(Sender:TObject);
    procedure ChoixMosaiqueH(Sender:TObject);
    procedure ChoixMosaiqueV(Sender:TObject);
    procedure ChoisitModeFenetres(mode:integer);
    procedure ActualiseTitresFigures;
    procedure ItemLissageClick(Sender:TObject);
    procedure ItemExemplesClick(Sender:TObject);
    procedure ItemInterespClick(Sender:TObject);
    procedure OuvrirFigureLivree(const dossier:string;item:TMenuItem);
    procedure OuvreFigureLivree(const nom:string);
    procedure RestaureGeometrie;
    procedure OuvrirFigureClick(Sender:TObject);
    function OuverturePermise(plan:boolean):boolean;
    procedure EnregistreGeometrie;
    procedure ResauveEtQuitte(fille:TfenetreFigureGeoplace);
    procedure FusionneMenus(fille:TfenetreFigureGeoplace);
    procedure SepareMenus(fille:TfenetreFigureGeoplace);
    procedure CreateMDIChild(const Name: string);
    procedure WMagitSurMenuPrincipal(var message: Tmessage);
    	message wm_user+wm_agitSurMenuPrincipal;
    procedure ActualiseBoutons;
    procedure ActualiseChainesSelonLangue;
    procedure WMfermeFenetrePreference(var message: Tmessage);
    	message wm_user+wm_fermeFenetrePreference;
    procedure WMGeoplaceAGeoplaceDejaOuvert(var message: Tmessage);
    	message wm_user+wm_GeoplaceAGeoplaceDejaOuvert;
    procedure WMLancerFichierParametreBis(var message: Tmessage);
    	message wm_user+wm_lancerFichierParametreBis;
    function changerFigure:boolean;
    procedure chargeRecent(num:integer);
    procedure noteFuturRecent(nomDuFichier:string);
	public
		{ Public declarations }
	end;

var
	FenetrePrincipale: TFenetrePrincipale;
  numeroMessageGeoplace:integer;

implementation

const CroixOnglet='   ×';{portage : voir OngletsFiguresMouseUp}
      VersionGeoplace='2026.12.31';{portage : version du programme porté (boîte À propos)}

{$R *.lfm}

function DossierExemples:string; forward;
function DossierInteresp:string; forward;

{portage : cadre d'une figure dans ZoneFigures ; l'en-tête (nom de la figure) n'est
 visible qu'en mosaïque}
type TCadreFigure=class(TPanel)
  Entete:TPanel;
  Fille:TfenetreFigureGeoplace;
  end;

function TFenetrePrincipale.NombreDeFigures:integer;
begin result:=CadresFigures.count;end;

function TFenetrePrincipale.FigureNumero(i:integer):TfenetreFigureGeoplace;
begin result:=TCadreFigure(CadresFigures[i]).Fille;end;

function TFenetrePrincipale.FigureActive:TfenetreFigureGeoplace;
begin result:=FFigureActive;end;

procedure TFenetrePrincipale.ActualiseTitresFigures;
var i:integer;cadre:TCadreFigure;nom:string;
begin for i:=0 to CadresFigures.count-1 do begin
  cadre:=TCadreFigure(CadresFigures[i]);if cadre.Fille=nil then continue;
  nom:=ExtractFileName(cadre.Fille.caption);
  if (i<OngletsFigures.Tabs.count)and(OngletsFigures.Tabs[i]<>nom+CroixOnglet) then OngletsFigures.Tabs[i]:=nom+CroixOnglet;
  if cadre.Entete.caption<>nom then cadre.Entete.caption:=nom;
  if cadre.Fille=FFigureActive then begin
    cadre.Entete.color:=clHighlight;cadre.Entete.font.color:=clHighlightText;end
  else begin cadre.Entete.color:=clBtnFace;cadre.Entete.font.color:=clBtnText;end;
  end;
{portage : comme la fenêtre MDI d'origine, le titre de l'application nomme la figure active}
if FFigureActive<>nil then nom:='Géoplace - ['+ExtractFileName(FFigureActive.caption)+']'
else nom:='Géoplace';
if caption<>nom then caption:=nom;
end;

procedure TFenetrePrincipale.ZoneFiguresResize(Sender:TObject);
var n,i,lignes,colonnes,l,c,larg,haut:integer;cadre:TCadreFigure;
begin n:=CadresFigures.count;
{onglet affiché dès une figure : sa croix remplace celle que la barre de menus MDI
 d'origine plaçait à droite des menus (impossible sous Qt et avec la LCL Windows)}
OngletsFigures.visible:=(ModeFenetres=0)and(n>=1);
if n=0 then exit;
if ModeFenetres=0 then begin
  for i:=0 to n-1 do begin cadre:=TCadreFigure(CadresFigures[i]);
    cadre.Entete.visible:=false;cadre.Align:=alClient;
    cadre.visible:=cadre.Fille=FFigureActive;end;
  exit;end;
{mosaïque : horizontale = figures les unes au-dessous des autres, comme sous Windows}
if n<=3 then begin
  if ModeFenetres=1 then begin lignes:=n;colonnes:=1;end else begin lignes:=1;colonnes:=n;end;end
else begin colonnes:=ceil(sqrt(n));lignes:=(n+colonnes-1) div colonnes;
  if ModeFenetres=1 then begin l:=lignes;lignes:=colonnes;colonnes:=l;end;end;
larg:=ZoneFigures.ClientWidth div colonnes;haut:=ZoneFigures.ClientHeight div lignes;
for i:=0 to n-1 do begin cadre:=TCadreFigure(CadresFigures[i]);
  l:=i div colonnes;c:=i mod colonnes;
  cadre.Align:=alNone;cadre.Entete.visible:=true;
  cadre.SetBounds(c*larg,l*haut,larg,haut);cadre.visible:=true;end;
ActualiseTitresFigures;
end;

{portage : fusion des menus. TMainMenu.Merge de la LCL crée, sous Qt, une barre de
 menus séparée pour une fiche intégrée ; on déplace donc nous-mêmes les menus de la
 figure (Créer, Piloter…) entre Fichier et Fenêtre, puis on les lui rend. Ce sont les
 mêmes objets : leurs événements et leur mise à jour (actualiseMenus) sont inchangés.}
procedure TFenetrePrincipale.FusionneMenus(fille:TfenetreFigureGeoplace);
var position:integer;item:TMenuItem;
begin position:=MenuPrincipal.Items.IndexOf(Fenetre);
with fille.MenuDeLaFigure do while Items.count>0 do begin
  item:=Items[0];Items.Delete(0);
  MenuPrincipal.Items.Insert(position,item);inc(position);end;
end;

procedure TFenetrePrincipale.SepareMenus(fille:TfenetreFigureGeoplace);
var i:integer;item:TMenuItem;
begin i:=0;
while i<MenuPrincipal.Items.count do begin item:=MenuPrincipal.Items[i];
  if item.Owner=fille then begin MenuPrincipal.Items.Delete(i);
    fille.MenuDeLaFigure.Items.Add(item);end
  else inc(i);
  end;
end;

procedure TFenetrePrincipale.ActiveFigure(fille:TfenetreFigureGeoplace);
var i:integer;
begin if fille=FFigureActive then exit;
if FFigureActive<>nil then SepareMenus(FFigureActive);
FFigureActive:=fille;
if fille<>nil then begin
  FusionneMenus(fille);
  for i:=0 to CadresFigures.count-1 do if FigureNumero(i)=fille then
    if OngletsFigures.TabIndex<>i then OngletsFigures.TabIndex:=i;
  end;
ZoneFiguresResize(nil);ActualiseTitresFigures;
boutonsAactualiser:=true;
{portage : la figure activée (ouverte, créée, choisie par son onglet) reçoit le clavier
 (F2, Maj+R…) sans qu'il faille cliquer dessus ; en différé, car elle n'est pas
 encore affichée quand on vient de la créer}
if fille<>nil then Application.QueueAsyncCall(DonneFocusFigure,0);
end;

procedure TFenetrePrincipale.DonneFocusFigure(Data:PtrInt);
var fille:TfenetreFigureGeoplace;
begin fille:=FigureActive;
if (fille<>nil)and fille.CanFocus and not fille.Focused then fille.SetFocus;end;

procedure TFenetrePrincipale.OngletsFiguresChange(Sender:TObject);
var i:integer;
begin i:=OngletsFigures.TabIndex;
if (i>=0)and(i<CadresFigures.count) then ActiveFigure(FigureNumero(i));end;

{portage : une croix à droite du nom de chaque onglet ferme la figure, comme on le ferait par
 Fichier > Fermer (avec la proposition d'enregistrer). Les croix natives de la LCL n'existent
 qu'avec Qt, pas sous Windows : la croix fait donc partie du titre, et un clic sur la partie
 droite de l'onglet, où elle se trouve, ferme la figure.}
procedure TFenetrePrincipale.OngletsFiguresMouseUp(Sender:TObject;Button:TMouseButton;
  Shift:TShiftState;X,Y:Integer);
var i,droite:integer;
begin if Button<>mbLeft then exit;
i:=OngletsFigures.IndexOfTabAt(X,Y);
if (i<0)or(i>=CadresFigures.count) then exit;
{bord droit de l'onglet : TabRect renvoie un rectangle vide sous Qt, IndexOfTabAt est fiable}
droite:=X;while (droite<X+2000)and(OngletsFigures.IndexOfTabAt(droite+1,Y)=i) do inc(droite);
if X<droite-Scale96ToScreen(24) then exit;{la croix et sa marge}
ActiveFigure(FigureNumero(i));
FigureNumero(i).close;
end;

procedure TFenetrePrincipale.EnteteFigureClick(Sender:TObject);
begin ActiveFigure(TCadreFigure((Sender as TPanel).Parent).Fille);end;

procedure TFenetrePrincipale.FigureFermee(fille:TfenetreFigureGeoplace);
var i,j:integer;cadre:TCadreFigure;
begin j:=-1;for i:=0 to CadresFigures.count-1 do if FigureNumero(i)=fille then j:=i;
if j<0 then exit;
cadre:=TCadreFigure(CadresFigures[j]);
CadresFigures.delete(j);OngletsFigures.Tabs.delete(j);
cadre.visible:=false;
if FFigureActive=fille then begin SepareMenus(fille);
  FFigureActive:=nil;end;
{la fenêtre est libérée plus tard : on est encore dans son OnClose}
Application.QueueAsyncCall(LibereCadre,PtrInt(cadre));
if CadresFigures.count>0 then ActiveFigure(FigureNumero(min(j,CadresFigures.count-1)))
else begin OngletsFigures.visible:=false;boutonsAactualiser:=true;end;
end;

procedure TFenetrePrincipale.LibereCadre(Data:PtrInt);
var cadre:TCadreFigure;
begin cadre:=TCadreFigure(Data);
cadre.Fille.Free;cadre.Fille:=nil;cadre.Free;end;

procedure TFenetrePrincipale.DisposeFigures;
begin
ZoneFigures:=TPanel.Create(self);
with ZoneFigures do begin Parent:=self;Align:=alClient;BevelOuter:=bvNone;
  ParentColor:=true;OnResize:=ZoneFiguresResize;end;
Panel1.Parent:=ZoneFigures;{message d'accueil éventuel}
OngletsFigures:=TTabControl.Create(self);
with OngletsFigures do begin Parent:=self;Align:=alTop;Top:=BarreDeBoutons.Height+1;
  Height:=28;Visible:=false;OnChange:=OngletsFiguresChange;OnMouseUp:=OngletsFiguresMouseUp;end;
CadresFigures:=TList.Create;FFigureActive:=nil;ModeFenetres:=0;
FileClose1.OnExecute:=FermeFigureClick;{action standard « fermer la fille MDI » de Delphi}
FileClose1.ShortCut:=Menus.ShortCut(VK_F4,[ssCtrl]);{raccourci de fermeture d'une fenêtre MDI sous Windows}
WindowCascade1.OnExecute:=ChoixOnglets;
WindowTileHorizontal1.OnExecute:=ChoixMosaiqueH;
WindowTileVertical1.OnExecute:=ChoixMosaiqueV;
WindowCascade1.GroupIndex:=1;WindowTileHorizontal1.GroupIndex:=1;
WindowTileVertical1.GroupIndex:=1;WindowCascade1.Checked:=true;
Gfenetre_surActivation:=ActiveFigure;Gfenetre_surFermeture:=FigureFermee;
{portage : option « Lisser les traits », après « Figures sur fond noir »}
ItemLissage:=TMenuItem.Create(self);
ItemLissage.OnClick:=ItemLissageClick;
menuOptions.Insert(menuOptions.IndexOf(FigureSurFondNoir)+1,ItemLissage);
{portage : Fichier → Exemples, après « Ouvrir une figure de l'espace », si des exemples sont livrés}
ItemExemples:=TMenuItem.Create(self);
ItemExemples.OnClick:=ItemExemplesClick;
ItemExemples.Visible:=DossierExemples<>'';
Fichier.Insert(Fichier.IndexOf(OuvrirEspace)+1,ItemExemples);
{portage : Fichier → Jeu de recherches d'intersections, juste après Exemples}
ItemInteresp:=TMenuItem.Create(self);
ItemInteresp.OnClick:=ItemInterespClick;
ItemInteresp.Visible:=DossierInteresp<>'';
DossierAffichagesTasses:=DossierInteresp;{zone des affichages tassée (GEDesFig)}
Fichier.Insert(Fichier.IndexOf(ItemExemples)+1,ItemInteresp);
{portage : « Ouvrir une figure du plan » et « … de l'espace » réunies en « Ouvrir une figure »,
 le programme choisissant Geoplan ou Geospace selon l'extension (.g2w ou .g3w)}
OuvrirPlan.OnClick:=OuvrirFigureClick;BoutonChargerPlan.OnClick:=OuvrirFigureClick;
BoutonChargerPlan.ImageIndex:=0;{dossier ouvert, sans « 2 »}
OuvrirEspace.Visible:=false;BoutonChargerEspace.Visible:=false;
end;

{portage : dossier des figures d'exemple livrées avec le programme, '' s'il n'y en a pas.
 Cherché par rapport à l'exécutable : ../share/geoplace/exemples (AppImage Linux),
 exemples (à côté de l'exécutable, Windows), ../exemples (bin/ du dépôt des sources).}
function DossierExemples:string;
var base:string;
begin
base:=ExtractFilePath(ExpandFileName(ParamStrUTF8(0)));
{$IFDEF DARWIN}{application macOS : Geoplace.app/Contents/Resources}
result:=base+'..'+PathDelim+'Resources'+PathDelim+'exemples';
if DirectoryExists(result) then exit(ExpandFileName(result));
{$ENDIF}
result:=base+'..'+PathDelim+'share'+PathDelim+'geoplace'+PathDelim+'exemples';
if DirectoryExists(result) then exit(ExpandFileName(result));
result:=base+'exemples';
if DirectoryExists(result) then exit(ExpandFileName(result));
result:=base+'..'+PathDelim+'exemples';
if DirectoryExists(result) then exit(ExpandFileName(result));
result:='';
end;

{portage : dossier des situations d'Interesp (jeu de recherches d'intersections dans l'espace),
 livré à côté des exemples : ../share/geoplace/Interesp (AppImage Linux), Interesp (à côté de
 l'exécutable, Windows), ../interesp (bin/ du dépôt des sources) ; '' s'il n'y en a pas.}
function DossierInteresp:string;
var base:string;
begin
base:=ExtractFilePath(ExpandFileName(ParamStrUTF8(0)));
{$IFDEF DARWIN}{application macOS : Geoplace.app/Contents/Resources}
result:=base+'..'+PathDelim+'Resources'+PathDelim+'Interesp';
if DirectoryExists(result) then exit(ExpandFileName(result));
{$ENDIF}
result:=base+'..'+PathDelim+'share'+PathDelim+'geoplace'+PathDelim+'Interesp';
if DirectoryExists(result) then exit(ExpandFileName(result));
result:=base+'Interesp';
if DirectoryExists(result) then exit(ExpandFileName(result));
result:=base+'..'+PathDelim+'interesp';
if DirectoryExists(result) then exit(ExpandFileName(result));
result:='';
end;

{portage : ouvre une figure d'exemple. Les exemples peuvent être en lecture seule et leur chemin
 change d'un lancement à l'autre (AppImage) : ils ne vont ni dans les fichiers récents ni dans le
 dossier mémorisé ; une figure modifiée s'enregistre ailleurs : « Enregistrer » (disquette) y
 demande un nom, comme « Enregistrer sous », plutôt que de modifier l'exemple livré (sous Windows,
 le dossier des exemples est modifiable).}
procedure TFenetrePrincipale.ItemExemplesClick(Sender:TObject);
begin
OuvrirFigureLivree(DossierExemples,ItemExemples);
end;

{portage : les situations d'Interesp se choisissent comme dans Interesp (introduction, puis
 vignettes : unité ChoixInteresp) et s'ouvrent comme les exemples (protégées de l'écrasement).
 Sans série dans le dossier, dialogue de fichiers. La figure en cours n'est fermée (une seule
 fenêtre, changerFigure) qu'une fois la situation choisie.}
procedure TFenetrePrincipale.ItemInterespClick(Sender:TObject);
var nom:AnsiString;
begin
if not ChoisirSituationInteresp(DossierInteresp,GPtableDesVariablesPartagees^.langueEnCours,nom) then
  begin OuvrirFigureLivree(DossierInteresp,ItemInteresp);exit;end;
if (nom='')or not changerFigure then exit;
OuvreFigureLivree(nom);
end;

procedure TFenetrePrincipale.OuvrirFigureLivree(const dossier:string;item:TMenuItem);
var dialogue:TOpenDialog;nom:string;
begin
if not changerFigure then exit;
dialogue:=TOpenDialog.Create(nil);
try
  dialogue.Title:=StripHotkey(item.Caption);
  dialogue.Filter:=FiltreToutesCasses('Geoplan, Geospace (.g2w, .g3w)|*.g2w;*.g3w|'
    +GPphraseDeNumero(phrFigureGeoplanPourOuvrir)+' (.g2w)|*.g2w|'
    +GPphraseDeNumero(phrFigureGeospacePourOuvrir)+' (.g3w)|*.g3w');
  dialogue.InitialDir:=dossier;
  dialogue.Options:=[ofFileMustExist,ofHideReadOnly,ofEnableSizing];
  if not dialogue.Execute then exit;
  nom:=dialogue.FileName;
finally
  dialogue.Free;
end;
OuvreFigureLivree(nom);
end;

procedure TFenetrePrincipale.OuvreFigureLivree(const nom:string);
var dossierMemorise:string;
begin
dossierMemorise:=GPtableDesVariablesPartagees^.dernierRepertoireUtilise;
futureFigureDuPlan:=UpperCase(ExtractFileExt(nom))='.G2W';
CreateMDIChild(nom);
if (FigureActive<>nil)and(FigureActive.nomCompletDeLaFigure=nom) then FigureActive.figureExemple:=true;
GPtableDesVariablesPartagees^.dernierRepertoireUtilise:=dossierMemorise;
end;

{portage : taille et position de la fenêtre principale. L'original s'ouvrait toujours agrandi
 (plein écran). Le portage reprend la fenêtre telle qu'on l'a laissée à la fermeture précédente
 (propriété Geometrie : gauche,haut,largeur,hauteur,agrandie) ; au premier lancement, ou si la
 fenêtre enregistrée n'est plus sur un écran (second écran débranché), elle occupe 80 % de l'écran,
 au centre. Les tests de non-régression (GEOPLACE_RELEVE, GEOPLACE_RESAUVER, GEOPLACE_AGRANDIE=1)
 gardent la fenêtre agrandie : la taille de la zone de dessin change les bornes des repères.}
{portage : ouverture d'une figure du plan ou de l'espace, selon l'extension. Les préférences peuvent
 interdire l'ouverture de l'un des deux types (options op_ouvrirFigureDuPlan,
 op_ouvrirFigureDeLespace) : le dialogue ne propose alors que l'autre.}
function TFenetrePrincipale.OuverturePermise(plan:boolean):boolean;
begin with GPtableDesVariablesPartagees^ do
if plan then result:=not(op_ouvrirFigureDuPlan in pref_ensembleOptionsAretirer)
else result:=not(op_ouvrirFigureDeLespace in pref_ensembleOptionsAretirer);
end;

procedure TFenetrePrincipale.OuvrirFigureClick(Sender:TObject);
var nomDuFichier,filtre,ext:string;plan,espace:boolean;
begin if not changerFigure then exit;
plan:=OuverturePermise(true);espace:=OuverturePermise(false);
if plan and espace then filtre:='Geoplan, Geospace (.g2w, .g3w)|*.g2w;*.g3w|'
  +GPphraseDeNumero(phrFigureGeoplanPourOuvrir)+' (.g2w)|*.g2w|'
  +GPphraseDeNumero(phrFigureGeospacePourOuvrir)+' (.g3w)|*.g3w'
else if plan then filtre:=GPphraseDeNumero(phrFigureGeoplanPourOuvrir)+' (.g2w)|*.g2w'
else if espace then filtre:=GPphraseDeNumero(phrFigureGeospacePourOuvrir)+' (.g3w)|*.g3w'
else exit;
nomDuFichier:=nomDuFichierACharger(filtre,StripHotkey(OuvrirPlan.caption));getlastError;
if nomDuFichier='' then exit;
ext:=UpperCase(ExtractFileExt(nomDuFichier));
if (ext='.G2W')and plan then futureFigureDuPlan:=true
else if (ext='.G3W')and espace then futureFigureDuPlan:=false
else exit;
CreateMDIChild(nomDuFichier);noteFuturRecent(nomDuFichier);
end;

procedure TFenetrePrincipale.RestaureGeometrie;
var texte:AnsiString;valeurs:array[0..4] of integer;n,p:integer;R,ecran:TRect;agrandie:boolean;
begin
if (GetEnvironmentVariableUTF8('GEOPLACE_RELEVE')<>'')or(GetEnvironmentVariableUTF8('GEOPLACE_RESAUVER')<>'')or(GetEnvironmentVariableUTF8('GEOPLACE_IMAGE')<>'')
  or VerificationActive or(GetEnvironmentVariableUTF8('GEOPLACE_AGRANDIE')='1') then begin WindowState:=wsMaximized;exit;end;
ecran:=Screen.WorkAreaRect;
texte:=litProprieteGeoplace('Geometrie')+',';n:=0;
while (n<5) do begin p:=Pos(',',texte);if p=0 then break;
  valeurs[n]:=StrToIntDef(Copy(texte,1,p-1),-1);Delete(texte,1,p);inc(n);end;
agrandie:=false;R:=Rect(0,0,0,0);
if n=5 then begin R:=Bounds(valeurs[0],valeurs[1],valeurs[2],valeurs[3]);agrandie:=valeurs[4]=1;end;
if (R.Width<200)or(R.Height<150)or(Screen.MonitorFromRect(R,mdNull)=nil) then begin
  R:=Bounds(0,0,ecran.Width*8 div 10,ecran.Height*8 div 10);
  R.Offset(ecran.Left+(ecran.Width-R.Width) div 2,ecran.Top+(ecran.Height-R.Height) div 2);
  agrandie:=false;end;
WindowState:=wsNormal;Position:=poDesigned;
BoundsRect:=R;
if agrandie then WindowState:=wsMaximized;
end;

procedure TFenetrePrincipale.EnregistreGeometrie;
const ouiNon:array[boolean] of string=('0','1');
begin
if WindowState=wsMinimized then exit;
enregistreProprieteGeoplace('Geometrie',Format('%d,%d,%d,%d,%s',[RestoredLeft,RestoredTop,
  RestoredWidth,RestoredHeight,ouiNon[WindowState=wsMaximized]]));
end;

procedure TFenetrePrincipale.ItemLissageClick(Sender:TObject);
var i:integer;
begin AnticrenelageEcran:=not AnticrenelageEcran;
ItemLissage.checked:=AnticrenelageEcran;
if AnticrenelageEcran then enregistreProprieteGeoplace('Anticrenelage','Oui')
else enregistreProprieteGeoplace('Anticrenelage','Non');
for i:=0 to NombreDeFigures-1 do FigureNumero(i).metAjourFenetre;
end;

procedure TFenetrePrincipale.ChoisitModeFenetres(mode:integer);
begin ModeFenetres:=mode;
WindowCascade1.Checked:=mode=0;WindowTileHorizontal1.Checked:=mode=1;
WindowTileVertical1.Checked:=mode=2;
ZoneFiguresResize(nil);end;

procedure TFenetrePrincipale.ChoixOnglets(Sender:TObject);
begin ChoisitModeFenetres(0);end;
procedure TFenetrePrincipale.ChoixMosaiqueH(Sender:TObject);
begin ChoisitModeFenetres(1);end;
procedure TFenetrePrincipale.ChoixMosaiqueV(Sender:TObject);
begin ChoisitModeFenetres(2);end;


procedure TfenetrePrincipale.ActualiseChainesSelonLangue;
var i:integer;var fille:TfenetreFigureGeoplace;
begin
Fichier.caption:=GPphraseDeNumero(cm_fichier);
Nouvellefigureduplan.caption:=GPphraseDeNumero(itemNouvelleFigureDuPlan);
Nouvellefiguredelespace.caption:=GPphraseDeNumero(itemNouvelleFigureDeLespace);
case GPtableDesVariablesPartagees^.langueEnCours of {portage : commande nouvelle, sans phrase d'origine}
  Anglais:OuvrirPlan.caption:='&Open a figure...';
  Allemand:OuvrirPlan.caption:='Figur ö&ffnen...';
  Italien:OuvrirPlan.caption:='&Apri una figura...';
  else OuvrirPlan.caption:='&Ouvrir une figure...';
  end;
OuvrirEspace.caption:=GPphraseDeNumero(phrOuvrirUneFigureDeLespace);
Enregistrer.caption:=GPphraseDeNumero(cm_fileSave);
EnregistrerSous.caption:=GPphraseDeNumero(cm_fileSaveAs);
FermeFigure.caption:=GPphraseDeNumero(itemFermerFigureActiveGeoplace);
Imprimer1.caption:=GPphraseDeNumero(cm_PrintTexteEditeur);
configImpr.caption:=GPphraseDeNumero(phrConfiguereImprimante);
EnregistreImage.caption:=GPphraseDeNumero(phrEnregistrerUneImage);
QuitterGeoplace.caption:=GPphraseDeNumero(itemQuitterGeoplace)+' (Géoplace)';
menuOptions.caption:=GPphraseDeNumero(itemOptionsGeoplace);
menuLangue.caption:=GPphraseDeNumero(itemLangueGeoplace);
menuFrancais.caption:=GPphraseDeNumero(itemFrancaisGeoplace);
menuAnglais.caption:=GPphraseDeNumero(itemAnglaisGeoplace);
menuAllemand.caption:=GPphraseDeNumero(itemAllemandGeoplace);
menuItalien.caption:=GPphraseDeNumero(itemItalienGeoplace);
aideGeospacW.caption:=GPphraseDeNumero(itemAideGE32pourGeoplace);
aideGeoplanW.caption:=GPphraseDeNumero(itemAideGP32pourGeoplace);
aideGeoplace.caption:=GPphraseDeNumero(itemAideGeoplace);
HelpAboutItem.caption:=GPphraseDeNumero(itemAproposGeoplace);
Aide.caption:=GPphraseDeNumero(cm_aideEditeur);
fenetre.caption:=GPphraseDeNumero(itemFenetreGeoplace);
windowCascadeItem.caption:=GPphraseDeNumero(itemCascadeGeoplace);
windowTileItem.caption:=GPphraseDeNumero(itemMosaiqueHGeoplace);
windowTileItem2.caption:=GPphraseDeNumero(itemMosaiqueVGeoplace);
barreDoutils1.caption:=GPphraseDeNumero(itemBarreDoutilsGeoplace);
itemAssocier.caption:=GPphraseDeNumero(itemAssocierGeoplace);
preference.caption:=GPphraseDeNumero(phrPreferences);
FigureSurFondNoir.caption:=GPphraseDeNumero(phrFiguresSurFondNoir);
case GPtableDesVariablesPartagees^.langueEnCours of {portage : option nouvelle, sans phrase d'origine}
  Anglais:ItemLissage.caption:='&Smooth lines';
  Allemand:ItemLissage.caption:='&Kantenglättung';
  Italien:ItemLissage.caption:='&Linee smussate';
  else ItemLissage.caption:='&Lisser les traits';
  end;
case GPtableDesVariablesPartagees^.langueEnCours of {portage : option nouvelle, sans phrase d'origine}
  Anglais:ItemExemples.caption:='E&xamples...';
  Allemand:ItemExemples.caption:='&Beispiele...';
  Italien:ItemExemples.caption:='Ese&mpi...';
  else ItemExemples.caption:='E&xemples...';
  end;
case GPtableDesVariablesPartagees^.langueEnCours of {portage : menu nouveau, sans phrase d'origine}
  Anglais:ItemInteresp.caption:='&Intersection search game...';
  Allemand:ItemInteresp.caption:='Schnitt&suchspiel...';
  Italien:ItemInteresp.caption:='&Gioco di ricerca delle intersezioni...';
  else ItemInteresp.caption:='&Jeu de recherches d''intersections...';
  end;
ItemLissage.checked:=AnticrenelageEcran;
BoutonChargerPlan.hint:=StripHotkey(OuvrirPlan.caption);
BoutonChargerEspace.hint:=GPphraseSansEtCommercial(phrOuvrirUneFigureDeLespace);
BoutonSauver.hint:=GPphraseDeNumero(survolBoutonSauverGeoplace);
BoutonRappels.hint:=GPphraseDeNumero(survolBoutonRappelsGeoplace);
BoutonStyle.hint:=GPphraseDeNumero(survolBoutonStyleGeoplace);
BoutonInferieur.hint:=GPphraseDeNumero(survolBoutonInferieurGeoplace);
BoutonSuperieur.hint:=GPphraseDeNumero(survolBoutonSuperieurGeoplace);
BoutonLoupe.hint:=GPphraseDeNumero(survolBoutonLoupeGeoplace);
BoutonRepereOxy.hint:=GPphraseDeNumero(survolBoutonRepereOxyGeoplace);
BoutonLimiteImage.hint:=GPphraseDeNumero(survolBoutonLimiteImageGeoplace);
BoutonBis.hint:=GPphraseDeNumero(survolBoutonBisGeoplace);
BoutonModifierDupliquer.hint:=GPphraseDeNumero(survolBoutonModifierDupliquerGeoplace);
BoutonTrace.hint:=GPphraseDeNumero(survolBoutonTraceGeoplace);
BoutonTraceAlaDemande.hint:=GPphraseDeNumero(survolBoutonTraceAlaDemandeGeoplace);
BoutonFilDeFer.hint:=GPphraseDeNumero(survolBoutonFilDeFerGeoplace);
BoutonPointilles.hint:=GPphraseDeNumero(survolBoutonPointillesGeoplace);
BoutonVuePrecedente.hint:=GPphraseDeNumero(survolBoutonVuePrecedenteGeoplace);
BoutonVueSuivante.hint:=GPphraseDeNumero(survolBoutonVueSuivanteGeoplace);
BoutonProjectionOblique.hint:=GPphraseDeNumero(survolBoutonProjectionObliqueGeoplace);
BoutonPlanDeFaceMaintenu.hint:=GPphraseDeNumero(survolBoutonPlanDeFaceMaintenuGeoplace);
BoutonPlanIsole.hint:=GPphraseDeNumero(survolBoutonPlanIsoleGeoplace);
for i:=1 to NombreDeFigures do begin
	fille:=FigureNumero(i-1);
	fille.InstallationDesPhrasesDeMenuEtAutres;
  fille.actualiseMenus;end;
menuFrancais.checked:=false;menuAnglais.checked:=false;menuAllemand.checked:=false;
menuItalien.checked:=false;
case GPtableDesVariablesPartagees^.langueEnCours of
  Francais:menuFrancais.checked:=true;
  Anglais:menuAnglais.checked:=true;
  Allemand:menuAllemand.checked:=true;
  Italien:menuItalien.checked:=true;
  end;
end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.CreateMDIChild(const Name: string);
var filleActive,Child: TFenetreFigureGeoplace;cadre:TCadreFigure;
begin fermeFigure.enabled:=true;panel1.visible:=false;
enregistrer.enabled:=true;enregistrerSous.enabled:=true; imprimer1.enabled:=true;
enregistreImage.enabled:=true;
Gfenetre_nomDuFichier:=name+#0;
{portage : la figure va dans un nouveau cadre de ZoneFigures}
cadre:=TCadreFigure.Create(self);
with cadre do begin Parent:=ZoneFigures;Align:=alClient;BevelOuter:=bvNone;
  BorderWidth:=1;Visible:=false;end;
cadre.Entete:=TPanel.Create(cadre);
with cadre.Entete do begin Parent:=cadre;Align:=alTop;Height:=20;BevelOuter:=bvNone;
  Alignment:=taLeftJustify;Visible:=false;ParentColor:=false;
  OnClick:=EnteteFigureClick;end;
Gfenetre_conteneur:=cadre;
Child := TFenetreFigureGeoplace.Create(self);
Gfenetre_conteneur:=nil;
cadre.Fille:=Child;CadresFigures.add(cadre);
Child.Caption := Name;
Child.nomCompletDeLaFigure:=Name;
Child.figureInitialementVide:=Name='';
if name='' then with child do begin
	if futureFigureDuPlan then caption:='Geoplan_'+chaine(numero)
	else caption:='Geospace_'+chaine(numero);
	end;
Child.fenetreParent:=handle;
OngletsFigures.Tabs.add(ExtractFileName(Child.caption)+CroixOnglet);
ActiveFigure(Child);
end;
{-----------------------------------------------------------------}
function TFenetrePrincipale.changerFigure:boolean;
var filleActive:TfenetreFigureGeoplace;
begin result:=true;if not monoFenetre then exit;
filleActive:=FigureActive;
if filleActive=nil then exit;
fermeturePourChargement:=true;
if filleActive.fermetureAutorisee then filleActive.close else result:=false;
fermeturePourChargement:=false;
end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.ChargerPlanExecute(Sender: TObject);
var nomDuFichier:string;
begin if not changerFigure then exit;
nomDuFichier:=nomDuFichierACharger(GPphraseDeNumero(phrFigureGeoplanPourOuvrir)
	+' (.g2w)|*.g2w',GPphraseSansEtCommercial(phrOuvrirUneFigureDuPlan));getlastError;
if nomDuFichier<>'' then begin  futureFigureDuPlan:=true;
	CreateMDIChild(nomDuFichier);noteFuturRecent(nomDuFichier);end;end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.OuvrirEspaceClick(Sender: TObject);
var nomDuFichier:string;
begin if not changerFigure then exit;
nomDuFichier:=nomDuFichierAcharger(GPphraseDeNumero(phrFigureGeospacePourOuvrir)
	+' (.g3w)|*.g3w',GPphraseSansEtCommercial(phrOuvrirUneFigureDeLespace));
if nomDuFichier<>'' then begin  futureFigureDuPlan:=false;
	CreateMDIChild(nomDuFichier);noteFuturRecent(nomDuFichier);end;
end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.HelpAbout1Execute(Sender: TObject);
{portage : le programme porté s'appelle Géoplace, pour ne pas le confondre avec l'original}
begin  info('Version '+VersionGeoplace+' créée par Christophe Devalland (www.cmath.xyz)'
+#13#10+'à partir de la version de Geoplan-Geospace de AID-CREEM'
+#13#10+'(http://www.aid-creem.org/)',
'Géoplace');
end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.FileExit1Execute(Sender: TObject);
begin Close;end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.AideGeoplanWClick(Sender: TObject);
begin AppelAideGP32(handle,HELP_INDEX,0);end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.AideGeospacWClick(Sender: TObject);
begin AppelAideGE32(handle,HELP_INDEX,0);end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.NouvellefigureduplanClick(Sender: TObject);
begin if not changerFigure then exit;FutureFigureDuPlan:=true;CreateMDIChild('');end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.NouvellefiguredelespaceClick(Sender: TObject);
begin if not changerFigure then exit;FutureFigureDuPlan:=false;CreateMDIChild('');end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.SauverlaFigureExecute(Sender: TObject);
var filleActive:TfenetreFigureGeoplace;
begin filleActive:=FigureActive;
if filleActive=nil then exit;
if filleActive.figureInitialementVide or filleActive.figureExemple then SauverSousExecute(Sender) else
filleActive.sauveFigure;end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.SauverSousExecute(Sender: TObject);
var filleActive:TfenetreFigureGeoplace;
begin filleActive:=FigureActive;
if filleActive=nil then exit;
if filleActive.sauverSous then noteFuturRecent(filleActive.nomCompletDeLaFigure);
end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.ReponseBoutonOuItemStandard(Sender: TObject);
var filleActive:TfenetreFigureGeoplace;
begin with sender as TtoolButton do if indeterminate then exit;
filleActive:=FigureActive;
if filleActive=nil then exit;
with filleActive,messageEnCours do begin msg:=wm_first+wm_command;
with Sender as Tcomponent do wparam:=tag;
traiteMessage;
end;end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.Imprimer(Sender: TObject);
var filleActive:TfenetreFigureGeoplace;
begin filleActive:=FigureActive;
if filleActive=nil then exit;
filleActive.ImprimerLaFigure;end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.configImprClick(Sender: TObject);
begin GPconfigureImprimante;{les instructions d'impression et les instructions
 de configuration doivent se trouver dans le même module}end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.Barredoutils1Click(Sender: TObject);
begin with sender as TmenuItem do checked:=not checked;
with BarreDeBoutons do visible:=not visible;
end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.ActualiseBoutons;
var filleActive:TfenetreFigureGeoplace;blocBoutons:PblocBoutons;
  function espaceVisible:boolean;
  begin espaceVisible:=boutonFilDeFer.visible;end;
  procedure cacheBoutonsEspace;
  begin boutonPlanIsole.visible:=false;boutonPlanDeFaceMaintenu.visible:=false;
  boutonProjectionOblique.visible:=false;boutonVueSuivante.visible:=false;
  boutonVuePrecedente.visible:=false;boutonPointilles.visible:=false;
  boutonFilDeFer.visible:=false;end;
  procedure montreBoutonsEspace;
  begin boutonFilDeFer.visible:=true;boutonPointilles.visible:=true;
  boutonVuePrecedente.visible:=true;boutonVueSuivante.visible:=true;
  boutonProjectionOblique.visible:=true;boutonPlanDeFaceMaintenu.visible:=true;
  boutonPlanIsole.visible:=true;end;
begin
filleActive:=FigureActive;
{on commence par cacher les boutons inutiles}
if (filleActive=nil)and boutonTraceAlaDemande.visible then begin
  if espaceVisible then cacheBoutonsEspace;
  boutonTraceAlaDemande.visible:=false;boutonTrace.visible:=false;
  boutonModifierDupliquer.visible:=false;boutonBis.visible:=false;
  boutonLimiteImage.visible:=false;boutonRepereoxy.visible:=false;
  boutonLoupe.visible:=false;boutonInferieur.visible:=false;
  boutonSuperieur.visible:=false;boutonStyle.visible:=false;
  boutonRappels.visible:=false;boutonSauver.visible:=false;
  exit;
	end;
new(blocBoutons);with filleActive,blocBoutons^ do begin
with boutonRepereOxy do if figureDuPlan then imageIndex:=20
	else imageIndex:=7;
if figureDuPlan and espaceVisible then cacheBoutonsEspace;
{on montre les boutons utiles}
if not boutonTraceAlaDemande.visible then begin
  boutonSauver.visible:=true;boutonRappels.visible:=true;
  boutonStyle.visible:=true;boutonSuperieur.visible:=true;
  boutonInferieur.visible:=true;boutonLoupe.visible:=true;
  boutonRepereOxy.visible:=true;boutonLimiteImage.visible:=true;
  boutonBis.visible:=true;boutonModifierDupliquer.visible:=true;
  boutonTrace.visible:=true;boutonTraceAlaDemande.visible:=true;
  boutonHavance.visible:=true;boutonHrecule.visible:=true;
  end;
if not figureDuPlan and not boutonFilDeFer.visible then montreBoutonsEspace;
{on met en état les boutons}
boutonSauver.enabled:=true;{à revoir avec le fichier de configuration}
if figureDuPlan then GPmiseAjourBoutons(numero,blocBoutons)
	else GEmiseAjourBoutons(numero,blocBoutons);
boutonRappels.enabled:=boutonRappels.Tag in ensBoutonsEnabled;
boutonStyle.enabled:=boutonStyle.Tag in ensBoutonsEnabled;
boutonSuperieur.enabled:=boutonSuperieur.Tag in ensBoutonsEnabled;
boutonInferieur.enabled:=boutonInferieur.Tag in ensBoutonsEnabled;
boutonLoupe.enabled:=boutonLoupe.Tag in ensBoutonsEnabled;
boutonRepereoxy.enabled:=boutonRepereoxy.Tag in ensBoutonsEnabled;
boutonLimiteImage.enabled:=boutonLimiteImage.Tag in ensBoutonsEnabled;
boutonBis.enabled:=boutonBis.Tag in ensBoutonsEnabled;
boutonModifierDupliquer.enabled:=boutonModifierDupliquer.tag in ensBoutonsEnabled;
boutonTrace.enabled:=boutonTrace.Tag in ensBoutonsEnabled;
boutonTraceAlaDemande.enabled:=boutonTraceAlaDemande.Tag in ensBoutonsEnabled;
if not figureDuPlan then begin
  boutonFilDeFer.enabled:=boutonFilDeFer.Tag in ensBoutonsEnabled;
  boutonPointilles.enabled:=boutonPointilles.Tag in ensBoutonsEnabled;
  boutonVuePrecedente.enabled:=boutonVuePrecedente.Tag in ensBoutonsEnabled;
  boutonVueSuivante.enabled:=boutonVueSuivante.Tag in ensBoutonsEnabled;
  boutonProjectionOblique.enabled:=boutonProjectionOblique.Tag in ensBoutonsEnabled;
  boutonPlanDeFaceMaintenu.enabled:=boutonPlanDeFaceMaintenu.Tag in ensBoutonsEnabled;
  boutonPlanIsole.enabled:=boutonPlanIsole.Tag in ensBoutonsEnabled;
  end;
boutonLoupe.down:=boutonLoupe.Tag in ensBoutonsDown;
boutonRepereoxy.down:=boutonRepereoxy.Tag in ensBoutonsDown;
boutonLimiteImage.down:=boutonLimiteImage.Tag in ensBoutonsDown;
boutonTrace.down:=boutonTrace.Tag in ensBoutonsDown;
boutonTraceAlaDemande.down:=boutonTraceAlaDemande.Tag in ensBoutonsDown;
boutonFilDeFer.down:=boutonFilDeFer.Tag in ensBoutonsDown;
boutonPointilles.down:=boutonPointilles.Tag in ensBoutonsDown;
boutonProjectionOblique.down:=boutonProjectionOblique.Tag in ensBoutonsDown;
boutonPlanDeFaceMaintenu.down:=boutonPlanDeFaceMaintenu.Tag in ensBoutonsDown;
boutonPlanIsole.down:=boutonPlanIsole.Tag in ensBoutonsDown;
end;dispose(blocBoutons);
if GPtableDesVariablesPartagees^.versionBridee then begin
  boutonSauver.enabled:=false;
  Enregistrer.enabled:=false;
  EnregistrerSous.enabled:=false;
  Imprimer1.enabled:=false;
  configImpr.enabled:=false;
  EnregistreImage.enabled:=false;
	end;
filleActive.actualiseMenus;
end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.WMAgitSurMenuPrincipal(var message:Tmessage);
begin boutonsAactualiser:=true;end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.WMfermeFenetrePreference(var message:Tmessage);
begin fermeFenetrePreferences;end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.FormShow(Sender: TObject);
var nomFic:string;suff,valProp:string;po:byte;langueLue,i:integer;

  function nomReduit(nomFichier:string):string;
  begin if length(nomFichier)<41 then result:=nomFichier
  else result:='...'+copy(nomFichier,length(nomFichier)-36,37);end;
  procedure completeMenu;
  begin if sansFichierRecent or (valProp='') or not existeFichier(valProp) then exit;
  if not OuverturePermise(true) and(valProp[length(valProp)-1]='2') then exit;
  if not OuverturePermise(false) and(valProp[length(valProp)-1]='3') then exit;
  if not sepRecent.visible then sepRecent.visible:=true;
  if fichierRecent[1]='' then begin fichierRecent[1]:=valProp;
  	recent1.caption:=nomReduit(valProp);recent1.visible:=true;exit;end;
  if fichierRecent[2]='' then begin fichierRecent[2]:=valProp;
  	recent2.caption:=nomReduit(valProp);recent2.visible:=true;exit;end;
  if fichierRecent[3]='' then begin fichierRecent[3]:=valProp;
  	recent3.caption:=nomReduit(valProp);recent3.visible:=true;exit;end;
  if fichierRecent[4]='' then begin fichierRecent[4]:=valProp;
  	recent4.caption:=nomReduit(valProp);recent4.visible:=true;exit;end;
  end;
begin boutonsAactualiser:=false;
BoutonPointilles.tag:=cm_partiesCacheesEnPointille;
monoFenetre:=false;
{message pour le cd-rom du ministère}
{with richEditMessage do begin avecMessage:=true;width:=280;height:=201;
  text:=#13#10+'      Cette version est une version provisoire'
  	   +#13#10+'   du logiciel Geoplan-Geospace, datant de'
       +#13#10+'   mai 2002 pour un CD-Rom édité par le'
       +#13#10+'   ministère de l''éducation Nationale'
       +#13#10+'   à destination des enseignants.';
  text:=text+#13#10+'      Cette version est bridée :'
  	   +#13#10+'   Elle ne permet pas d''enregistrer,'
       +#13#10+'   copier ou imprimer.'
       +#13#10+'      Une version complète du logiciel'
       +#13#10+'   sera diffusée fin 2002.';
	end;{}
{message pour la version Philippe Paclet}
{with richEditMessage do begin avecMessage:=true;width:=280;height:=140;
  text:=#13#10+'      Cette version est une version quadrilingue'
  	   +#13#10+'   provisoire du logiciel Geoplan-Geospace.'
       +#13#10+'   Datée de décembre 2003, elle est fournie'
       +#13#10+'   en remerciement du travail de traduction'
       +#13#10+'   de Philippe Paclet et mise à disposition'
       +#13#10+'   du Lycée Français de Rome.';
	end;{}
{pour une version bridée activer la ligne ci-dessous}
{GPtableDesVariablesPartagees^.versionBridee:=true;{}
{message pour version bridée}
if GPtableDesVariablesPartagees^.versionBridee then with richEditMessage do begin
	avecMessage:=true;width:=462;height:=138;
  text:=#13#10+'      Cette version de démonstraton de Geoplan-Geospace est bridée : elle ne';
  text:=text+#13#10+'   permet ni sauvegarde, ni copie, ni impression.  La version complète est';
  text:=text+#13#10+'   distribuée sous une licence établissement étendue qui autorise sa libre';
	text:=text+#13#10+'   utilisation pour tous les enseignants et tous les élèves de l''établissement';
  text:=text+#13#10+'   acquéreur. Pour plus de détails, se reporter au site de l''éditeur, le CRDP';
  text:=text+#13#10+'   de Champagne-Ardenne : http://crdp.ac-reims.fr/logiciels/ .';
  text:=text+#13#10+'';
	end;{}
{"Cette version démonstration de Geoplan-Geospace est bridée : elle ne permet ni sauvegarde, ni copie, ni impression.
La version complète est distribuée sous une licence établissement étendue qui autorise sa libre utilisation pour tous les enseignants et tous les élèves de l'établissement acquéreur.
Pour plus de détails, se reporter au site de l'éditeur, le CRDP de Champagne-Ardenne :
http://crdp.ac-reims.fr/logiciels/.
"
}
 {message pour l'Université de BUTE}
{with richEditMessage do begin avecMessage:=true;width:=350;height:=171;
  text:=#13#10+'   Ezt a programot nem kereskedelmi forgalmazàsra,'
  		 +#13#10+'   hanem kizàrolag a BUTE egyetem szàmàra készitettük.'
       +#13#10#13#10+'   érdeklödés esetén lehetöség van a program';
  text:=text+#13#10+'   magyar nyelvü vàltorzatànak elkészitésére.'
       +#13#10+'   Ha kivànnak együttmüködni velünk, forduljanak'
       +#13#10+'   az Association pour l''Innovation Didactique-hoz,'
  		 +#13#10+'   a következö cimen : creem@cnam.fr';
	end; }


richEditMessage.left:=10;richEditMessage.top:=richEditMessage.left;
panel1.width:=richEditMessage.width+2*richEditMessage.left;
panel1.height:=richEditMessage.height+2*richEditMessage.left;
panel1.visible:=avecMessage;
with GPtableDesVariablesPartagees^ do begin
	dossierAideGeoplace:=ParamStrUTF8(0);
  repeat delete(dossierAideGeoplace,length(dossierAideGeoplace),1)
  until (dossierAideGeoplace='')or(dossierAideGeoplace[length(dossierAideGeoplace)]=PathDelim);{portage : séparateur de chemin \ -> PathDelim}
  end;
{portage : ParamStrUTF8 et non ParamStr, qui sous Windows donne le nom dans le codage
 ANSI de Windows : une figure au nom accentué (Napoléon.g2w) ne s'ouvrait pas}
nomFic:=ParamStrUTF8(1);
if nomFic<>'' then for i:=2 to paramCount do nomFic:=nomFic+' '+ParamStrUTF8(i);
{portage : chemin rendu absolu avant le changement de dossier courant ci-dessous (préférence
 Dossier), sinon un chemin relatif donné en ligne de commande ouvre une figure vide}
if nomFic<>'' then nomFic:=ExpandFileName(nomFic);
FichierVerifie:=nomFic;{portage, voir Verification}
if nomFic<>'' then suff:=majuscule(copy(nomFic,length(nomFic)-3,4)) else suff:='';
GPtableDesVariablesPartagees^.ficheGeoplace:=self;
GPtableDesVariablesPartagees^.fenetreAccueilGeoplace:=Handle;
GPtableDesVariablesPartagees^.zoneFiguresGeoplace:=ZoneFigures.Handle;{portage}
valProp:=LitProprieteGeoplace('Dossier');
if valProp<>'' then begin valProp:=valProp+#0;setCurrentDirectory(@valProp[1]);end;
langueLue:=litLangueInstallationOuPrecedente;
if langueLue<>francais then GEappliqueLangue(LangueLue);
if langueLue=francais then TraduitDialogues(francais);{portage : français par défaut, sans GEappliqueLangue}
{valProp:=LitProprieteGeoplace('Fond noir');
GPtableDesVariablesPartagees.fondNoirDansGeoplace:=valProp='Oui';}
{valProp:=LitProprieteGeoplace('Affichage grossi');
GPtableDesVariablesPartagees.GrosAffichageDansGeoplace:=valProp='Oui';}
FigureSurFondNoir.checked:=GPtableDesVariablesPartagees.fondNoirDansGeoplace;
if (GetEnvironmentVariable('GEOPLACE_ANTICRENELAGE')<>'0') then
  AnticrenelageEcran:=LitProprieteGeoplace('Anticrenelage')<>'Non';{portage}
menuFrancais.tag:=Francais;
menuAnglais.tag:=Anglais;
menuAllemand.tag:=Allemand;
menuItalien.tag:=Italien;
{menuItalien.visible:=false;}
enregistreProprieteGeoplace('MultiLancement','Oui');
if suff=majuscule(suffpref) then with GPtableDesVariablesPartagees^ do begin
	appliqueFichierPreferences(nomFic);
	{tenir compte des données du fichier de préférences}
  nouvelleFigureDuPlan.visible:=not(op_nouvelleFigureDuPlan in pref_ensembleOptionsAretirer);
  nouvelleFigureDeLespace.visible:=not(op_nouvelleFigureDeLespace in pref_ensembleOptionsAretirer);
  {portage : une seule commande « Ouvrir une figure » (voir OuvrirFigureClick)}
  ouvrirPlan.visible:=OuverturePermise(true) or OuverturePermise(false);
  boutonChargerPlan.visible:=ouvrirPlan.visible;
  Enregistrer.visible:=not(op_enregistrer in pref_ensembleOptionsAretirer);
	EnregistrerSous.visible:=not(op_enregistrerSous in pref_ensembleOptionsAretirer);
  FermeFigure.visible:=not(op_fermerLaFigureActive in pref_ensembleOptionsAretirer);
	Imprimer1.visible:=not(op_imprimer in pref_ensembleOptionsAretirer);
	configImpr.visible:=not(op_configurerLimprimante in pref_ensembleOptionsAretirer);
  enregistreImage.visible:=not(op_enregistrerImage in pref_ensembleOptionsAretirer);
  windowCascadeItem.visible:=not(op_cascade in pref_ensembleOptionsAretirer);
	windowTileItem.visible:=not(op_mosaiqueHorizontale in pref_ensembleOptionsAretirer);
	windowTileItem2.visible:=not(op_mosaiqueVerticale in pref_ensembleOptionsAretirer);
	barreDoutils1.visible:=not(op_barreDoutils in pref_ensembleOptionsAretirer);
  AideGeoplanW.visible:=not(op_aidePlan in pref_ensembleOptionsAretirer);
	AideGeospacW.visible:=not(op_aideEspace in pref_ensembleOptionsAretirer);
  HelpAboutItem.visible:=not(op_aPropos in pref_ensembleOptionsAretirer);
  aideGeoplace.visible:=not(op_aideGeoplanGeospace in pref_ensembleOptionsAretirer);
  Aide.visible:=AideGeoplanW.visible or AideGeospacW.visible or HelpAboutItem.visible
  	or aideGeoplace.visible;
  menuLangue.visible:=not(op_Langues in pref_ensembleOptionsAretirer);
  FigureSurFondNoir.visible:=not(op_figuresSurFondNoir in pref_ensembleOptionsAretirer);
	itemAssocier.visible:=not(op_associer in pref_ensembleOptionsAretirer);
	preference.visible:=not(op_preferences in pref_ensembleOptionsAretirer);
  menuOptions.visible:=menuLangue.visible or FigureSurFondNoir.visible
  	or itemAssocier.visible or preference.visible or barreDoutils1.visible;
  monoFenetre:=ch_monoFigure in pref_AutresChoix;
  SansFichierRecent:=ch_sansFichierRecent in pref_autresChoix;
  fenetre.visible:=not monoFenetre and(windowCascadeItem.visible or windowTileItem.visible
  	or windowTileItem2.visible);
  barreDeBoutons.visible:=not(ch_ouvrirSansBarreDoutils in pref_autresChoix);
  barreDoutils1.checked:=barreDeBoutons.visible;
  if pref_dossierDeTravail<>'' then begin valProp:=pref_dossierDeTravail+#0;
  	setCurrentDirectory(@valProp[1]);end;
  pref_creerHS:=not(ch_interdireCreationDesHS in pref_AutresChoix);
  if ch_monoLogiciel in pref_autresChoix then
  	enregistreProprieteGeoplace('MultiLancement','Non');
  end;
itemAssocier.enabled:=itemAssocier.visible and droitDassociation;
for i:=1 to NbFichiersRecentMax do begin
	valProp:=LitProprieteGeoplace('Recent'+chaine(i));completeMenu;end;
for i:=1 to NbFichiersRecentMax do futurFichierRecent[i]:=FichierRecent[i];
ActualiseChainesSelonLangue;
if GPtableDesVariablesPartagees^.versionBridee then begin
  boutonSauver.enabled:=false;
  Enregistrer.enabled:=false;
  EnregistrerSous.enabled:=false;
  Imprimer1.enabled:=false;
  configImpr.enabled:=false;
  EnregistreImage.enabled:=false;
	end;
if suff='.G2W' then begin futureFigureDuPlan:=true;CreateMDIChild(nomFic);end
else if suff='.G3W' then begin futureFigureDuPlan:=false;CreateMDIChild(nomFic);end;
if VerificationActive and (NombreDeFigures=0) then TermineVerification(2,nil);{portage}
enregistreProprieteGeoplace('Fenetre',chaine(handle));
DemarreServeurInstance;{portage : reçoit les fichiers ouverts depuis une autre instance}
geoplace_fermetureEnCours:=false;
timer1.interval:=100;timer1.enabled:=true;
end;
{-----------------------------------------------------------------}
{procedure TFenetrePrincipale.WMTimer(var Message: TMessage);
var filleActive:TfenetreFigureGeoplace;
begin if geoplace_fermetureEnCours then exit;
filleActive:=FigureActive;
if filleActive=nil then begin
  if imprimer1.enabled then imprimer1.enabled:=false;
  if enregistreImage.enabled then enregistreImage.enabled:=false;
	if fermeFigure.enabled then fermeFigure.enabled:=false;
  if enregistrer.enabled then enregistrer.enabled:=false;
  if enregistrerSous.enabled then enregistrerSous.enabled:=false;end;
if avecMessage and not panel1.visible and(filleActive=nil) then panel1.visible:=true;
if not boutonsAactualiser and(filleActive=nil)and boutonTraceAlaDemande.visible
	then begin boutonsAactualiser:=true;exit;end;
if not boutonsAactualiser and(filleActive<>nil)and not boutonTraceAlaDemande.visible
	then begin boutonsAactualiser:=true;exit;end;
if boutonsAactualiser then actualiseBoutons;
boutonsAactualiser:=false;
end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.menuLangueVoulueClick(Sender: TObject);
var filleActive:TfenetreFigureGeoplace;
begin
with GPtableDesVariablesPartagees^ do if fenetreannexeOuverte or fenetrePreferencesOuverte
	then begin
  info(GPphraseDeNumero(fermerDialogueAvantChangementDeLangue),
  	GPphraseDeNumero(MotGoDlgsErreur));exit;end;
with sender as TmenuItem do GEappliqueLangue(tag);
ActualiseChainesSelonLangue;
{pour obliger le menuFenêtre à se remettre à jour}
filleActive:=FigureActive;
if filleActive<>nil then begin
	NouvelleFigureDuPlanClick(nil);
	FermeFigureClick(nil);
  end;
end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.AideGeoplaceClick(Sender: TObject);
begin AppelAideGeoplanGeospace(handle,HELP_INDEX,0);end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.FermeFigureClick(Sender: TObject);
var filleActive:TfenetreFigureGeoplace;
begin
filleActive:=FigureActive;
if filleActive<>nil then filleActive.close;
{filleActive:=FigureActive;
fermeFigure.enabled:=filleActive<>nil;
enregistrer.enabled:=filleActive<>nil;
enregistrerSous.enabled:=filleActive<>nil;
imprimer1.enabled:=filleActive<>nil;
entregistreImage.enabled:=filleActive<>nil;}
end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.FormCreate(Sender: TObject);
var reploc:pchar;i:integer;
begin 
for i:=1 to NbFichiersRecentMax do fichierRecent[i]:='';
for i:=1 to NbFichiersRecentMax do futurFichierRecent[i]:='';
sansFichierRecent:=false;
color:=clWhite;{portage : crème ($00F0FBFF) à l'origine ; blanc comme la barre de boutons}
DisposeFigures;
RestaureGeometrie;{portage}
Application.AddOnKeyDownBeforeHandler(ToucheFenetreAnnexe);{portage}
end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.ToucheFenetreAnnexe(Sender: TObject; var Key: Word; Shift: TShiftState);
{portage : Esc ferme la fenêtre annexe active (styles, rappels, commentaire, tableau de valeurs…)
comme sa croix ; F2 referme les rappels et F3 le commentaire. Les éditeurs de texte n'en font pas
partie : Esc y ferait perdre la saisie.}
const AvecEsc:array[0..18] of string[40]=(
	'TFenetreStyle','TGEFenetreStyle','TGPrappels','TGErappels',
	'TGPFenCommentaire','TGEFenCommentaire','TFenetreDuTableauDeValeurs',
	'TGEFenetreDuTableauDeValeurs','TFenetreValFon','TGEFenetreValFon',
	'TBoiteFiltreMenu','TGEBoiteFiltreMenu','TInfoObj','TFenetreExpression',
	'TFenetreInteresp','TFenetrePreferences','TAboutBox','TFenRaPour','TGEFenRaPour');
var f:TCustomForm;nom:string;i:integer;aFermer:boolean;
begin
if (Shift<>[])or not((Key=VK_ESCAPE)or(Key=VK_F2)or(Key=VK_F3)) then exit;
f:=nil;if Sender is TControl then f:=GetParentForm(TControl(Sender));
if f=nil then f:=Screen.ActiveCustomForm;
if (f=nil)or(f=self) then exit;
nom:=f.ClassName;aFermer:=false;
case Key of
	VK_ESCAPE:for i:=low(AvecEsc) to high(AvecEsc) do if nom=AvecEsc[i] then aFermer:=true;
	VK_F2:aFermer:=(nom='TGPrappels')or(nom='TGErappels');
	VK_F3:aFermer:=(nom='TGPFenCommentaire')or(nom='TGEFenCommentaire');
	end;
if aFermer then begin Key:=0;f.Close;end;
end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.ItemAssocierClick(Sender: TObject);
  procedure associe;
	var cle:Hkey;resu:Dword;ch:string;
	begin ch:=paramstr(0)+' %1'+#0;
	regCreateKeyEx(HKEY_CLASSES_ROOT,'.G2W\Shell\Open\Command',0,
  	'',REG_OPTION_NON_VOLATILE,KEY_ALL_ACCESS,nil,cle,@resu);
  regSetValueEx(cle,'',0,reg_sz,@ch[1],length(ch));regCloseKey(cle);
  regCreateKeyEx(HKEY_CLASSES_ROOT,'.G3W\Shell\Open\Command',0,
  	'',REG_OPTION_NON_VOLATILE,KEY_ALL_ACCESS,nil,cle,@resu);
	regSetValueEx(cle,'',0,reg_sz,@ch[1],length(ch));regCloseKey(cle);
  regCreateKeyEx(HKEY_CLASSES_ROOT,'Geoplan\Shell\Open\Command',0,
  	'',REG_OPTION_NON_VOLATILE,KEY_ALL_ACCESS,nil,cle,@resu);
	regSetValueEx(cle,'',0,reg_sz,@ch[1],length(ch));regCloseKey(cle);
  regCreateKeyEx(HKEY_CLASSES_ROOT,'Geospace\Shell\Open\Command',0,
  	'',REG_OPTION_NON_VOLATILE,KEY_ALL_ACCESS,nil,cle,@resu);
	regSetValueEx(cle,'',0,reg_sz,@ch[1],length(ch));regCloseKey(cle);
  end;
begin if YesNoCancel(GPphraseDeNumero(phrVoulezVousAssocier),
	GPphraseDeNumero(phrTitAssocierFichiers),1)=Id_Yes then associe;
end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.PreferenceClick(Sender: TObject);
begin montreFenetrePreferences;end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.FigureSurFondNoirClick(Sender: TObject);
var i:integer;fille:TfenetreFigureGeoplace;
begin with GPtableDesVariablesPartagees^ do begin
FondNoirDansGeoplace:=not FondNoirDansGeoplace;
FigureSurFondNoir.checked:=FondNoirDansGeoplace;
for i:=1 to NombreDeFigures do begin
	fille:=FigureNumero(i-1);
	fille.metAjourFenetre;end;
end;end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.ChargeRecent(num:integer);
begin if not existeFichier(fichierRecent[num]) then exit;
if not changerFigure then exit;
if not existeFichier(fichierRecent[num]) then exit;
futureFigureDuPlan:=fichierRecent[num][length(fichierRecent[num])-1]='2';
CreateMDIChild(fichierRecent[num]);
NoteFuturRecent(fichierRecent[num]);end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.NoteFuturRecent(nomDuFichier:string);
var i,j:integer;
begin
for i:=NbFichiersRecentMax downto 1 do if nomDuFichier=futurFichierRecent[i] then begin
  for j:=i+1 to NbFichiersRecentMax do futurFichierRecent[j-1]:=futurFichierRecent[j];
	futurFichierRecent[NbFichiersRecentMax]:='';end;
for i:=NbFichiersRecentMax downto 2 do futurFichierRecent[i]:=futurFichierRecent[i-1];
futurFichierRecent[1]:=nomDuFichier;
end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.Recent1Click(Sender: TObject);
begin
with sender as TmenuItem do if tag in [1..NbFichiersRecentMax] then chargeRecent(tag);
end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.EnregistreImageClick(Sender: TObject);
var filleActive:TfenetreFigureGeoplace;
begin filleActive:=FigureActive;
if filleActive=nil then exit;filleActive.sauverImageSous;end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var F:TextFile;PFileName:array[0..256]of char;i:integer;
begin
{portage : sans MDI, il faut demander à chaque figure si elle peut être fermée}
for i:=0 to NombreDeFigures-1 do if not FigureNumero(i).CloseQuery then begin
  canClose:=false;exit;end;
geoplace_fermetureEnCours:=true;timer1.enabled:=false;
with GPtableDesVariablesPartagees^ do begin
  case langueEnCours of
  	Allemand:enregistreProprieteGeoplace('Langue','DE');
    Italien:enregistreProprieteGeoplace('Langue','IT');
    Anglais:enregistreProprieteGeoplace('Langue','EN');
  	else enregistreProprieteGeoplace('Langue','FR');  end;
  {if fondNoirDansGeoplace then enregistreProprieteGeoplace('Fond noir','Oui')
  	else enregistreProprieteGeoplace('Fond noir','Non');}
  {if grosAffichageDansGeoplace then enregistreProprieteGeoplace('Affichage grossi','Oui')
  	else enregistreProprieteGeoplace('Affichage grossi','Non');}
  if dernierRepertoireUtilise<>'' then enregistreProprieteGeoplace('Dossier',dernierRepertoireUtilise);
  end;
for i:=1 to NbFichiersRecentMax do if futurFichierRecent[i]<>'' then begin
	enregistreProprieteGeoplace('Recent'+chaine(i),futurFichierRecent[i]);end;
enregistreProprieteGeoplace('Fenetre','0');
enregistreProprieteGeoplace('Parametre','');
EnregistreGeometrie;{portage}
canClose:=true;
end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.WMGeoplaceAGeoplaceDejaOuvert(var message:Tmessage);
begin fichierParametreBis:=litProprieteGeoplace('Parametre');
{ShowWindow(application.handle,sw_normal);SetForeGroundWindow(handle);}
application.minimize;application.restore;
enregistreProprieteGeoplace('Parametre','');
postMessage(handle,wm_user+wm_lancerFichierParametreBis,0,0);
end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.WMLancerFichierParametreBis(var message:Tmessage);
begin  {fichierParametreBis:='E:\Crw\GEOPLANW.EXE '+fichierParametreBis+#0;}
      {winexec('@fichierParametreBis[1],SW_SHOWnormal); exit;}
if fichierParametreBis='' then exit;
futureFigureDuPlan:=majuscule(copy(fichierParametreBis,
	length(fichierParametreBis)-3,4))='.G2W';
CreateMDIChild(fichierParametreBis);
noteFuturRecent(fichierParametreBis);

end;
{-----------------------------------------------------------------}
{portage, tests de non-régression (phase 9, aller-retour) : avec la variable
 d'environnement GEOPLACE_RESAUVER=fichier, la figure ouverte au lancement est enregistrée
 sous ce nom sans rien demander, puis le programme s'arrête (code 0 si l'enregistrement a
 réussi, 1 sinon). Voir tests/allerretour.sh.}
procedure TFenetrePrincipale.ResauveEtQuitte(fille:TfenetreFigureGeoplace);
var nomLoc:string;reussi:integer;
begin
timer1.enabled:=false;
nomLoc:=GetEnvironmentVariable('GEOPLACE_RESAUVER')+#0;
if fille.figureDuPlan then reussi:=GPsauveFigure(fille.numero,@nomLoc[1])
	else reussi:=GEsauveFigure(fille.numero,@nomLoc[1]);
if reussi=0 then halt(0) else halt(1);
end;
{-----------------------------------------------------------------}
procedure TFenetrePrincipale.Timer1Timer(Sender: TObject);
var filleActive:TfenetreFigureGeoplace;texteInstance,nomImage,nomDonne:ansistring;ecrite:boolean;
begin if geoplace_fermetureEnCours then exit;
{portage : demande d'une autre instance (remplace wm_GeoplaceAGeoplaceDejaOuvert)}
if LitMessageInstance(texteInstance) then begin
  if WindowState=wsMinimized then WindowState:=wsMaximized;
  Application.BringToFront;BringToFront;
  if texteInstance<>'' then begin fichierParametreBis:=texteInstance;
    postMessage(handle,wm_user+wm_lancerFichierParametreBis,0,0);end;
  end;
if (NombreDeFigures>0) and (GetEnvironmentVariableUTF8('GEOPLACE_RELEVE')<>'') then begin
  timer1.enabled:=false;{relevé des valeurs calculées, voir tests/releve.sh}
  with FigureNumero(0) do
    if EcritReleve(figureDuPlan,numero,GetEnvironmentVariableUTF8('GEOPLACE_RELEVE')) then halt(0) else halt(1);
  end;
if VerificationActive and (NombreDeFigures>0) then with FigureNumero(0) do begin
  if not TailleStable(width,height) then exit;
  metAjourFenetre;end;{redessine : l'image peut être restée partielle après l'agrandissement de la fenêtre}
if (NombreDeFigures>0) and (GetEnvironmentVariable('GEOPLACE_IMAGE')<>'') then begin
  timer1.enabled:=false;{essai des enregistrements d'image, voir tests/tikz.sh}
  ecrite:=true;{un ou plusieurs fichiers, séparés par |}
  for nomDonne in GetEnvironmentVariable('GEOPLACE_IMAGE').Split(['|']) do with FigureNumero(0) do begin
    nomImage:=ExpandFileNameUTF8(nomDonne,DossierDepart);
    if figureDuPlan then ecrite:=GPenregistreImageFigure(numero,Pchar(nomImage)) and ecrite
    else ecrite:=GEenregistreImageFigure(numero,Pchar(nomImage)) and ecrite;end;
  if VerificationActive then begin if not ecrite then NoteMessage('Image','non enregistrée (extensions possibles : jpg, svg, emf, tex)');end
  else if ecrite then halt(0) else halt(1);
  end;
if VerificationActive and (NombreDeFigures>0) then with FigureNumero(0) do
  TermineVerification(ord(MessagesNotes),ResumeFigure(figureDuPlan,numero));
if (NombreDeFigures>0) and (GetEnvironmentVariable('GEOPLACE_RESAUVER')<>'') then begin
  ResauveEtQuitte(FigureNumero(0));exit;end;{la figure ouverte au lancement, active ou non}
filleActive:=FigureActive;
if filleActive=nil then begin
  if imprimer1.enabled then imprimer1.enabled:=false;
  if enregistreImage.enabled then enregistreImage.enabled:=false;
	if fermeFigure.enabled then fermeFigure.enabled:=false;
  if enregistrer.enabled then enregistrer.enabled:=false;
  if enregistrerSous.enabled then enregistrerSous.enabled:=false;end;
if avecMessage and not panel1.visible and(filleActive=nil) then panel1.visible:=true;
if not boutonsAactualiser and(filleActive=nil)and boutonTraceAlaDemande.visible
	then begin boutonsAactualiser:=true;exit;end;
if not boutonsAactualiser and(filleActive<>nil)and not boutonTraceAlaDemande.visible
	then begin boutonsAactualiser:=true;exit;end;
if boutonsAactualiser then actualiseBoutons;
boutonsAactualiser:=false;
ActualiseTitresFigures;
end;
{-----------------------------------------------------------------}

procedure TFenetrePrincipale.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
{info('formclose','');}
end;

procedure TFenetrePrincipale.FormMouseWheel(Sender: TObject;
  Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
begin Handled:=true;end;

initialization
finalization
end.
