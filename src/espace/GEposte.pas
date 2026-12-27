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
{version delphi du 18-10-2002}
unit GEposte;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,gcconst,
	Geconst,BaseProc,basetype,GEatome,GPbasCal,GEnumero,GEtype,SysUtils,GEctrl,
	GEconstr,GEpreDes,GEDesFig,GEcovex2,GEpremob,GEsouris,GEDetrob,GEexeCom,
	GEfrigo,GEctExpr,GEtexFig,GEexeTex,GEcharge,GEcreobj,GEanobj,GEcovex0,GEhisto,
	GEensCm,GESelect,GEmenu,GEfenCom,GEfenRap,GPGEimpor,GEvalFon,GEEditCom, Types, WinCompat;

function traiteMessageCommande(fig:PfigureGeospace;wParam:word;Lparam:longint):boolean;
function traiteMessageGE(fig:PfigureGeospace;var tmsg:Tmessage):boolean; export;
function traiteMessageGEParNumero(numFig:integer;var tmsg:Tmessage):boolean;export;
function elementDeplacableSurvoleGE(numFig,X,Y:integer):integer;
function executeTouche(fig:PfigureGeospace;c:char):boolean; export;
procedure interditTouches(fig:PfigureGeospace;liste:Pchar); export;
procedure executeCommandeBoiteListe(fig:PfigureGeospace);
function cacherGPfenAvant(fig:PfigureGeospace):boolean;

var pasZoom:real;
implementation
uses GEcurseur,GERaPour,GEtriMen,GEdialog,GEstyle,GEEdit,GEexetes,GEreponse;
var entreeEnregistree,programmeur:boolean;

function cacherGPfenAvant(fig:PfigureGeospace):boolean;
begin with fig^ do begin result:=false;exit;
if figureDeGeoplace or (fenetre<>fenetreCourrier) then exit;
result:=true;montrePageHTMLSelonFig(numeroFigure);
{active la page HTML contenant la fenêtre du contrôle et cache la fenêtre delphi}
with dernierMessage do postMessage(fenetreCourrier,msg,wparam,lparam);
{renvoyer le même message pour être exécuté dans quelques microsecondes}
end;end;
{-----------------------------------------------------------------}
procedure interditTouches(fig:PfigureGeospace;liste:Pchar);
var chaine:string;i:byte;
begin with fig^ do begin chaine:=strPas(liste);
ensTouchesInterdites:=[];
for i:=1 to length(chaine) do include(ensTouchesInterdites,chaine[i]);
end;end;
{-----------------------------------------------------------------}
function traiteTouche(fig:PfigureGeospace;c:char):boolean;
var toucheTraitee:boolean; ch:string;
begin with fig^ do begin toucheTraitee:=false;traiteTouche:=false;
if blocSouris<>nil then exit;
if not programmeur and(c in ensTouchesInterdites) then exit;
if not programmeur and(GPTableDesVariablesPartagees^.fenetreAnnexeOuverte) then exit;
if not programmeur and(fenetre<>0)and controleClavier then begin
	postMessage(fenetre,wm_User+wm_ToucheAppuyee,byte(c),0);exit;end;
case c of
	 {'A':ch:=PhraseObjet(fig,27);{}
		{provisoire pour tests}
	to_gauche,to_droite,to_bas,to_haut,to_pgdn,to_pgup:
		toucheTraitee:=bougePartieMobile(fig,c);
	to_majGauche:if planDeFaceMaintenu or not changementDeVueAutorise
  	or changementDeCadrageInterdit then toucheTraitee:=false else
		toucheTraitee:=tourneFigureEtEnregistre(fig,0,0,1,-pasRotClavier*pi/180);
	to_majDroite:if planDeFaceMaintenu or not changementDeVueAutorise
  	or changementDeCadrageInterdit then toucheTraitee:=false else
		toucheTraitee:=tourneFigureEtEnregistre(fig,0,0,1,pasRotClavier*pi/180);
	to_majHaut:if planDeFaceMaintenu or not changementDeVueAutorise
  	or changementDeCadrageInterdit then toucheTraitee:=false else
		toucheTraitee:=tourneFigureEtEnregistre(fig,0,1,0,-pasRotClavier*pi/180);
	to_majBas:if planDeFaceMaintenu or not changementDeVueAutorise
  	or changementDeCadrageInterdit then toucheTraitee:=false else
		toucheTraitee:=tourneFigureEtEnregistre(fig,0,1,0,pasRotClavier*pi/180);
	to_majPgUp:if not changementDeVueAutorise or changementDeCadrageInterdit then toucheTraitee:=false else
		toucheTraitee:=tourneFigureEtEnregistre(fig,1,0,0,pasRotClavier*pi/180);
	to_majPgDn:if not changementDeVueAutorise or changementDeCadrageInterdit then toucheTraitee:=false else
		toucheTraitee:=tourneFigureEtEnregistre(fig,1,0,0,-pasRotClavier*pi/180);
	to_CTRLgauche:toucheTraitee:=glisseFigure(fig,-5,0);
	to_CTRLdroite:toucheTraitee:=glisseFigure(fig,5,0);
	to_CTRLhaut:toucheTraitee:=glisseFigure(fig,0,-5);
	to_CTRLbas:toucheTraitee:=glisseFigure(fig,0,5);
	'?',to_F1:if fenetre<>0 then begin if cacherGPfenAvant(fig) then exit;toucheTraitee:=true;
    if historiqueEnCours then AppelAideGE32(fenetre,HELP_CONTEXT,cm_historique) else
		AppelAideGE32(fenetre,HELP_INDEX,0);end;
	to_F2:begin if cacherGPfenAvant(fig) then exit;
  	GEafficheRappels(numeroFigure);end;
	to_F3:if (commentaire<>nil)and(cm_texte in ensembleOptions) then
  	begin if cacherGPfenAvant(fig) then exit;GEafficheCommentaire(numeroFigure);end;
	to_F5:begin toucheTraitee:=true;raffineAffichageDesNoms(fig);end;
  'T':begin if MajAppuye then begin if TempsActif then KillTimer(fenetreCourrier,Timer_Id)
		else SetTimer(fenetreCourrier, Timer_Id,delaiTemps,nil);
		TempsActif:=not TempsActif;end else toucheTraitee:=executeCommandesFigure(fig,c);end;
  'S':begin if MajAppuye then begin toucheTraitee:=true;raffineAffichageDesNoms(fig);end
     else toucheTraitee:=executeCommandesFigure(fig,c);end;
  'N':begin if MajAppuye then begin toucheTraitee:=optionLettres(fig);
		actualiseMenuFigure(fig);end else toucheTraitee:=executeCommandesFigure(fig,c);end;
  'R':begin if MajAppuye then begin if cm_oxyDessine in ensembleOptions then begin toucheTraitee:=true;
		optionDessinRoxy(fig);actualiseMenuFigure(fig);end;
  	end else begin toucheTraitee:=executeCommandesFigure(fig,c);
    {portage : dans les situations d'Interesp, R vérifie la réponse X (GEreponse)}
    if not toucheTraitee and affichagesTasses and(fenetre<>0) then
    	toucheTraitee:=VerifieReponseInteresp(fig);
    end;end;
	to_CTRLF1:if cm_vueInitiale in ensembleOptions then begin toucheTraitee:=true;
		appliqueOrientationEtEnregistre(fig,rotVerticaleInit,rotHorizontaleInit,rotFrontaleInit);
		figureModifiee:=true;end;
	to_F7:if cm_oyzDeFace in ensembleOptions then begin toucheTraitee:=true;
		figureModifiee:=true;appliqueOrientationEtEnregistre(fig,0,0,0);end;
	to_F8:if cm_oxyDeFace in ensembleOptions then begin toucheTraitee:=true;
		figureModifiee:=true;appliqueOrientationEtEnregistre(fig,0,pi/2,pi/2);end;
	to_F9:if cm_ozxDeFace in ensembleOptions then begin toucheTraitee:=true;
		figureModifiee:=true;appliqueOrientationEtEnregistre(fig,-pi/2,0,0);end;
	to_F11:if cm_vuePrecedente in ensembleOptions then toucheTraitee:=vuePrecedente(fig);
	to_F12:if cm_vueSuivante in ensembleOptions then toucheTraitee:=vueSuivante(fig);
	'<':toucheTraitee:=(cm_zoomOut in ensembleOptions) and agranditFigure(fig,1/pasZoom);
	'>':toucheTraitee:=(cm_zoomIn in ensembleOptions)and agranditFigure(fig,pasZoom);
  '-','+',to_CTRLPlus,to_CTRLMoins:begin
    if historiqueEnCours then begin
      if c='+' then avanceHistorique(fig) else reculeHistorique(fig);
    	result:=true;exit;end;
  	if not plusMoinsAffiche then casControlPlusMoins:=c in[to_CTRLPlus,to_CTRLMoins];
    if (fenetre=0)or((NlibreActif=0)and not casControlPlusMoins) then exit;
    if plusMoinsAffiche and not casControlPlusMoins then begin
    	if c in ['-',to_CTRLMoins] then toucheTraitee:=modifiePasLibreActif(fig,0.5)
				else toucheTraitee:=modifiePasLibreActif(fig,2);
        if not toucheTraitee then exit;end;
    if plusMoinsAffiche and casControlPlusMoins then begin
    	if c in ['-',to_CTRLMoins] then toucheTraitee:=
      	modifiePasRotationClavier(fig,to_CTRLMoins)
				else toucheTraitee:=modifiePasRotationClavier(fig,to_CTRLPlus);
        if not toucheTraitee then exit;end;
  	toucheTraitee:=true;
    if casControlPlusMoins then chainePas:=chaine(pasRotClavier)+'°'
    else with OC[NlibreActif] do chainePas:=chaine(CR[noCR+nuCR-1]);
    plusMoinsAafficher:=true;miseAJourFenetre(fig);plusMoinsAafficher:=false;
    end;
	to_ctrlB:if (fenetre<>0)and not modeRepetition and not modeTrace
		and not modeTraceAlaDemande and not GPTableDesVariablesPartagees^.fenetreAnnexeOuverte
    and(commandePrecedente<>0)
		and(cm_repeteCommandeEnCours in ensembleOptions) then begin toucheTraitee:=true;
    dernierMessage.msg:=wm_first+wm_command;dernierMessage.wparam:=commandePrecedente;
    dernierMessage.lparam:=0;
		PostMessage(fenetreCourrier,Wm_First+Wm_Command,commandePrecedente,0);end;
	{portage : Ctrl+C = Copier image (automatique), sauf si la figure associe une commande à CTRL-C}
	to_ctrlC:begin toucheTraitee:=executeCommandesFigure(fig,c);
		if not toucheTraitee and(fenetre<>0)and(cm_copier in ensembleOptions)
		and not GPtableDesVariablesPartagees^.versionBridee then begin
			toucheTraitee:=true;CopieFigure(fig,typCopie_VectoriseeAutomatique);end;end;
	to_ctrlM:if (fenetre<>0)and not modeRepetition and not modeTrace
		and not modeTraceAlaDemande and not GPTableDesVariablesPartagees^.fenetreAnnexeOuverte
		and(cm_modifierDupliquer in ensembleOptions) then begin
    with dernierMessage do begin msg:=wm_First+Wm_Command;
    	wparam:=cm_modifierDupliquer;end;
    if cacherGPfenAvant(fig) then exit;
    toucheTraitee:=true;
		PostMessage(fenetre,Wm_First+Wm_Command,cm_modifierDupliquer,0);end;
	to_Esc:if historiqueEnCours then basculeHistorique(fig)
  	else if modeRepetition or tempsActif then begin
			toucheTraitee:=true;arreteTousLesTimers(fig);end
			else if vuePlanIsole then begin vuePlanIsole:=false;prepareObjetsCachants(fig);
				prepareDessinEcran(fig);miseAjourFenetre(fig);
				actualiseMenuFigure(fig);
				end
		else if modeTraceALaDemande then begin toucheTraitee:=true;
			quitteModeTrace(fig);actualiseMenuFigure(fig);end
		else if modeTrace then begin toucheTraitee:=true;quitteModeTrace(fig);
			actualiseMenuFigure(fig);end;
	else toucheTraitee:=executeCommandesFigure(fig,c);
	end;
traiteTouche:=toucheTraitee;
end;end;
{-----------------------------------------------------------------}
function executeTouche(fig:PfigureGeospace;c:char):boolean;
begin programmeur:=true;executeTouche:=traiteTouche(fig,c);
programmeur:=false;end;
{-----------------------------------------------------------------}
function traiteToucheOrdinaire(fig:PfigureGeospace;wParam:word):boolean;
var c:char;
begin traiteToucheOrdinaire:=false;
with fig^ do
	if not programmeur and GPTableDesVariablesPartagees^.fenetreAnnexeOuverte then exit;
if wParam<256 then c:=char(lo(wParam)) else c:=#255;
if entreeEnregistree then begin entreeEnregistree:=false;
	if c=#13 then exit;end;
c:=upCase(c);if c in [#1..#26] then inc(c,128);
traiteToucheOrdinaire:=traiteTouche(fig,c);end;
{-----------------------------------------------------------------}
function traiteToucheSpeciale(fig:PfigureGeospace;code:word):boolean;
begin with fig^ do begin traiteToucheSpeciale:=false;
with fig^ do
	if not programmeur and GPTableDesVariablesPartagees^.fenetreAnnexeOuverte then exit;
case code of
	vk_shift:MAJappuye:=true;
	vk_control:CTRLappuye:=true;
	vk_left:if MAJappuye then begin
		if CTRLappuye then traiteToucheSpeciale:=traiteTouche(fig,to_CTRLGauche)
			else traiteToucheSpeciale:=traiteTouche(fig,to_majGauche);end
		else traiteToucheSpeciale:=traiteTouche(fig,to_gauche);
	vk_right:if MAJappuye then begin
		if CTRLappuye then traiteToucheSpeciale:=traiteTouche(fig,to_CTRLDroite)
			else traiteToucheSpeciale:=traiteTouche(fig,to_majDroite);end
		else traiteToucheSpeciale:=traiteTouche(fig,to_droite);
	vk_up:if MAJappuye then begin
		if CTRLappuye then traiteToucheSpeciale:=traiteTouche(fig,to_CTRLHaut)
			else traiteToucheSpeciale:=traiteTouche(fig,to_majHaut);end
		else traiteToucheSpeciale:=traiteTouche(fig,to_haut);
	vk_down:if MAJappuye then begin
		if CTRLappuye then traiteToucheSpeciale:=traiteTouche(fig,to_CTRLBas)
			else traiteToucheSpeciale:=traiteTouche(fig,to_majBas);end
		else traiteToucheSpeciale:=traiteTouche(fig,to_bas);
	vk_prior:if MAJappuye then traiteToucheSpeciale:=traiteTouche(fig,to_majPgUp)
		else traiteToucheSpeciale:=traiteTouche(fig,to_pgUp);
	vk_next:if MAJappuye then traiteToucheSpeciale:=traiteTouche(fig,to_majPgDn)
		else traiteToucheSpeciale:=traiteTouche(fig,to_pgDn);
	vk_F1..vk_F12:if CTRLappuye or MAJappuye then
		traiteToucheSpeciale:=traiteTouche(fig,char(code+122))
		else traiteToucheSpeciale:=traiteTouche(fig,char(code+103));
	vk_Escape:traiteToucheSpeciale:=traiteTouche(fig,to_esc);
	vk_Return:begin entreeEnregistree:=true;
		if modeTraceAlaDemande then prepareObjetsALaisser(fig);
		traiteToucheSpeciale:=true;end;
	54,vk_Subtract:if CTRLappuye then traiteToucheSpeciale:=traiteTouche(fig,to_CTRLMoins)
		{else traiteToucheSpeciale:=traiteTouche(fig,'-')};
	187,vk_Add:if CTRLappuye then traiteToucheSpeciale:=traiteTouche(fig,to_CTRLPlus)
		{else traiteToucheSpeciale:=traiteTouche(fig,'+')};
end;end;end;
{-----------------------------------------------------------------}
procedure executeCommandeBoiteListe(fig:PfigureGeospace);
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
				{if (i=NlibreActif)and(commandeEnCours=cm_interdireAcces)then NlibreActif:=0;}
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
				if (i=NlibreActif)and(commandeEnCours=cm_bloquer)then NlibreActif:=0;
				end;
		end;
	cm_piloterAuClavier:begin NlibreActif:=firstOf(ensembleSelectionne);prepareMobilite(fig,NlibreActif);end;
	else end;
commandePrecedente:=commandeEnCours;
commandeEnCours:=0;
ensembleSelectionne:=[];
figureModifiee:=true;
end;end;
{-----------------------------------------------------------------}
function traiteMessageCommande(fig:PfigureGeospace;wParam:word;Lparam:longint):boolean;
var i:byte;liste:string;sel:byteset;resultat:boolean;
begin with fig^ do begin resultat:=false;
case wParam of
  cm_historique:basculeHistorique(fig);
  cm_boutonAvanceHistorique:avanceHistorique(fig);
  cm_boutonReculeHistorique:reculeHistorique(fig);
  cm_boutonAideHistorique:traiteTouche(fig,to_F1);
  cm_repeteCommandeEnCours:if (fenetre<>0)and not modeRepetition and not modeTrace
		and not modeTraceAlaDemande then begin
    dernierMessage.msg:=wm_first+wm_command;dernierMessage.wparam:=commandePrecedente;
    dernierMessage.lparam:=0;
    resultat:=true;
		traiteMessageCommande(fig,commandePrecedente,0);end;
  cm_aide:begin if cacherGPfenAvant(fig) then exit;AppelAideGE32(fenetre,HELP_INDEX,0);end;
  cm_EditerTexteFigure:begin if cacherGPfenAvant(fig) then exit;
  	GEAfficheEditeurFigure(NumeroFigure);end;
	cm_texte:if commentaire<>nil then begin if cacherGPfenAvant(fig) then exit;
  	GEafficheCommentaire(numeroFigure);end;
	cm_rappel:begin if cacherGPfenAvant(fig) then exit;GEafficheRappels(numeroFigure);end;
	cm_ZoomIn:resultat:=agranditFigure(fig,pasZoom);
	cm_ZoomOut:resultat:=agranditFigure(fig,1/pasZoom);
	cm_ModeDeLoin:begin basculeTaille(fig);figureModifiee:=true;
    if figureDeGeoplace then GPtableDesVariablesPartagees^.grosAffichageDansGeoplace:=AvoirDeLoin;
		resultat:=true;end;
	cm_LimiterImage:begin CadreImpressionCopieAffiche:=not CadreImpressionCopieAffiche;
		resultat:=true;if fenetre<>0 then miseAjourFenetre(fig);end;
	cm_modeTrace:with fig^ do begin
    if ensSelectionTrace=[] then begin
      InfoIcon(GPphraseDeNumero(MessGoFenetrChoisirSelectionTrace),
      	GPphraseDeNumero(MessGoFenetrTrace),mb_IconExclamation);
          	actualiseMenuFigure(fig);exit;end;
  	figureModifiee:=true;resultat:=true;
		if modeTrace then QuitteModeTrace(fig) else PrepareTraces(fig);
		end;
	cm_ModeTraceAlaDemande:with fig^ do begin
    if ensSelectionTrace=[] then begin
      InfoIcon(GPphraseDeNumero(MessGoFenetrChoisirSelectionTrace),
      	GPphraseDeNumero(MessGoFenetrTraceAlaDemande),mb_IconExclamation);
          	actualiseMenuFigure(fig);exit;end;
  	figureModifiee:=true;
		if modeTraceAlaDemande then QuitteModeTrace(fig)
		else PrepareTracesAlaDemande(fig);resultat:=true;end;
	cm_annuler:resultat:=executeAnnuler(fig);
	cm_annulerAnnuler:resultat:=executeAnnulerAnnuler(fig);
	cm_vueInitiale:begin resultat:=true;figureModifiee:=true;
		appliqueOrientationEtEnregistre(fig,rotVerticaleInit,rotHorizontaleInit,rotFrontaleInit);end;
	cm_lettres:resultat:=optionLettres(fig);
  cm_planDeFaceMaintenu:planDeFaceMaintenu:=not planDeFaceMaintenu;
	cm_filDeFer:begin filDeFer:=not filDeFer;resultat:=true;
		figureModifiee:=true;redessineBrutal(fig);end;
	cm_partiesCacheesEnPointille:begin partiesCacheesEnPointille:=not partiesCacheesEnPointille;
		resultat:=true;figureModifiee:=true;redessineBrutal(fig);end;
	cm_oxyDessine:resultat:=optionDessinRoxy(fig){actualise elle-même};
	cm_separerLettres:resultat:=raffineAffichageDesNoms(fig);
	cm_oyzDeFace:begin resultat:=true;appliqueOrientationEtEnregistre(fig,0,0,0);end;
	cm_oxyDeFace:begin resultat:=true;
		appliqueOrientationEtEnregistre(fig,0,pi/2,pi/2);end;
	cm_ozxDeFace:begin resultat:=true;
		appliqueOrientationEtEnregistre(fig,-pi/2,0,0);end;
	cm_vuePrecedente:resultat:=vuePrecedente(fig);
	cm_vueSuivante:resultat:=vueSuivante(fig);
	cm_ProjectionOblique:begin projectionOblique:=not projectionOblique;
		 figureModifiee:=true;resultat:=true;tourneFigure(fig,1,0,0,0);end;
	cm_vuePlanIsole:if vuePlanIsole then begin resultat:=true;vuePlanIsole:=false;
		prepareObjetsCachants(fig);prepareDessinEcran(fig);
		miseAjourFenetre(fig);end else begin if cacherGPfenAvant(fig) then exit;
    	GEAfficheDialogue(numeroFigure,Wparam);end;
	cm_copier:begin resultat:=true;CopieFigure(fig,typCopie_VectoriseeAutomatique);end;
	cm_tempsActif:begin resultat:=fenetre<>0;
		if resultat then if TempsActif then KillTimer(fenetre,Timer_Id)
				else SetTimer(fenetre, Timer_Id,delaiTemps,nil);
		TempsActif:=not TempsActif;end;
	cm_import:begin resultat:=true;import:=not import;
		if import then newBlocImport(fig) else disposeBlocImport(fig);end;
  cm_modifierMenus:begin if cacherGPfenAvant(fig) then exit;
  	AfficheBoiteFiltreMenu(numeroFigure);end;
  cm_EditerCommentaire:begin if cacherGPfenAvant(fig) then exit;
  	AfficheEditeurCommentaire(numeroFigure);end;
  cm_style:begin if cacherGPfenAvant(fig) then exit;AfficheFenetreStyle(numeroFigure);end;
  cm_debutPrototype+1..cm_debutPrototype+50:begin if cacherGPfenAvant(fig) then exit;
  	GEAfficheDialogue(numeroFigure,Wparam);end;
  cm_fonctionDefinieParValeurs:begin if cacherGPfenAvant(fig) then exit;
  	afficheFenetreValFon(numeroFigure);end;
  cm_imprimer:GEAfficheDialogue(numeroFigure,Wparam);  
	else if wparam in ensCmTraitesParBoiteListe then begin if cacherGPfenAvant(fig) then exit;
  	AfficheRappelPour(numeroFigure,fenetre,wParam,selectionSelonOption(wParam),0);end
	else if wparam in ensCmTraitesParOuvreFenetreSaisie then begin
  	if cacherGPfenAvant(fig) then exit;
    GEAfficheDialogue(numeroFigure,Wparam);end;
	end;{of case}
if (wparam<256)and(wparam in ensCmActualiserMenu) then
	actualiseMenuFigure(fig);
traiteMessageCommande:=resultat;
end;end;
{-----------------------------------------------------------------}
function traiteMessageGE(fig:PfigureGeospace;var tmsg:Tmessage):boolean;
var hour,minute,second,sec100:word;bitoucheSpeciale:boolean;
begin with fig^ do begin dernierMessage:=tmsg;
with tmsg do if plusMoinsAffiche and not ({on est toujours dans les Plus ou moins}
 (msg=wm_first+wm_keyUp)or(msg=wm_first+wm_Timer)or
 ((msg=wm_first+wm_char)and(wParam<256)and(char(lo(wParam)) in ['-','+']))or
 ((msg=wm_first+wm_keyDown)and((wParam=54)or(wParam=187)or(wParam=vk_add)
 	or(wParam=vk_subtract)))
 ){fin du boolean selon lequel on est dans les plus ou moins}
 then {on fait disparaître l'information} miseAjourFenetre(fig);
CTRLAppuye:=word(getAsyncKeyState(Vk_Control))>255;
MajAppuye:=word(getAsyncKeyState(Vk_Shift))>255;
AltAppuye:=word(getAsyncKeyState(Vk_Menu))>255;
biToucheSpeciale:=(CTRLAppuye and AltAppuye)or(CTRLappuye and MajAppuye)
	or(AltAppuye and MajAppuye);
if bitoucheSpeciale then begin
	if word(getAsyncKeyState(ord('E')))>255 then
    begin if cacherGPfenAvant(fig) then exit;
    traiteMessageGE:=true;GEAfficheEditeurFigure(NumeroFigure);exit;end;
  end;
with tmsg do case msg of
	wm_first+wm_size:appliqueNouveauCadre(fig);
	wm_first+wm_char:begin traiteMessageGE:=traiteToucheOrdinaire(fig,wParam);
		videMessages(fig,msg);end;
	wm_first+wm_keyDown:begin videMessages(fig,msg);
		traiteMessageGE:=traiteToucheSpeciale(fig,wParam);end;
	wm_first+wm_keyUp:case wParam of vk_shift:MAJappuye:=false;
		vk_control:CTRLappuye:=false;end;
	wm_first+wm_RButtonDown:BoutonDroitAppuye(fig,tmsg);
	wm_first+wm_RButtonUp:disposeBlocSouris(fig);
	wm_first+wm_LButtonDown:BoutonGaucheAppuye(fig,tmsg);
	wm_first+wm_LButtonUp:boutonGaucheLache(fig,tmsg);
	wm_first+wm_MouseMove:SourisDeplacee(fig,tmsg);
	wm_First+Wm_Command:TraiteMessageGE:=TraiteMessageCommande(fig,tmsg.wparam,tmsg.lparam);
	{WM_USER+Wm_ExecuterTexte:ReCreeFigureEnTexte(fig,Pchar(tmsg.wparam));}
	Wm_First+Wm_Timer:begin
		with GPTableDesVariablesPartagees^ do if (fenetreAnnexeOuverte
    	and(handleFenetreFigure=fenetreCourrier))or(wParam>timer_id)then exit;
		if (wparam<timer_id) then if exeComRepetitionSelonTimer(fig,wParam)
			then begin videMessages(fig,msg);exit;end;
		if delaiTempsModifie then begin delaiTempsModifie:=false;
			if tempsActif and (fenetre<>0) then begin killTimer(fenetre,timer_Id);
				setTimer(fenetre,timer_Id,delaiTemps,nil);end;end;
		CR[numCRtime]:=TempsEnSecondes;
		reconstruitEtRedessineAvecDescendants(fig,[numTime]);
		DernierLibreBouge:=3; {Le temps}
		ExporteMouvement(fig,5);videMessages(fig,msg);end;
end;traiteMessageGE:=true;end;end;
{-----------------------------------------------------------------}
function traiteMessageGEParNumero(numFig:integer;var tmsg:Tmessage):boolean;
begin if existeFigureDeNumero(numFig) then
result:=traiteMessageGE(tableDesFigures[numFig],tmsg);end;
{-----------------------------------------------------------------}
function elementDeplacableSurvoleGE(numFig,X,Y:integer):integer;
begin if existeFigureDeNumero(numFig)
	then result:=elementDeplacableSurvole(tableDesFigures[numFig],X,Y) else result:=0;end;
{-----------------------------------------------------------------}
begin entreeEnregistree:=false;programmeur:=false;pasZoom:=1.05;end.
