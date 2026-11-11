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
    numObjetItem:Array[0..NbItemMax]of byte;{portage : objet de chaque ligne, 0 pour un titre}
  	ensembleSelectionnable,ensemblePredefinis,ensembleCreesMath,
    ensembleCommandes,ensembleAffichages:byteSet;
    ExisteObjetBloque,ExisteObjetHS:boolean;
    numObjetsCreesMath:integer;
    largeurMaxItem:integer;
  	hauteurTotale:integer;
    procedure prepareFenetreRappels;
  	procedure prepareFermeture;
  	procedure initItemsAnil;
  	procedure disposeItems;
	end;

procedure GEAfficheRappels(NumeroFig:smallint);stdcall;
procedure fermeFenetreRappels;
procedure focusFenetreRappels;

implementation
{$R *.lfm}
uses GEfenFig,GEdialog;
var fenRappels:TGErappels;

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
begin with ItemChaineMath[Index]^ do Height:=AudessousG-AudessusG;end;
{-----------------------------------------------------------------}
procedure TGERappels.ListBox1DrawItem(Control: TWinControl;
  Index: Integer; Rect: TRect; State: TOwnerDrawState);
begin with listBox1.canvas,ItemChaineMath[Index]^ do begin
pen.color:=clWhite;brush.color:=clWhite;brush.style:=bsSolid;
with rect do rectangle(left,top,right,bottom);
Dessine(SurfaceDe(ListBox1.Canvas.Handle),Rect.left+10,Rect.top-AudessusG,bleuCR,bleuCR);end;end;
{-----------------------------------------------------------------}
procedure TGErappels.FormResize(Sender: TObject);
begin ListBox1.Width:=Width-8;ListBox1.height:=height-24;end;
{-----------------------------------------------------------------}
procedure TGERappels.prepareFenetreRappels;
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
top:=25;left:=25;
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
procedure TGERappels.ListBox1DblClick(Sender: TObject);
{portage : un double-clic sur un objet modifiable ferme les rappels et ouvre sa boîte de
modification ; rien sur un titre ou sur un objet non modifiable (repère Roxy…)}
var i:integer;
begin i:=ListBox1.ItemIndex;if (i<0)or(i>NbItemMax) then exit;
if not GEObjetModifiable(monNumero,numObjetItem[i]) then exit;
GEModifieObjetDiffere(monNumero,numObjetItem[i]);prepareFermeture;end;
{-----------------------------------------------------------------}
procedure TGERappels.FormCloseQuery(Sender: TObject;var CanClose: Boolean);
begin with GPtableDesVariablesPartagees^ do begin canClose:=fermetureParFenetreMere;
if not fermetureParFenetreMere then prepareFermeture;end;end;
{-----------------------------------------------------------------}
initialization
fenRappels:=NIL;
end.


