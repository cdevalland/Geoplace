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
unit GPFenFig;
{La fenetre de la figure peut être dans la DLL ou hors de la DLL.
Si elle est dans la DLL, c'est cette unit avec sa fenêtre qui sert.}
interface
uses Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
	 Dialogs,ExtCtrls, StdCtrls, Menus,msgBx,
   GCconst,GPconst,baseType,baseProc,fenExpr,GPType,GPPoste,GPDesfig,GPdialog,GPexecom,
   GPPremob,GPmenu,GPSouris,GPexecLig,GPstyle,GPtriMen,GPRaPour,
   GPFenRap,GPFenCom,GPEdit,GPpreDes;

type
	TGPFen = class(TForm)
		procedure FormMouseDown(Sender:TObject;Button:TMouseButton;Shift:TShiftState;X,Y:Integer);
		procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X,Y: Integer);
		procedure FormMouseUp(Sender: TObject; Button: TMouseButton;Shift: TShiftState; X, Y: Integer);
		procedure FormPaint(Sender: TObject);
		procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
		procedure FormKeyPress(Sender: TObject; var Key: Char);
		procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
		procedure WMActivate(var Message: TWMActivate); message WM_ACTIVATE;
    procedure WMDesactivee(var Message: TMessage); message WM_user+WM_desactivee;
		procedure WMCommand(var Message: TMessage); message WM_COMMAND;
		procedure FormDblClick(Sender: TObject);
		procedure WMTimer(var Message: TMessage); message WM_TIMER;
		procedure WMimportationAintegrer(var message: Tmessage);message Wm_user+wm_importationAintegrer;
    procedure WMActiverLaFigure(var message: Tmessage);message Wm_user+wm_ActiverLaFigure;
	private
    ignorerLeProchainMouseDown:boolean;{à cause d'un message envoyé à l'occasion du double clic
    qui parasite le remplissage de la boite de dialogue}
		procedure traiteMessage;
	public
    messageEnCours:tmessage;
		Numero:integer;
		InitialisationString:string;
    FenetreParentAussi:hwnd;
    RparentUtilise,{position supposée de la fenetre externe}
    RparentLu:Trect;{position effective détectée}
    compteur:integer;{pour envoyer un message au contrôle, mais pas tout de suite}
    nePasReagirAdeactivate:boolean;
    end;

var
	TabGPFenFig:Array[0..NumeroFigMax]of TGPFen;{une telle fenêtre par figure}
  {mis à true à l'exécution de la phrase
  Activer la figure pour pouvoir en activer plusieurs à la fois}

  procedure GPMontreFenetreDelphi(numFig:integer);
  procedure cacheFenetreDelphi(numFig:integer);

implementation
{$R *.DFM}

var cachageParDialogueEnCours:boolean;
{ce booléen a pour but que lorsque la fenêtre delphi est désactivée
du fait d'une boite de dialogue, elle ne soit pas cachée}
var onSaccroche:boolean;
{ce booleen provisoire a pour but de faciliter le basculement
entre une fenêtre delphi accrochée à celle du contrôle
et une fenêtre delphi simplement posée dessus.}

procedure TGPFen.traiteMessage;
begin TraiteMessageGPparNumero(numero,messageEnCours);end;
{-----------------------------------------------------------------}
procedure TGPFen.WMCommand(var Message: TMessage);
begin traiteMessageGPparNumero(Numero,Message);end;
{-----------------------------------------------------------------}
procedure TGPFen.WMDesactivee(var Message: TMessage);
begin cacheFenetreDelphi(numero);end;
{-----------------------------------------------------------------}
procedure TGPFen.WMActivate(var Message: TWMActivate);
{il semble qu'il y ait un bug dans Delphi: l'événement Activate n'est pas
 bien géré, c'est pourquoi le message est traité directement ici}
begin with tableDesVariablesPartagees^,tableDesFigures[Numero]^ do begin
If (Message.Active= WA_INACTIVE) then begin if not nePasReagirAdeactivate then begin
	if not infoObjEnCours and not messageBoxAppele then begin if figureModifiee then
  PostMessage(FenetreParentAussi,WM_KEYUP,BasePourKeyUp+1,0);{actualiser le texte}
   if onGardeUneFenetreDelphiVisible then invalidate
   else postMessage(handle,wm_user+wm_desactivee,0,0);
    {cacheFenetreDelphi(Numero);}end
end;end else begin if onGardeUneFenetreDelphiVisible
	and(handle=fenetreDelphiVisible) then repaint;end;
inherited;
end;end;
{-----------------------------------------------------------------}
procedure TGPFen.FormMouseDown(Sender:TObject;Button:TMouseButton;Shift:TShiftState; X, Y: Integer);
begin if not Active then Activate;
with messageEnCours do begin case button of MbLeft:msg:=WM_LBUTTONDOWN;
	 MbRight:msg:=WM_RBUTTONDOWN;  end;
 LParamLo:=Word(X);LParamHi:=Word(Y);end;
if [ssCtrl,ssShift] <= Shift then begin GPInputBoxExecuteLigne(Numero);exit;end;
 {entrée d'une ligne à exécuter}
if [ssAlt,ssShift] <= Shift then begin SendMessage(FenetreParentAussi,WM_KEYUP,2*BasePourKeyUp,0);exit;end;
 {affichage de la version par le contrôle; cf KeyUp du contrôle}
if [ssShift]<=Shift then begin GPafficheMenu(numero);exit;end;
if ignorerLeProchainMouseDown then begin ignorerLeProchainMouseDown:=false;exit;end;
traiteMessage;end;
{-----------------------------------------------------------------}
procedure TGPFen.FormMouseMove(Sender:TObject;Shift:TShiftState;X,Y: Integer);
begin if not Active then EXIT;
if (ssLeft in Shift)or(ssRight in Shift) then with messageEnCours do
	begin msg:=WM_MOUSEMOVE;LParamLo:=Word(X);LParamHi:=Word(Y);TraiteMessage;end;end;
{-----------------------------------------------------------------}
procedure TGPFen.FormMouseUp(Sender: TObject; Button: TMouseButton;
	Shift: TShiftState; X, Y: Integer);
begin with messageEnCours do begin
	case button of MbLeft:msg:=WM_LBUTTONUP; MbRight:msg:=WM_RBUTTONUP;   end;
 LParamLo:=Word(X);LParamHi:=Word(Y);
TraiteMessage;end;end;
{-----------------------------------------------------------------}
procedure TGPFen.FormPaint(Sender: TObject);
begin RepeintFigureGPparNumero(Numero,Canvas.Handle);end;
{-----------------------------------------------------------------}
procedure TGPFen.FormKeyDown(Sender:TObject;var Key:Word;Shift:TShiftState);
begin with messageEnCours do begin msg:=WM_KEYDOWN;WParam:=Key;end;
TraiteMessage;end;
{-----------------------------------------------------------------}
procedure TGPFen.FormKeyPress(Sender:TObject;var Key:Char);
begin with messageEnCours do begin msg:=WM_CHAR;WParam:=Ord(Key);end;
TraiteMessage;end;
{-----------------------------------------------------------------}
procedure TGPFen.FormKeyUp(Sender:TObject;var Key:Word;Shift:TShiftState);
begin with messageEnCours do begin msg:=WM_KEYUP;WParam:=Key;end;
TraiteMessage;end;
{-----------------------------------------------------------------}
procedure TGPFen.FormDblClick(Sender: TObject);
begin ignorerLeProchainMouseDown:=true;GPafficheMenu(numero);end;
{-----------------------------------------------------------------}
procedure TGPFen.WMTimer(var Message: TMessage);
begin if message.wParam<>timer_wmSize then TraiteMessageGPParNumero(Numero,Message);end;
{-----------------------------------------------------------------}
procedure TGPFen.WMimportationAintegrer(var message:Tmessage);
begin importeMouvement(TableDesFigures[numero]);end;
{-----------------------------------------------------------------}
procedure TGPFen.WMActiverLaFigure(var message:Tmessage);
begin GPmontreFenetreDelphi(numero);end;
{-----------------------------------------------------------------}
procedure cacheFenetreDelphi(numFig:integer);
begin with TabGPFenFig[numFig],TableDesFigures[numFig]^ do begin
fenetre:=fenetreControle;nePasReagirAdeactivate:=true;hide;end;end;
{-----------------------------------------------------------------}
procedure GPmontreFenetreDelphi(numFig:integer);
begin with TabGPFenFig[numFig],TableDesFigures[numFig]^ do begin
with tableDesVariablesPartagees^ do if fenetreAnnexeOuverte
	and(handleFenetreFigure=handle)
  then begin montreFenetreAnnexe(handle);exit;end;
if fenetrePageHTML=0 then fenetrePageHTML:=fenetreParent(fenetreControle);  
nePasReagirAdeactivate:=true;
windows.GetWindowRect(FenetreParentAussi,RParentUtilise);
width:=RParentUtilise.Right-RParentUtilise.left;
height:=RParentUtilise.bottom-RParentUtilise.top;
fenetre:=handle;
if onSaccroche then begin {on s'accroche à la fenêtre du contrôle}
	windows.setParent(handle,0);{cette instruction est là parce que sinon,
  par la suite, à partir de la deuxième activation, la fenêtre est décalée vers la droite}
  left:=0;top:=0;
	windows.setParent(handle,fenetreParentAussi);
end else begin {si on ne s'accroche pas}
	left:=RparentUtilise.Left;top:=RparentUtilise.top;end;
ignorerLeProchainMouseDown:=false;
show;
metAjourFenetre(TableDesFigures[numFig]);
tableDesVariablesPartagees^.remplaceFenetreDelphiVisible(handle);
nePasReagirAdeactivate:=false;
end;end;
{-----------------------------------------------------------------}
var i:byte;
initialization
for i:=1 to NumeroFigMax do TabGPFenFig[i]:=NIL;
cachageParDialogueEnCours:=false;
onSaccroche:=true;
end.
