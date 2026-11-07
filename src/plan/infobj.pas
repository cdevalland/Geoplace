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
{version du 11-01-2001}
unit infobj;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface

uses
  LCLIntf, LCLType, LMessages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  BaseType,BaseProc,Arbana,Destext,Desexp,fenExpr, Types, WinCompat, SurfaceDessin;

type
  TInfoObj = class(TForm)
    procedure FormPaint(Sender: TObject);
  private
    { Déclarations privées}
    chaineAafficher:string;
    Audessus,Audessous,longueur,xt,vt:integer;
    OkSyntax:boolean;
    rectangleTotal:Trect;
    possibleAdroite,possibleAgauche,possibleAudessus,possibleAuDessous:boolean;
  public
    { Déclarations publiques}
  end;

procedure afficheInfoObj(Xsouris,Ysouris:integer;texte:string);export;
procedure fermeInfoObj;export;


implementation

{$R *.lfm}
var InfoObj: TInfoObj;
{-----------------------------------------------------------------}
procedure TInfoObj.FormPaint(Sender: TObject);
var ColTexte:integer;TypExp,TypTexte:FontType;
begin
ColTexte:=bleuCR;TypExp:=gras;TypTexte:=normal;
ExpFormColExpColTxtTypExpTypTxtTaille(SurfaceDe(canvas.handle),chaineAafficher,
4/larg,(4-Audessus)/haut,colTexte,ColTexte,TypExp,TypTexte,tailleNormale);
DessineSegment(SurfaceDe(canvas.handle),0,clientheight-1,width,clientheight-1,1,noirFR);
DessineSegment(SurfaceDe(canvas.handle),clientwidth-1,0,clientwidth-1,clientheight,1,noirFR);
DessineSegment(SurfaceDe(canvas.handle),0,0,clientwidth,0,1,grisCR);
DessineSegment(SurfaceDe(canvas.handle),0,0,0,clientheight,1,grisCR);
end;
{-----------------------------------------------------------------}
procedure afficheInfoObj(Xsouris,Ysouris:integer;texte:string);
begin if infoObj=nil then infoObj:=TinfoObj.Create(application);
with infoObj do begin tableDesVariablesPartagees.infoObjEnCours:=true;
borderStyle:=bsnone;
chaineAafficher:=texte;
EncombrementExpG(chaineAafficher,Audessus,Audessous,Longueur,OkSyntax);
clientWidth:=Longueur+8;
clientHeight:=Audessous-Audessus+8;
getWindowRect(getDesktopWindow,rectangleTotal);
possibleAdroite:=Xsouris+8+width<rectangleTotal.right;
possibleAgauche:=Xsouris-4-width>rectangleTotal.left;
possibleAuDessous:=Ysouris+16+height<rectangleTotal.Bottom;
possibleAuDessus:=Ysouris-4-height>rectangleTotal.Top;
if possibleAdroite then left:=Xsouris+8
	else if possibleAgauche then left:=Xsouris-4-width
  else left:=round((rectangleTotal.left+rectangleTotal.right-width)/2);
if possibleAuDessous then top:=Ysouris+16
	else if possibleAudessus then top:=Ysouris-4-height
  else top:=round((rectangleTotal.top+rectangleTotal.bottom-height)/2);
if not possibleAdroite and not possibleAgauche and not possibleAudessus
	and not possibleAudessous then begin left:=20;top:=20;end;
show;
end;end;
{-----------------------------------------------------------------}
procedure fermeInfoObj;
begin if infoObj=nil then exit;infoObj.hide;infoObj.free;
tableDesVariablesPartagees.infoObjEnCours:=false;infoObj:=nil;end;
{-----------------------------------------------------------------}
initialization
infoObj:=nil;end.
