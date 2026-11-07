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
{version du 07-01-2003}
unit GEFenCom;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface

uses LCLIntf, LCLType, LMessages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
	StdCtrls,basetype,BaseProc,GPGEimpor,GEatome,GEtype,Geconst, ExtCtrls, Types, WinCompat, SurfaceDessin;

type
{Le type de fenêtre pour commentaire, avec écriture des expressions si entre \}
	TGEFenCommentaire = class(TForm)
    ScrollBox1: TScrollBox;
    PaintBox1: TPaintBox;
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure PaintBox1Paint(Sender: TObject);
	private
    copieTexte:PChar;
    yHaut,yBas,xLong:integer;OKsyntax:boolean;
		monNumero:byte;
	end;

procedure GEAfficheCommentaire(numeroFig:smallint);stdcall;
procedure fermeFenCommentaire;
procedure focusFenCommentaire;

implementation
uses GEfenFig;
{$R *.lfm}
var FenCommentaire:TGEFenCommentaire;

procedure GEAfficheCommentaire(NumeroFig:smallint);stdcall;
var rectfen:Trect;numFig:integer;
begin numFig:=numeroFig;if not existeFigureDeNumero(NumFig) then exit;
with GPtableDesVariablesPartagees^,tableDesFigures[numFig]^ do begin
if not autoriseOuvertureFenetreAnnexe(fenetreCourrier,numeroFig) then exit;
setfontTailleEtType(tailleNormale,normal);
FenCommentaire:=TGEFenCommentaire.Create(Application);
with FenCommentaire do begin monNumero:=NumFig;
Caption:=TableDesFigures[NumFig].NomFigure+PhraseDeNumero(phrCommentaire);
Top:=0;Left:=0;
borderIcons:=[bisystemMenu];
Caption:=TableDesFigures[NumFig].NomFigure+PhraseDeNumero(phrCommentaire);
copieTexte:=strnew(Commentaire);
encombrementTexteG(copieTexte,yHaut,yBas,xLong);
paintBox1.left:=16;paintBox1.top:=8;
paintBox1.width:=xlong+2;paintBox1.height:=yBas-yHaut+8;
width:=450;
if paintBox1.height<280 then clientHeight:=paintBox1.height+28 else height:=308;
if paintBox1.width<280 then clientWidth:=318
else if paintbox1.width>748 then clientWidth:=788 else clientWidth:=paintBox1.width+38;
codeFenetreAnnexe:=cf_geAffCom;
handleFenetreAnnexe:=handle;
installeFenetreAnnexe(numeroFig,handle);Show;
end;end;end;
{-----------------------------------------------------------------}
procedure fermeFenCommentaire;
begin if fenCommentaire=nil then exit;cacheFiche(fenCommentaire);
FenCommentaire.free;fenCommentaire:=nil;end;
{-----------------------------------------------------------------}
procedure focusFenCommentaire;
begin if fenCommentaire<>nil then FenCommentaire.show;end;
{-----------------------------------------------------------------}
procedure TGEFenCommentaire.FormCloseQuery(Sender: TObject;var CanClose: Boolean);
begin with GPtableDesVariablesPartagees^ do begin
canClose:=fermetureParFenetreMere;strdispose(copieTexte);
if not fermetureParFenetreMere then demandeFermetureFenetreAnnexe(handle);
end;end;
{-----------------------------------------------------------------}
procedure TGEFenCommentaire.PaintBox1Paint(Sender: TObject);
begin with paintBox1.canvas do begin
brush.color:=clWhite;brush.style:=bsSolid;
pen.color:=clWhite;
rectangle(0,0,paintBox1.width,paintBox1.Height);
setTexteCoul(SurfaceDe(handle),NoirFR);SetFontTailleEtType(TailleNormale,Normal);
setSaveDCautorise(false);
expformTexte(SurfaceDe(handle),copieTexte,0,(5-yHaut)/haut);
setSaveDCautorise(true);
SetFontTailleEtType(TailleNormale,Normal);end;end;
{-----------------------------------------------------------------}

initialization
FenCommentaire:=NIL;end.


 