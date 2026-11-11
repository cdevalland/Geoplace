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
{version du 20-02-2002}
unit GEfenMer;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface

uses
  LCLIntf, LCLType, LMessages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,GEatome,
  gcconst,Geconst,basetype,BaseProc,GEtype,GPGEimpor,GEexeTex,GEpremob,GEtrimen,
  GERaPour,GEstyle,GEdialog,GEfenRap,GEFenCom,GEEdit,GEExecLig,GEtabVal,GEvalFon,
  GEEditCom, Types, WinCompat;

const NbTimerMax=100;

type
  TGEFenetreMereDLL = class(TForm)
    procedure WMFenetreDLL(var message: Tmessage);message Wm_user+wm_fenetreDLL;
    procedure WMFermeFenetreAnnexe(var message: Tmessage);message Wm_user+wm_fermeFenetreAnnexe;
    procedure WMmontreFenetreAnnexe(var message: Tmessage);message Wm_user+wm_montreFenetreAnnexe;
    procedure WMTimer(var Message: TMessage); message WM_TIMER;
    procedure WMdemandeDeValeurs(var message:Tmessage);message wm_user+wm_demandeDeValeurs;
    procedure WMappliqueLangue(var message:Tmessage);message wm_user+wm_appliqueLangue;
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

procedure fermeFenetreAnnexe;

var FenetreMereDLL: TGEFenetreMereDLL;

implementation
{$R *.lfm}
{les messages de type wm_user+wm_fenetreDLL doivent contenir
 dans lParamHi le numéro de la figure concernée et dans LparamLo
un code permettant de connaître l'action à exécuter en retour
Les codes seront implantés dans GincH}

procedure TGEFenetreMereDLL.DemarreTimer(numero,delaiTemps:longint);
var i:byte;
begin i:=0;
repeat inc(i) until timerEnCours[i]=0;timerEnCours[i]:=numero;
setTimer(handle,numero,delaiTemps,nil);end;
{-----------------------------------------------------------------}
procedure TGEFenetreMereDLL.ArreteTimer(numero:longint);
var i:byte;
begin i:=0;repeat inc(i) until (i>NbTimerMax)or(timerEnCours[i]=numero);
if i>NbTimerMax then exit;timerEnCours[i]:=0;killTimer(handle,numero);end;
{-----------------------------------------------------------------}
procedure TGEFenetreMereDLL.ArreteTousLesTimers;
var i:byte;
begin for i:=1 to NbTimerMax do if timerEnCours[i]<>0 then begin
killTimer(handle,timerEnCours[i]);timerEnCours[i]:=0;end;end;
{-----------------------------------------------------------------}
procedure TGEFenetreMereDLL.InitTimers;
var i:byte;
begin for i:=1 to NbTimerMax do timerEnCours[i]:=0;end;
{-----------------------------------------------------------------}
procedure TGEFenetreMereDLL.WMFenetreDLL(var message:Tmessage);
var numFig,codeAppel:integer;
begin with message do begin numFig:=LparamHi;codeAppel:=LparamLo;end;
{info ('Fig '+chaine(numFig)+' code '+chaine(codeAppel),'recu Fenetre DLL');}
case codeAppel of
	id_executionDifferee:if tableDesFigures[numFig]<>nil then
  	with tableDesFigures[numFig]^ do begin compteur[numFig]:=10;
    demarreTimer(message.Lparam,100);
  	end;
  end;
end;
{-----------------------------------------------------------------}
procedure fermeFenetreAnnexe;
begin with GPtableDesVariablesPartagees^ do begin
if codeFenetreAnnexe=0 then exit;
fermetureParFenetreMere:=true;
case codeFenetreAnnexe of
	cf_gedialog:fermeFenetreDialogue;
	cf_gerapour:fermeFenetreRappelPour;
	cf_gerappels:fermeFenetreRappels;
	cf_gestyle:fermeFenetreStyle;
	cf_geTriMen:fermeBoiteFiltreMenu;
	cf_geedit:fermeFenetreEditeur;
	cf_geAffCom:fermeFenCommentaire;
  cf_geTabVal:fermeFenetreTableauDeValeurs;
  cf_geValFon:fermeFenetreValFon;
	cf_geEditCom:FermeFenetreEditeurCommentaire;
end;
fermetureParFenetreMere:=false;
codeFenetreAnnexe:=0;
end;end;
{-----------------------------------------------------------------}
procedure TGEFenetreMereDLL.WMfermeFenetreAnnexe(var message:Tmessage);
begin with GPtableDesVariablesPartagees^ do begin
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
procedure TGEFenetreMereDLL.WMmontreFenetreAnnexe(var message:Tmessage);
begin with GPtableDesVariablesPartagees^ do begin
case codeFenetreAnnexe of
	cf_gedialog:focusFenetreDialogue;
	cf_gerapour:focusFenetreRappelPour;
	cf_gerappels:focusFenetreRappels;
	cf_gestyle:focusFenetreStyle;
	cf_geTriMen:focusBoiteFiltreMenu;
	cf_geedit:focusFenetreEditeur;
	cf_geAffCom:focusFenCommentaire;
  cf_geTabVal:focusFenetreDuTableauDeValeurs;
  cf_gevalFon:focusFenetreValFon;
	cf_geEditCom:focusFenetreEditeurCommentaire;
	end;
end;end;
{-----------------------------------------------------------------}
procedure TGEFenetreMereDLL.WMTimer(var Message: TMessage);
var numFig,codeAppel:integer;
begin with message do begin numFig:=WparamHi;codeAppel:=WparamLo;end;
  case codeAppel of
    id_executionDifferee:if tableDesFigures[numFig]<>nil then
  	with tableDesFigures[numFig]^ do begin {if compteur[numFig]>0 then
    if not figureDeGeoplace and(fenetre=fenetreControle)
    	and not fenetreControlePasseeParPaint and(compteur[numFig]=1)
      then compteur[numFig]:=2;{on retarde l'exécution}
    dec(compteur[numFig]);
    if compteur[numFig]=0 then executeParagrapheAexecutionDifferee(numFig);
    if compteur[numFig]<1 then arreteTimer(message.wParam);
  	end;
  	end;
end;
{-----------------------------------------------------------------}
procedure TGEFenetreMereDLL.WMdemandeDeValeurs(var message:Tmessage);
begin GErepondAdemandeDeValeurs;end;
{-----------------------------------------------------------------}
procedure TGEFenetreMereDLL.WMappliqueLangue(var message:Tmessage);
begin GEappliqueLangue(message.lparam);end;
{-----------------------------------------------------------------}
var i:byte;
initialization
{portage : voir GPfenMer}
{$ifdef windows}if not (AppInitialized in Application.Flags) then Application.Initialize;{$endif}
fenetreMereDLL:=TGEFenetreMereDLL.create(nil);
GPtableDesVariablesPartagees.fenetreMereDeGE32:=fenetreMereDLL.Handle;
fenetreMereDLL.initTimers;
finalization
fenetreMereDLL.arreteTousLesTimers;
GPtableDesVariablesPartagees.fenetreMereDeGE32:=0;
fenetreMereDLL.Free;
end.
