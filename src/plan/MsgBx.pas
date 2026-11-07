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
{version du 16-01-2002}
unit MsgBx;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface

uses
  LCLIntf, LCLType, LMessages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls,BaseType,BaseProc,Arbana,Destext,Desexp,fenExpr, Types, WinCompat, SurfaceDessin;

type
  TNotreMsgBox = class(TForm)
    Bouton1: TButton;
    Bouton2: TButton;
    Bouton3: TButton;
    Bouton4: TButton;
    Bouton5: TButton;
    procedure FormPaint(Sender: TObject);
    procedure Bouton1Click(Sender: TObject);
    procedure Bouton2Click(Sender: TObject);
    procedure Bouton3Click(Sender: TObject);
    procedure Bouton4Click(Sender: TObject);
    procedure Bouton5Click(Sender: TObject);

  private
    { Déclarations privées}
  public
    { Déclarations publiques}
    NbBoutons:integer;
    texte:Pchar;
    PosDansTexte:Pchar;
    ht,vt:real;
    enHaut,enBas,aDroite,aGauche:boolean;
    function bouton(num:integer):Tbutton;
  end;

var alerteEnCours:boolean;

Function GPalerte(TexteAafficher:Pchar;Titre,texteBoutons:string):smallint;export;
Function Alerte(TexteAafficher,Titre,Boutons:PChar):smallint;stdcall;
function GPalerteEnCours:boolean;export;

implementation
{$R *.lfm}

const NbBoutonsMax=5;
{-----------------------------------------------------------------}
function GPalerteEnCours:boolean;export;
begin result:=alerteEnCours;end;
{-----------------------------------------------------------------}
Function GPalerte(TexteAafficher:Pchar;Titre,texteBoutons:string):smallint;
var NomBtn:string;Btn:TButton;
    i,LargeurTotaleDesBoutons,Audessus,Audessous,Longueur,x,xbtn,ybtn:integer;
    rectangleTotal:Trect;
    mb:TNotreMsgBox;
begin result:=1;
{messageBoxEx(0,'texte à afficher','titre',mb_ok or mb_taskModal,Lang_French);exit;}
 getWindowRect(getDesktopWindow,rectangleTotal);
 LargeurTotaleDesBoutons:=4;
 mb:=TNotreMsgBox.Create(nil);
 with mb do begin
 enHaut:=false;enBas:=false;aDroite:=false;aGauche:=false;
 Caption:=Titre;
 getMem(texte,2000);
 strcopy(texte,texteAafficher);
 PosDansTexte:=texte;
 BorderIcons:=[];
 NbBoutons:=0;
 i:= pos(',en haut',texteBoutons);
 if i>0 then begin enHaut:=true;delete(texteBoutons,i,length(',en haut'));end;
 i:= pos(',en bas',texteBoutons);
 if i>0 then begin enBas:=true;delete(texteBoutons,i,length(',en bas'));end;
 i:= pos(',à gauche',texteBoutons);
 if i>0 then begin aGauche:=true;delete(texteBoutons,i,length(',à gauche'));end;
 i:= pos(',à droite',texteBoutons);
 if i>0 then begin aDroite:=true;delete(texteBoutons,i,length(',à droite'));end;
 Repeat {Remplit le tableau des boutons à afficher}
  inc(NbBoutons);
  i:= pos(',',texteBoutons);
  if i=0 then begin NomBtn:=texteBoutons;texteBoutons:='';end
  else begin NomBtn:=Copy(texteBoutons,1,i-1);Delete(texteBoutons,1,i);end;
  Btn:=Bouton(NbBoutons);
  If Btn=NIL then begin result:=-1;mb.free;EXIT;end;
  Btn.caption:=nomBtn;
  Btn.ClientWidth:=(length(nomBtn)+2)*larg;
  LargeurTotaleDesBoutons:=LargeurTotaleDesBoutons+Btn.Width+4;
 until texteBoutons='';
SetFontTailleEtType(tailleNormale,normal);
 EncombrementTexteG(PosDansTexte,Audessus,Audessous,Longueur);
 posDansTexte:=texte;
 if longueur<round(Length(caption)*6.4) then longueur:=round(Length(caption)*6.4);
 Longueur:=Longueur+8;
 If LargeurTotaleDesBoutons>Longueur then
 begin xbtn:=4;x:=round((LargeurTotaleDesBoutons-Longueur)/2);
  ClientWidth:=LargeurTotaleDesBoutons+4;end
 else begin xbtn:=round((Longueur-LargeurTotaleDesBoutons)/2);
  x:=4;ClientWidth:=Longueur;end;
 For i:=1 to NbBoutons do with bouton(i) do begin
 	left:=xbtn;xbtn:=xbtn+width+4;
   Top:=Audessous-Audessus+8;visible:=true;end;
 For i:=NbBoutons+1 to NbBoutonsMax do bouton(i).visible:=false;
 ClientHeight:= bouton(1).Top+bouton(1).height;
 ht:=x/larg;vt:=-Audessus/haut;
 {position de la boite}
 left:=round((rectangleTotal.left+rectangleTotal.right-width)/2);
 top:=round((rectangleTotal.top+rectangleTotal.bottom-height)/2);
if enHaut then begin
  top:=round((1.6*rectangleTotal.top+0.4*rectangleTotal.bottom-height)/2);
 	if top<40 then top:=40;
  end;
if enBas then begin
  top:=round((0.4*rectangleTotal.top+1.6*rectangleTotal.bottom-height)/2);
 	if top>rectangleTotal.bottom-height-20 then top:=rectangleTotal.bottom-height-20;
  end;
if aGauche then begin
  left:=round((1.6*rectangleTotal.left+0.4*rectangleTotal.right-width)/2);
 	if left<20 then left:=20;
  end;
if aDroite then begin
  left:=round((0.4*rectangleTotal.left+1.6*rectangleTotal.right-width)/2);
 	if left>rectangleTotal.right-width-20 then left:=rectangleTotal.right-width-20;
  end;
result:=ShowModal;
freeMem(texte);//,2000);
mb.Free;
end;end;
{-----------------------------------------------------------------}
Function Alerte(TexteAafficher,Titre,Boutons:PChar):smallint;stdcall;
begin result:=GPalerte(TexteAafficher,strpas(titre),strpas(boutons));end;
{-----------------------------------------------------------------}
Function TNotreMsgBox.Bouton(Num:integer):TButton;
begin case num of
  1:result:=Bouton1;     2:result:=Bouton2;
  3:result:=Bouton3;     4:result:=Bouton4;
  5:result:=Bouton5;     else result:=nil;  end;end;
{-----------------------------------------------------------------}
procedure TNotreMsgBox.FormPaint(Sender: TObject);
begin SetTexteCoul(SurfaceDe(Canvas.handle),noirFR);
SelectFontTailleEtType(SurfaceDe(Canvas.handle),tailleNormale,normal);
expformTexteColExpColTxtTypExpTypTxtTaille(SurfaceDe(Canvas.handle),PosDansTexte,ht,vt,noirFR,noirFR,gras,normal,TailleNormale);end;
//ExpFormTexte(Canvas.handle,PosDansTexte,ht,vt);end;
{-----------------------------------------------------------------}
procedure TNotreMsgBox.Bouton1Click(Sender: TObject);
begin ModalResult:=1;end;
procedure TNotreMsgBox.Bouton2Click(Sender: TObject);
begin ModalResult:=2;end;
procedure TNotreMsgBox.Bouton3Click(Sender: TObject);
begin ModalResult:=3;end;
procedure TNotreMsgBox.Bouton4Click(Sender: TObject);
begin ModalResult:=4;end;
procedure TNotreMsgBox.Bouton5Click(Sender: TObject);
begin ModalResult:=5;end;
{-----------------------------------------------------------------}
initialization
alerteEnCours:=false;end.
