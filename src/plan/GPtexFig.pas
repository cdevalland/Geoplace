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
{version delphi du 11-10-2002}
unit GPtexFig;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,dialogs,SysUtils,Controls,Forms,GCconst,GPconst,BaseProc,BaseType,gpAtome,
	gpctexpr,GPnumero,GPType,GPAnobj,GPDesFig,GPctrl,GPmenu,GPmodele,fenExpr, Types, WinCompat;

type PlisteLignes=^TlisteLignes;
		 TlisteLignes=record {pour les options interdites}
			Nblignes:byte;
			lignes:array[1..200] of string[120];
			nbCmInterdits:byte;
			cmInterdits:array350word;
			ligneL:string;
			end;
var commandesEtAffichagesTries:boolean;

procedure  RemplitTexteFigure(fig:PfigureGeoplan;texteFigure:Pchar);export;
function SauveConstruction(NomComplet:string;Fig:PfigureGeoplan):integer;export;
function RemplitTexteOptionsInterdites(fig:PfigureGeoplan;texte:Pchar):boolean;export;
procedure remplitListeOptionsInterdites(fig:PfigureGeoplan;listeLignes:PlisteLignes);export;
procedure copieTexteFigure(fig:PfigureGeoplan);
function GPfigureModifiee(numero:integer):integer;export;
function GPsauveFigure(numero:integer;nomDuFichier:pchar):integer;export;
function GPsauveFigureSous(numero:integer;nomInitial:string):pchar;export;
function ligneValeurLibre(fig:PfigureGeoplan;num:byte):string;
function ligneDessin(fig:PfigureGeoplan;num:byte):string;

implementation
uses GPfonction;

const decalage=3;{pour décaler certaines lignes pour améliorer la lisibilité}

procedure remplitListeOptionsInterdites(fig:PfigureGeoplan;listeLignes:PlisteLignes);
var num:byte;
	procedure enregistreLigne;
	begin with listeLignes^ do begin
	if ligneL='' then exit;
	if ligneL[length(ligneL)]=',' then delete(ligneL,length(ligneL),1);
	inc(NbLignes);
	lignes[NbLignes]:=phraseRemplie(phrOptionsInterdites,ligneL,0);
	ligneL:='';
	end;end;

begin with listeLignes^ do begin NbLignes:=0;
listeOptionsInterdites(fig^.ensembleOptions,nbcmInterdits,cmInterdits);
if nbcmInterdits=0 then exit;
num:=0;ligneL:='';
for num:=1 to nbCmInterdits do begin
	if length(ligneL)>60 then enregistreLigne;
	ligneL:=ligneL+nomRationnel(cmInterdits[num])+',';
	end;
enregistreLigne;end;end;
{-----------------------------------------------------------------}
procedure remplitListeValeurs(fig:PfigureGeoplan;num:byte;listeLignes:PlisteLignes);
var i:integer;
	procedure enregistreLigne;
	begin with listeLignes^ do begin
	if ligneL='' then exit;
	if ligneL[length(ligneL)]=' ' then delete(ligneL,length(ligneL),1);
	inc(NbLignes);
	lignes[NbLignes]:=phraseRemplie(phrValeursPour,fig^.nomOC(num)+';'+ligneL,2);
	ligneL:='';
	end;end;

begin with fig^,PblocFonction(blocFonctions)^,listeLignes^,
PobjetFonctionDefinieParValeurs(objetFonction[OC[num].nuFonction])^ do begin
NbLignes:=0;if nombreDeValeursDefinies=0 then exit;
ligneL:='';
for i:=1 to nombreDeValeursDefinies do begin
	if length(ligneL)>60 then enregistreLigne;
	ligneL:=ligneL+'('+chaine(antecedent[i])+','+chaine(image[i])+') ';
	end;
enregistreLigne;end;end;
{-----------------------------------------------------------------}
function lignePositionRoxy(fig:PfigureGeoplan):string;
var donnees:string;demiCote,milieu:real;
begin with fig^ do if largCadre>hautCadre then begin
	demiCote:=(CR[10]-CR[9])/2;{(Ymax-Ymin)/2}
	milieu:=(CR[7]+CR[8])/2;{(Xmin+Xmax)/2}
	donnees:=chaine(milieu-demiCote)+';'{bord gauche}
		+chaine(milieu+demiCote)+';'{bord droit}
		+chaine(CR[10]);{bord haut}
	end else begin
	demiCote:=(CR[8]-CR[7])/2;{(Xmax-Xmin)/2}
	milieu:=(CR[9]+CR[10])/2;{(Ymin+Ymax)/2}
	donnees:=chaine(CR[7])+';'{bord gauche}
		+chaine(CR[8])+';'{bord droit}
		+chaine(milieu+demicote);{bord haut}
	end;
lignePositionRoxy:=phraseRemplie(phrPositionRoxy,donnees,0);end;
{-----------------------------------------------------------------}
function ligneValeurLibre(fig:PfigureGeoplan;num:byte):string;
var donnees:string;
begin with fig^,OC[num] do begin
case code of
	cm_PointLibre:donnees:=chaine(CR1(num))+';'+chaine(CR2(num));
	cm_PointACoordonneesEntieres,cm_PointDansCadre:donnees:=chaine(CR3(num))+';'+chaine(CR4(num));
	cm_PointMobileSurDroite,cm_PointMobileSurDemiDroite,cm_PointMobileSurSegment,
	cm_PointMobileSurCercle,cm_PointMobileSurArc,cm_PointAabscisseEntiere:
		donnees:=chaine(CR3(num));
	cm_VariableReelle,cm_VariableEntiere,cm_VariableReelleLibre,
		cm_VariableEntiereLibre:donnees:=chaine(CR1(num));
	end;
donnees:=nomOC(num)+';'+donnees;
if code in [cm_PointLibre,cm_PointACoordonneesEntieres,cm_PointDansCadre] then
	ligneValeurLibre:=phraseRemplie(phrObjetLibre2Param,donnees,decalage) else
	ligneValeurLibre:=phraseRemplie(phrObjetLibre1Param,donnees,decalage);
end;end;
{-----------------------------------------------------------------}
function ligneLimiteImage(fig:PfigureGeoplan):string;
var X1,Y1,X2,Y2:chaine10;
begin with fig^, cadreImpressionCopie do begin
	X1:=chaine(XG);Y1:=chaine(YG);X2:=chaine(XD);Y2:=chaine(YD);
	if (X1='0.1') and (Y1='0.1') and (X2='0.9') and (Y2='0.9') then begin
		ligneLimiteImage:='';exit;
	end;
	ligneLimiteImage:=phraseRemplie(phrLimiteImage,X1+';'+Y1+';'+X2+';'+Y2,0);
end;end;
{-----------------------------------------------------------------}
function pasStandard(fig:PfigureGeoplan;num:byte;var text:mot):boolean;
var original:boolean;coderr:word;valText,pasActuel:real;
begin with fig^,OC[num] do begin
if code in [cm_variableReelle,cm_variableEntiere] then
	text:=TexteExpression(fig,EX3(num),false)
	else text:=TexteExpression(fig,EX1(num),false);
calculValeurDonnee(fig,text,2,valText,coderr);
PasActuel:=CR[nuCR+noCr-1];
if abs(valText-PasActuel)>0.1*valText then Text:=chaine(PasActuel);
if code in [cm_PointLibre,cm_PointDansCadre,cm_PointMobileSurSegment,
	cm_PointMobileSurDemiDroite,cm_PointMobileSurDroite,cm_PointMobileSurCercle,
	cm_PointMobileSurArc] then original:=text='0.01'
	else if code in [cm_variableReelle,cm_variableReelleLibre] then
		original:=text='0.1'
	else original:=text='1';
if not pilotableEnBoucle then
	original:=original and not pilotageNonParDefaut;
pasStandard:=original and not pasNonModifiable;end;end;
{-----------------------------------------------------------------}
function lignePilotageClavier(fig:PfigureGeoplan;num:byte):string;
var donnees:string;numMot:word;text:mot;
begin with fig^,OC[num] do begin
if pasStandard(fig,num,text)then begin lignePilotageClavier:='';exit;end;
donnees:=nomOC(num)+';'+text+';';
if pasNonModifiable then text:=phraseDeNumero(motNonModifiable)
	else text:=phraseDeNumero(motModifiable);
numMot:=0;
case code of
	cm_pointLibre,cm_pointDansCadre:if pilotageNonParDefaut then
		numMot:=motRelatifRoxy else numMot:=motRelatifFenetre;
	cm_PointMobileSurDroite:if pilotageNonParDefaut then
		numMot:=motRelatifRepereDroite else numMot:=motRelatifFenetre;
	cm_PointMobileSurSegment:if pilotageNonParDefaut then
		numMot:=motRelatifFenetre else numMot:=motRelatifSegment;
	cm_PointMobileSurDemiDroite:if pilotageNonParDefaut then
		numMot:=motRelatifRepereDemiDroite else numMot:=motRelatifFenetre;
	cm_PointMobileSurCercle:if pilotageNonParDefaut then
		numMot:=motRelatifFenetre else numMot:=motRelatifCercle;
	cm_PointMobileSurArc:if pilotageNonParDefaut then
		numMot:=motRelatifFenetre else numMot:=motRelatifArc;
{	cm_variableReelle,cm_variableEntiere:if enBoucle then numMot:=motEnBoucle;}
	end;
if numMot>0 then text:=phraseDeNumero(numMot)+','+text;
donnees:=donnees+text;
lignePilotageClavier:=phraseRemplie(phrPasDePilotage,donnees,decalage);
end;end;
{-----------------------------------------------------------------}
{function ligneCopieAjustee(fig:PfigureGeoplan):string;
var donnees:string;
	procedure aj(numMot:word);
	var bout:mot;
	begin bout:=phraseDeNumero(numMot);
	if donnees='' then donnees:=bout else donnees:=donnees+';'+bout;end;
begin with fig^ do begin
	donnees:='';
	if copieImpressionMMdefaut>0 then begin
		if not copieImpressionNBdefaut then aj(MotCouleur) else aj(MotNoirEtBlanc);
		if not copieImpressionLargeurImageDefaut then aj(MotUniteUoxy) else aj(MotLargeurImage);
		donnees:=donnees+';'+chaine(copieImpressionMMdefaut);
		if copieImpressionCadreDefaut>0 then donnees:=donnees+';'+NomOC(copieImpressionCadreDefaut)
		else aj(MotFenetre);
		LigneCopieAjustee:=phraseRemplie(phrParametresCopieAjustee,donnees,0)
	end;
end;end;
{-----------------------------------------------------------------}

function ligneDessin(fig:PfigureGeoplan;num:byte):string;
var donnees:string;bout2:mot;standard:boolean;GD0:TgroupeDessin;
	procedure aj(numMot:word);
	var bout:mot;
	begin bout:=phraseDeNumero(numMot);
	if donnees='' then donnees:=bout else donnees:=donnees+sepMot+' '+bout;end;
begin with fig^,OC[num],GD do begin donnees:='';result:='';
standard:=couleurStandard;
{if AdessinerEnCouleurDeFond then aj(motCouleurDuFond)
else }if not Standard
	or (Standard and(stySelonRVB(RVBrouge,RVBvert,RVBbleu)in [sty_RVBmin..sty_RVBmax]))
	then begin {écriture d'une couleur non nommée}
  bout2:=PhraseDeNumero(MotSuppCouleurRVB);
  if numRouge>0 then bout2:=bout2+nomOC(numRouge) else bout2:=bout2+chaine(RVBrouge);
  bout2:=bout2+',';
  if numVert>0 then bout2:=bout2+nomOC(numVert) else bout2:=bout2+chaine(RVBvert);
  bout2:=bout2+',';
  if numBleu>0 then bout2:=bout2+nomOC(numBleu) else bout2:=bout2+chaine(RVBbleu);
  bout2:=bout2+')';
  if donnees='' then donnees:=bout2 else donnees:=donnees+', '+bout2;
end else case couleurRVB of
	BleuCR:aj(motBleu);    VertCR:aj(motVert);    CielCR:aj(motCiel);
	RougeCR:aj(motRouge);  RoseCR:aj(motRose);    GrisCR:aj(motGris);
	JauneCR:aj(motJaune);  GrisFR:aj(motGrisFonce); BlancCR:aj(motBlanc);
	JauneFR:aj(motJauneFonce);    VertFR:aj(motVertFonce);
	RougeFR:aj(motrougeFonce);    BleuFR:aj(motBleuFonce);
	CielFR:aj(motCielFonce);      RoseFR:aj(motRoseFonce);
  end;
if (numodele<>0) then begin
	with PblocModeles(figureMere^.blocModeles)^,modele[numodele]^ do
    if dessinFixeParPrototype then begin
    	GD0:=figureDuModele^.OC[figureDumodele^.NbOC].GD;
    	if prototypeCouleurVariable or
    	((GD.RVBrouge=GD0.RVBrouge)and(GD.RVBvert=GD0.RVBvert)and(GD.RVBbleu=GD0.RVBbleu))
    	then donnees:='';{on ne touche pas aux couleurs si elles sont calculées
      et on ne les écrit pas si elles n'ont pas changé}
      if (donnees='')and(GD0.donneesGroupees=GD.donneesGroupees) then exit;
      {la ligne de dessin est dans ce cas inutile}
      end;
  end;
if genre=ge_point then begin
	if nomAuDessus then aj(motNomAuDessus)
		else if nomAuDessous then aj(motNomAuDessous);
	if nomAdroite then aj(motNomAdroite)
		else if nomAgauche then aj(motNomAgauche);
	if not Amarquer then aj(motMarqueNonDessinee) else if MarqueFine then aj(MotMarqueFine)
	else if MarqueEpaisse then aj(MotMarqueEpaisse);
	if not Anommer then aj(motNomNonDessine);
	end;
if (genre in [ge_droite,ge_segment,ge_demiDroite,ge_cercle,ge_polygone,ge_arc,
	ge_rectangle,ge_cadre])and(epaisseurCrayon>1) then aj(motTraitEpais);
if (genre=ge_courbe)and(code<>cm_grapheSuite)and(epaisseurCrayon>1) then
	aj(motTraitEpais);
if (genre in [ge_droite,ge_segment,ge_demiDroite,ge_polygone,ge_rectangle,ge_cadre
	,ge_cercle,ge_arc])
	and(styleCrayon=ps_dot) then aj(motTirete);
if (genre in [ge_cercle,ge_polygone,ge_demiPlan,ge_arc,ge_rectangle,ge_cadre])
	and aRemplir then
	if pleinCoulFond then aj(motRempliCouleurFond)
	else if stylePinceau=bs_solid then aj(motPlein)
	else case styleHachures of
		{portage, correction d'un défaut de l'original : la lecture range « hachures diagonales »
		 en hs_Fdiagonal et « hachures diagonales inverses » en hs_Bdiagonal (GPType, donnees
		 groupées 4 et 1) ; l'écriture faisait l'inverse, si bien que chaque enregistrement
		 retournait les hachures. On écrit désormais ce qu'on a lu.}
		hs_Fdiagonal:aj(motHdiagonal);
		hs_Bdiagonal:aj(motHdiagonalInverse);
		hs_cross:aj(motCroise);
		hs_diagCross:aj(motCroiseDiagonal);
		hs_vertical:aj(motHvertical);
		hs_horizontal:aj(motHhorizontal);
		end;
if genre=ge_repere then begin
	if not Agraduer and not Aquadriller then aj(motNonGradue);
	if Aquadriller then aj(motQuadrille);
	if Achiffrer then aj(motChiffre);end;
if code=cm_DroiteAvecRepere then begin
	if not Agraduer then aj(motNonGradue);
	if Achiffrer then aj(motChiffre);end;
if (genre=ge_courbe)and(code<>cm_grapheSuite)
	and not((code=cm_courbeGraphe)and(OC[AN1(num)].code=cm_fonctionDefinieParValeurs)
        and not PobjetFonctionDefinieParValeurs
     (PblocFonction(blocFonctions)^.objetFonction[OC[AN1(num)].nuFonction])^.AvecInterpolation)
  then
	if pointsNonLies then aj(motPointsNonLies) else aj(motPointsLies);
if (code=cm_grapheSuite)and pointsFins then aj(motPointsFins);
if (num=4){Roxy} then begin
	if Adessiner then aj(motDessine) else aj(motNonDessine);
end else if not Adessiner then aj(motNonDessine);
if donnees<>'' then donnees:=nomOCavecVecEtCrochets(num)+';'+donnees;
if (donnees='') then ligneDessin:=''
else if num=4 then ligneDessin:=phraseRemplie(phrObjetDessinable,donnees,0)
else ligneDessin:=phraseRemplie(phrObjetDessinable,donnees,decalage);
end;end;
{-----------------------------------------------------------------}
function IlyaDesCommandes(fig:PfigureGeoplan):boolean;
var i:byte;
begin IlyaDesCommandes:=false;
with fig^ do for i:=premOC to NbOC do if OC[i].genre=ge_commande then begin
	IlyaDesCommandes:=true;exit;end;end;
{-----------------------------------------------------------------}
function IlyaDesBoucles(fig:PfigureGeoplan):boolean;
var i:byte;
begin IlyaDesBoucles:=false;
with fig^ do for i:=premOC to NbOC do with OC[i] do
	if pilotableEnBoucle and enBoucle then begin
	IlyaDesBoucles:=true;exit;end;end;
{-----------------------------------------------------------------}
function IlyaDesBloques(fig:PfigureGeoplan):boolean;
var i:byte;
begin IlyaDesBloques:=false;
with fig^ do for i:=premOC to NbOC do with OC[i] do
	if libre and bloque then begin IlyaDesBloques:=true;exit;end;end;
{-----------------------------------------------------------------}
function IlyaDesProteges(fig:PfigureGeoplan):boolean;
var i:byte;
begin if fig^.OC[4].protege then begin IlyaDesProteges:=true;exit;end;
IlyaDesProteges:=false;
with fig^ do for i:=premOC to NbOC do with OC[i] do
	if protege and not protegeSaufRedefinition and not rappelLimite then begin
	IlyaDesProteges:=true;exit;end;end;
{-----------------------------------------------------------------}
function IlyaDesRappelsLimites(fig:PfigureGeoplan):boolean;
var i:byte;
begin IlyaDesRappelsLimites:=false;
with fig^ do for i:=premOC to NbOC do with OC[i] do
	if rappelLimite then begin IlyaDesRappelsLimites:=true;exit;end;end;
{-----------------------------------------------------------------}
function IlyaDesSaufRedefinition(fig:PfigureGeoplan):boolean;
var i:byte;
begin IlyaDesSaufRedefinition:=false;
with fig^ do for i:=premOC to NbOC do with OC[i] do
	if protegeSaufRedefinition then begin IlyaDesSaufRedefinition:=true;exit;end;end;
{-----------------------------------------------------------------}

function IlyaDesAccesInterdit(fig:PfigureGeoplan):boolean;
var i:byte;
begin IlyaDesAccesInterdit:=false;
with fig^ do for i:=1 to NbOC do with OC[i] do
	if accesInterdit then begin IlyaDesAccesInterdit:=true;exit;end;end;
{-----------------------------------------------------------------}
function IlyaDesDessinsLimites(fig:PfigureGeoplan):boolean;
var i:byte;
begin IlyaDesDessinsLimites:=false;
with fig^ do for i:=4 to NbOC do with OC[i] do if dessinable and(nuCdr<>0) then
	begin IlyaDesDessinsLimites:=true;exit;end;end;
{-----------------------------------------------------------------}
procedure  RemplitTexteFigure(fig:PfigureGeoplan;texteFigure:Pchar);
var i,j,NbCom:byte;donnees:string;nomCadre:chaine10;trouve:boolean;
	listeValeurs,listeOptionsInterdites:PlisteLignes;sautDeLigneFait:boolean;ensSelTraceEcrit:boolean;
  ensLigneDessinRetardee:byteSet;
  ligneIsoleeDePAED:string;posDansPAED:Pchar;
	procedure aj(bout:string);
	var boutPchar:array[0..255] of char;
	begin strPcopy(boutPchar,bout);strcat(texteFigure,boutPchar);end;
	procedure ajPhrN(numero:word); begin aj(#13#10+phraseDeNumero(numero));end;
	procedure ajPhrNSansSaut(numero:word); begin aj(phraseDeNumero(numero));end;
	procedure ajAdonnees(bout:mot;separateur:chaine10);
	begin if donnees='' then donnees:=bout else donnees:=donnees+separateur+bout;end;
	procedure ajPhrRemplie(numero:word);
	begin aj(phraseRemplie(numero,donnees,0));donnees:='';end;
  function isoleLigneDePAED(var posDansTexte:Pchar):string;
	{à la sortie, posDansTexte pointe sur la fin de la ligne
		et non le début de la ligne suivante}
	var finLigne:pchar;c:char;ligne,bout:string;chnum:string[10];numPhr:Word;po:byte;
	begin
		while posDansTexte^ in [#13,#10,#9,#0,' '] do begin
			if posDanstexte^=#0 then begin result:='';exit;end;
			inc(posDansTexte);end;
		finLigne:=posDansTexte;
		repeat inc(finLigne) until finLigne^ in [#13,#10,#0];
		dec(finLigne);while finLigne^=' ' do dec(finLigne);inc(finLigne);
		c:=finLigne^;finLigne^:=#0;
		if finLigne=posDansTexte then Ligne:='' else Ligne:=strpas(posdansTexte);
		finLigne^:=c;posDansTexte:=finLigne;
  if pos(sepcompact,ligne)=1 then begin {reconstruire la phrase}
    delete(ligne,1,length(sepCompact));
    chnum:='';
    while (ligne<>'')and(ligne[1] in ['0'..'9']) do begin chnum:=chnum+ligne[1];
    	delete(ligne,1,1);end;
    numPhr:=round(valeur(chnum));
    donnees:='';
    while pos(sepcompact,ligne)=1 do begin {récupération des données}
      delete(ligne,1,length(sepCompact));
      po:=pos(sepcompact,ligne);
      if po=0 then bout:=ligne else bout:=copy(ligne,1,po-1);
      donnees:=donnees+bout;if po<>0 then donnees:=donnees+';';
      delete(ligne,1,length(bout));
    	end;
    if donnees='' then ligne:=phraseDeNumero(numPhr)
    	else ligne:=phraseRemplie(numPhr,donnees,0);
  	end;
	result:=ligne;end;

begin with fig^ do begin StrCopy(texteFigure,'');
ensLigneDessinRetardee:=[];
case tableDesVariablesPartagees^.langueEnCours of
  Anglais:ajPhrNSansSaut(phrFigureGeoplanAnglais);
  Allemand:ajPhrNSansSaut(phrFigureGeoplanAllemand);
  Italien:ajPhrNSansSaut(phrFigureGeoplanItalien);
  Espagnol:ajPhrNSansSaut(phrFigureGeoplanEspagnol);
	else ajPhrNSansSaut(phrFigureGeoplanFrancais);
  end;
donnees:=chaine(numeroVersion);
ajPhrRemplie(phrNumeroVersion);
aj(#13#10);
if blocModeles<>nil then with PblocModeles(blocModeles)^ do
	for i:=1 to NbModelesMax do if modele[i]<>nil then with modele[i]^ do
		completeTexteFigure(fig,texteFigure);
aj(lignePositionRoxy(fig));aj(ligneDessin(fig,4));{dessin de Roxy}
{liste des objets sauf affichages et commandes}

if NbOC>NbOCpredef then aj(#13#10);
for i:=premOC to NbOC do with OC[i] do  
	if not (genre in [ge_affichage,ge_commande])or not commandesEtAffichagesTries then
	begin aj(ligneCreation(fig,i));
	if OC[i].libre then begin aj(ligneValeurLibre(fig,i));
		aj(lignePilotageClavier(fig,i));end;
	if dessinable then
  	with OC[i].GD do if (numRouge<=i)and(numBleu<=i)and(numVert<=i) then aj(ligneDessin(fig,i))
    else include(ensLigneDessinRetardee,i);
  if code=cm_fonctionDefinieParValeurs then begin {liste des valeurs}
		new(listeValeurs);remplitListeValeurs(fig,i,listeValeurs);
		with listeValeurs^ do if NbLignes>0 then for j:=1 to NbLignes do aj(lignes[j]);
		dispose(listeValeurs);end;
	end;
{liste des lignes de dessin retardees}
if ensLigneDessinRetardee<>[] then for i:=premOC to NbOC do if i in ensLigneDessinRetardee
	 then aj(ligneDessin(fig,i));
{liste des affichages}
if yCloison>0 then begin aj(#13#10);donnees:=chaine(yCloison);
	ajPhrRemplie(phrHauteurZoneAffichage);
	for i:=premOC to NbOC do with OC[i] do if genre=ge_affichage then begin
		if commandesEtAffichagesTries then begin
			aj(ligneCreation(fig,i));aj(ligneDessin(fig,i));end;
		aj(phraseRemplie(phrPositionDeLAffichage,
			nomOC(i)+';'+chaine(CR1(i))+';'+chaine(CR2(i)),decalage));
		end;
	{portage : curseurs}
	for i:=premOC to NbOC do with OC[i] do if avecCurseur then begin
		donnees:=nomOC(i)+';'+chaine(xCurseur)+';'+chaine(yCurseur);
		if pasCurseur>0 then donnees:=donnees+';'+chaine(pasCurseur);
		if longueurCurseur>0 then donnees:=donnees+';'+chaine(longueurCurseur);
		if pasCurseur>0 then
			if longueurCurseur>0 then aj(phraseRemplie(phrCurseurAvecPasLongueur,donnees,decalage))
			else aj(phraseRemplie(phrCurseurAvecPas,donnees,decalage))
		else if longueurCurseur>0 then aj(phraseRemplie(phrCurseurAvecLongueur,donnees,decalage))
		else aj(phraseRemplie(phrCurseur,donnees,decalage));
		end;
	end;
{liste des commandes}
if ilyaDesCommandes(fig) then begin aj(#13#10);
	for i:=premOC to NbOC do with OC[i] do if genre=ge_commande then begin
		if commandesEtAffichagesTries then aj(ligneCreation(fig,i));
		if code=cm_comPosition then begin
      donnees:='';
			for j:=1 to noCR do begin if donnees<>'' then donnees:=donnees+' ';
        donnees:=donnees+chaine(CR[nuCR+j-1]);
        if length(donnees)>60 then begin donnees:=nomOC(i)+';'+donnees;
          aj(phraseRemplie(phrParametresComPosition,donnees,decalage));
          donnees:='';
          end;
        end;
      if donnees<>'' then begin donnees:=nomOC(i)+';'+donnees;
         aj(phraseRemplie(phrParametresComPosition,donnees,decalage));end;
       {donnees:=nomOC(i)+';'+chaine(CR[nuCR]);
			for j:=2 to noCR do donnees:=donnees+' '+chaine(CR[nuCR+j-1]);
			aj(phraseRemplie(phrParametresComPosition,donnees,decalage));}

      end;
		end;
	end;
{liste des objets pilotés en boucle}
if ilyaDesBoucles(fig) then begin aj(#13#10);donnees:='';
	for i:=premOC to NbOC do with OC[i] do if pilotableEnboucle and enBoucle then begin
		ajAdonnees(nomOC(i),sepMot+' ');
		if length(donnees)>60 then ajPhrRemplie(phrPilotageEnboucle);end;
	if donnees<>'' then ajPhrRemplie(phrPilotageEnboucle);
	end;
{liste des objets bloqués}
if ilyaDesBloques(fig) then begin aj(#13#10);donnees:='';
	for i:=premOC to NbOC do with OC[i] do if libre and bloque then begin
		ajAdonnees(nomOC(i),sepMot+' ');
		if length(donnees)>60 then ajPhrRemplie(phrObjetsLibresBloques);end;
	if donnees<>'' then ajPhrRemplie(phrObjetsLibresBloques);
	end;
{libre actif au clavier}
if NlibreActif>0 then begin aj(#13#10);donnees:=nomOC(NlibreActif);
	ajPhrRemplie(phrLibreActif);end;
{sélectionPourTrace}
if ensSelectionTrace<>[] then begin aj(#13#10);donnees:='';ensSelTraceEcrit:=false;
	for j:=premOC to NbOC do if j in ensSelectionTrace then begin
		ajAdonnees(nomOCavecVecEtCrochets(j),sepMot+' ');
		if length(donnees)>60 then begin
			if ensSelTraceEcrit then ajPhrRemplie(phrSuiteSelectionTrace)
			 else ajPhrRemplie(phrSelectionTrace);
			ensSelTraceEcrit:=true;
			end;
		end;
	if donnees<>'' then if ensSelTraceEcrit then ajPhrRemplie(phrSuiteSelectionTrace)
		else ajPhrRemplie(phrSelectionTrace);
	end;
{liste des limitations de dessin}
if ilyaDesDessinsLimites(fig) then begin aj(#13#10);
	for i:=premOC to NbOC do if (OC[i].genre=ge_Cadre) then begin donnees:='';
		for j:=4 to NbOC do with OC[j] do if dessinable and(nuCdr=i) then
			ajAdonnees(nomOCavecVecEtCrochets(j),sepMot+' ');
		if donnees<>'' then begin donnees:=nomOC(i)+';'+donnees;
			ajPhrRemplie(phrDessinLimite);end;
		end;
	end;
{les paramètres pour la copie ajustée ou l'impression}
donnees:=ligneLimiteImage(fig);{dimensoins du double cadre}
if donnees<>'' then begin aj(#13#10);aj(donnees);end;
if copieImpressionMMdefaut>0 then begin {paragraphe non reconnu par GeoplanW}
  aj(#13#10);ajPhrNSansSaut(phrPrefCopieImpression);
  if copieImpressionLargeurImageDefaut then donnees:=phraseDeNumero(MotLargeurImage)
    else donnees:=phraseDeNumero(MotUniteUoxy);
  donnees:=donnees+';'+chaine(copieImpressionMMdefaut);
  aj(phraseRemplie(phrLargeurParDefaut,donnees,2));
  {code pour limitation à un cadre défini par l'utilisateur}
  {if copieImpressionCadreDefaut<>0 then begin
   	donnees:=nomOC(copieImpressionCadreDefaut);
    aj(phraseRemplie(phrCadreParDefaut,donnees,2));end;}
  case typeDeCopieParDefaut of
    typCopie_VectoriseeCouleur:donnees:=phraseDeNumero(MotVectoriseCouleur);
    typCopie_VectoriseeNoirEtBlanc:donnees:=phraseDeNumero(MotVectoriseCouleur);
    else donnees:=phraseDeNumero(MotPointParPointCouleur);
    end;
  aj(phraseRemplie(phrTypeDeCopieParDefaut,donnees,2));donnees:='';
  end;
{repère par défaut}
if repereEnCours>NbOCpreDef then begin aj(#13#10);
	donnees:=nomOC(repereEnCours);ajPhrRemplie(phrRepereParDefaut);end;
{unité de longueur par défaut}
if uniteDeLongueurEnCours>NbOCpreDef then begin aj(#13#10);
	donnees:=nomOC(uniteDeLongueurEnCours);
	ajPhrRemplie(phrUniteDeLongueurParDefaut);end;
{unité d'angle par défaut}
if degresEnCours then begin aj(#13#10);ajphrN(phrAnglesEnDegresParDefaut);end;
{liste des objets protégés}
if ilyaDesProteges(fig) then begin aj(#13#10);donnees:='';
	if OC[4].protege then ajAdonnees(nomOCavecVecEtCrochets(4),sepMot+' ');
	for i:=premOC to NbOC do with OC[i] do if protege and not protegeSaufRedefinition
	and not rappelLimite then begin
		ajAdonnees(nomOCavecVecEtCrochets(i),sepMot+' ');
		if length(donnees)>60 then ajPhrRemplie(phrObjetsProteges);end;
	if donnees<>'' then ajPhrRemplie(phrObjetsProteges);
	end;
{liste des objets à rappels limités}
if ilyaDesRappelsLimites(fig) then begin aj(#13#10);donnees:='';
	for i:=premOC to NbOC do with OC[i] do if rappelLimite then begin
		ajAdonnees(nomOCavecVecEtCrochets(i),sepMot+' ');
		if length(donnees)>60 then ajPhrRemplie(phrObjetsArappelLimite);end;
	if donnees<>'' then ajPhrRemplie(phrObjetsArappelLimite);
	end;
{liste des objets protégés sauf d'une redéfinition}
if ilyaDesSaufRedefinition(fig) then begin aj(#13#10);donnees:='';
	for i:=premOC to NbOC do with OC[i] do if protegeSaufRedefinition then begin
		ajAdonnees(nomOCavecVecEtCrochets(i),sepMot+' ');
		if length(donnees)>60 then ajPhrRemplie(phrProtegerSaufRedefinition);end;
	if donnees<>'' then ajPhrRemplie(phrProtegerSaufRedefinition);
	end;

{liste des objets d'accès interdit}
if ilyaDesAccesInterdit(fig) then begin aj(#13#10);donnees:='';
	for i:=1 to NbOC do with OC[i] do if accesInterdit then begin
		ajAdonnees(nomOCavecVecEtCrochets(i),sepMot+' ');
		if length(donnees)>60 then ajPhrRemplie(phrObjetsAccesInterdit);end;
	if donnees<>'' then ajPhrRemplie(phrObjetsAccesInterdit);
	end;
{import actif}
if import then ajPhrN(phrImportationActive);
{pas de noms de points}
if not oklettres then ajphrN(phrNomDesPointsNonAffiches);
{délai de mise à l'heure si non standard}
if delaiTemps<>delaiTempsDefaut then begin aj(#13#10);
	donnees:=chaine(delaiTemps);ajPhrRemplie(phrDelaiDeMiseAlheure);end;
{phrases programmeur enregistrées dans le texte de la figure}
if not exportAutorise then ajPhrN(phrExportationInterdite);
if creationObjetsHShorsCFG then if creerHS then ajPhrN(phrAutoriserCreationDesHS)
	else ajPhrN(phrInterdireCreationDesHS);
if changementDeCadrageInterdit then ajphrN(phrChangementDeCadrageInterdit);
if chainecouleurFond<>'' then begin aj(#13#10);
	donnees:=texteCouleurRVBL(couleurFondParTexte);ajPhrRemplie(phrCouleurDeFond);end;
{objets aimantés}
sautDeLigneFait:=false;
for i:=premOC to NbOC do with OC[i] do if (code=cm_pointLibre)and(numeroAimant<>0) then begin
	if not sautDeLigneFait then begin aj(#13#10);sautDeLigneFait:=true;end;
		donnees:=nomOC(i)+';'+nomOC(numeroAimant);
		ajPhrRemplie(phrPointLibreColle);end;
{alias}
sautDeLigneFait:=false;
for i:=premOC to NbOC do with OC[i] do if (genre=ge_point)and(alias(i)<>'') then begin
	 if not sautDeLigneFait then begin aj(#13#10);sautDeLigneFait:=true;end;
	 donnees:=nomOC(i)+';'+alias(i);
	 if OC[i].GD.Aremplir then ajPhrRemplie(phrGrosAlias)else  ajPhrRemplie(phrAlias);end;
{liste des options interdites}
new(listeOptionsInterdites);
remplitListeOptionsInterdites(fig,listeOptionsInterdites);
with listeOptionsInterdites^ do if NbLignes>0 then begin
	aj(#13#10);
	for i:=1 to NbLignes do aj(lignes[i]);end;
dispose(listeOptionsInterdites);

if demarrerAffichageEnGrosCaractere then ajphrN(phrDemarrerAffichageEnGrosCaracteres);
{paragrapheAexecutionDifferee}
{restituer ici la langue de sauvegarde}
if paragrapheAexecutionDifferee<>nil then begin
  posDansPAED:= paragrapheAexecutionDifferee;
  repeat ligneIsoleeDePAED:=isoleLigneDePAED(posDansPAED);
  	if ligneIsoleeDePAED<>'' then aj(#13#10+ligneIsoleeDePAED);
  until ligneIsoleeDePAED='';
  {aj(#13#10);
	strCat(TexteFigure,paragrapheAexecutionDifferee);}end;
{fin du paragraphe à exécution différée}
aj(#13#10);
ajPhrN(phrCommentaire);aj(#13#10);
{commentaire}
if commentaire<>NIL then begin {ajPhrN(phrCommentaire);aj(#13#10);}
	StrCat(TexteFigure,commentaire);end;
ajPhrN(phrFinDeLaFigure);
end;end;
{-----------------------------------------------------------------}
function RemplitTexteOptionsInterdites(fig:PfigureGeoplan;texte:Pchar):boolean;
var i:byte;listeOptionsInterdites:PlisteLignes;
	procedure aj(bout:string);
	var boutPchar:array[0..255] of char;
	begin strPcopy(boutPchar,bout);strcat(texte,boutPchar);end;

begin with fig^ do begin
if ensembleOptions=[0..255] then begin remplitTexteOptionsInterdites:=false;exit;end;
StrCopy(texte,'');new(listeOptionsInterdites);
remplitListeOptionsInterdites(fig,listeOptionsInterdites);
with listeOptionsInterdites^ do if NbLignes>0 then begin aj(#13#10);
	for i:=1 to NbLignes do aj(lignes[i]);end;
dispose(listeOptionsInterdites);remplitTexteOptionsInterdites:=true;
end;end;
{-----------------------------------------------------------------}
procedure copieTexteFigure(fig:PfigureGeoplan);
var texteFigure,copie:Pchar;handleTexte:Thandle;
		fileHandle:integer;
begin getMem(texteFigure,tailleMaxTexteFigure+1);remplitTexteFigure(fig,texteFigure);
handleTexte:=globalAlloc(gmem_moveable or gmem_discardable,strLen(TexteFigure)+1);
copie:=globalLock(handleTexte);strCopy(copie,texteFigure);globalUnLock(handleTexte);
openClipBoard(fig^.fenetre);emptyClipBoard;
setClipBoardData(cf_text,handleTexte);closeClipboard;
freeMem(texteFigure,tailleMaxTexteFigure+1);end;
{-----------------------------------------------------------------}
function SauveConstruction(NomComplet:string;Fig:PfigureGeoplan):integer;
var texteFigure:Pchar;reussi:boolean;
begin getMem(texteFigure,tailleMaxTexteFigure+1);
remplitTexteFigure(fig,texteFigure);
reussi:=GPenregistreTexte(texteFigure,nomComplet);
if reussi then result:=0 else result:=1;
if reussi and Fig.figureDeGeoplace then with tableDesVariablesPartagees^ do begin
  	while (nomComplet<>'') and (nomComplet[length(nomComplet)]<>PathDelim) do delete(nomComplet,length(nomComplet),1);{portage : séparateur de chemin \ -> PathDelim}
    dernierRepertoireUtilise:=nomComplet;end;
freeMem(texteFigure,tailleMaxTexteFigure+1);end;
{-----------------------------------------------------------------}
function GPsauveFigure(numero:integer;nomDuFichier:pchar):integer;
var reussi:integer;nomLoc:string;
begin if existeFigureDeNumero(numero) then begin
nomLoc:=strpas(nomDufichier);
reussi:=sauveConstruction(nomLoc,tableDesFigures[numero]);
if reussi=0 then with tableDesFigures[numero]^ do begin
	nomFichierComplet:=nomLoc;
	repeat delete(nomLoc,length(nomLoc),1) until nomLoc[length(nomLoc)]='.';
	delete(nomLoc,length(nomLoc),1);
	if pos(':',nomLoc)>0 then delete(nomLoc,1,pos(':',nomLoc));
	while pos(PathDelim,nomLoc)>0 do delete(nomLoc,1,pos(PathDelim,nomLoc));{portage : séparateur de chemin \ -> PathDelim}
	nomFigure:=nomLoc+' : ';
	nomFic:=nomLoc;
	figureModifiee:=false;
	end;
result:=reussi;
end else result:=1;end;
{-----------------------------------------------------------------}
function GPsauveFigureSous(numero:integer;nomInitial:string):pchar;
var reussi:boolean;nomLoc:string;dialogueSauverSousLocal:TSaveDialog;
begin result:='';
dialogueSauverSousLocal:=TSaveDialog.Create(Application);
dialogueSauverSousLocal.options:=[ofOverwritePrompt,ofHideReadOnly,ofEnableSizing];
dialogueSauverSousLocal.DefaultExt:='g2w';
dialogueSauverSousLocal.Filter:=FiltreToutesCasses(GPphraseSansEtCommercial(phrFigureGeoplanPourOuvrir)
	+'s (*.g2w)|*.g2w');
dialogueSauverSousLocal.fileName:=nomInitial;
dialogueSauverSousLocal.title:=dialogueSauverSousLocal.fileName+' : '+GPphraseSansEtCommercial(cm_FileSaveAs);
repeat reussi:=dialogueSauverSousLocal.execute;
	if not reussi then begin dialogueSauverSousLocal.free;exit;end;
  nomLoc:=dialogueSauverSousLocal.fileName+#0;
	reussi:=GPsauveFigure(numero,@nomLoc[1])=0;
until reussi;
result:=@nomLoc[1];
dialogueSauverSousLocal.free;
end;
{-----------------------------------------------------------------}
function GPfigureModifiee(numero:integer):integer;
begin result:=0;if not existeFigureDeNumero(numero) then exit;
with tableDesFigures[numero]^ do if
	figureModifiee then result:=1 else result:=0;end;
{-----------------------------------------------------------------}
begin commandesEtAffichagesTries:=true;end.
