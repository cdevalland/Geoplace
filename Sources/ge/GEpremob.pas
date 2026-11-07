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
{version delphi du 14-07-2002}
unit GEpreMob;
interface
uses Windows,Messages,GCconst,GEconst,baseType,baseProc,GPbasCal,GPGEImpor,GEnumero,GEtype,
	GEconstr,GEpredes,GEdesFig,GEctexpr,GEctrl,GEbascal,GeCovex0,GEcovex2,GEpreCon;

procedure recolleCollesSaufLibreActif(fig:PfigureGeospace;var ens:byteSet);  
procedure reConstruitPartieMobile(fig:PfigureGeospace);
procedure redessineEnsemble(fig:PfigureGeospace;ens:byteSet);
procedure ReCalculeMobilite(fig:PfigureGeospace);
function bougePartieMobile(fig:PfigureGeospace;c:char):boolean;
procedure prepareMobilite(fig:PfigureGeospace;num:byte);
procedure executeCommandeImport(fig,FigExport:PfigureGeospace);
procedure exportePosition(fig:PfigureGeospace);
procedure ExporteMouvement(fig:PfigureGeospace;Action:byte);export;
function modifiePasLibreActif(fig:PfigureGeospace;coef:real):boolean;
function modifiePasRotationClavier(fig:PfigureGeospace;c:char):boolean;
procedure GEimporteMouvement(numFig:integer);export;
procedure GErepondAdemandeDeValeurs;export;

implementation

procedure redessineEnsemble(fig:PfigureGeospace;ens:byteSet);
var i:byte;
begin with fig^,PblocDessin(blocAdessiner)^  do begin
prepareDessinTournableEnsemble(fig,ens);
if vuePlanIsole and planIsoleModifie then begin
	if tracesTournables<>nil then prepareDessinToutesLesTraces(fig);
	for i:=premDessinable to NbOC do with OC[i] do if dessinable {and
	(genre<>ge_affichage)}	then prepareDessinOC(fig,i);miseAjourFenetre(fig);
	exit;end;
if partiesCachantesModifiees and not vuePlanIsole then begin
	prepareObjetsCachants(fig);
	if tracesTournables<>nil then prepareDessinToutesLesTraces(fig);
	for i:=premDessinable to NbOC do with OC[i] do if dessinable {and
	(genre<>ge_affichage)}	then prepareDessinOC(fig,i);miseAjourFenetre(fig);
end else begin
if tracesTournables<>nil then prepareDessinNouvellesTraces(fig);
	for i:=premDessinable to NbOC do with OC[i] do if dessinable and
	((i in ens)
  or((OC[i].GD.numRouge>0)and(OC[i].GD.numRouge in ens))
  or((OC[i].GD.numVert>0)and(OC[i].GD.numVert in ens))
  or((OC[i].GD.numBleu>0)and(OC[i].GD.numBleu in ens))
  or((pos('val(',alias(i))>0)and(OC[i].GD.Adessiner))) then prepareDessinOC(fig,i);
	miseAjourFenetre(fig);end;
figureModifiee:=true;
end;end;
{-----------------------------------------------------------------}
procedure recolleCollesSaufLibreActif(fig:PfigureGeospace;var ens:byteSet);
var i,j:byte;ens2:byteSet;Xprec,Yprec,Zprec:real;
{cette procedure n'est appelée que si le libre actif a été bougé par souris ou clavier
et qu'il était aimanté, et que son déplacement a été accepté, pour le cas ou d'autres
points seraient aussi aimantés}
begin with fig^ do begin ens:=[NlibreActif];
completeAvecDescendants(fig,ens);
for j:=premOC to NbOC do with OC[j] do if (j<>NlibreActif)and(code=cm_pointLibre)
	and(numeroAimant<>0)and(numeroAimant in ens)and not OC[numeroAimant].HS
	and not pointsConfondus(fig,j,numeroAimant) then begin
	Xprec:=CR[nuCR];Yprec:=CR[nuCR+1];Zprec:=CR[nuCR+2];
	ens2:=[j];completeAvecDescendants(fig,ens2);
	CR[nuCR]:=CR1(numeroAimant);CR[nuCR+1]:=CR2(numeroAimant);CR[nuCR+2]:=CR3(numeroAimant);
	for i:=premOC to NbOC do if i in ens2 then construitObjet(fig,i);
	if not OC[numeroAimant].HS and pointsConfondus(fig,j,numeroAimant) then
		{on accepte}ens:=ens+ens2
	else begin {on renonce et on remet comme avant}
		CR[nuCR]:=Xprec;CR[nuCR+1]:=Yprec;CR[nuCR+2]:=Zprec;
		for i:=premOC to NbOC do if i in ens2 then construitObjet(fig,i);
		end;
	end;
end;end;
{-----------------------------------------------------------------}  
function modifiePasLibreActif(fig:PfigureGeospace;coef:real):boolean;
var ancienPas,nouveauPas:real;
begin with fig^ do begin
if (NlibreActif=0)or OC[NlibreActif].pasNonModifiable then begin
	modifiePasLibreActif:=false;exit;end;
with OC[NlibreActif] do begin ancienPas:=CR[noCR+NuCR-1];
	nouveauPas:=ancienPas*coef;
	if (abs(nouveauPas)>1E6)or(abs(nouveauPas)<1E-6) then begin
		modifiePasLibreActif:=false;exit;end;
	if code in [cm_pointAcoordonneesEntieres,cm_pointAabscisseEntiere,
	cm_variableEntiere,cm_variableEntiereLibre] then
		begin nouveauPas:=round(nouveauPas);
		if nouveauPas<1 then nouveauPas:=1;end;
	CR[noCR+NuCR-1]:=nouveauPas;
	modifiePasLibreActif:=ancienPas<>nouveauPas;
end;end;end;
{-----------------------------------------------------------------}
function modifiePasRotationClavier(fig:PfigureGeospace;c:char):boolean;
	function aPeuPres(x:real):boolean;
	begin aPeuPres:=abs(fig^.pasRotClavier-x)<1E-6;end;
begin with fig^ do begin
if c=to_CTRLPlus then begin
	if aPeuPres(90) then pasRotClavier:=90
	else if aPeuPres(45) then pasRotClavier:=90
	else if aPeuPres(30) then pasRotClavier:=45
	else if aPeuPres(10) then pasRotClavier:=30
	else if aPeuPres(5) then pasRotClavier:=10
	else if aPeuPres(2) then pasRotClavier:=5
	else if aPeuPres(1) then pasRotClavier:=2
	else if aPeuPres(0.5) then pasRotClavier:=1
	else if aPeuPres(0.2) then pasRotClavier:=0.5
	else if aPeuPres(0.1) then pasRotClavier:=0.2
	else if aPeuPres(0.05) then pasRotClavier:=0.1
	else if aPeuPres(0.02) then pasRotClavier:=0.05
	else if aPeuPres(0.01) then pasRotClavier:=0.02
	else pasRotClavier:=5;
end else {c=to_CTRLMoins}begin
	if aPeuPres(0.01) then pasRotClavier:=0.01
	else if aPeuPres(90) then pasRotClavier:=45
	else if aPeuPres(45) then pasRotClavier:=30
	else if aPeuPres(30) then pasRotClavier:=10
	else if aPeuPres(10) then pasRotClavier:=5
	else if aPeuPres(5) then pasRotClavier:=2
	else if aPeuPres(2) then pasRotClavier:=1
	else if aPeuPres(1) then pasRotClavier:=0.5
	else if aPeuPres(0.5) then pasRotClavier:=0.2
	else if aPeuPres(0.2) then pasRotClavier:=0.1
	else if aPeuPres(0.1) then pasRotClavier:=0.05
	else if aPeuPres(0.05)then pasRotClavier:=0.02
	else if aPeuPres(0.02) then pasRotClavier:=0.01
	else pasRotClavier:=5;
end;
figureModifiee:=true;
modifiePasRotationClavier:=true;
end;end;
{-----------------------------------------------------------------}
function calculePasEffectif(fig:PfigureGeospace):real;
var largeur,pas:real;
begin with fig^,OC[NLibreActif] do begin result:=1;if HS then exit;
 case code of
	cm_PointLibre:pas:=CR4(NlibreActif);{par rapport à Rxyz}
	cm_pointMobileDansPlan:pas:=CR6(NlibreActif);{par rapport à Rxyz}
	cm_pointLibreDansPolygone:pas:=CR6(NlibreActif);{par rapport au polygone}
	cm_PointMobileSurSegment:if pilotageNonParDefaut{pas/Uxyz}then
		pas:=CR5(NlibreActif)/normeN(AN1(NLibreActif),AN2(NLibreActif))
		else {pas/longueur du segment}pas:=CR5(NlibreActif);
	cm_PointMobileSurdemiDroite,cm_pointMobileSurDroite:
		if pilotageNonParDefaut{pas/demiDroite}then pas:=CR5(NlibreActif)
		else {par rapport à Uxyz}
		pas:=CR5(NlibreActif)/normeN(AN1(NLibreActif),AN2(NLibreActif));
	cm_PointMobileSurCercle:begin pas:=CR5(NlibreActif);{à ramener aux radians}
		if pilotageNonParDefaut then {par rapport à Uxyz}
			pas:=pas/CR7(AN1(NlibreActif))
		else {par rapport à un tour}pas:=pas*2*Pi;end;
	cm_pointLibreSurSphere:begin pas:=CR6(NlibreActif);{en degrés}
		if pilotageNonParDefaut then {par rapport à Uxyz}
			with PblocConvexe(blocConvexe)^,
			PsphereConvexe(convexe[OC[AN1(NlibreActif)].nuCvx])^ do
			pas:=pas/rayon*180/pi;end;
	cm_PointACoordonneesEntieres:begin pas:=roundSecurite(CR7(NlibreActif));
		if pas<1 then pas:=1;end;
	cm_PointAabscisseEntiere:begin pas:=roundSecurite(CR5(NlibreActif));
		if pas<1 then pas:=1;end;
	cm_VariableReelle:begin largeur:=abs(CR3(NLibreActif)-CR2(NLibreActif));
		pas:=CR5(NlibreActif);
		if largeur=0 then pas:=0 else pas:=pas/largeur;end;
	cm_VariableEntiere:begin {largeur:=abs(CR3(NLibreActif)-CR2(NLibreActif));}
		pas:=roundSecurite(CR5(NlibreActif));if pas<1 then pas:=1;
		{if pas>largeur then pas:=0 else pas:=pas/largeur;}end;
	cm_VariableReelleLibre:pas:=CR2(NlibreActif);
	cm_VariableEntiereLibre:pas:=round(CR2(NlibreActif));
	cm_PointMobileSurArc:begin pas:=CR5(NlibreActif);{pas/longueur de l'arc}
		if pilotageNonParDefaut {pas/Uxyz: on divise par la longueur CR7*CR11}
		then pas:=pas/(CR7(AN1(NlibreActif))*CR11(AN1(NlibreActif)));end;
	(*cm_PointLibreDansPolygone:pas:=CR6(NlibreActif);{pas/??}*){D2}
				else pas:=1;
	end;
calculePasEffectif:=pas;
end;end;
{-----------------------------------------------------------------}
procedure reConstruitPartieMobile(fig:PfigureGeospace);
var i:byte;
begin with fig^ do begin
for i:=NLibreActif to NbOC do	with OC[i] do
	if LieAuLibreActif and(genre<>ge_courbe) then construitObjet(fig,i);
for i:=premDessinable to NbOC do	with OC[i] do
	if (genre=ge_courbe)and(lieAuLibreActif
		or((nuCdr<>0)and OC[nuCdr].lieAuLibreActif)) then construitObjet(fig,i);
end;end;
{-----------------------------------------------------------------}
procedure ErgonomieMobilite(fig:PfigureGeospace);
var nRep:byte;ps1,ps2,ps3,X1,Y1,Z1,X2,Y2,Z2,X3,Y3,Z3:real;
	choixPgDn,choixDroite,choixHaut:integer;
begin with fig^,OC[NLibreActif] do begin
adapt[to_haut]:=to_haut;adapt[to_bas]:=to_bas;
adapt[to_droite]:=to_droite;adapt[to_gauche]:=to_gauche;
adapt[to_pgUp]:=to_pgUp;adapt[to_pgDn]:=to_pgDn;
exit;if HS then exit;{pour cours-circuiter la suite}
 case code of
	cm_PointLibre,cm_PointACoordonneesEntieres:begin
		if code=cm_pointLibre then nRep:=numRxyz else nRep:=AN1(NlibreActif);
		X1:=CR4(nRep);Y1:=CR5(nRep);Z1:=CR6(nRep);
		X2:=CR7(nRep);Y2:=CR8(nRep);Z2:=CR9(nRep);
		X3:=CR10(nRep);Y3:=CR11(nRep);Z3:=CR12(nRep);
		if nRep<>numRxyz then begin unitarise3D(X1,Y1,Z1);unitarise3D(X2,Y2,Z2);
			unitarise3D(X3,Y3,Z3);end;
		{recherche de la direction la plus perpendiculaire à l'écran, puis parmi les
		directions restantes, recherche de la plus horizontale}
		ps1:=produitScalaire3D(X1,Y1,Z1,Xdebout,Ydebout,Zdebout);
		ps2:=produitScalaire3D(X2,Y2,Z2,Xdebout,Ydebout,Zdebout);
		ps3:=produitScalaire3D(X3,Y3,Z3,Xdebout,Ydebout,Zdebout);
		if (abs(ps1)>abs(ps2))and(abs(ps1)>abs(ps3)) then begin
			if ps1>0 then choixPgDn:=1 else choixPgDn:=-1;
			ps2:=produitScalaire3D(X2,Y2,Z2,coefHX,coefHY,coefHZ);
			ps3:=produitScalaire3D(X3,Y3,Z3,coefHX,coefHY,coefHZ);
			if abs(ps2)>abs(ps3) then begin
				if ps2>0 then choixDroite:=2 else choixDroite:=-2;
				ps3:=produitScalaire3D(X3,Y3,Z3,-coefVX,-coefVY,-coefVZ);
				if ps3>0 then choixHaut:=3 else choixHaut:=-3;
			end else begin
				if ps3>0 then choixDroite:=3 else choixDroite:=-3;
				ps2:=produitScalaire3D(X2,Y2,Z2,-coefVX,-coefVY,-coefVZ);
				if ps2>0 then choixHaut:=2 else choixHaut:=-2;
			end
		end else if (abs(ps2)>=abs(ps1))and(abs(ps2)>abs(ps3)) then begin
			if ps2>0 then choixPgDn:=2 else choixPgDn:=-2;
			ps1:=produitScalaire3D(X1,Y1,Z1,coefHX,coefHY,coefHZ);
			ps3:=produitScalaire3D(X3,Y3,Z3,coefHX,coefHY,coefHZ);
			if abs(ps1)>abs(ps3) then begin
				if ps1>0 then choixDroite:=1 else choixDroite:=-1;
				ps3:=produitScalaire3D(X3,Y3,Z3,-coefVX,-coefVY,-coefVZ);
				if ps3>0 then choixHaut:=3 else choixHaut:=-3;
			end else begin
				if ps3>0 then choixDroite:=3 else choixDroite:=-3;
				ps1:=produitScalaire3D(X1,Y1,Z1,-coefVX,-coefVY,-coefVZ);
				if ps1>0 then choixHaut:=1 else choixHaut:=-1;
			end
		end else begin
			if ps3>0 then choixPgDn:=3 else choixPgDn:=-3;
			ps2:=produitScalaire3D(X2,Y2,Z2,coefHX,coefHY,coefHZ);
			ps1:=produitScalaire3D(X1,Y1,Z1,coefHX,coefHY,coefHZ);
			if abs(ps2)>abs(ps1) then begin
				if ps2>0 then choixDroite:=2 else choixDroite:=-2;
				ps1:=produitScalaire3D(X1,Y1,Z1,-coefVX,-coefVY,-coefVZ);
				if ps1>0 then choixHaut:=1 else choixHaut:=-1;
			end else begin
				if ps1>0 then choixDroite:=1 else choixDroite:=-1;
				ps2:=produitScalaire3D(X2,Y2,Z2,-coefVX,-coefVY,-coefVZ);
				if ps2>0 then choixHaut:=2 else choixHaut:=-2;
			end
		end;
		case choixPgDn of
			-1:begin adapt[to_pgDn]:=to_PgUp;adapt[to_PgUp]:=to_PgDn;end;
			-2:begin adapt[to_pgDn]:=to_gauche;adapt[to_PgUp]:=to_droite;end;
			-3:begin adapt[to_pgDn]:=to_bas;adapt[to_PgUp]:=to_haut;end;
			2:begin adapt[to_pgDn]:=to_droite;adapt[to_PgUp]:=to_gauche;end;
			3:begin adapt[to_pgDn]:=to_haut;adapt[to_PgUp]:=to_bas;end;
			end;
		case choixDroite of
			-1:begin adapt[to_droite]:=to_PgUp;adapt[to_gauche]:=to_PgDn;end;
			-2:begin adapt[to_droite]:=to_gauche;adapt[to_gauche]:=to_droite;end;
			-3:begin adapt[to_droite]:=to_bas;adapt[to_gauche]:=to_haut;end;
			1:begin adapt[to_droite]:=to_pgDn;adapt[to_gauche]:=to_pgUp;end;
			3:begin adapt[to_droite]:=to_haut;adapt[to_gauche]:=to_bas;end;
			end;
		case choixHaut of
			-1:begin adapt[to_haut]:=to_PgUp;adapt[to_bas]:=to_PgDn;end;
			-2:begin adapt[to_haut]:=to_gauche;adapt[to_bas]:=to_droite;end;
			-3:begin adapt[to_haut]:=to_bas;adapt[to_bas]:=to_haut;end;
			1:begin adapt[to_haut]:=to_pgDn;adapt[to_bas]:=to_pgUp;end;
			2:begin adapt[to_haut]:=to_droite;adapt[to_bas]:=to_gauche;end;
			end;
		end;
	cm_PointMobileSurSegment,cm_PointMobileSurDroite,cm_PointMobileSurdemiDroite,
		cm_pointAabscisseEntiere:begin
		vecteurN(AN1(NLibreActif),AN2(NLibreActif),X1,Y1,Z1);
		{on adapte les actions des flèches au vecteur directeur de la tangente ou de la droite}
	 {	if X>0 then begin adapt[to_droite]:=to_haut;adapt[to_gauche]:=to_bas;end
		else begin adapt[to_droite]:=to_bas;adapt[to_gauche]:=to_haut;end;
		if Y>0 then begin adapt[to_haut]:=to_haut;adapt[to_bas]:=to_bas;end
		else begin adapt[to_haut]:=to_bas;adapt[to_bas]:=to_haut;end;}
	 end;
 end;{case}
end;end;
{-----------------------------------------------------------------}
procedure ReCalculeMobilite(fig:PfigureGeospace);
var i:byte;ensLies,ensAnte:byteSet;
begin with fig^ do begin
for i:=premOC to NbOC do OC[i].RecoitBooleen(rb_LieAuLibreActif,false);
ensLies:=[NLibreActif];
OC[NlibreActif].RecoitBooleen(rb_LieAuLibreActif,true);
for i:=NLibreActif+1 to NbOC do with OC[i] do begin
	ensembleAntecedents(fig,i,ensAnte);
	if ensAnte*ensLies<>[] then include(ensLies,i);
	if (i in ensLies) and (nuModele=0)and(code=cm_CourbeLieu) and (NLibreActif=AN2(i))
		then exclude(ensLies,i);
		{on ne modifie pas une courbe lieu lorsqu'on agit sur son pilote}
	if i in ensLies then RecoitBooleen(rb_LieAuLibreActif,true);
		end;{for i...}end;end;
{-----------------------------------------------------------------}
procedure prepareMobilite(fig:PfigureGeospace;num:byte);
begin if fig^.OC[num].HS then exit;
fig^.NLibreActif:=num;reCalculeMobilite(fig);ergonomieMobilite(fig);end;
{-----------------------------------------------------------------}
procedure executeCommandeImport(fig,FigExport:PfigureGeospace);
{les variables libres de fig prennent les valeurs des variables
	(libres ou liées) de même nom de FigExport}
var i,numImport:byte;ExisteVarMemeNom:boolean;coef:real;
		ens:byteSet;HSexport:boolean;
	function NumVarExport:byte;{rend le n° de la variable de figExport
		qui porte le même nom que l'objet n°NumImport de fig}
	var i:byte;
	begin with figExport^ do begin result:=0;
	i:=numOCselonGenre(fig^.nomOC(numImport),ge_scalaire);
	ExisteVarMemeNom:=(i>0){and not(OC[i].HS)};
	if existeVarMemeNom then begin NumVarExport:=i;coef:=CR1(i);HSexport:=OC[i].HS;end;
	end;end;

begin with fig^ do begin
with GPTableDesVariablesPartagees^ do if fenetreAnnexeOuverte and(handleFenetreFigure=fenetreCourrier)
	then exit;
ens:=[];
for i:=premOC to NbOC do with OC[i] do
	if (code=cm_VariableReelleLibre){and not HS} then begin
		numImport:=i;NumVarExport;
		if ExisteVarMemeNom then begin
	CR[nuCR]:=coef;HS:=HSexport;if not HS then include(ens,numImport);end;end;
if ens<>[] then reconstruitEtRedessineAvecDescendants(fig,ens);end;end;
{-----------------------------------------------------------------}
procedure GErepondAdemandeDeValeurs;
var numVar,numFig,i:byte;
begin with GPtableDesVariablesPartagees^ do begin
if not ilyaDesFiguresImportatrices then exit;
if NbVarImport=0 then exit;
for numFig:=1 to NumeroFigMax do if TableDesFigures[numFig]<>nil then
	with tableDesFigures[numFig]^ do begin
	if (blocImportFig<>nil)and(blocImportFig^.numeroDinscription=unNumerodinscription)
		then continue;{on saute la figure demandeuse}
	for i:=1 to NbVarImport do begin
		numVar:=numOCselonNomAvecVec(varImport_nom[i]);
		if numVar=0 then continue;
		if (CR1(numVar)=varImport_valeur[i])and(OC[numVar].HS=varImport_HS[i])
			then continue;
		varImport_HS[i]:=OC[numVar].HS;
		if not OC[numVar].HS then varImport_valeur[i]:=CR1(numVar);
		tableModifiee:=true;
		end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure exportePosition(fig:PfigureGeospace);
var i,numVar:byte;variableModifiee:boolean;
begin with GPtableDesVariablesPartagees^,fig^ do begin
if not exportationAutorisee or not ilyaDesFiguresImportatrices then exit;
variableModifiee:=false;
for i:=1 to NbVarImport do begin
	numVar:=numOCselonNomAvecVec(varImport_nom[i]);
	if numVar=0 then continue;
	if (CR1(numVar)=varImport_valeur[i])and(OC[numVar].HS=varImport_HS[i])
	 then continue;
	varImport_HS[i]:=OC[numVar].HS;
	if not OC[numVar].HS then varImport_valeur[i]:=CR1(numVar);
	variableModifiee:=true;
	end;
if variableModifiee then previentFiguresImportatricesSaufMoi(fenetre);
end;end;
{-----------------------------------------------------------------}
procedure ExporteMouvement(fig:PfigureGeospace;Action:byte);
{chaque figure (autre que fig) de la table des fig qui a son booléen Import à true reçoit
le mouvement}
var i:byte;
begin with fig^ do begin if not figureDeGeoplace then
	SendMessage(fenetreControle,WM_KEYUP,BasePourKeyUp+8+Action,NlibreActif);
	{D2: on simule une touche pour VB}
 {0 pour mouvement à la souris
	1 pour mouvement au clavier
	2 pour mouvement par commande d'affectation
	3 pour mouvement par commande de position
	4 pour mouvement par commande d'affectation aléatoire
	 5 pour mouvement par le temps (time)
	6 pour mouvement par affectation de variable numérique du menu piloter
	7 pour mouvement par affectation de point sur point du menu piloter
	8 pour mouvement par affectation de point par coordonnées du menu piloter
  16 pour un simple click sur un point libre}
if Action<>16 then exportePosition(fig);
end;end;
{------------------------------------------------------------------}
procedure importeMouvement(fig:PfigureGeospace);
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
procedure GEimporteMouvement(numFig:integer);
begin if existeFigureDeNumero(numFig) then
importeMouvement(TableDesFigures[numFig]);end;
{-----------------------------------------------------------------}
function bougePartieMobile(fig:PfigureGeospace;c:char):boolean;
var XX,YY,largInt,pasEffectif,Nmin:real;
  var X0,Y0,Z0:real;colleAvant:boolean;ens:byteSet;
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
begin with fig^ do begin bougePartieMobile:=true;
if (NLibreActif=0)or(OC[NlibreActif].HS) then begin
	bougePartieMobile:=false;exit;end;
ergonomieMobilite(fig);
c:=adapt[c];
 {pour une meilleure ergonomie de la mobilite}
pasEffectif:=calculePasEffectif(fig);
sauvegardeInutile:=false;
with OC[NLibreActif] do case code of
	cm_PointLibre:begin
    if numeroAimant<>0 then begin X0:=CR[nuCR];Y0:=CR[nuCR+1];Z0:=CR[nuCR+2];
      colleAvant:=not OC[numeroAimant].HS and pointsConfondus(fig,NlibreActif,numeroAimant);
    	end;
   	case c of
	 		to_haut:CR[nuCR+2]:=CR[nuCR+2]+pasEffectif;
	 		to_bas:CR[nuCR+2]:=CR[nuCR+2]-pasEffectif;
	 		to_droite:CR[nuCR+1]:=CR[nuCR+1]+pasEffectif;
	 		to_gauche:CR[nuCR+1]:=CR[nuCR+1]-pasEffectif;
	 		to_pgUp:CR[nuCR]:=CR[nuCR]-pasEffectif;
	 		to_pgDn:CR[nuCR]:=CR[nuCR]+pasEffectif;
	 		end;
    end;  
	cm_PointMobileDansPlan,cm_pointLibreDansPolygone:case c of
	 to_haut:CR[nuCR+4]:=CR[nuCR+4]+pasEffectif;
	 to_bas:CR[nuCR+4]:=CR[nuCR+4]-pasEffectif;
	 to_droite:CR[nuCR+3]:=CR[nuCR+3]+pasEffectif;
	 to_gauche:CR[nuCR+3]:=CR[nuCR+3]-pasEffectif;
	 end;
	cm_PointLibreSurSphere:case c of
	 to_haut:begin if CR[nuCR+4]=90 then begin bougePartieMobile:=false;exit;end;
		CR[nuCR+4]:=CR[nuCR+4]+pasEffectif;
		if CR[nuCR+4]>90 then CR[nuCR+4]:=90;end;
	 to_bas:begin if CR[nuCR+4]=-90 then begin bougePartieMobile:=false;exit;end;
		CR[nuCR+4]:=CR[nuCR+4]-pasEffectif;
		if CR[nuCR+4]<-90 then CR[nuCR+4]:=-90;end;
	 to_droite:begin
		if abs(CR[nuCR+4])=90 then begin bougePartieMobile:=false;exit;end;
		CR[nuCR+3]:=CR[nuCR+3]+pasEffectif;
		 if CR[nuCR+3]>180 then CR[nuCR+3]:=CR[nuCR+3]-360;end;
	 to_gauche:begin
		if abs(CR[nuCR+4])=90 then begin bougePartieMobile:=false;exit;end;
		CR[nuCR+3]:=CR[nuCR+3]-pasEffectif;
		 if CR[nuCR+3]<=-180 then CR[nuCR+3]:=CR[nuCR+3]+360;end;
	 end;
	cm_PointACoordonneesEntieres:case c of
	 to_pgUp:CR[nuCR+3]:=CR[nuCR+3]-pasEffectif;
	 to_pgDn:CR[nuCR+3]:=CR[nuCR+3]+pasEffectif;
	 to_haut:CR[nuCR+5]:=CR[nuCR+5]+pasEffectif;
	 to_bas:CR[nuCR+5]:=CR[nuCR+5]-pasEffectif;
	 to_droite:CR[nuCR+4]:=CR[nuCR+4]+pasEffectif;
	 to_gauche:CR[nuCR+4]:=CR[nuCR+4]-pasEffectif;end;
	cm_PointMobileSurDroite,cm_PointMobileSurCercle,cm_pointAabscisseEntiere:
		if c in [to_haut,to_droite,to_pgUp] then CR[nuCR+3]:=CR[nuCR+3]+pasEffectif
		else CR[nuCR+3]:=CR[nuCR+3]-pasEffectif;
	cm_VariableReelle:
		if c in [to_haut,to_droite,to_pgUp] then begin {augmenter}if not enBoucle and(CR[nuCR+3]=1) then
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
		if c in [to_haut,to_droite,to_pgUp] then {augmenter}CR[nuCR]:=CR[nuCR]+pasEffectif
		else {diminuer}CR[nuCR]:=CR[nuCR]-pasEffectif;
	cm_VariableEntiere:begin {le pas reçu est absolu et non relatif à l'intervalle}
		if abs(pasEffectif)>1E8 then begin bougePartieMobile:=false;exit;end;
		largint:=abs(CR3(NLibreActif)-CR2(NLibreActif));
		if largint=0 then begin bougePartieMobile:=false;exit;end;
		if c in [to_haut,to_droite,to_pgUp] then begin {augmenter}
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
		if c in [to_haut,to_droite,to_pgUp] then begin
			 if (code<>cm_PointMobileSurDemiDroite)and(CR[nuCR+3]=1) then
				begin bougePartieMobile:=false;exit;end;
			 CR[nuCR+3]:=CR[nuCR+3]+pasEffectif; {pt/demi-dr non limité en plus}
			 if (code<>cm_PointMobileSurDemiDroite)and(CR[nuCR+3]>1) then CR[nuCR+3]:=1;
			end
		else begin
			if CR[nuCR+3]=0 then begin bougePartieMobile:=false;exit;end;
			CR[nuCR+3]:=CR[nuCR+3]-pasEffectif;
			if CR[nuCR+3]<0 then CR[nuCR+3]:=0;
			end;
	end; {case code of}
with OC[NlibreActif] do if numeroAimant<>0 then begin reconstruitPartieMobile(fig);
	if OC[numeroAimant].HS then if not colleAvant then begin {on renonce à coller}
			reDessinePartieMobile(fig);ExporteMouvement(fig,1);exit;end
		else begin {on renonce à bouger}
			CR[nuCR]:=X0;CR[nuCR+1]:=Y0;reconstruitPartieMobile(fig);
			exit;end;
	{à partir d'ici, l'aimant n'est pas HS}
	X0:=CR[nuCR];Y0:=CR[nuCR+1];Z0:=CR[nuCR+2];{coordonnées proposées par le clavier}
	CR[nuCR]:=CR1(numeroAimant);CR[nuCR+1]:=CR2(numeroAimant);CR[nuCR+2]:=CR3(numeroAimant);
	reconstruitPartieMobile(fig);
	if OC[numeroAimant].HS or not pointsConfondus(fig,NlibreActif,numeroAimant) then begin
		 {on renonce à coller}
		 CR[nuCR]:=X0;CR[nuCR+1]:=Y0;CR[nuCR+2]:=Z0;reconstruitPartieMobile(fig);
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
initialization
end.









