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
{version du 05-06-2002}
unit GEtriMen;
interface
uses Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls,baseType,baseProc,GCconst,GEatome,GEtype,GEfrigo,GEconst, ComCtrls,GPGEImpor;

type
  TBoiteFiltreMenu = class(TForm)
    boiteListeAutorises: TListBox;
    BoiteListeInterdits: TListBox;
    BoutonOk: TButton;
    BoutonAnnuler: TButton;
    BoutonAide: TButton;
    BoutonInterdit: TButton;
    BoutonPermis: TButton;
    TitreAutorises: TLabel;
    TitreInterdits: TLabel;
    procedure BoutonAnnulerClick(Sender: TObject);
    procedure BoutonInterditClick(Sender: TObject);
    procedure BoutonPermisClick(Sender: TObject);
    procedure BoutonOkClick(Sender: TObject);
    procedure KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure boiteListeAutorisesDragOver(Sender, Source: TObject; X,
      Y: Integer; State: TDragState; var Accept: Boolean);
    procedure BoiteListeInterditsDragOver(Sender, Source: TObject; X,
      Y: Integer; State: TDragState; var Accept: Boolean);
    procedure boiteListeAutorisesDragDrop(Sender, Source: TObject; X,
      Y: Integer);
    procedure BoiteListeInterditsDragDrop(Sender, Source: TObject; X,
      Y: Integer);
    procedure BoutonAideClick(Sender: TObject);
  private
    { Déclarations privées}
    ensembleOptionsLocal,ens,ensTotal:byteSet;
    NbCmInterdits,NbCmAutorises,NbCmTous:word;
    listeCmInterdits,listeCmAutorises,listeCmTous:array350Word;
    listeChaines:array[1..290] of mot;
    annulationDemandee:boolean;
    numeroFigureBoiteFiltreMenu:integer;
    procedure metListesAjour;
    procedure prepareOuverture;
    procedure prepareFermeture;
  public
    { Déclarations publiques}
  end;


procedure fermeBoiteFiltreMenu;{seule la fenêtre mère de la DLL est autorisée
à appeler cette procedure}
procedure afficheBoiteFiltreMenu(numeroFigure:word);
procedure focusBoiteFiltreMenu;

implementation

uses GEbase,GEmenu,GERapour,GEfenFig;

var BoiteFiltreMenu: TBoiteFiltreMenu;
  	

{$R *.DFM}
{-----------------------------------------------------------------}
procedure TBoiteFiltreMenu.metListesAjour;
var i:word;pasTousInterdits,pasTousAutorises:boolean;ch:shortString;
begin
boiteListeAutorises.Clear;boiteListeInterdits.Clear;
NbCmInterdits:=0;NbCmAutorises:=0;
for i:=1 to NbCmTous do begin ch:=listeChaines[i];
	ensembleOptionsDeCm(listeCmTous[i],ens);
  pasTousInterdits:=ens*ensembleOptionsLocal<>[];
  pasTousAutorises:=ens*ensembleOptionsLocal<>ens;
  if listeCmTous[i]>baseSousMenu then begin
    if pasTousInterdits and pasTousAutorises then ch:='( '+ch+' )';
    ch:='       '+ch;end;
	if pasTousInterdits then begin
		boiteListeAutorises.Items.add(ch);inc(NbCmAutorises);
		listeCmAutorises[NbCmAutorises]:=listeCmTous[i];end;
	if pasTousAutorises then begin
		boiteListeInterdits.Items.add(ch);inc(NbCmInterdits);
		listeCmInterdits[NbCmInterdits]:=listeCmTous[i];end;
	end;
show;
end;
{-----------------------------------------------------------------}
procedure TBoiteFiltreMenu.prepareOuverture;
var i:word;rectMax:Trect;//ListeP:array[0..20000]of char;Ligne:array[0..255]of char;
begin
  Caption:=TableDesFigures[numeroFigureBoiteFiltreMenu]^.nomFigure
  	+PhraseDeNumero(PhrSuppFiltrerLesMenus);
	BoutonAnnuler.Caption:=PhraseDeNumero(MotBoutonAnnuler);
  BoutonAide.Caption:=PhraseDeNumero(MotBoutonAide);
  TitreAutorises.Caption:=PhraseDeNumero(PhrSuppMenusAutorises);
  TitreInterdits.Caption:=PhraseDeNumero(PhrSuppMenusInterdits);
  listeOrdonneeDesCm(nbCmTous,listeCmTous);
for i:=1 to NbCmTous do begin
  listeChaines[i]:=nomRationnel(listeCmTous[i])+' '
    +phraseDeNumero(listeCmTous[i]);
  retireCaracteres(listeChaines[i],['&']);
	end;
//ListeP:='';For i:=1 to NbCmTous do begin StrPcopy(Ligne,listeChaines[i]+#13);STrCat(ListeP,Ligne);end;GPnregistreTexte(ListeP,'D:/GEDelfi/GETrimem.txt');
ensembleOptionsLocal:=
	TableDesFigures[NumeroFigureBoiteFiltreMenu]^.ensembleOptions;
getClientRectSelonFig(numeroFigureBoiteFiltreMenu,rectMax);
{la fenêtre}
height:=rectMax.Bottom-1;width:=672;
{les listBox}
boiteListeAutorises.top:=58;boiteListeInterdits.top:=boiteListeAutorises.top;
boiteListeAutorises.font.color:=clNavy;boiteListeInterdits.font.color:=clMaroon;
boiteListeAutorises.left:=4;boiteListeInterdits.left:=355;
boiteListeAutorises.font.height:=8;
boiteListeInterdits.font.height:=boiteListeAutorises.font.height;
boiteListeAutorises.width:=304;boiteListeInterdits.width:=boiteListeAutorises.width;
boiteListeAutorises.height:=clientHeight-boiteListeAutorises.Top-8;
boiteListeInterdits.height:=boiteListeAutorises.Height;
boiteListeAutorises.showHint:=true;boiteListeInterdits.showHint:=true;
{les boutons du haut}
boutonOk.font.height:=-11;
boutonAnnuler.font.height:=boutonOk.font.height;boutonAide.font.height:=boutonOk.font.height;
boutonOk.top:=4;boutonOk.height:=24;boutonOk.width:=96;
boutonOk.left:=64;boutonAnnuler.left:=286;boutonAide.left:=498;
boutonAnnuler.top:=boutonOk.top;boutonAide.top:=boutonOk.top;
boutonAnnuler.height:=boutonOk.height;boutonAide.height:=boutonOk.height;
boutonAnnuler.width:=boutonOk.width;boutonAide.width:=boutonOk.width;
{les boutons d'échange}
boutonInterdit.font.height:=boutonOk.font.height;boutonPermis.font.height:=boutonOk.font.height;
boutonInterdit.top:=96;boutonPermis.top:=256;
boutonInterdit.height:=96;boutonPermis.height:=boutonInterdit.height;
boutonInterdit.left:=313;boutonPermis.left:=boutonInterdit.left;
boutonInterdit.height:=96;boutonPermis.height:=boutonInterdit.height;
boutonInterdit.width:=41;boutonPermis.width:=boutonInterdit.width;
{les titres}
titreAutorises.font.size:=12;titreAutorises.font.style:=[fsBold];
titreInterdits.font.size:=titreAutorises.font.size;
titreInterdits.font.style:=titreAutorises.font.style;
titreAutorises.font.color:=clNavy;titreInterdits.font.color:=clMaroon;
titreAutorises.left:=boiteListeAutorises.left;
titreInterdits.left:=boiteListeInterdits.left;
titreAutorises.height:=24;titreInterdits.height:=titreAutorises.height;
titreAutorises.top:=32;titreInterdits.top:=titreAutorises.top;
titreAutorises.width:=boiteListeAutorises.width;
titreInterdits.width:=boiteListeAutorises.width;
installeFenetreAnnexe(numeroFigureBoiteFiltreMenu,handle);
metListesAjour;
boiteListeAutorises.height:=clientHeight-boiteListeAutorises.Top-4;
boiteListeInterdits.height:=boiteListeAutorises.Height;
annulationDemandee:=true;
end;
{-----------------------------------------------------------------}
procedure TBoiteFiltreMenu.BoutonAnnulerClick(Sender: TObject);
begin annulationDemandee:=true;prepareFermeture;end;
{-----------------------------------------------------------------}
procedure TBoiteFiltreMenu.BoutonOkClick(Sender: TObject);
begin annulationDemandee:=false;prepareFermeture;end;
{-----------------------------------------------------------------}
procedure TBoiteFiltreMenu.BoutonInterditClick(Sender: TObject);
var i:word;
begin with boiteListeAutorises do begin ensTotal:=[];
for i:=0 to Items.count-1 do if selected[i] then begin
  ensembleOptionsDeCm(listeCmAutorises[i+1],ens);
  ensTotal:=ensTotal+ens;
  end;
if ensTotal<>[] then begin
  ensembleOptionsLocal:=ensembleOptionsLocal-ensTotal;
  metListesAjour;
  end;
end;end;
{-----------------------------------------------------------------}
procedure TBoiteFiltreMenu.BoutonPermisClick(Sender: TObject);
var i:word;
begin with boiteListeInterdits do begin ensTotal:=[];
for i:=0 to Items.count-1 do if selected[i] then begin
  ensembleOptionsDeCm(listeCmInterdits[i+1],ens);
  ensTotal:=ensTotal+ens;
  end;
if ensTotal<>[] then begin
  ensembleOptionsLocal:=ensembleOptionsLocal+ensTotal;
  metListesAjour;
  end;
end;end;
{-----------------------------------------------------------------}
 procedure TBoiteFiltreMenu.KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin case key of
  vk_escape,vk_F4:begin annulationDemandee:=true;prepareFermeture;end;
  end;
end;
{-----------------------------------------------------------------}
procedure TboiteFiltreMenu.prepareFermeture;
begin with tableDesFigures[numeroFigureBoiteFiltreMenu]^ do begin
if not annulationDemandee then begin
      GEdetruitMenufigure(numeroFigureBoiteFiltreMenu);
			metAuFrigo(tableDesFigures[numeroFigureBoiteFiltreMenu],
				tableDesFigures[numeroFigureBoiteFiltreMenu]);
			ensembleOptions:=ensembleOptionsLocal;
      actualiseMenuFigure(tableDesFigures[numeroFigureBoiteFiltreMenu]);
      end;
GPtableDesVariablesPartagees^.demandeFermetureFenetreAnnexe(handle);      
end;end;
{-----------------------------------------------------------------}
procedure fermeBoiteFiltreMenu;
begin if boiteFiltreMenu=nil then exit;cacheFiche(boiteFiltreMenu);
boiteFiltreMenu.free;boiteFiltreMenu:=nil;end;
{-----------------------------------------------------------------}
procedure afficheBoiteFiltreMenu(numeroFigure:word);
begin with GPtableDesVariablesPartagees^,tableDesFigures[numeroFigure]^ do begin
if not autoriseOuvertureFenetreAnnexe(fenetreCourrier,numeroFigure) then exit;
boiteFiltreMenu:=TboiteFiltreMenu.create(application);
with BoiteFiltreMenu do begin left:=0;top:=0;
numeroFigureBoiteFiltreMenu:=numeroFigure;
prepareOuverture;
codeFenetreAnnexe:=cf_geTriMen;
handleFenetreAnnexe:=handle;
end;end;end;
{-----------------------------------------------------------------}
procedure focusBoiteFiltreMenu;
begin if boiteFiltreMenu<>nil  then begin
	if not BoiteFiltreMenu.visible then BoiteFiltreMenu.show;
  BoiteFiltreMenu.setFocus;end;end;
{-----------------------------------------------------------------}
procedure TBoiteFiltreMenu.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin with GPtableDesVariablesPartagees^ do begin
canClose:=fermetureParFenetreMere;
if not fermetureParFenetreMere then begin annulationDemandee:=true;prepareFermeture;end;
end;end;
{-----------------------------------------------------------------}
procedure TBoiteFiltreMenu.boiteListeAutorisesDragOver(Sender,
  Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
begin Accept:=source=boiteListeInterdits;end;
{-----------------------------------------------------------------}
procedure TBoiteFiltreMenu.BoiteListeInterditsDragOver(Sender,
  Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
begin Accept:=source=boiteListeAutorises;end;
{-----------------------------------------------------------------}
procedure TBoiteFiltreMenu.boiteListeAutorisesDragDrop(Sender,
  Source: TObject; X, Y: Integer);
begin boutonPermisClick(sender);end;
{-----------------------------------------------------------------}
procedure TBoiteFiltreMenu.BoiteListeInterditsDragDrop(Sender,
  Source: TObject; X, Y: Integer);
begin boutonInterditClick(sender);end;
{-----------------------------------------------------------------}
procedure TBoiteFiltreMenu.BoutonAideClick(Sender: TObject);
begin AppelAideGE32(handle,HELP_CONTEXT,cm_modifierMenus);end;
{-----------------------------------------------------------------}

initialization
boiteFiltreMenu:=nil;
end.
 