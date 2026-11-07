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
{version du 09-01-2002}
unit GPtabVal;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,Grids,
  GCconst,GPconst,baseproc,baseType,GPatome,GPtype,fenExpr,GPconstr, Menus, StdCtrls;

const NbLignesMax=500;
type
  TFenetreDuTableauDeValeurs = class(TForm)
    TableauDeValeurs: TStringGrid;
    MainMenu1: TMainMenu;
    CopierLeTableau: TMenuItem;
    Option1: TMenuItem;
    UtiliserLaVirgule: TMenuItem;
    Memo1: TMemo;
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormResize(Sender: TObject);
    procedure CopierLeTableauClick(Sender: TObject);
    procedure UtiliserlavirguleClick(Sender: TObject);
    procedure TableauDeValeursKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);

  private
  monNumero:integer;
  maFigure:PfigureGeoplan;
  numeroCommande:byte;
  nombreDeLignes:integer;{sans compter la ligne de titre de numéro zéro}
  valeurPiloteAvant,valeurInitiale,pas:real;
  HSpiloteAvant:boolean;
  numPilote,numOCmax:byte;
  numCRpilote:integer;
  decalage:integer;
  numCRAafficher:array[0..NbLignesMax] of integer;
  NbOCAreconstruire:byte;
  numOCAreconstruire:array[1..250] of byte;
  largeurMinimaleDeLaFenetre,
  NbCarAvant,NbCarMaxAvant,NbCarApres,NbCarMaxApres,{pour l'alignement des unités}
  largeurCaractere,NbCarMax,largeurTableau,largeurClient:integer;
  ensDes,ensAsc,ensAnte:byteSet;
  nombreDeDecimales:array[0..6] of byte;
  rectangleTotal:Trect;
  bout:mot;
  avecVirgule:boolean;
  procedure recalculeTableau;
  procedure prepareFermeture;
  procedure prepareFenetre;

  public
    { Déclarations publiques}
  end;

procedure fermeFenetreTableauDeValeurs;
procedure focusFenetreDuTableauDeValeurs;
procedure GPAfficheTableauDeValeurs(NumeroFig:smallint;numCom:byte);
procedure DemandeFermetureFenetreDuTableauDeValeurs;stdcall;

implementation
uses GPfenMer,GPfenfig;
{$R *.DFM}
var fenetreDuTableauDeValeurs: TFenetreDuTableauDeValeurs;

{-----------------------------------------------------------------}
procedure TFenetreDuTableauDeValeurs.prepareFermeture;
begin with tableDesVariablesPartagees^ do begin
demandeFermetureFenetreAnnexe(handle);
end;end;
{-----------------------------------------------------------------}
procedure TFenetreDuTableauDeValeurs.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin with tableDesVariablesPartagees^ do begin canClose:=fermetureParFenetreMere;
if not fermetureParFenetreMere then prepareFermeture;end;end;
{-----------------------------------------------------------------}
procedure TFenetreDuTableauDeValeurs.recalculeTableau;
var numLig,numCol:integer;i:byte;
begin 
with maFigure^,OC[numeroCommande] do begin with tableauDeValeurs do begin
{calculs et remplissage des cellules}
for numLig:=1 to NombreDeLignes do begin
  CR[numCRPilote]:=valeurInitiale+pas*(numLig-1+decalage);
  for i:=1 to NbOCAreconstruire do construitObjet(maFigure,numOCaReconstruire[i]);
  for i:=0 to NoAN-1 do if OC[AN[nuAN+i]].HS then cells[i,numLig]:='*'
  else  cells[i,numLig]:=chaineArrondieS(CR[numCRAafficher[i]],nombreDeDecimales[i]);
	end;
{remise en état de la figure}
CR[numCRpilote]:=valeurPiloteAvant;
OC[numPilote].HS:=HSpiloteAvant;
for i:=1 to NbOCAreconstruire do construitObjet(maFigure,numOCaReconstruire[i]);
{alignement des unités et calculs des largeurs de colonnes}
for numCol:=0 to colCount-1 do begin NbCarMaxAvant:=1;NbCarMaxApres:=0;
  for numLig:=1 to rowCount-1 do begin bout:=cells[numCol,numLig];
  if bout[1]<>'-' then bout:=' '+bout;
    if pos('.',bout)>0 then NbCarAvant:=pos('.',bout)-1 else NbCarAvant:=length(bout);
    NbCarApres:=length(bout)-NbCarAvant;
    if NbCarAvant>NbCarMaxAvant then NbCarMaxAvant:=NbCarAvant;
    if NbCarApres>NbCarMaxApres then NbCarMaxApres:=NbCarApres;
    end;
  NbCarMax:=NbCarMaxAvant+NbCarMaxApres;
  if NbCarMax<length(cells[numCol,0]) then NbCarMax:=length(cells[numCol,0]);
  colWidths[numCol]:=largeurCaractere*NbCarMax+10;
  for numLig:=1 to rowCount-1 do begin bout:=cells[numCol,numLig];
    if pos('.',bout)>0 then while pos('.',bout)<=NbCarMaxAvant do bout:=' '+bout
    else while length(bout)<NbCarMaxAvant do bout:=' '+bout;
    if avecVirgule and(pos('.',bout)>0) then bout[pos('.',bout)]:=',';
    cells[numCol,numLig]:=bout;
    end;
	end;
{calcul de la largeur du tableau}
largeurTableau:=0;for numCol:=0 to colCount-1 do inc(largeurTableau,colWidths[numCol]+2);
inc(largeurTableau,16);
{if largeurTableau<largeurMinimaleDeLaFenetre then largeurTableau:=largeurMinimaleDeLaFenetre;}

end;end;end;
{-----------------------------------------------------------------}
procedure TFenetreDuTableauDeValeurs.prepareFenetre;
var numLig,numCol:integer;i:byte;
begin maFigure:=tableDesFigures[monNumero];
with maFigure^,OC[numeroCommande] do begin
Caption:=NomFigure+PhraseDeNumero(PhrSuppTableauDeValeurs);
CopierLeTableau.Caption:=PhraseDeNumero(PhrSuppCopierLeTableau);
Option1.Caption:=PhraseDeNumero(PhrSuppOption);
UtiliserLaVirgule.Caption:=PhraseDeNumero(PhrSuppVirguleDecimale);
avecVirgule:=true;UtiliserLaVirgule.checked:=true;
top:=0;left:=0;decalage:=0;
getClientRectSelonFig(monNumero,rectangleTotal);
if AvoirDeLoin then clientheight:=500 else clientheight:=300;
if height>=rectangleTotal.bottom then height:=rectangleTotal.bottom-1;
{largeurMinimaleDeLaFenetre:=round((Length(caption)+10)*6.4);{pour tenir compte du titre, je ne sais pas
	comment calculer cette largeur autrement}
nombreDeLignes:=round(CR3(numeroCommande));
valeurInitiale:=CR1(numeroCommande);
pas:=CR2(numeroCommande);
numPilote:=AN[nuAN];
for i:=1 to noAN do numCRaAfficher[i-1]:=OC[AN[nuAN+i-1]].nuCR;
numCRpilote:=numCRAafficher[0];
valeurPiloteAvant:=CR[numCRpilote];
HSpiloteAvant:=OC[numPilote].HS;
OC[numPilote].HS:=false;
for i:=1 to noAN do nombreDeDecimales[i-1]:=round(CR[nuCR+i+2]);
{recherche des objets à reconstruire sur la base du pilote}
NbOCAreconstruire:=0;ensDes:=[numPilote];
ensAsc:=[];
for i:=2 to noAN do include(ensAsc,AN[nuAN+i-1]);
numOCmax:=numPilote+1;
for i:=2 to noAN do if AN[nuAN+i-1]>numOCmax then numOCmax:=AN[nuAN+i-1];
for i:=NumOCmax downto numPilote+1 do if i in ensAsc then begin
	ensembleAntecedents(maFigure,i,ensAnte);ensAsc:=ensAsc+ensAnte;end;
for i:=numPilote+1 to numOCmax do begin ensembleAntecedents(maFigure,i,ensAnte);
	if ensDes*ensAnte<>[] then include(ensDes,i);end;
ensAsc:=ensAsc*ensDes;
for i:=numPilote+1 to numOCmax do if i in ensAsc then begin inc(NbOCaReconstruire);
	numOCaReconstruire[NbOCaReconstruire]:=i;end;
  {préparatifs sur le tableau}
with tableauDeValeurs do begin colCount:=noAN;rowCount:=nombreDeLignes+1;
Options:=[goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, {goRangeSelect,}goThumbTracking
	,goRowSelect];
for numCol:=1 to colCount do Cells[numCol-1,0]:=nomOC(AN[nuAN+numCol-1]);
if AvoirDeLoin then begin font.height:=-48;defaultRowHeight:=64;Font.Style:=[fsBold];
  largeurCaractere:=30;
  end else begin font.height:=-16;defaultRowHeight:=24;Font.Style:=[];
  largeurCaractere:=10;
  end;
recalculeTableau;
for numCol:=0 to colCount-1 do {centrage des titres}
  for i:=1 to (NbCarMax+1-length(cells[numCol,0]))div 2 do cells[numCol,0]:=' '+cells[numCol,0];
fenetreDuTableauDeValeurs.clientWidth:=largeurTableau;
if fenetreDuTableauDeValeurs.width>=rectangleTotal.Right then
  fenetreDuTableauDeValeurs.width:=rectangleTotal.right-1;
width:=fenetreDuTableauDeValeurs.clientWidth;
height:=fenetreDuTableauDeValeurs.clientHeight;
end;
installeFenetreAnnexe(monNumero,handle);
end;end;
{-----------------------------------------------------------------}
procedure GPAfficheTableauDeValeurs(NumeroFig:smallint;numCom:byte);
var i:integer;rectfen:trect;numFig:integer;
begin numFig:=numeroFig;
if not existeFigureDeNumero(NumFig) then exit;
if FenetreDuTableauDeValeurs<>NIL then fermeFenetreAnnexe;
with tableDesVariablesPartagees^,tableDesFigures[numeroFig]^ do begin
if not autoriseOuvertureFenetreAnnexe(fenetreCourrier,numeroFig) then exit;
fenetreDuTableauDeValeurs:=TfenetreDuTableauDeValeurs.Create(nil);
with fenetreDuTableauDeValeurs do begin monNumero:=NumeroFig;
numeroCommande:=numCom;
prepareFenetre;codeFenetreAnnexe:=cf_gpTabVal;handleFenetreAnnexe:=handle;
show;
end;end;end;
{-----------------------------------------------------------------}
procedure fermeFenetreTableauDeValeurs;
begin if fenetreDutableauDeValeurs<>nil then begin
  cacheFiche(fenetreDuTableauDeValeurs);
	fenetreDuTableauDeValeurs.free;end;
fenetreDuTableauDeValeurs:=nil;end;
{-----------------------------------------------------------------}
procedure focusFenetreDuTableauDeValeurs;
begin if fenetreDuTableauDeValeurs<>nil then fenetreDuTableauDeValeurs.show;end;
{-----------------------------------------------------------------}
procedure TFenetreDuTableauDeValeurs.FormResize(Sender: TObject);
begin tableauDeValeurs.width:=ClientWidth;tableauDeValeurs.height:=clientHeight;end;
{-----------------------------------------------------------------}
procedure TFenetreDuTableauDeValeurs.CopierLeTableauClick(Sender: TObject);
var numLig,numCol:integer;
begin with tableauDeValeurs,memo1 do begin clear;
for numLig:=0 to rowCount-1 do begin text:=text+cells[0,numLig];
  for numCol:=1 to colCount-1 do text:=text+#9+cells[numCol,numLig];
  text:=text+#13#10;end;
selectAll;copyToClipboard;end;end;
{-----------------------------------------------------------------}
procedure TFenetreDuTableauDeValeurs.UtiliserlavirguleClick(Sender: TObject);
var numLig,numCol:integer;bout:string;
begin with TableauDeValeurs do begin avecVirgule:=not avecVirgule;utiliserLaVirgule.checked:=avecVirgule;
if avecVirgule then for numLig:=1 to rowCount-1 do for numCol:=0 to colCount-1 do begin
  bout:=cells[numCol,numLig];
	if pos('.',bout)>0 then begin bout[pos('.',bout)]:=',';cells[numCol,numLig]:=bout;end;
end else for numLig:=1 to rowCount-1 do for numCol:=0 to colCount-1 do begin
  bout:=cells[numCol,numLig];
	if pos(',',bout)>0 then begin bout[pos(',',bout)]:='.';cells[numCol,numLig]:=bout;end;
end
end;end;
{-----------------------------------------------------------------}
procedure DemandeFermetureFenetreDuTableauDeValeurs;stdcall;
begin if FenetreDuTableauDeValeurs<>NIL then fermeFenetreAnnexe;end;
{-----------------------------------------------------------------}
procedure TFenetreDuTableauDeValeurs.TableauDeValeursKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin with tableauDeValeurs do begin{exécuté avant l'action sur la touche}
case key of
	vk_down:if row=rowCount-1 then begin inc(decalage);recalculeTableau;end;
  vk_up:if row=1 then begin dec(decalage);recalculeTableau;end;
  vk_next:if row=rowCount-1 then begin inc(decalage,nombreDeLignes);recalculeTableau;end;
  vk_prior:if row=1 then begin dec(decalage,nombreDeLignes);recalculeTableau;end;
  end;
end;end;
{-----------------------------------------------------------------}

initialization
FenetreDuTableauDeValeurs:=nil;
end.
