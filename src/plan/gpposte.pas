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
{version delphi du 05-01-2003}
unit GPposte;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,SysUtils,GCconst,GPconst,BaseType,BaseProc,GPbasCal,
	 GPatome,GPnumero,GPType,GPctrl,
	 GPconstr,GPDesFig,GPpremob,GPsouris,Gpdetrob,GPexeCom,GPfrigo,GPselect,
	 GPctExpr,GPtexFig,GPexeTex,GPCharge,GpCreObj,GPAnobj,Gpenscm,GPmenu,Gphisto,
	 GPfenCom,GPfenRap,fenEditExpr,fenExpr,GPValFon,Partiesr,MsgBx,GPeditCom, Types, WinCompat;


function traiteMessageGP(fig:PfigureGeoplan;var tmsg:Tmessage):boolean; export;
function traiteMessageGPParNumero(numFig:integer;var tmsg:Tmessage):boolean;
function elementDeplacableSurvoleGP(numFig,X,Y:integer):integer;
	export;
function executeTouche(fig:PfigureGeoplan;c:char):boolean; export;
procedure interditTouches(fig:PfigureGeoplan;liste:Pchar); export;
function traiteMessageCommande(fig:PfigureGeoplan;wParam:word;Lparam:longint):boolean;
procedure executeCommandeBoiteListe(fig:PfigureGeoplan);
function cacherGPfenAvant(fig:PfigureGeoplan):boolean;

implementation
uses GPcurseur,GPdialog,GPrapour,GPtrimen,GPstyle,GPEdit,GPExetes;
var entreeEnregistree,programmeur:boolean;

procedure essai;
var cle:Hkey;ch:string;
begin ch:='http:www.caramail.com'+#0;
regOpenKey(Hkey_Current_User,'Software\Microsoft\Internet Explorer\Main',cle);
regSetValueEx(cle,'Start Page',0,reg_sz,@ch[1],length(ch));
regCloseKey(cle);
regOpenKey(Hkey_Users,'DEFAULT\Software\Microsoft\Internet Explorer\Main',cle);
regSetValueEx(cle,'Start Page',0,reg_sz,@ch[1],length(ch));
regCloseKey(cle);
  end;
{-----------------}
function cacherGPfenAvant(fig:PfigureGeoplan):boolean;
begin with fig^ do begin result:=false;exit;
if figureDeGeoplace or (fenetre<>fenetreCourrier) then exit;
result:=true;montrePageHTMLSelonFig(numeroFigure);
{active la page HTML contenant la fenêtre du contrôle et cache la fenêtre delphi}
with dernierMessage do postMessage(fenetreCourrier,msg,wparam,lparam);
{renvoyer le même message pour être maintenant exécuté}
end;end;
{-----------------------------------------------------------------}
procedure interditTouches(fig:PfigureGeoplan;liste:Pchar);
var chaine:string;i:byte;
begin with fig^ do begin chaine:=strPas(liste);
ensTouchesInterdites:=[];
for i:=1 to length(chaine) do include(ensTouchesInterdites,chaine[i]);
end;end;
{-----------------------------------------------------------------}
function traiteTouche(fig:PfigureGeoplan;c:char):boolean;
var genreCommande,numero:byte;toucheTraitee:boolean;htxt:longint;
  text,titr:mot;
begin with fig^ do begin toucheTraitee:=false;traiteTouche:=false;
if boutonDroitEnService or boutonGaucheEnService then exit;
if not programmeur and(c in ensTouchesInterdites) then exit;
case c of
  {'A':begin Alerte('Texte','Titre','Ok');
  	end;{}
	to_gauche,to_droite,to_bas,to_haut:toucheTraitee:=bougePartieMobile(fig,c);
	to_majGauche:toucheTraitee:=deplaceFigure(fig,-5,0);
	to_majDroite:toucheTraitee:=deplaceFigure(fig,5,0);
	to_majHaut:toucheTraitee:=deplaceFigure(fig,0,-5);
	to_majBas:toucheTraitee:=deplaceFigure(fig,0,5);
	'?',to_F1:if fenetre<>0 then begin if cacherGPfenAvant(fig) then exit;toucheTraitee:=true;
    if historiqueEnCours then AppelAideGP32(fenetre,HELP_CONTEXT,cm_historique) else
		AppelAideGP32(fenetre,HELP_INDEX,0);end;
	to_F2:begin if cacherGPfenAvant(fig) then exit;
  	if cm_rappel in ensembleOptions then GPAfficheRappels(numeroFigure);end;
	to_F3:if (commentaire<>nil)and(cm_texte in ensembleOptions) then begin
  	if cacherGPfenAvant(fig) then exit;GPafficheCommentaire(numeroFigure);end;
  'T':begin if MajAppuye then begin if TempsActif then KillTimer(fenetreCourrier,Timer_Id)
		else SetTimer(fenetreCourrier, Timer_Id,delaiTemps,nil);
		TempsActif:=not TempsActif;end else toucheTraitee:=executeCommandesFigure(fig,c);end;
	'S':begin if MajAppuye then begin toucheTraitee:=true;raffineAffichageDesNoms(fig);end
     else toucheTraitee:=executeCommandesFigure(fig,c);end;
  'N':begin if MajAppuye then begin toucheTraitee:=optionLettres(fig);
		actualiseMenuFigure(fig);end else toucheTraitee:=executeCommandesFigure(fig,c);end;
  'R':begin if MajAppuye then begin
  	if cm_oxyDessine in ensembleOptions then begin toucheTraitee:=true;
			optionDessinRoxy(fig);actualiseMenuFigure(fig);end;
    end else toucheTraitee:=executeCommandesFigure(fig,c);end;
  'C':begin if MajAppuye then begin if cm_rappel in ensembleOptions then
  	begin if cacherGPfenAvant(fig) then exit;GPAfficheRappels(numeroFigure);end;
    end else toucheTraitee:=executeCommandesFigure(fig,c);end;
	'<':toucheTraitee:=
		(cm_zoomOut in ensembleOptions) and agranditFigure(fig,1/1.05);
	'>':toucheTraitee:=
		(cm_zoomIn in ensembleOptions)and agranditFigure(fig,1.05);
  '-','+':begin
    if historiqueEnCours then begin
      if c='+' then avanceHistorique(fig) else reculeHistorique(fig);
    	result:=true;exit;end;
  	if (fenetre=0)or(NlibreActif=0) then exit;
    if plusMoinsAffiche then begin
    	if c='-' then toucheTraitee:=modifiePas(fig,0.5)
				else toucheTraitee:=modifiePas(fig,2);
        if not toucheTraitee then exit;end;
  	toucheTraitee:=true;
    with OC[NlibreActif] do chainePas:=chaine(CR[noCR+nuCR-1]);
    plusMoinsAafficher:=true;metAJourFenetre(fig);plusMoinsAafficher:=false;
    end;
	to_ctrlB:if (fenetre<>0)and not modeRepetition and not modeTrace
		and not modeTraceAlaDemande
		and(cm_repeteCommandeEnCours in ensembleOptions) then begin toucheTraitee:=true;
    dernierMessage.msg:=wm_first+wm_command;dernierMessage.wparam:=commandePrecedente;
    dernierMessage.lparam:=0;
		traiteMessageCommande(fig,commandePrecedente,0);end;
	{portage : Ctrl+C = Copier image (automatique), sauf si la figure associe une commande à CTRL-C}
	to_ctrlC:begin toucheTraitee:=executeCommandesFigure(fig,c);
		if not toucheTraitee and(fenetre<>0)and(cm_copier in ensembleOptions)
		and not tableDesVariablesPartagees^.versionBridee then begin
			toucheTraitee:=true;CopieFigure(fig,typCopie_VectoriseeAutomatique);end;end;
	to_ctrlM:if (fenetre<>0)and not modeRepetition and not modeTrace
		and not modeTraceAlaDemande
		and(cm_modifierDupliquer in ensembleOptions) then begin
    with dernierMessage do begin msg:=wm_First+Wm_Command;
    	wparam:=cm_modifierDupliquer;end;
    if cacherGPfenAvant(fig) then exit;
    toucheTraitee:=true;
		GPafficheDialogue(numeroFigure,cm_modifierDupliquer);end;
	to_Esc:if historiqueEnCours then basculeHistorique(fig)
  	else if modeRepetition then begin
			toucheTraitee:=true;arreteTousLesTimers(fig);end
		else if modeTraceALaDemande then begin toucheTraitee:=true;
			quitteModeTrace(fig);actualiseMenuFigure(fig);end
		else if modeTrace then begin toucheTraitee:=true;quitteModeTrace(fig);
			actualiseMenuFigure(fig);end;
	else toucheTraitee:=executeCommandesFigure(fig,c);
	end;
traiteTouche:=toucheTraitee;
end;end;
{-----------------------------------------------------------------}
function executeTouche(fig:PfigureGeoplan;c:char):boolean;
begin programmeur:=true;executeTouche:=traiteTouche(fig,c);
programmeur:=false;end;
{-----------------------------------------------------------------}
function traiteToucheOrdinaire(fig:PfigureGeoplan;wParam:word):boolean;
var c:char;
begin traiteToucheOrdinaire:=false;
with fig^ do
	{if not programmeur and tableDesVariablesPartagees^.fenetreAnnexeOuverte then exit;}
if wParam<256 then c:=char(lo(wParam)) else c:=#255;
if entreeEnregistree then begin entreeEnregistree:=false;
	if c=#13 then exit;end;
c:=upCase(c);if c in [#1..#26] then inc(c,128);
traiteToucheOrdinaire:=traiteTouche(fig,c);end;
{-----------------------------------------------------------------}
function traiteToucheSpeciale(fig:PfigureGeoplan;code:word):boolean;
begin with fig^ do begin traiteToucheSpeciale:=false;
with fig^ do
	{if not programmeur and tableDesVariablesPartagees^.fenetreAnnexeOuverte then exit;}
case code of
	vk_shift:MAJappuye:=true;
	vk_control:CTRLappuye:=true;
	vk_left:if MAJappuye then traiteToucheSpeciale:=traiteTouche(fig,to_majGauche)
		else traiteToucheSpeciale:=traiteTouche(fig,to_gauche);
	vk_right:if MAJappuye then traiteToucheSpeciale:=traiteTouche(fig,to_majDroite)
		else traiteToucheSpeciale:=traiteTouche(fig,to_droite);
	vk_up:if MAJappuye then traiteToucheSpeciale:=traiteTouche(fig,to_majHaut)
		else traiteToucheSpeciale:=traiteTouche(fig,to_haut);
	vk_down:if MAJappuye then traiteToucheSpeciale:=traiteTouche(fig,to_majBas)
		else traiteToucheSpeciale:=traiteTouche(fig,to_bas);
	vk_F1..vk_F12:traiteToucheSpeciale:=traiteTouche(fig,char(code+103));
	vk_Escape:traiteToucheSpeciale:=traiteTouche(fig,to_esc);
	vk_Return:begin entreeEnregistree:=true;
		if modeTraceAlaDemande then prepareObjetsALaisser(fig);
		traiteToucheSpeciale:=true;end;
end;end;end;
{-----------------------------------------------------------------}
procedure executeCommandeBoiteListe(fig:PfigureGeoplan);
var i:byte;
begin with fig^ do begin
if ensembleSelectionne=[] then begin
	if commandeEnCours=cm_piloterAuClavier then NlibreActif:=0
	else  if commandeEnCours=cm_selectionTraces then ensSelectionTrace:=[];
	figureModifiee:=true;
	commandePrecedente:=commandeEnCours;
	commandeEnCours:=0;FigureModifiee:=true;
	exit;end;
case CommandeEnCours of
	cm_AutoriserAcces,cm_InterdireAcces:begin metAuFrigo(fig,fig);
		for i:=1 to nbOC do if i in ensembleSelectionne then begin
			OC[i].recoitBooleen(rb_accesInterdit,commandeEnCours=cm_interdireAcces);
				end;end;
	cm_selectionTraces:ensSelectionTrace:=ensembleSelectionne;
	cm_retraitObjet:DetruitSelection(fig,ensembleSelectionne);
	cm_proteger,cm_deproteger:changeProtection
		(fig,ensembleSelectionne,commandeEnCours=cm_proteger);
	cm_Boucler,cm_deBoucler:begin metAuFrigo(fig,fig);
			for i:=premOC to nbOC do if i in ensembleSelectionne
				then OC[i].recoitBooleen(rb_enBoucle,commandeEnCours=cm_Boucler);
		end;
	cm_afficherCurseurs,cm_retirerCurseurs:begin metAuFrigo(fig,fig);{portage}
		for i:=premOC to nbOC do if i in ensembleSelectionne then
			if commandeEnCours=cm_afficherCurseurs then begin ajouteCurseur(fig,i,0,0);
				prepareDessinOC(fig,i);{pour placer le suivant ailleurs}end
			else retireCurseur(fig,i);
		redessineBrutal(fig);
		end;
	cm_Decadrer:begin metAuFrigo(fig,fig);figureModifiee:=true;
		for i:=1 to nbOC do if i in ensembleSelectionne then OC[i].Nucdr:=0;
		end;
	cm_Bloquer,cm_Debloquer:begin metAuFrigo(fig,fig);
		for i:=premOC to nbOC do if i in ensembleSelectionne
				then begin OC[i].recoitBooleen(rb_bloque,commandeEnCours=cm_bloquer);
				if (i=NlibreActif)and(commandeEnCours=cm_bloquer)then NlibreActif:=0;	end; 	end;
	cm_piloterAuClavier:begin NlibreActif:=firstOf(ensembleSelectionne);prepareMobilite(fig,NlibreActif);end;
	else end;
commandePrecedente:=commandeEnCours;
commandeEnCours:=0;
ensembleSelectionne:=[];
figureModifiee:=true;
end;end;
{-----------------------------------------------------------------}
function traiteMessageCommande(fig:PfigureGeoplan;wParam:word;Lparam:longint):boolean;
var i,n1,n2:byte;liste:string;sel:byteset;phrEsp:word;
	messageTraite:boolean;
begin with fig^ do begin result:=true;messageTraite:=true;
case wParam of {***********PROVISOIRE: VOIR PH.SER}
	{cm_fileSaveAs:GPsauveFigureSous(numeroFigure);}
	{cm_fileSave:GPsauveFigure(numeroFigure);}
  cm_historique:basculeHistorique(fig);
  cm_boutonAvanceHistorique:avanceHistorique(fig);
  cm_boutonReculeHistorique:reculeHistorique(fig);
  cm_boutonAideHistorique:traiteTouche(fig,to_F1);
  cm_repeteCommandeEnCours:if (fenetre<>0)and not modeRepetition and not modeTrace
		and not modeTraceAlaDemande then begin messageTraite:=true;
    dernierMessage.msg:=wm_first+wm_command;dernierMessage.wparam:=commandePrecedente;
    dernierMessage.lparam:=0;
		traiteMessageCommande(fig,commandePrecedente,0);end;
	cm_aide:begin if cacherGPfenAvant(fig) then exit;AppelAideGP32(fenetre,HELP_INDEX,0);end;
  cm_EditerTexteFigure:begin if cacherGPfenAvant(fig) then exit;
  	GPAfficheEditeurFigure(NumeroFigure);end;
	cm_rappel:begin if cacherGPfenAvant(fig) then exit;GPAfficheRappels(numeroFigure);end;
	cm_texte:if commentaire<>nil then begin if cacherGPfenAvant(fig) then exit;
  	GPAfficheCommentaire(numeroFigure);end;
	cm_ZoomIn:messageTraite:=agranditFigure(fig,1.05);
	cm_ZoomOut:messageTraite:=agranditFigure(fig,1/1.05);
	cm_ModeDeLoin:begin basculeTaille(fig);
    if figureDeGeoplace then tableDesVariablesPartagees^.grosAffichageDansGeoplace:=AvoirDeLoin;
  	figureModifiee:=true;
		messageTraite:=true;end;
	cm_LimiterImage:begin CadreImpressionCopieAffiche:=not CadreImpressionCopieAffiche;
		messageTraite:=true;redessineBrutal(fig);end;
	cm_modeTrace:with fig^ do begin
    if ensSelectionTrace=[] then begin
      InfoIcon(phraseDeNumero(MessGoFenetrChoisirSelectionTrace),
      	phraseDeNumero(MessGoFenetrTrace),mb_IconExclamation);
          	actualiseMenuFigure(fig);exit;end;
  	figureModifiee:=true;messageTraite:=true;
		if modeTrace then QuitteModeTrace(fig) else PrepareTraces(fig);end;
	cm_ModeTraceAlaDemande:with fig^ do begin
    if ensSelectionTrace=[] then begin
      InfoIcon(phraseDeNumero(MessGoFenetrChoisirSelectionTrace),
      	phraseDeNumero(MessGoFenetrTraceAlaDemande),mb_IconExclamation);
          	actualiseMenuFigure(fig);exit;end;
  	figureModifiee:=true;
		if modeTraceAlaDemande then QuitteModeTrace(fig)
		else PrepareTracesAlaDemande(fig);messageTraite:=true;end;
	cm_annuler:messageTraite:=executeAnnuler(fig);
	cm_annulerAnnuler:messageTraite:=executeAnnulerAnnuler(fig);
	cm_cadrageInitial:begin messageTraite:=not (modeTrace or modeTraceAlaDemande);
		if messageTraite then begin metAuFrigo(fig,fig);
		optionCadrageInitial(fig);end;end;
	cm_lettres:messageTraite:=optionLettres(fig);
	cm_oxyDessine:messageTraite:=optionDessinRoxy(fig);
	cm_separerLettres:messageTraite:=raffineAffichageDesNoms(fig);
	cm_import:begin messageTraite:=true;import:=not import;
		if import then newBlocImport(fig) else disposeBlocImport(fig);end;
	cm_copier:begin messageTraite:=true;CopieFigure(fig,typCopie_VectoriseeAutomatique);end;
	cm_tempsActif:begin if TempsActif then KillTimer(fenetreCourrier,Timer_Id)
		else SetTimer(fenetreCourrier, Timer_Id,delaiTemps,nil);
		TempsActif:=not TempsActif;messageTraite:=true;end;
  cm_modifierMenus:begin if cacherGPfenAvant(fig) then exit;
  	AfficheBoiteFiltreMenu(numeroFigure);end;
  cm_EditerCommentaire:begin if cacherGPfenAvant(fig) then exit;
  	AfficheEditeurCommentaire(numeroFigure);end;
  cm_style:begin if cacherGPfenAvant(fig) then exit;AfficheFenetreStyle(numeroFigure);end;
  cm_debutPrototype+1..cm_debutPrototype+50:begin if cacherGPfenAvant(fig) then exit;
  	GPAfficheDialogue(numeroFigure,Wparam);end;
  cm_imprimer:GPAfficheDialogue(numeroFigure,Wparam);
  cm_fonctionDefinieParValeurs:begin if cacherGPfenAvant(fig) then exit;
  	afficheFenetreValFon(numeroFigure);end;
  else if wparam<256 then begin if cacherGPfenAvant(fig) then exit;
		if wparam in EnsCmTraitesParOuvreFenetreSaisie then
			GPAfficheDialogue(numeroFigure,Wparam)
		else if Wparam in ensCmTraitesParBoiteListe then AfficheRappelPour
			(numeroFigure,fenetre,wParam,selectionSelonOption(wParam),0);
	end;
	end;{of case}
if (wparam<256)and(wparam in ensCmActualiserMenu)and messageTraite
	 then actualiseMenuFigure(fig);
traiteMessageCommande:=messageTraite;
end;end;
{-----------------------------------------------------------------}
function traiteMessageGP(fig:PfigureGeoplan;var tmsg:Tmessage):boolean;
var numt:byte;hour,minute,second,sec100:word;biToucheSpeciale:boolean;
begin with fig^ do begin dernierMessage:=tmsg;result:=true;
CTRLAppuye:=word(getAsyncKeyState(Vk_Control))>255;
MajAppuye:=word(getAsyncKeyState(Vk_Shift))>255;
AltAppuye:=word(getAsyncKeyState(Vk_Menu))>255;
biToucheSpeciale:=(CTRLAppuye and AltAppuye)or(CTRLappuye and MajAppuye)
	or(AltAppuye and MajAppuye);
if bitoucheSpeciale then begin 
	if word(getAsyncKeyState(ord('E')))>255 then 
    begin if cacherGPfenAvant(fig) then exit;
    traiteMessageGP:=true;GPAfficheEditeurFigure(NumeroFigure);exit;end;
  exit;
  end;

with tmsg do if plusMoinsAffiche and not ({on est toujours dans les Plus ou moins}
 (msg=wm_first+wm_keyUp)or (msg=wm_first+wm_Timer)or
 ((msg=wm_first+wm_char)and(wParam<256)and(char(lo(wParam)) in ['-','+']))or
 ((msg=wm_first+wm_keyDown)and((wParam=54)or(wParam=187)or(wParam=vk_add)
 	or(wParam=vk_subtract)))
 ){fin du boolean selon lequel on est dans les plus ou moins}
 then {on fait disparaître l'information} metAjourFenetre(fig);

traiteMessageGP:=true;with fig^,tmsg do case msg of
	wm_first+wm_size:appliqueNouveauCadre(fig);
	wm_first+wm_char:begin traiteMessageGP:=traiteToucheOrdinaire(fig,wParam);
		videMessages(fig,msg);end;
	wm_first+wm_keyDown:begin videMessages(fig,msg);
		traiteMessageGP:=traiteToucheSpeciale(fig,wParam);end;
	wm_first+wm_keyUp:case wParam of vk_shift:MAJappuye:=false;
		vk_control:CTRLappuye:=false;end;
	wm_first+wm_RButtonDown:BoutonDroitAppuye(fig,tmsg);
	wm_first+wm_RButtonUp:boutonDroitLache(fig,tmsg);
	wm_first+wm_LButtonDown:BoutonGaucheAppuye(fig,tmsg);
	wm_first+wm_LButtonUp:boutonGaucheLache(fig,tmsg);
	wm_first+wm_MouseMove:SourisDeplacee(fig,tmsg);
  wm_First+Wm_Command:TraiteMessageGP:=TraiteMessageCommande(fig,tmsg.wparam,tmsg.lparam);
	{WM_USER+Wm_ExecuterTexte:ReCreeFigureEnTexte(fig,tmsg);}
	Wm_First+Wm_Timer:
	 begin
		if ((tableDesVariablesPartagees^.fenetreAnnexeOuverte)
    and(tableDesVariablesPartagees^.handleFenetreFigure=fenetreCourrier))  or(wParam>timer_id)then exit;
		if (wparam<timer_id) then if exeComRepetitionSelonTimer(fig,wParam)
			then begin videMessages(fig,msg);exit;end;
		if delaiTempsModifie then
		 begin delaiTempsModifie:=false;
			if tempsActif and (fenetre<>0) then
       begin
        killTimer(fenetreCourrier,timer_Id);
				setTimer(fenetreCourrier,timer_Id,delaiTemps,nil);
       end;
     end;
		CR[17]:=TempsEnSecondes;
		reconstruitEtRedessineAvecDescendants(fig,[8]);
    figureModifiee:=true;
    DernierLibreBouge:=8; {Le temps}
		ExporteMouvement(fig,5);videMessages(fig,msg);end;
   end;
end;end;
{-----------------------------------------------------------------}
function traiteMessageGPParNumero(numFig:integer;var tmsg:Tmessage):boolean;
begin result:=true;if existeFigureDeNumero(numFig) then
result:=traiteMessageGP(tableDesFigures[numFig],tmsg);end;
{-----------------------------------------------------------------}
function elementDeplacableSurvoleGP(numFig,X,Y:integer):integer;
begin if existeFigureDeNumero(numFig)
	then result:=elementDeplacableSurvole(tableDesFigures[numFig],X,Y) else result:=0;end;
{-----------------------------------------------------------------}
begin entreeEnregistree:=false;programmeur:=false;end.
