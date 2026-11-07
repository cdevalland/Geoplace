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
pris connaissance de la licence CeCILL, et que vous en avez accepté les termes
termes.}
{version delphi du 09-01-2002}
unit GPpreMob;
interface
uses GCconst,GPconst,baseType,baseProc,Messages,GPbasCal,FenExpr,GPnumero,GPtype,
	GPconstr,GPdesFig,
	GPctExpr,GPctrl,Windows,SysUtils;

procedure reConstruitPartieMobile(fig:PfigureGeoplan);
procedure ReCalculeMobilite(fig:PfigureGeoplan);
function bougePartieMobile(fig:PfigureGeoplan;c:char):boolean;
procedure prepareMobilite(fig:PfigureGeoplan;num:byte);
procedure executeCommandeImport(fig,FigExport:PFigureGeoplan);
procedure ExportePosition(fig:PfigureGeoplan);
procedure ExporteMouvement(fig:PfigureGeoplan;Action:byte);export;
function modifiePas(fig:PfigureGeoplan;coef:real):boolean;
procedure importeMouvement(fig:PfigureGeoplan);
procedure GPimporteMouvement(numFig:integer);export;
procedure recolleCollesSaufLibreActif(fig:PfigureGeoplan;var ens:byteSet);
{cette procedure n'est appelée que si le libre actif a été bougé par souris ou clavier
et qu'il était aimanté, et que son déplacement a été accepté, pour le cas ou d'autres
points seraient aussi aimantés}

implementation

procedure recolleCollesSaufLibreActif(fig:PfigureGeoplan;var ens:byteSet);
var i,j:byte;ens2:byteSet;Xprec,Yprec:real;
{cette procedure n'est appelée que si le libre actif a été bougé par souris ou clavier
et qu'il était aimanté, et que son déplacement a été accepté, pour le cas ou d'autres
points seraient aussi aimantés}
begin with fig^ do begin ens:=[NlibreActif];
completeAvecDescendants(fig,ens);
for j:=premOC to NbOC do with OC[j] do if (j<>NlibreActif)and(code=cm_pointLibre)
	and(numeroAimant<>0)and(numeroAimant in ens)and not OC[numeroAimant].HS
	and not pointsConfondus(fig,j,numeroAimant) then begin
	Xprec:=CR[nuCR];Yprec:=CR[nuCR+1];
	ens2:=[j];completeAvecDescendants(fig,ens2);
	CR[nuCR]:=CR1(numeroAimant);CR[nuCR+1]:=CR2(numeroAimant);
	for i:=premOC to NbOC do if i in ens2 then construitObjet(fig,i);
	if not OC[numeroAimant].HS and pointsConfondus(fig,j,numeroAimant) then
		{on accepte}ens:=ens+ens2
	else begin {on renonce et on remet comme avant}
		CR[nuCR]:=Xprec;CR[nuCR+1]:=Yprec;
		for i:=premOC to NbOC do if i in ens2 then construitObjet(fig,i);
		end;
	end;
end;end;
{-----------------------------------------------------------------}
function modifiePas(fig:PfigureGeoplan;coef:real):boolean;
var ancienPas,nouveauPas:real;
begin with fig^ do begin
if (NlibreActif=0)or OC[NlibreActif].pasNonModifiable then begin
	modifiePas:=false;exit;end;
with OC[NlibreActif] do begin ancienPas:=CR[noCR+NuCR-1];
	nouveauPas:=ancienPas*coef;
	if code in [cm_pointAcoordonneesEntieres,cm_pointAabscisseEntiere,cm_variableEntiere,
	cm_variableEntiereLibre] then
		begin nouveauPas:=round(nouveauPas);
		if nouveauPas<1 then nouveauPas:=1;end;
	CR[noCR+NuCR-1]:=nouveauPas;
	modifiePas:=ancienPas<>nouveauPas;
	figureModifiee:=true;
end;end;end;
{-----------------------------------------------------------------}
function calculePasEffectif(fig:PfigureGeoplan):real;
var largeur,pas:real;
begin with fig^,OC[NLibreActif] do begin pas:=1;result:=1;if HS then exit;
 case code of
	cm_PointLibre:begin pas:=CR3(NlibreActif);{par rapport à Roxy}
		if not pilotageNonParDefaut then {par rapport à la largeur de la fenetre}
			pas:=pas*(CR[8]-CR[7]);end;
	cm_PointMobileSurSegment:if pilotageNonParDefaut{pas/largeur de la fenetre}then
		pas:=CR4(NlibreActif)*(CR[8]-CR[7])/normeN(AN1(NLibreActif),AN2(NLibreActif))
		else {pas/longueur du segment}pas:=CR4(NlibreActif);
	cm_pointMobileSurDroite,cm_PointMobileSurdemiDroite:
		if pilotageNonParDefaut{pas/Droite}then pas:=CR4(NlibreActif)
		else {par rapport à la largeur de la fenetre}
			pas:=CR4(NlibreActif)*(CR[8]-CR[7])/normeN(AN1(NLibreActif),AN2(NLibreActif));
	cm_pointDansCadre:begin pas:=CR5(NlibreActif);{par rapport à Roxy}
		if not pilotageNonParDefaut then {par rapport à la largeur de la fenetre}
			pas:=pas*(CR[8]-CR[7]);end;{ajustement ultérieur par rapport au cadre}
	cm_PointMobileSurCercle:begin pas:=CR4(NlibreActif);{à ramener aux radians}
		if pilotageNonParDefaut then {par rapport à la largeur de la fenetre}
			pas:=pas*(CR[8]-CR[7])/CR3(AN1(NlibreActif))
		else {par rapport à un tour}pas:=pas*2*Pi;end;
	cm_PointACoordonneesEntieres:begin pas:=roundSecurite(CR5(NlibreActif));
		if pas<1 then pas:=1;end;
	cm_PointAabscisseEntiere:begin pas:=roundSecurite(CR4(NlibreActif));
		if pas<1 then pas:=1;end;
	cm_VariableReelle:begin largeur:=abs(CR3(NLibreActif)-CR2(NLibreActif));
		pas:=CR5(NlibreActif);
		if largeur=0 then pas:=0 else pas:=pas/largeur;end;
	cm_VariableEntiere:begin {largeur:=abs(CR3(NLibreActif)-CR2(NLibreActif));}
		pas:=roundSecurite(CR5(NlibreActif));if pas<1 then pas:=1;
		{if pas>largeur then pas:=0 else pas:=pas/largeur;}end;
	cm_VariableReelleLibre:pas:=CR2(NlibreActif);
	cm_VariableEntiereLibre:pas:=round(CR2(NlibreActif));
	cm_PointMobileSurArc:if pilotageNonParDefaut {pas/largeur de la fenetre}
		then begin largeur:=CR5(AN1(NlibreActif))-CR4(AN1(NlibreActif));{arc en degrés}
			if largeur<0 then largeur:=largeur+360;
			largeur:=largeur*pi/180;{arc en radians}
			largeur:=largeur*2*CR3(AN1(NlibreActif));{arc en Uoxy}
			largeur:=largeur/(CR[8]-CR[7]);{arc en largeur de fenetre}
			if largeur=0 then pas:=0 else pas:=CR4(NlibreActif)/largeur;
		end else pas:=CR4(NlibreActif);{pas/longueur de l'arc}
	end;
calculePasEffectif:=pas;
end;end;
{-----------------------------------------------------------------}
procedure reConstruitPartieMobile(fig:PfigureGeoplan);
var i:byte;
begin with fig^ do
 for i:=NLibreActif to NbOC do	if OC[i].LieAuLibreActif then
	construitObjet(fig,i);
end;
{-----------------------------------------------------------------}
procedure ErgonomieMobilite(fig:PfigureGeoplan);
var X,Y:real;
begin with fig^ do with OC[NLibreActif] do if not HS then
 case code of
	cm_PointLibre,cm_PointDansCadre,cm_PointACoordonneesEntieres:begin
	 adapt[to_haut]:=to_haut;adapt[to_bas]:=to_bas;
	 adapt[to_droite]:=to_droite;adapt[to_gauche]:=to_gauche;end;
	cm_PointMobileSurSegment,cm_PointMobileSurDroite,cm_PointMobileSurdemiDroite,
		cm_PointMobileSurArc,cm_pointAabscisseEntiere:begin
		if code=cm_PointMobileSurArc then vecteurN(AN1(AN1(NLibreActif)),AN2(AN1(NLibreActif)),X,Y)
		else vecteurN(AN1(NLibreActif),AN2(NLibreActif),X,Y);
		{on adapte les actions des flèches au vecteur directeur de la tangente ou de la droite}
		if X>0 then begin adapt[to_droite]:=to_haut;adapt[to_gauche]:=to_bas;end
		else begin adapt[to_droite]:=to_bas;adapt[to_gauche]:=to_haut;end;
		if Y>0 then begin adapt[to_haut]:=to_haut;adapt[to_bas]:=to_bas;end
		else begin adapt[to_haut]:=to_bas;adapt[to_bas]:=to_haut;end;
	 end;
	cm_PointMobileSurCercle,cm_VariableEntiere,cm_VariableReelle,
		cm_VariableEntiereLibre,cm_VariableReelleLibre:
	 begin adapt[to_haut]:=to_haut;adapt[to_bas]:=to_bas;
		adapt[to_droite]:=to_haut;adapt[to_gauche]:=to_bas;end;
 end;{case}
end;
{-----------------------------------------------------------------}
procedure ReCalculeMobilite(fig:PfigureGeoplan);
var i,j,k:byte;ensLies,ensAnte:byteSet;
		antecedantLieAuLibreActif:boolean;
begin with fig^ do begin
for i:=premOC to NbOC do OC[i].RecoitBooleen(rb_LieAuLibreActif,false);
ensLies:=[NLibreActif];
OC[NlibreActif].RecoitBooleen(rb_LieAuLibreActif,true);
for i:=NLibreActif+1 to NbOC do with OC[i] do begin
	ensembleAntecedents(fig,i,ensAnte);
	if ensAnte*ensLies<>[] then include(ensLies,i);
	if (i in ensLies) and (nuModele=0)and (code=cm_CourbeLieu) and (NLibreActif=AN2(i))
		then exclude(ensLies,i);
		{on ne modifie pas une courbe lieu lorsqu'on agit sur son pilote}
	if i in ensLies then RecoitBooleen(rb_LieAuLibreActif,true);
		end;{for i...}end;end;
{-----------------------------------------------------------------}
procedure prepareMobilite(fig:PfigureGeoplan;num:byte);
var i:byte;
begin if fig^.OC[num].HS then exit;
fig^.NLibreActif:=num;reCalculeMobilite(fig);ergonomieMobilite(fig);end;
{-----------------------------------------------------------------}
procedure executeCommandeImport(fig,FigExport:PFigureGeoplan);
{les variables libres de fig prennent les valeurs des variables
	(libres ou liées) de même nom de FigExport}
var i,numImport,numExport:byte;ExisteVarMemeNom:boolean;coef,X1:real;
		ens:byteSet;
	function NumVarExport:byte;{rend le n° de la variable de figExport
		qui porte le même nom que l'objet n°NumImport de fig}
	var i:byte;
	begin with figExport^ do begin result:=0;
	i:=numOCselonGenre(fig^.nomOC(numImport),ge_scalaire);
	ExisteVarMemeNom:=(i>0)and not(OC[i].HS);
	if existeVarMemeNom then begin NumVarExport:=i;coef:=CR1(i);end;
	end;end;

begin with fig^ do begin
if tableDEsVariablesPartagees^.fenetreannexeOuverte then exit;
ens:=[];
for i:=premOC to NbOC do with OC[i] do
	if (code=cm_VariableReelleLibre)and not HS then begin
		numImport:=i;NumExport:=NumVarExport;
		if ExisteVarMemeNom then begin
	CR[nuCR]:=coef;include(ens,numImport);end;end;
reconstruitEtRedessineAvecDescendants(fig,ens);end;end;
{-----------------------------------------------------------------}
procedure ExportePosition(fig:PfigureGeoplan);
var i,numVar:byte;variableModifiee:boolean;
begin with tableDesVariablesPartagees^,fig^ do begin variableModifiee:=false;
if not exportAutorise or not ilyaDesFiguresImportatrices then exit;
for i:=1 to NbVarImport do begin
	numVar:=numOCselonNomAvecVec(varImport_nom[i]);
	if numVar=0 then continue;
	if (CR1(numVar)=varImport_valeur[i])
	and(OC[numVar].HS=varImport_HS[i]) then continue;
	varImport_HS[i]:=OC[numVar].HS;
	if not OC[numVar].HS then varImport_valeur[i]:=CR1(numVar);
	variableModifiee:=true;
	end;
if variableModifiee then previentFiguresImportatricesSaufMoi(fenetre);
end;end;
{------------------------------------------------------------------}
procedure ExporteMouvement(fig:PfigureGeoplan;Action:byte);
{chaque figure (autre que fig) de la table des fig qui a son booléen Import à true reçoit
le mouvement}
begin with fig^ do if not figureDeGeoplace then
	SendMessage(fenetreControle,WM_KEYUP,BasePourKeyUp+8+Action,NlibreActif);
 {0 pour mouvement à la souris
	1 pour mouvement au clavier
	2 pour mouvement par commande d'affectation
	3 pour mouvement par commande de position
	4 pour mouvement par commande d'affectation aléatoire
	5 pour mouvement par le temps (time)
  16 pour un simple click sur un point libre}
if Action<>16 then exportePosition(fig);end;
{------------------------------------------------------------------}
procedure importeMouvement(fig:PfigureGeoplan);
var i:byte;
begin with fig^ do begin
if blocImportFig=nil then exit;
with blocImportFig^ do begin
if ensembleDesVariablesModifiees=[] then exit;
for i:=1 to varFig_NbImportees do
	if varFig_num[i] in ensembleDesVariablesModifiees then begin
	OC[varFig_num[i]].HS:=varFig_HS[i];
	if not varFig_HS[i] then CR[OC[varFig_num[i]].nuCR]:=varFig_valeur[i];
	end;
reconstruitEtRedessineAvecDescendants(fig,ensembleDesVariablesModifiees);
ensembleDesVariablesModifiees:=[];	
end;end;end;
{------------------------------------------------------------------}
procedure GPimporteMouvement(numFig:integer);
begin if existeFigureDeNumero(numFig) then
importeMouvement(TableDesFigures[numFig]);end;
{-----------------------------------------------------------------}
function bougePartieMobile(fig:PfigureGeoplan;c:char):boolean;
var XX,YY,largInt,pasEffectif,Nmin,Nmax:real;n1:byte;
var X0,Y0:real;colleAvant:boolean;ens:byteSet;
	function cardinalDintervalle:real;{pour variable entière sur intervalle}
	var Xmax,Xmin,Nmax:real;
	begin with fig^ do begin Xmin:=CR2(NLibreActif);Xmax:=CR3(NLibreActif);
		if Xmin>Xmax then begin Nmin:=Xmin;Xmin:=Xmax;Xmax:=Nmin;end;
		Nmin:=round(Xmin);Nmax:=round(Xmax);
		if Nmin<Xmin-1E-10 then Nmin:=Nmin+1;
		if Nmax>Xmax+1E-10 then Nmax:=Nmax-1;
		Xmax:=Nmax-Nmin+1;if Xmax<0 then Xmax:=0;
		cardinalDintervalle:=Xmax;
	end;end;
	procedure moduloReal;{pour variable entière sur intervalle}
	var NInt,ZZ:real;
	begin with fig^ do begin YY:=CR1(NLibreActif);{ancienne}
	YY:=YY+pasEffectif;{nouvelle}
	YY:=YY-Nmin;{écart par rapport au minimum de l'intervalle}
	Nint:=YY/XX;{nombre de fois qu'il faut retirer le cardinal}
	if (Nint>0) then Nint:=trunc(Nint) else begin ZZ:=trunc(Nint);
		if ZZ>Nint then ZZ:=ZZ-1;Nint:=ZZ;end;
	YY:=Nmin+YY-Nint*XX;{on revient dans l'intervalle};
	CR[OC[NlibreActif].nuCR+3]:=(YY-Nmin)/largInt;{on se ramène sur [0,1]}
	end;end;
begin with fig^ do begin bougePartieMobile:=true;X0:=0;Y0:=0;colleAvant:=false;
if (NLibreActif=0)or(OC[NlibreActif].HS) then begin
	bougePartieMobile:=false;exit;end;
ergonomieMobilite(fig);
c:=adapt[c]; {pour une meilleure ergonomie de la mobilite}
pasEffectif:=calculePasEffectif(fig);
sauvegardeInutile:=false;
with OC[NLibreActif] do case code of
  cm_PointLibre:begin
    if numeroAimant<>0 then begin X0:=CR[nuCR];Y0:=CR[nuCR+1];
       colleAvant:=not OC[numeroAimant].HS and pointsConfondus(fig,NlibreActif,numeroAimant);
       end;
    case c of
	    to_haut:CR[nuCR+1]:=CR[nuCR+1]+pasEffectif;
	    to_bas:CR[nuCR+1]:=CR[nuCR+1]-pasEffectif;
	    to_droite:CR[nuCR]:=CR[nuCR]+pasEffectif;
	    to_gauche:CR[nuCR]:=CR[nuCR]-pasEffectif;end;
		end;
	cm_PointACoordonneesEntieres:case c of
	 to_haut:CR[nuCR+3]:=CR[nuCR+3]+pasEffectif;
	 to_bas:CR[nuCR+3]:=CR[nuCR+3]-pasEffectif;
	 to_droite:CR[nuCR+2]:=CR[nuCR+2]+pasEffectif;
	 to_gauche:CR[nuCR+2]:=CR[nuCR+2]-pasEffectif;end;
	cm_PointMobileSurDroite,cm_PointMobileSurCercle,cm_pointAabscisseEntiere:
		if c=to_haut then CR[nuCR+2]:=CR[nuCR+2]+pasEffectif else CR[nuCR+2]:=CR[nuCR+2]-pasEffectif;
	cm_PointDansCadre:begin n1:=AN1(NlibreActif);case c of
		to_haut:begin pasEffectif:=pasEffectif/(CR3(n1)-CR1(n1));
			if CR[nuCR+3]<1-pasEffectif then CR[nuCR+3]:=CR[nuCR+3]+pasEffectif;end;
		to_bas:begin pasEffectif:=pasEffectif/(CR3(n1)-CR1(n1));
			if CR[nuCR+3]>pasEffectif then CR[nuCR+3]:=CR[nuCR+3]-pasEffectif;end;
		to_droite:begin pasEffectif:=pasEffectif/(CR4(n1)-CR2(n1));
			if CR[nuCR+2]<1-pasEffectif then CR[nuCR+2]:=CR[nuCR+2]+pasEffectif;end;
		to_gauche:begin pasEffectif:=pasEffectif/(CR4(n1)-CR2(n1));
			if CR[nuCR+2]>pasEffectif then CR[nuCR+2]:=CR[nuCR+2]-pasEffectif;end;
		end;end;
	cm_VariableReelle:
		if c=to_haut then begin {augmenter}if not enBoucle and(CR[nuCR+3]=1) then
			begin bougePartieMobile:=false;exit;end;
			 CR[nuCR+3]:=CR[nuCR+3]+pasEffectif;
			 if CR[nuCR+3]>1 then if enBoucle then CR[nuCR+3]:=CR[nuCR+3]-1
				 else CR[nuCR+3]:=1;
			end
		else begin {diminuer} if not enBoucle and(CR[nuCR+3]=0) then
			begin bougePartieMobile:=false;exit;end;
			 CR[nuCR+3]:=CR[nuCR+3]-pasEffectif;
			 if CR[nuCR+3]<0 then if enBoucle then begin
					if CR[nuCR+3]<-1E-10 then CR[nuCR+3]:=CR[nuCR+3]+1
						else CR[nuCR+3]:=0;end
				 else CR[nuCR+3]:=0;
			end;
	cm_VariableReelleLibre,cm_variableEntiereLibre:
		if c=to_haut then {augmenter}CR[nuCR]:=CR[nuCR]+pasEffectif
		else {diminuer}CR[nuCR]:=CR[nuCR]-pasEffectif;
	cm_VariableEntiere:begin {le pas reçu est absolu et non relatif à l'intervalle}
		if abs(pasEffectif)>1E8 then begin bougePartieMobile:=false;exit;end;
		largint:=abs(CR3(NLibreActif)-CR2(NLibreActif));
		if largint=0 then begin bougePartieMobile:=false;exit;end;
		if c=to_haut then begin {augmenter}
			if not enBoucle and(CR[nuCR+3]=1) then
				begin bougePartieMobile:=false;exit;end;
			CR[nuCR+3]:=CR[nuCR+3]+pasEffectif/largint;
			if CR[nuCR+3]>1 then if not enBoucle then CR[nuCR+3]:=1
			else{on sort alors que le pilotage est en boucle}begin
				XX:=cardinalDintervalle;
				if XX<2 then begin {moins de 2 valeurs: on renonce à bouger}
					CR[nuCR+3]:=CR[nuCR+3]-pasEffectif/largint;{on revient en arrière}
					bougePartieMobile:=false;exit;end;
				moduloReal;{recalcul commun aux augmentations, diminutions}
			end;
		end else begin {diminuer}
			if not enBoucle and(CR[nuCR+3]=0) then
				begin bougePartieMobile:=false;exit;end;
			pasEffectif:=-pasEffectif;
			CR[nuCR+3]:=CR[nuCR+3]+pasEffectif/largint;
			if CR[nuCR+3]<0 then if not enBoucle then CR[nuCR+3]:=0
			else{on sort alors que le pilotage est en boucle}begin
				XX:=cardinalDintervalle;
				if XX<2 then begin {moins de 2 valeurs: on renonce à bouger}
					CR[nuCR+3]:=CR[nuCR+3]-pasEffectif/largint;{on revient en arrière}
					bougePartieMobile:=false;exit;end;
				moduloReal;{recalcul commun aux augmentations, diminutions}
			end;
		end;
		end;
	cm_PointMobileSurSegment,cm_PointMobileSurDemiDroite,cm_PointMobileSurArc:
		 if c=to_haut then
			begin
			 if (code<>cm_PointMobileSurDemiDroite)and(CR[nuCR+2]=1) then
				begin bougePartieMobile:=false;exit;end;
			 CR[nuCR+2]:=CR[nuCR+2]+pasEffectif; {pt/demi-dr non limité en plus}
			 if (code<>cm_PointMobileSurDemiDroite)and(CR[nuCR+2]>1) then CR[nuCR+2]:=1;
			end
			else
			 begin
				if CR[nuCR+2]=0 then begin bougePartieMobile:=false;exit;end;
				CR[nuCR+2]:=CR[nuCR+2]-pasEffectif;
				if CR[nuCR+2]<0 then CR[nuCR+2]:=0;
			 end;
	end; {case code of}
with OC[NlibreActif] do if numeroAimant<>0 then begin reconstruitPartieMobile(fig);
	if OC[numeroAimant].HS then if not colleAvant then begin {on renonce à coller}
			reDessinePartieMobile(fig);ExporteMouvement(fig,1);exit;end
		else begin {on renonce à bouger}
			CR[nuCR]:=X0;CR[nuCR+1]:=Y0;reconstruitPartieMobile(fig);
			exit;end;
	{à partir d'ici, l'aimant n'est pas HS}
	X0:=CR[nuCR];Y0:=CR[nuCR+1];{coordonnées proposées par le clavier}
	CR[nuCR]:=CR1(numeroAimant);CR[nuCR+1]:=CR2(numeroAimant);
	reconstruitPartieMobile(fig);
	if OC[numeroAimant].HS or not pointsConfondus(fig,NlibreActif,numeroAimant) then begin
		 {on renonce à coller}
		 CR[nuCR]:=X0;CR[nuCR]:=Y0;reconstruitPartieMobile(fig);
		 reDessinePartieMobile(fig);ExporteMouvement(fig,1);
		 exit;end
	else begin
		{il faudrait ici rechercher d'autres points aimantes}
		recolleCollesSaufLibreActif(fig,ens);
		redessineEnsemble(fig,ens);
		{reDessinePartieMobile(fig);}
		ExporteMouvement(fig,1);
		exit;end;
	exit;end;
reconstruitEtRedessineAvecDescendants(fig,[NlibreActif]);
{pour recoller si possible d'autre points}
{reconstruitPartieMobile(fig);redessinePartieMobile(fig);}
figureModifiee:=true;
DernierLibreBouge:=NLibreActif;
ExporteMouvement(fig,1);
end;end;
{-----------------------------------------------------------------}
begin end.









