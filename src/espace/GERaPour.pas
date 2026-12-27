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
{version du 28-11-2002}
unit GERaPour;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface

uses
  LCLIntf, LCLType, LMessages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,StdCtrls,
  gcconst,Geconst,BaseProc,basetype,GEatome,GPGEimpor,GEtype,GESelect,GEanobj,GEensCm,
  GEposte,GEinterF, Types, WinCompat, SurfaceDessin;

type
  TGEFenRaPour = class(TForm)
    BoutonOk: TButton;
    BoutonAnnuler: TButton;
    ListeRappels: TListBox;
    BoutonAide: TButton;
    procedure ListeRappelsMeasureItem(Control: TWinControl; Index: Integer;
      var Height: Integer);
    procedure ListeRappelsDrawItem(Control: TWinControl; Index: Integer;
      Rect: TRect; State: TOwnerDrawState);
    procedure BoutonAnnulerClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure BoutonOkClick(Sender: TObject);
    procedure KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ListeRappelsDblClick(Sender: TObject);
    procedure BoutonAideClick(Sender: TObject);
  private
    { Déclarations privées}
  ItemChaineMath:Array[0..NbOCMax]of PItemChaineMath;
  numDansFig:array[0..NbOCMax] of byte;
  codeSelectionLocal:word;
  ensembleSelectionnable:byteSet;
  cmOptionLocal:integer;
  annulationDemandee:boolean;
  fenetreAppelante:Hwnd;
  largeurMaxItem:integer;
  largeurFenetreAppelante:integer;{si style ou dialogue, sinon 0}
  hauteurTotale:integer;
  boiteSecondaire:boolean;
  fermetureEnCours:boolean;
  fermetureDemandee:boolean;
  numeroFigureClienteRappelPour:integer;
  procedure prepareFenetreRappelPour;
  procedure prepareFermeture;
  procedure initItemsAnil;
  procedure disposeItems;
  procedure copieRappelsSelectionnes;

  public
    { Déclarations publiques}
  end;

procedure fermeFenetreRappelPour;
procedure AfficheRappelPour(numeroFigure:word;fenAppelante:Hwnd;
  cmOption:word;codeSelection:byte;largeurAppelante:integer);
procedure actualiseRappelsPour(codeSelection:word);
procedure focusFenetreRappelPour;
function RappelsecondaireActive:boolean;
var fenetreRappelPourOuverte:boolean;

implementation
{$R *.lfm}

uses GEBase,GEtriMen,GEfenFig;

var FenetreRappelPour: TGEFenRaPour;
{-----------------------------------------------------------------}
procedure TGEFenRaPour.initItemsAnil;
var i:integer;
begin for i:=1 to NbOCMax do ItemChaineMath[i]:=nil;end;
{-----------------------------------------------------------------}
procedure TGEFenRaPour.disposeItems;
var i:integer;
begin for i:=0 to NbOCMax do if ItemChaineMath[i]<>nil then dispose(ItemChaineMath[i]);
initItemsAnil;end;
{-----------------------------------------------------------------}
procedure TGEFenRaPour.ListeRappelsMeasureItem(Control: TWinControl;
  Index: Integer; var Height: Integer);
begin with ItemChaineMath[Index]^ do Height:=AudessousG-AudessusG;end;
{-----------------------------------------------------------------}
procedure TGEFenRaPour.ListeRappelsDrawItem(Control: TWinControl;
  Index: Integer; Rect: TRect; State: TOwnerDrawState);
var colText:integer;colFond:integer;
begin with listeRappels.canvas do begin
colText:=bleuCR;colFond:=clWhite;
if odSelected in state then begin
  colText:=blancCR;colFond:=clActiveCaption;end;
pen.color:=colfond;brush.color:=colfond;brush.style:=bsSolid;
with rect do rectangle(left,top,right,bottom);
with ItemChaineMath[Index]^ do
Dessine(SurfaceDe(ListeRappels.Canvas.Handle),Rect.left+10,Rect.top-AudessusG,colText,colText);
end;end;
{-----------------------------------------------------------------}
procedure TGEFenRaPour.FormResize(Sender: TObject);
begin
listeRappels.width:=FenetreRappelPour.clientwidth-2;
listeRappels.height:=FenetreRappelPour.clientheight-listeRappels.top-2;
end;
{-----------------------------------------------------------------}
procedure TGEFenRaPour.BoutonAnnulerClick(Sender: TObject);
begin annulationDemandee:=true;prepareFermeture;end;
{-----------------------------------------------------------------}
procedure TGEFenRaPour.copieRappelsSelectionnes;
var i:integer;copieTexte:Pchar;debut:boolean;
	procedure aj(bout:ANSIstring);
	var boutPchar:array[0..500] of char;
	begin strPcopy(boutPchar,bout);strcat(copieTexte,boutPchar);end;
begin with tableDesFigures[numeroFigureClienteRappelPour]^ do begin
if ensembleSelectionne=[] then exit;
debut:=true;getmem(copieTexte,80000);StrCopy(copieTexte,'');
for i:=1 to 255 do if i in ensembleSelectionne then begin
  if debut then aj('$N$n') else aj(#13#10);debut:=false;
	aj(PhraseObjet(TableDesfigures[NumeroFigureClienteRappelPour],i));
  end;
debut:=copieDessinTexte(copieTexte);
freemem(copieTexte,80000);
end;end;
{-----------------------------------------------------------------}
procedure TGEFenRaPour.BoutonOkClick(Sender: TObject);
var i:integer;
begin with listeRappels,tableDesFigures[numeroFigureClienteRappelPour]^ do begin
ensembleSelectionne:=[];
for i:=0 to Items.Count-1 do if selected[i] and(numDansFig[i]>0) then
 include(ensembleSelectionne,numDansFig[i]);
case cmOptionLocal of
	cm_copierRappels:copieRappelsSelectionnes;
  cm_style:if ensembleSelectionne<>[] then
  	modifieStyleSelection(tableDesFigures[numeroFigureClienteRappelPour]);
	else if cmOptionLocal in ensCmTraitesParBoiteListe then
		executeCommandeBoiteListe(tableDesFigures[numeroFigureClienteRappelPour]);
  end;
annulationDemandee:=false;fermetureDemandee:=true;prepareFermeture;
end;end;
{-----------------------------------------------------------------}
procedure TGEFenRaPour.prepareFenetreRappelPour;
var i,j:integer;ch:shortString;rect,rectMax:Trect;
begin with listeRappels,tableDesFigures[numeroFigureClienteRappelPour]^ do begin
commandeEnCours:=cmOptionLocal;
initItemsAnil;
BoutonAnnuler.Caption:=PhraseDeNumero(MotBoutonAnnuler);
BoutonAide.visible:=not boiteSecondaire;
BoutonAide.Caption:=GPPhraseDeNumero(MotBoutonAide);
if cmOptionLocal in ensCmTraitesParBoiteListe then begin
	ch:=phraseDeNumero(cmOptionLocal);retireCaracteres(ch,['&']);fenetreRappelPour.caption:=ch;{portage : « caption » seul désigne ici la liste}
  end else fenetreRappelPour.caption:=phraseDeNumero(motGoRappelRappelsUtiles);
multiSelect:=true;
fenetreRappelPour.top:=0;
fenetreRappelPour.left:=largeurFenetreAppelante+1;
ensembleSelectionnable:=[];
annulationDemandee:=false;
construitSelection(tableDesFigures[numeroFigureClienteRappelPour],
	codeSelectionLocal,false,ensembleSelectionnable);
j:=0;
largeurMaxItem:=200;hauteurTotale:=listeRappels.top+15;
if cmOptionLocal=cm_piloterAuClavier then begin
  ch:=PhraseDeNumero(phrAucunSousEntenduObjetApiloter);
  ItemChaineMath[j]:=New(PItemChaineMath,init(ch));
  with ItemChaineMath[j]^ do begin
		hauteurTotale:=hauteurTotale+audessousG-audessusG+1;
		if longG>largeurMaxItem then largeurMaxItem:=longG;
		end;
  numDansFig[j]:=0;
  inc(j);Items.Add(ch);
  end;
for i:=1 to NbOC do if i in ensembleSelectionnable then begin
	ch:=PhraseObjet(TableDesfigures[NumeroFigureClienteRappelPour],i);
	ItemChaineMath[j]:=New(PItemChaineMath,Init(ch));
	with ItemChaineMath[j]^ do begin
		hauteurTotale:=hauteurTotale+audessousG-audessusG+1;
		if longG>largeurMaxItem then largeurMaxItem:=longG;
		end;
	numDansFig[j]:=i;
  inc(j);Items.Add(ch);
  end;
if cmOptionLocal=cm_piloterAuClavier then with listeRappels do begin
  for i:=0 to Items.Count-1 do if numDansFig[i]=NlibreActif then
    begin selected[i]:=true;break;end;
  {selection à faire obligatoirement avec multiSelect à true, sinon ça ne marche pas}
  multiSelect:=false;end;
if cmOptionLocal=cm_selectionTraces then with listeRappels do
  for i:=0 to Items.Count-1 do if numDansFig[i] in ensSelectionTrace then selected[i]:=true;
getClientRectSelonFig(numeroFigureClienteRappelPour,rectMax);
FenetreRappelPour.clientwidth:=largeurMaxItem+15;
if FenetreRappelPour.left+fenetreRappelPour.width>rectMax.right then
  FenetreRappelPour.width:=rectMax.right-FenetreRappelPour.left;
FenetreRappelPour.clientHeight:=hauteurTotale;
if FenetreRappelPour.height+fenetreRappelPour.top>rectMax.bottom-25 then
  FenetreRappelPour.height:=rectMax.bottom-25-fenetreRappelPour.Top;
listeRappels.width:=FenetreRappelPour.clientwidth-2;
listeRappels.height:=FenetreRappelPour.clientheight-listeRappels.top-2;
installeFenetreAnnexe(numeroFigureClienteRappelPour,fenetreRappelPour.handle);
end;end;
{-----------------------------------------------------------------}
procedure TGEFenRaPour.KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
case key of
	vk_escape,vk_F4:begin annulationDemandee:=true;prepareFermeture;end;
 	end;
end;
{-----------------------------------------------------------------}
procedure TGEFenRaPour.prepareFermeture;
begin with tableDesFigures[numeroFigureClienteRappelPour]^,GPtableDesVariablesPartagees^ do begin
if not figureDeGeoplace and not boiteSecondaire and not annulationDemandee then
  actualiserTexteSelonFig(numeroFigureClienteRappelPour,true);
if boiteSecondaire then if annulationDemandee then
  postMessage(fenetreAppelante,wm_user+wm_Saisie,0,id_SaisieAnnuler)
  else if fermetureDemandee then postMessage(fenetreAppelante,wm_user+wm_Saisie,0,id_SaisieOk)
	else postMessage(fenetreAppelante,wm_user+wm_Saisie,0,id_SaisieOkSansFermer);
if not boiteSecondaire then demandeFermetureFenetreAnnexe(handle);
end;end;
{-----------------------------------------------------------------}
procedure fermeFenetreRappelPour;
begin if fenetreRappelPour=nil then exit;with GPtableDesVariablesPartagees^ do begin
boiteSecondaireOuverte:=false;
fermetureParFenetreMere:=true;
fenetreRappelPour.hide;fenetreRappelPour.disposeItems;
fenetreRappelPour.free;
fenetreRappelPour:=nil;
fenetreRappelPourOuverte:=false;
fermetureParFenetreMere:=false;end;end;
{-----------------------------------------------------------------}
procedure actualiseRappelsPour(codeSelection:word);
var i,j:integer;ch:string;
begin if not FenetreRappelPourOuverte then exit;
if aucunObjetDisponible(tableDesFigures[fenetreRappelPour.numeroFigureClienteRappelPour],
	codeSelection) then with GPtableDesVariablesPartagees^ do begin
		fermeFenetreRappelPour;exit;end;
with fenetreRappelPour, tableDesFigures[numeroFigureClienteRappelPour]^ do begin
codeSelectionLocal:=codeSelection;
listeRappels.hide;
ensembleSelectionnable:=[];
construitSelection(tableDesFigures[numeroFigureClienteRappelPour],
  codeSelectionLocal,false,ensembleSelectionnable);
listeRappels.clear;
j:=0;
for i:=1 to NbOC do if i in ensembleSelectionnable then begin
  ch:=PhraseObjet(TableDesfigures[NumeroFigureClienteRappelPour],i);
  ItemChaineMath[j]:=New(PItemChaineMath,Init(ch));
  numDansFig[j]:=i;
  inc(j);listeRappels.Items.Add(ch);end;
listeRappels.show;
end;end;
{-----------------------------------------------------------------}
procedure AfficheRappelPour(numeroFigure:word;fenAppelante:Hwnd;
  cmOption:word;codeSelection:byte;largeurAppelante:integer);
var i,n:byte;
begin with GPtableDesVariablesPartagees^,tableDesFigures[numeroFigure]^ do begin
if aucunObjetDisponible(tableDesFigures[numeroFigure],codeSelection) then begin
  info(PhraseDeNumero(PhrSuppAucunObjet),PhraseDeNumero(MotEditWndsErreur));exit;end;
if (largeurAppelante=0) and not
	autoriseOuvertureFenetreAnnexe(fenetreCourrier,numerofigure) then exit;
if fenetreRappelPourOuverte then exit;
fenetreRappelPourOuverte:=true;
boiteSecondaireOuverte:=largeurAppelante<>0;
FenetreRappelPour:=TGEFenRaPour.Create(application);
with FenetreRappelPour do begin
fermetureEnCours:=false;
numeroFigureClienteRappelPour:=numeroFigure;
cmOptionLocal:=cmOption; boiteSecondaire:=largeurAppelante<>0;
codeSelectionLocal:=codeSelection;
fenetreAppelante:=fenAppelante;
largeurFenetreAppelante:=largeurAppelante;
prepareFenetreRappelPour;
if largeurAppelante=0 then begin codeFenetreAnnexe:=cf_geRaPour;handleFenetreAnnexe:=handle;end;
show;
end;end;end;
{-----------------------------------------------------------------}
procedure focusFenetreRappelPour;
begin
if fenetreRappelPourOuverte then fenetreRappelPour.show;end;
{-----------------------------------------------------------------}
function rappelSecondaireActive:boolean;
begin result:=fenetreRappelPourOuverte and fenetreRappelPour.boiteSecondaire
	and fenetreRappelPour.Active;end;
{-----------------------------------------------------------------}
procedure TGEFenRaPour.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin with GPtableDesVariablesPartagees^ do begin
canClose:=fermetureParFenetreMere;
if not fermetureParFenetreMere then begin annulationDemandee:=true;prepareFermeture;end;
end;end;
{-----------------------------------------------------------------}
procedure TGEFenRaPour.ListeRappelsDblClick(Sender: TObject);
var i:integer;
begin with listeRappels,tableDesFigures[numeroFigureClienteRappelPour]^ do begin
ensembleSelectionne:=[];
for i:=0 to Items.Count-1 do if selected[i] and(numDansFig[i]>0) then
 include(ensembleSelectionne,numDansFig[i]);
case cmOptionLocal of
	cm_copierRappels:; {à faire}
  cm_style:if ensembleSelectionne<>[] then
  	modifieStyleSelection(tableDesFigures[numeroFigureClienteRappelPour]);
	else if cmOptionLocal in ensCmTraitesParBoiteListe then
		executeCommandeBoiteListe(tableDesFigures[numeroFigureClienteRappelPour]);
  end;
annulationDemandee:=false;fermetureDemandee:=false;prepareFermeture;
end;end;
{-----------------------------------------------------------------}
procedure TGEFenRaPour.BoutonAideClick(Sender: TObject);
begin AppelAideGE32(handle,HELP_CONTEXT,cmOptionLocal);end;
{-----------------------------------------------------------------}
initialization
FenetreRappelPour:=nil;fenetreRappelPourOuverte:=false;
end.
