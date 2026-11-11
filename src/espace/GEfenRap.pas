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
{version du 18-10-2002}
unit GEfenRap;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses
	LCLIntf, LCLType, LMessages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,StdCtrls,
	BaseProc,basetype,gcconst,Geconst,GPGEimpor,GEatome,GEtype,GEanobj,GESelect,GEnumero, Types, WinCompat, SurfaceDessin;

const NbItemMax=NbOCmax+5;{marge pour les sous-titres}
type
	TGErappels = class(TForm)
		ListBox1: TListBox;
    LabelIndisponible: TLabel;
    LabelNonValide: TLabel;
		procedure ListBox1MeasureItem(Control: TWinControl; Index: Integer;
			var Height: Integer);
		procedure ListBox1DrawItem(Control: TWinControl; Index: Integer;
			Rect: TRect; State: TOwnerDrawState);
		procedure FormResize(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ListBox1DblClick(Sender: TObject);

 	private
		monNumero:integer;
    ItemChaineMath:Array[0..NbItemMax]of PItemChaineMath;
    numObjetEnAttente:byte;essais:integer;
    numObjetItem:Array[0..NbItemMax]of byte;{portage : objet de chaque ligne, 0 pour un titre}
  	ensembleSelectionnable,ensemblePredefinis,ensembleCreesMath,
    ensembleCommandes,ensembleAffichages:byteSet;
    ExisteObjetBloque,ExisteObjetHS:boolean;
    numObjetsCreesMath:integer;
    largeurMaxItem:integer;
  	hauteurTotale:integer;
    procedure prepareFenetreRappels(rafraichir:boolean=false);
    {portage : boîte détachée pendant une modification ouverte par double-clic}
    procedure ouvreModification(num:byte);
    procedure reessaieModification(Data:PtrInt);
    procedure libereDifferee(Data:PtrInt);
    procedure actualiseListe;
  	procedure prepareFermeture;
  	procedure initItemsAnil;
  	procedure disposeItems;
	end;

procedure GEAfficheRappels(NumeroFig:smallint);stdcall;
procedure fermeFenetreRappels;
procedure focusFenetreRappels;
{portage : boîte des rappels détachée pendant une modification ouverte par double-clic.
Appelées par la fenêtre mère après la fermeture de la boîte de modification : rattachement (et
mise à jour) si la boîte l'a demandée elle-même, fermeture sinon (figure fermée…)}
procedure rattacheRappelsDetaches;
procedure fermeRappelsDetaches;
{double-clic sur un objet de la figure pendant que la boîte des rappels est ouverte}
function rappelsOuvrentModification(numeroFigure:word;numOb:byte):boolean;

implementation
{$R *.lfm}
uses GEfenFig,GEdialog;
var fenRappels:TGErappels;
var detachee:boolean=false;handleRappels:Hwnd=0;{portage}

{-----------------------------------------------------------------}
procedure TGERappels.initItemsAnil;
var i:integer;
begin for i:=0 to NbItemMax do ItemChaineMath[i]:=nil;end;
{-----------------------------------------------------------------}
procedure TGERappels.disposeItems;
var i:integer;
begin for i:=0 to NbItemMax do if ItemChaineMath[i]<>nil then dispose(ItemChaineMath[i]);
initItemsAnil;end;
{-----------------------------------------------------------------}
procedure TGERappels.ListBox1MeasureItem(Control:TWinControl;Index:Integer;var Height:Integer);
begin if ItemChaineMath[Index]=nil then exit;{portage : liste en cours de reconstruction}
with ItemChaineMath[Index]^ do Height:=AudessousG-AudessusG;end;
{-----------------------------------------------------------------}
procedure TGERappels.ListBox1DrawItem(Control: TWinControl;
  Index: Integer; Rect: TRect; State: TOwnerDrawState);
begin if ItemChaineMath[Index]=nil then exit;{portage : liste en cours de reconstruction}
with listBox1.canvas,ItemChaineMath[Index]^ do begin
pen.color:=clWhite;brush.color:=clWhite;brush.style:=bsSolid;
with rect do rectangle(left,top,right,bottom);
Dessine(SurfaceDe(ListBox1.Canvas.Handle),Rect.left+10,Rect.top-AudessusG,bleuCR,bleuCR);end;end;
{-----------------------------------------------------------------}
procedure TGErappels.FormResize(Sender: TObject);
begin ListBox1.Width:=Width-8;ListBox1.height:=height-24;end;
{-----------------------------------------------------------------}
procedure TGERappels.prepareFenetreRappels(rafraichir:boolean=false);
var i,j:integer;rect,rectMax:Trect;
  procedure installeChaine(ch:ANSIstring;num:byte=0);
  begin ItemChaineMath[j]:=New(PItemChaineMath,Init(ch));numObjetItem[j]:=num;
	with ItemChaineMath[j]^ do begin
		hauteurTotale:=hauteurTotale+audessousG-audessusG+1;
		if longG>largeurMaxItem then largeurMaxItem:=longG;
		end;
  inc(j);listBox1.Items.Add(ch);
  end;
  procedure completeListeAvec(ens:byteSet);
  var i:integer;
  begin with tableDesFigures[monNumero]^ do for i:=1 to NbOC do if i in ens then
  installeChaine(PhraseObjet(TableDesfigures[monNumero],i),i);end;
begin with tableDesFigures[monNumero]^ do begin
initItemsAnil;
Caption:=NomFigure+PhraseDeNumero(PhrSuppObjetsDeLaFigure);
labelNonValide.caption:=phraseDeNumero(phrRapNonValide);
labelIndisponible.caption:=phraseDeNumero(phrRapIndisponible);
if not rafraichir then begin top:=25;left:=25;end;
ensembleSelectionnable:=[];ensemblePredefinis:=[];
ensembleCreesMath:=[];ensembleCommandes:=[];ensembleAffichages:=[];
ExisteObjetBloque:=false;ExisteObjetHS:=false;numObjetsCreesMath:=0;
construitSelection(tableDesFigures[monNumero],sel_AccesAutorise,false,ensembleSelectionnable);
for i:=1 to NbOc do if i in ensembleSelectionnable then with OC[i] do begin
	if genre=ge_Affichage then include(ensembleAffichages,i)
  else if genre=ge_Commande then include(ensembleCommandes,i)
  else if i>NbOCpreDef then include(ensembleCreesMath,i)
  else include(ensemblePredefinis,i);
  if OC[i].HS then ExisteObjetHS:=true;
	if OC[i].Bloque then ExisteObjetBloque:=true;
  end;
j:=0;
labelNonValide.visible:=ExisteObjetHS;
labelIndisponible.visible:=ExisteObjetBloque;
largeurMaxItem:=200;hauteurTotale:=listBox1.top+15;
if existeObjetHS then inc(hauteurTotale,labelNonValide.height);
if existeObjetBloque then inc(hauteurTotale,labelIndisponible.height);
if ensemblePreDefinis<>[] then begin
  installeChaine('$r'+phraseDeNumero(MotGoRappelObjetsPredefinis));
  completeListeAvec(ensemblePredefinis);end;
if ensembleCreesMath<>[] then begin
  installeChaine('$r'+phraseDeNumero(MotGoRappelObjetsConstruits));
  numObjetsCreesMath:=j-1;
  completeListeAvec(ensembleCreesMath);end;
if ensembleAffichages<>[] then begin
  installeChaine('$r'+phraseDeNumero(MotGoRappelAffichages));
  completeListeAvec(ensembleAffichages);end;
if ensembleCommandes<>[] then begin
  installeChaine('$r'+phraseDeNumero(MotGoRappelCommandes));
  completeListeAvec(ensembleCommandes);end;
if not rafraichir then begin
if figureDeGeoplace then  LCLIntf.getClientRect(
	GPtableDesVariablesPartagees^.zoneFiguresGeoplace,rectMax)
	else getWindowRect(getDeskTopWindow,rectMax);
clientwidth:=largeurMaxItem+15;
if left+width>rectMax.right then
  width:=rectMax.right-left;
clientHeight:=hauteurTotale;
if height+top>rectMax.bottom-25 then
  height:=rectMax.bottom-25-Top;
installeFenetreAnnexe(monNumero,handle);
end;
end;end;
{-----------------------------------------------------------------}
procedure TGERappels.prepareFermeture;
begin with GPtableDesVariablesPartagees^ do begin
demandeFermetureFenetreAnnexe(handle);
end;end;
{-----------------------------------------------------------------}
procedure GEAfficheRappels(NumeroFig:smallint);stdcall;
var i:integer;rectfen:trect;numFig:integer;
begin numFig:=numeroFig;
if not existeFigureDeNumero(NumFig) then exit;
with GPtableDesVariablesPartagees^,tableDesFigures[numeroFig]^ do begin
if aucunObjetDisponible(tableDesFigures[numeroFig],sel_accesAutorise) then begin
  info(PhraseDeNumero(PhrSuppAucunObjet),PhraseDeNumero(MotGoDlgsErreur));exit;end;
if not autoriseOuvertureFenetreAnnexe(fenetreCourrier,numeroFig) then exit;
fenRappels:=TGERappels.Create(Application);
with fenRappels do begin monNumero:=NumeroFig;
Caption:=TableDesFigures[NumeroFig].NomFigure+PhraseDeNumero(PhrSuppObjetsDeLaFigure);
prepareFenetreRappels;
codeFenetreAnnexe:=cf_geRappels;handleFenetreAnnexe:=handle;
show;if numObjetsCreesMath<>0 then listBox1.topIndex:=numObjetsCreesMath;
end;end;end;
{-----------------------------------------------------------------}
procedure fermeFenetreRappels;
begin if  fenRappels=nil then exit;cacheFiche(fenRappels);
fenRappels.disposeItems;fenRappels.free;fenRappels:=nil;end;
{-----------------------------------------------------------------}
procedure focusFenetreRappels;
begin if fenRappels<>nil then FenRappels.show;end;
{-----------------------------------------------------------------}
procedure rattacheRappelsDetaches;
begin if not detachee then exit;
if fenRappels=nil then begin detachee:=false;exit;end;
with GPtableDesVariablesPartagees^ do begin
if codeFenetreAnnexe<>0 then begin fermeRappelsDetaches;exit;end;
detachee:=false;codeFenetreAnnexe:=cf_geRappels;handleFenetreAnnexe:=handleRappels;
fenRappels.actualiseListe;
end;end;
{-----------------------------------------------------------------}
function rappelsOuvrentModification(numeroFigure:word;numOb:byte):boolean;
begin result:=false;
if (fenRappels=nil)or detachee or(fenRappels.monNumero<>numeroFigure) then exit;
fenRappels.ouvreModification(numOb);result:=detachee;end;
{-----------------------------------------------------------------}
procedure fermeRappelsDetaches;
begin if not detachee then exit;detachee:=false;
with GPtableDesVariablesPartagees^ do begin fermetureParFenetreMere:=true;
fermeFenetreRappels;fermetureParFenetreMere:=false;end;end;
{-----------------------------------------------------------------}
procedure TGERappels.ListBox1DblClick(Sender: TObject);
{portage : un double-clic sur un objet modifiable ouvre sa boîte de modification ; la boîte des
rappels reste affichée (détachée : elle n'est plus la fenêtre annexe) et se met à jour quand la
modification est terminée. Rien sur un titre ou sur un objet non modifiable (repère…).}
var i:integer;
begin i:=ListBox1.ItemIndex;if (i<0)or(i>NbItemMax) then exit;
if not GEObjetModifiable(monNumero,numObjetItem[i]) then exit;
if not detachee then begin ouvreModification(numObjetItem[i]);exit;end;
{une boîte de modification est déjà ouverte : on la ferme, puis on recommence quand la boîte des
rappels est rattachée}
numObjetEnAttente:=numObjetItem[i];essais:=0;
with GPtableDesVariablesPartagees^ do if fenetreAnnexeOuverte then demandeFermetureFenetreAnnexe(handleFenetreAnnexe);
Application.QueueAsyncCall(reessaieModification,0);
end;
{-----------------------------------------------------------------}
procedure TGERappels.ouvreModification(num:byte);
begin with GPtableDesVariablesPartagees^ do begin
handleRappels:=handleFenetreAnnexe;codeFenetreAnnexe:=0;detachee:=true;
if not GEModifieObjet(monNumero,num,self) then begin
	detachee:=false;codeFenetreAnnexe:=cf_geRappels;handleFenetreAnnexe:=handleRappels;end;
end;end;
{-----------------------------------------------------------------}
procedure TGERappels.reessaieModification(Data:PtrInt);
begin if detachee and(essais<50) then begin inc(essais);
	Application.QueueAsyncCall(reessaieModification,0);exit;end;
if GPtableDesVariablesPartagees^.codeFenetreAnnexe=cf_geRappels then ouvreModification(numObjetEnAttente);
end;
{-----------------------------------------------------------------}
procedure TGERappels.actualiseListe;
{après une modification : la liste est reconstruite, à la même place et au même défilement}
var haut:integer;
begin haut:=listBox1.topIndex;
listBox1.Items.BeginUpdate;
try listBox1.Items.Clear;disposeItems;prepareFenetreRappels(true);
finally listBox1.Items.EndUpdate;end;
if haut<listBox1.Items.Count then listBox1.topIndex:=haut;
end;
{-----------------------------------------------------------------}
procedure TGERappels.libereDifferee(Data:PtrInt);
begin with GPtableDesVariablesPartagees^ do begin fermetureParFenetreMere:=true;
fermeFenetreRappels;fermetureParFenetreMere:=false;end;end;
{-----------------------------------------------------------------}
procedure TGERappels.FormCloseQuery(Sender: TObject;var CanClose: Boolean);
begin with GPtableDesVariablesPartagees^ do begin canClose:=fermetureParFenetreMere;
{portage : boîte détachée, fermée directement (elle n'est pas la fenêtre annexe)}
if detachee and not fermetureParFenetreMere then begin detachee:=false;
	Application.QueueAsyncCall(libereDifferee,0);exit;end;
if not fermetureParFenetreMere then prepareFermeture;end;end;
{-----------------------------------------------------------------}
initialization
fenRappels:=NIL;
end.


