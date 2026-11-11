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
unit GPfenMer;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface

uses
  LCLIntf, LCLType, LMessages, SysUtils, Classes, Graphics, Controls,
  Forms, Dialogs, GCconst, GPconst, baseType, BaseProc, fenExpr, GPType,
  GPDesFig, GPexeTex, GPtrimen, GPRaPour, GPstyle, GPdialog, GPfenRap, GPFenCom,
  GPEdit, GPexeclig, GPtabVal, GPValFon, ExtCtrls, GPEditCom, PrintersDlgs, Types, WinCompat;

const NbTimerMax=100;

type
  TFenetreMereDLL = class(TForm)
    SaveHTML: TSaveDialog;
    PrinterSetupDialog1: TPrinterSetupDialog;
    procedure WMFenetreDLL(var message: Tmessage);message Wm_user+wm_fenetreDLL;
    procedure WMFermeFenetreAnnexe(var message: Tmessage);message Wm_user+wm_fermeFenetreAnnexe;
    procedure WMmontreFenetreAnnexe(var message: Tmessage);message Wm_user+wm_montreFenetreAnnexe;
    procedure WMFermeFenetreExpression(var message: Tmessage);message Wm_user+wm_fermeFenetreExpression;
    procedure WMTimer(var Message: TMessage); message WM_TIMER;
    {procedure FormPaint(Sender: TObject);}
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  timerEnCours:array[1..NbTimerMax] of longint;
  compteur:array[1..NumeroFigMax] of integer;
  procedure demarreTimer(numero,delaiTemps:longint);
  procedure arreteTimer(numero:longint);
  procedure arreteTousLesTimers;
  procedure initTimers;
  end;

var FenetreMereDLL: TFenetreMereDLL;

procedure fermeFenetreAnnexe;
procedure GPconfigureImprimante;export;
function largeurCombo(reponse:string):integer;export;
procedure termineGPFenMer;export;

implementation
{$R *.lfm}
{les messages de type wm_user+wm_fenetreDLL doivent contenir
 dans lParamHi le numéro de la figure concernée et dans LparamLo
un code permettant de connaître l'action à exécuter en retour
Les codes seront implantés dans GincH}
uses GPFenFig;

procedure TFenetreMereDLL.DemarreTimer(numero,delaiTemps:longint);
var i:byte;
begin i:=0;
repeat inc(i) until timerEnCours[i]=0;timerEnCours[i]:=numero;
setTimer(handle,numero,delaiTemps,nil);end;
{-----------------------------------------------------------------}
procedure TFenetreMereDLL.ArreteTimer(numero:longint);
var i:byte;
begin i:=0;repeat inc(i) until (i>NbTimerMax)or(timerEnCours[i]=numero);
if i>NbTimerMax then exit;timerEnCours[i]:=0;killTimer(handle,numero);end;
{-----------------------------------------------------------------}
procedure TFenetreMereDLL.ArreteTousLesTimers;
var i:byte;
begin for i:=1 to NbTimerMax do if timerEnCours[i]<>0 then begin 
killTimer(handle,timerEnCours[i]);timerEnCours[i]:=0;end;end;
{-----------------------------------------------------------------}
procedure TFenetreMereDLL.InitTimers;
var i:byte;
begin for i:=1 to NbTimerMax do timerEnCours[i]:=0;end;
{-----------------------------------------------------------------}
procedure TFenetreMereDLL.WMFenetreDLL(var message:Tmessage);
var numFig,codeAppel:integer;
begin with message do begin numFig:=LparamHi;codeAppel:=LparamLo;end;
{info ('Fig '+chaine(numFig)+' code '+chaine(codeAppel),'recu Fenetre DLL');}
case codeAppel of
	id_executionDifferee:if tableDesFigures[numFig]<>nil then
  	with tableDesFigures[numFig]^ do begin compteur[numFig]:=10;
    demarreTimer(message.Lparam,100);
  	end;
  id_controlePeintureControle:if tableDesFigures[numFig]<>nil then
  	with tableDesFigures[numFig]^ do if not figureDeGeoplace
    and not fenetreControlePasseeParPaint and(fenetre=fenetreControle) then
      demarreTimer(message.Lparam,100);
  id_importationAintegrer:;
  end;
end;
{-----------------------------------------------------------------}
procedure fermeFenetreAnnexe;
begin with tableDesVariablesPartagees^ do begin
if codeFenetreAnnexe=0 then exit;
fermetureParFenetreMere:=true;
case codeFenetreAnnexe of
	cf_gpdialog:fermeFenetreDialogue;
	cf_gprapour:fermeFenetreRappelPour;
	cf_gprappels:fermeFenetreRappels;
	cf_gpstyle:fermeFenetreStyle;
	cf_gpTriMen:fermeBoiteFiltreMenu;
	cf_gpedit:fermeFenetreEditeur;
	cf_gpAffCom:fermeFenCommentaire;
  cf_gpTabVal:fermeFenetreTableauDeValeurs;
  cf_gpValFon:fermeFenetreValFon;
	cf_gpEditCom:FermeFenetreEditeurCommentaire;
	end;
fermetureParFenetreMere:=false;
codeFenetreAnnexe:=0;
end;end;
{-----------------------------------------------------------------}
procedure TFenetreMereDLL.WMfermeFenetreAnnexe(var message:Tmessage);
begin with tableDesVariablesPartagees^ do begin
if message.wparam=wParamDemandeParFenetreAnnexe then
  with tableDesFigures[numFigProprietaireDialogue]^ do begin
  if onGardeUneFenetreDelphiVisible and(fenetreDelphiVisible<>0) then
    LCLIntf.setActiveWindow(fenetreDelphiVisible) else
  if not figureDeGeoplace then montrePageHTMLSelonFig(numFigProprietaireDialogue);
  fermeFenetreAnnexe;
  rattacheRappelsDetaches;{portage : boîte des rappels gardée pendant une modification}
  if not onGardeUneFenetreDelphiVisible then
  	if not figureDeGeoplace then postMessage(fenetreCourrier,wm_user+wm_ActiverLaFigure,0,0);
  exit;end;
fermeFenetreAnnexe;
fermeRappelsDetaches;{portage}
end;end;
{-----------------------------------------------------------------}
procedure TFenetreMereDLL.WMfermeFenetreExpression(var message:Tmessage);
begin with tableDesVariablesPartagees^ do begin fermetureParFenetreMere:=true;
fermeFenetreExpression;fermetureParFenetreMere:=false;
WMmontreFenetreAnnexe(message);
end;end;
{-----------------------------------------------------------------}
procedure TFenetreMereDLL.WMmontreFenetreAnnexe(var message:Tmessage);
begin with tableDesVariablesPartagees^ do begin
case codeFenetreAnnexe of
	cf_gpdialog:focusFenetreDialogue;
	cf_gprapour:focusFenetreRappelPour;
	cf_gprappels:focusFenetreRappels;
	cf_gpstyle:focusFenetreStyle;
	cf_gpTriMen:focusBoiteFiltreMenu;
	cf_gpedit:focusFenetreEditeur;
	cf_gpAffCom:focusFenCommentaire;
  cf_gpTabVal:focusFenetreDuTableauDeValeurs;
  cf_gpvalFon:focusFenetreValFon;
	cf_gpEditCom:focusFenetreEditeurCommentaire;
end;
end;end;
{-----------------------------------------------------------------}
procedure TFenetreMereDLL.WMTimer(var Message: TMessage);
var numFig,codeAppel:integer;
begin with message do begin numFig:=WparamHi;codeAppel:=WparamLo;end;
  case codeAppel of
    id_executionDifferee:if tableDesFigures[numFig]<>nil then
  	with tableDesFigures[numFig]^ do begin if compteur[numFig]>0 then
    if not figureDeGeoplace and(fenetre=fenetreControle)
    	and not fenetreControlePasseeParPaint and(compteur[numFig]=1)
      then compteur[numFig]:=2;{on retarde l'exécution}
    dec(compteur[numFig]);
    if compteur[numFig]=0 then executeParagrapheAexecutionDifferee(numFig);
    if compteur[numFig]<1 then arreteTimer(message.wParam);
  	end;
  id_controlePeintureControle:if tableDesFigures[numFig]<>nil then
  	with tableDesFigures[numFig]^ do if not figureDeGeoplace
    and (fenetre=fenetreControle) then begin
    if not fenetreControlePasseeParPaint then metAjourFenetre(tableDesFigures[numFig])
      else arreteTimer(message.wParam);
    end;
  	end;
end;
{-----------------------------------------------------------------}

{procedure TFenetreMereDLL.FormPaint(Sender: TObject);
begin with tableDesVariablesPartagees^ do begin
if bitmapAimprimerCopier<>nil then canvas.Draw(0,0,bitmapAimprimerCopier);
end;end;
{-----------------------------------------------------------------}
procedure GPconfigureImprimante;
begin fenetreMereDll.printerSetupDialog1.execute;GPmetAjourPrinter;end;
{-----------------------------------------------------------------}
function largeurCombo(reponse:string):integer;
var la,laMax:integer;bout:string;
begin with fenetreMereDll.canvas do begin laMax:=0;
while pos(';',reponse)>0 do begin 
  la:=round(textWidth(copy(reponse,1,pos(';',reponse)-1))/7.5){voir lminCombo de GPdialog};
  if la>laMax then laMax:=la;
  delete(reponse,1,pos(';',reponse));
  end;
la:=round(textWidth(reponse)/7.5);if la>laMax then laMax:=la;
if round(textwidth('bonjour madame')/7.5)<15 then
	laMax:=round(1.08*laMax);{canvas pas en êtat ?}
result:=laMax+1;
end;end;
{-----------------------------------------------------------------}
procedure termineGPFenMer;
begin
fenetreMereDLL.arreteTousLesTimers;
fenetreMereDLL.Free;
end;

initialization
{portage : l'original crée cette fenêtre à l'initialisation de l'unité, avant Application.Initialize.
 L'interface Qt le tolère, pas celle de Windows (la classe de fenêtre de la LCL n'y est pas encore
 enregistrée) : sous Windows, l'interface est initialisée d'abord. La création reste ici, et non
 après Application.Initialize : déplacée, elle change l'ordre des allocations de mémoire, donc
 les restes de mémoire recopiés dans certains objets, et le relevé (tests/LISEZMOI.md).}
{$ifdef windows}if not (AppInitialized in Application.Flags) then Application.Initialize;{$endif}
fenetreMereDLL:=TfenetreMereDLL.create(nil);
TableDesVariablesPartagees.fenetreMereDeGP32:=fenetreMereDLL.handle;
fenetreMereDLL.initTimers;
finalization
termineGPFenMer;
end.
