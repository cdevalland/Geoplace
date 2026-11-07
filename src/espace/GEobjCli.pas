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
{version delphi du 15-09-2002}
unit GEobjCli;
interface
uses Windows,BaseType,BaseProc,GCconst,GEconst,GPbasCal,GEnumero,GEtype,GEconstr,
	GEpredes,GEdesFig,GESelect,GEcovex0,GPGEImpor;

procedure rechercheObjet(Fig:PfigureGeospace;Xsouris,Ysouris:integer;var numero:byte);
procedure recherchePoint(Fig:PfigureGeospace;Xsouris,Ysouris:integer;var numero:byte);
var finesse : integer;

implementation

var Selection :byteset;rect :Trect;

function tresPres(dist:real):boolean;
begin tresPres:=dist<finesse/16;end;{0.5 mm en 14 pouces, 1.5 pixels en 800x600}
{-----------------------------------------------------------------}
function assezPres(dist:real):boolean;
begin assezPres:=dist<finesse/4;end;{2 mm en 14 pouces, 6 pixels en 800x600}
{-----------------------------------------------------------------}
procedure rechercheAffichage(fig:PfigureGeospace;Xsouris,Ysouris:integer;
	var numero:byte);{numero=0 si aucun affichage trouve}
var i:byte;
begin with fig^,PblocDessin(blocAdessiner)^ do begin numero:=0;
for i:=NbOC downto premOC
	do if (OC[i].genre=ge_affichage)and(EL[i]<>nil)	and (i in Selection) then
	with PaffichageAdessiner(EL[i])^ do
	if (Xsouris>xG)and(Xsouris<xG+largeurAffichage)
		and(Ysouris>yH)and(Ysouris<yH+hauteurAffichage)
		then begin numero:=i;exit;end;
end;end;
{-----------------------------------------------------------------}
procedure recherchePointLocal(Fig:PfigureGeospace;Xsouris,Ysouris:integer;
	var numero:byte;var dist:real);
{numero=0 si aucun point trouve}
var i:byte;
		function distanceSouris(num:byte):real;
	begin with fig^,Pblocdessin(blocAdessiner)^,PpointAdessiner(EL[num])^,Pt
		 do distanceSouris:=distanceEcran(Xsouris,Ysouris,X,Y);end;

begin with fig^,Pblocdessin(blocAdessiner)^ do begin numero:=0;
for i:=premDessinable to NbOC do if (i in selection)and(EL[i]<>nil) then
	with OC[i],GD do if (genre=ge_point) {point}
	and (distanceSouris(i)< finesse){il ne doit pas etre trop loin de la souris}
	and((numero=0){aucun point n'a ete trouve avant lui}
	 or(distanceSouris(numero)>distanceSouris(i))){plus pres de la souris}
		 then numero:=i;
if numero>0 then dist:=distanceSouris(numero);end;end;
{-----------------------------------------------------------------}
procedure recherchePoint(Fig:PfigureGeospace;Xsouris,Ysouris:integer;var numero:byte);
{numero=0 si aucun point trouve}
var dist:real;
begin recherchePointLocal(fig,Xsouris,Ysouris,numero,dist);end;
{-----------------------------------------------------------------}
function distSourisSegAB(XS,YS,XA,YA,XB,YB:integer):real;
var XV,YV:real;
begin {cas A et B confondus}
if (XA=XB)and(YA=YB) then begin distSourisSegAB:=distanceEcran(XS,YS,XA,YA);exit;end;
XV:=XB-XA; YV:=YB-YA;
{cas A forcément le plus près de S}
if XV*(XS-XA)+YV*(YS-YA)<0 then distSourisSegAB:=distanceEcran(XS,YS,XA,YA)
{cas B forcément le plus près de S}
else if XV*(XS-XB)+YV*(YS-YB)>0 then distSourisSegAB:=distanceEcran(XS,YS,XB,YB)
else begin unitarise(XV,YV);distSourisSegAB:=distPtDrPV(XS,YS,XA,YA,XV,YV);end;
end;
{-----------------------------------------------------------------}
function distSourisLigneEmiettee(fig:PfigureGeospace;ligneEmiettee:PligneEmiettee;
	XS,YS:integer):real;
var i:byte;d1,d2:real;
begin with fig^,ligneEmiettee^,PblocDessin(BlocAdessiner)^ do begin d1:=1000;
 i:=1;if debutCache then inc(i);
 while i<=NbBouts do begin d2:=distSourisSegAB(XS,YS,Xec[i-1],Yec[i-1],Xec[i],Yec[i]);inc(i,2);
	 if d2<d1 then d1:=d2;end;
if filDeFer or partiesCacheesEnPointille then begin
	i:=2;if debutCache then dec(i);
	while i<=NbBouts do begin d2:=distSourisSegAB(XS,YS,Xec[i-1],Yec[i-1],Xec[i],Yec[i]);inc(i,2);
	 if d2<d1 then d1:=d2;end;
	end;
distSourisLigneEmiettee:=d1;end;end;
{-----------------------------------------------------------------}
procedure rechercheLigneDroite(Fig:PfigureGeospace;Xsouris,Ysouris:integer;
	genreLigne:byte;var numero:byte;var dist:real);
{numero=0 si aucune ligne droite trouvee}
var i:byte;
function distanceSourisSegment(num:byte):real;
Begin with fig^,PblocDessin(blocAdessiner)^,PsegmentAdessiner(EL[num])^ do
distanceSourisSegment:=distSourisLigneEmiettee(fig,@ligneEmiettee,Xsouris,Ysouris);
end;

begin with fig^,PblocDessin(blocAdessiner)^ do begin numero:=0;
for i:=premDessinable to NbOC do if (i in selection)and(EL[i]<>nil)
	and(OC[i].genre=genreLigne) then
	if (distanceSourisSegment(i)<finesse){il ne doit pas etre trop loin de la souris}
	and((numero=0){aucun n'a ete trouve avant lui}
		or(distanceSourisSegment(numero)>distanceSourisSegment(i))){plus pres de la souris}
		then numero:=i;
if numero>0 then dist:=distanceSourisSegment(numero);
end;end;
{-----------------------------------------------------------------}
procedure recherchePolyLigneDroite(Fig:PfigureGeospace;Xsouris,Ysouris:integer;
	genreObjet:byte;var numero:byte;var dist:real);
{numero=0 si aucun polygone ou polyèdre trouvé}
var i:byte;
function distanceSourisPolyLigne(num:byte):real;
var d1,d2:real;j:byte;
Begin with fig^,PblocDessin(blocAdessiner)^,PpolyedreAdessiner(EL[num])^ do begin
d1:=1000;
for j:=1 to NbAr do if not areteDHS[j] then begin
	d2:=distSourisLigneEmiettee(fig,@areteEmiettee[j],Xsouris,Ysouris);
	if d2<d1 then d1:=d2;end;
distanceSourisPolyligne:=d1;
end;end;

begin with fig^,PblocDessin(blocAdessiner)^ do begin numero:=0;
for i:=premOC to NbOC do if (i in selection)and(EL[i]<>nil)
	and(OC[i].genre=genreObjet) then
	if (distanceSourisPolyligne(i)<finesse){il ne doit pas etre trop loin de la souris}
	and((numero=0){aucun n'a ete trouve avant lui}
		or(distanceSourisPolyligne(numero)>distanceSourisPolyligne(i))){plus pres de la souris}
		then numero:=i;
if numero>0 then dist:=distanceSourisPolyligne(numero);
end;end;
{-----------------------------------------------------------------}
procedure rechercheCourbe(Fig:Pfiguregeospace;Xsouris,Ysouris:integer;
	genreObjet:byte;var numero:byte;var dist:real);
{numero=0 si aucune courbe trouvée}
var i:byte;finesseLocale:real;
	pcnv:boolean;{pcnv:parties cachées non visibles}

function CourbeProche(Fig:Pfiguregeospace;num:byte):boolean;
		var k : integer;
		OkCourbe:boolean;
begin with fig^,PblocDessin(blocAdessiner)^,PcourbeAdessiner(EL[num])^,EGD do begin
k:=2;OkCourbe:=false;CourbeProche:=false;
if NbPt<2 then exit;
repeat with pcd[k] do if not (pcnv and cache) then begin
	if debut then dist:=distanceEcran(Xsouris,Ysouris,Xec,Yec)
	else dist:=distSourisSegAB(Xsouris,Ysouris,pcd[k-1].Xec,pcd[k-1].Yec,Xec,Yec);
	inc(k);
	OkCourbe:=OkCourbe or(dist<finesseLocale);
	if dist<finesseLocale then finesselocale:=dist;
end else inc(k);until k=NbPt;
CourbeProche:=OkCourbe;
end;end;

begin with fig^,PblocDessin(blocAdessiner)^ do begin numero:=0;
finesseLocale:=finesse;
pcnv:=not filDeFer and(NbObjetsCachants<>0)and not partiesCacheesEnPointille;
for i:=premOC to NbOC do if (i in selection)and(EL[i]<>nil) then
	with OC[i] do if (genre=genreObjet)
	and (CourbeProche(fig,i)){il ne doit pas etre trop loin de la souris}
		then begin numero:=i;dist:=finesseLocale;if tresPres(dist) then exit;end;
dist:=finesseLocale;end;end;
{-----------------------------------------------------------------}
procedure rechercheMaillage(Fig:Pfiguregeospace;Xsouris,Ysouris:integer;
	genreObjet:byte;var numero:byte;var dist:real);
{numero=0 si aucun maillage trouvé}
var i:byte;finesseLocale:real;
	pcnv:boolean;{pcnv:parties cachées non visibles}

function maillageProche(Fig:Pfiguregeospace;num:byte):boolean;
		var k : integer;
		OkCourbe:boolean;
begin with fig^,PblocDessin(blocAdessiner)^,PmaillageAdessiner(EL[num])^,EGD do begin
k:=1;OkCourbe:=false;result:=false;
repeat with NMD[k] do if noeudValide and not (pcnv and cache) then begin
	dist:=distanceEcran(Xsouris,Ysouris,Xec,Yec);
	inc(k);
	OkCourbe:=OkCourbe or(dist<finesseLocale);
	if dist<finesseLocale then finesselocale:=dist;
end else inc(k);until k=NbValXD*NbValYD;
result:=OkCourbe;
end;end;

begin with fig^,PblocDessin(blocAdessiner)^ do begin numero:=0;
finesseLocale:=finesse;
pcnv:=not filDeFer and(NbObjetsCachants<>0)and not partiesCacheesEnPointille;
for i:=premOC to NbOC do if (i in selection)and(EL[i]<>nil) then
	with OC[i] do if (genre=genreObjet)
	and (maillageProche(fig,i)){il ne doit pas etre trop loin de la souris}
		then begin numero:=i;dist:=finesseLocale;if tresPres(dist) then exit;end;
dist:=finesseLocale;end;end;
{-----------------------------------------------------------------}
procedure rechercheSphere(Fig:Pfiguregeospace;Xsouris,Ysouris:integer;
	var numero:byte;var dist:real);
{numero=0 si aucune sphère trouvée}
var i:byte;finesseLocale:real;
	pcnv:boolean;{pcnv:parties cachées non visibles}

function SphereProche(Fig:Pfiguregeospace;num:byte):boolean;
		var k : integer;
		OkCourbe:boolean;
begin with fig^,PblocDessin(blocAdessiner)^,PsphereAdessiner(EL[num])^,EGD do begin
k:=2;OkCourbe:=false;SphereProche:=false;
if NbPtS<2 then exit;
repeat with pcdS[k] do if not (pcnv and cache) then begin
	if debut then dist:=distanceEcran(Xsouris,Ysouris,Xec,Yec)
	else dist:=distSourisSegAB(Xsouris,Ysouris,pcdS[k-1].Xec,pcdS[k-1].Yec,Xec,Yec);
	inc(k);
	OkCourbe:=OkCourbe or(dist<finesseLocale);
	if dist<finesseLocale then finesselocale:=dist;
end else inc(k);until k=NbPtS;
SphereProche:=OkCourbe;
end;end;

begin with fig^,PblocDessin(blocAdessiner)^ do begin numero:=0;
finesseLocale:=finesse;
pcnv:=not filDeFer and(NbObjetsCachants<>0)and not partiesCacheesEnPointille;
for i:=premOC to NbOC do if (i in selection)and(EL[i]<>nil)and(OC[i].genre=ge_sphere)
	and (SphereProche(fig,i)){il ne doit pas etre trop loin de la souris}
		then begin numero:=i;dist:=finesseLocale;if tresPres(dist) then exit;end;
dist:=finesseLocale;
end;end;
{-----------------------------------------------------------------}
procedure rechercheCalotte(Fig:Pfiguregeospace;Xsouris,Ysouris:integer;
	var numero:byte;var dist:real);
{numero=0 si aucune calotte trouvée}
var i:byte;finesseLocale:real;
	pcnv:boolean;{pcnv:parties cachées non visibles}

function calotteProche(Fig:Pfiguregeospace;num:byte):boolean;
		var k : integer;
		OkCourbe:boolean;
begin with fig^,PblocDessin(blocAdessiner)^,PcalotteAdessiner(EL[num])^,EGD do begin
k:=2;OkCourbe:=false;calotteProche:=false;
if (NbPtDS<2)and(NbPtDC<2) then exit;
repeat with pcdDS[k] do if not (pcnv and cache) then begin
	if debut then dist:=distanceEcran(Xsouris,Ysouris,Xec,Yec)
	else dist:=distSourisSegAB(Xsouris,Ysouris,pcdDS[k-1].Xec,pcdDS[k-1].Yec,Xec,Yec);
	inc(k);
	OkCourbe:=OkCourbe or(dist<finesseLocale);
	if dist<finesseLocale then finesselocale:=dist;
end else inc(k);until k=NbPtDS;
k:=2;
repeat with pcdDC[k] do if not (pcnv and cache) then begin
	if debut then dist:=distanceEcran(Xsouris,Ysouris,Xec,Yec)
	else dist:=distSourisSegAB(Xsouris,Ysouris,pcdDC[k-1].Xec,pcdDC[k-1].Yec,Xec,Yec);
	inc(k);
	OkCourbe:=OkCourbe or(dist<finesseLocale);
	if dist<finesseLocale then finesselocale:=dist;
end else inc(k);until k=NbPtDC;
calotteProche:=OkCourbe;
end;end;

begin with fig^,PblocDessin(blocAdessiner)^ do begin numero:=0;
finesseLocale:=finesse;
pcnv:=not filDeFer and(NbObjetsCachants<>0)and not partiesCacheesEnPointille;
for i:=premOC to NbOC do if (i in selection)and(EL[i]<>nil)and(OC[i].genre=ge_calotteSpherique)
	and (calotteProche(fig,i)){il ne doit pas etre trop loin de la souris}
		then begin numero:=i;dist:=finesseLocale;if tresPres(dist) then exit;end;
dist:=finesseLocale;end;end;
{-----------------------------------------------------------------}
procedure rechercheTroncDeCone(Fig:Pfiguregeospace;Xsouris,Ysouris:integer;
	var numero:byte;var dist:real);
{numero=0 si aucun cylindre, cone ou tronc de cone trouvé}
var i:byte;finesseLocale:real;
	pcnv:boolean;{pcnv:parties cachées non visibles}

function troncDeConeProche(Fig:Pfiguregeospace;num:byte):boolean;
		var k : integer;
		OkTroncDeCone:boolean;
begin with fig^,PblocDessin(blocAdessiner)^,PtroncDeConeAdessiner(EL[num])^,EGD do begin
OkTroncDeCone:=false;
if not GHS[1] then begin
	dist:=distSourisLigneEmiettee(fig,@bordEmiette[1],Xsouris,Ysouris);
	if tresPres(dist) then begin finesseLocale:=dist;troncDeConeProche:=true;exit;end;
	OktroncDeCone:=OkTroncDeCone or(dist<finesseLocale);
	if dist<finesseLocale then finesselocale:=dist;
	end;
if not GHS[2] then begin
	dist:=distSourisLigneEmiettee(fig,@bordEmiette[2],Xsouris,Ysouris);
	if tresPres(dist) then begin finesseLocale:=dist;troncDeConeProche:=true;exit;end;
	OktroncDeCone:=OkTroncDeCone or(dist<finesseLocale);
	if dist<finesseLocale then finesselocale:=dist;
	end;
k:=2;
if NbPt1>1 then repeat with pcd1[k] do if not (pcnv and cache) then begin
	if debut then dist:=distanceEcran(Xsouris,Ysouris,Xec,Yec)
	else dist:=distSourisSegAB(Xsouris,Ysouris,pcd1[k-1].Xec,pcd1[k-1].Yec,Xec,Yec);
	if tresPres(dist) then begin finesseLocale:=dist;troncDeConeProche:=true;exit;end;
	inc(k);
	OktroncDeCone:=OkTroncDeCone or(dist<finesseLocale);
	if dist<finesseLocale then finesselocale:=dist;
end else inc(k);until k=NbPt1;
k:=2;
if NbPt2>1 then repeat with pcd2[k] do if not (pcnv and cache) then begin
	if debut then dist:=distanceEcran(Xsouris,Ysouris,Xec,Yec)
	else dist:=distSourisSegAB(Xsouris,Ysouris,pcd2[k-1].Xec,pcd2[k-1].Yec,Xec,Yec);
	if tresPres(dist) then begin finesseLocale:=dist;troncDeConeProche:=true;exit;end;
	inc(k);
	OkTroncDeCone:=OkTroncDeCone or(dist<finesseLocale);
	if dist<finesseLocale then finesselocale:=dist;
end else inc(k);until k=NbPt2;
troncDeConeProche:=OkTroncDeCone;
end;end;

begin with fig^,PblocDessin(blocAdessiner)^ do begin numero:=0;
finesseLocale:=finesse;
pcnv:=not filDeFer and(NbObjetsCachants<>0)and not partiesCacheesEnPointille;
for i:=premOC to NbOC do
	if (i in selection)and(EL[i]<>nil)
	and(OC[i].genre in [ge_cylindre,ge_cone,ge_troncDeCone])
	and (troncDeConeProche(fig,i)){il ne doit pas etre trop loin de la souris}
		then begin numero:=i;dist:=finesseLocale;if tresPres(dist) then exit;end;
dist:=finesseLocale;end;end;
{-----------------------------------------------------------------}
procedure rechercheObjet(Fig:PfigureGeospace;Xsouris,Ysouris:integer;var numero:byte);
var distmin,dist:real;num:byte;
begin with GPTableDesVariablesPartagees^,fig^ do begin
numero:=0;distMin:=2*finesse;
if fenetreAnnexeOuverte and(handleFenetreFigure=fenetreCourrier)then case codeFenetreAnnexe of
	cf_gedialog:with LeDialogue^,lDlg[numLigne] do ConstruitSelection(fig,typeRep,true,Selection);
	cf_geStyle:ConstruitSelection(fig,codeSelectionSelonStyle(fig^.styleSelectionne),true,selection);
	else ConstruitSelection(fig,Sel_Dessinable,true,Selection);
	end else ConstruitSelection(fig,Sel_Dessinable,true,selection);
if (Ycloison>0) and (Ysouris<Ycloison) then
				 begin rechercheAffichage(fig,Xsouris,Ysouris,numero);exit;end;
recherchePointLocal(fig,Xsouris,Ysouris,num,dist);
if (num>0) then begin distMin:=0.4*dist;numero:=num;
{le coefficient 0.4 set à assurer que par exemple un point ne soit pas détroné
trop facilement par la ligne à laquelle il appartient. Il faudra pour cela
que la souris soit au moins 2 fois et demi plus près de la ligne que du point}
	if assezPres(dist){prime pour les points plus dur à viser} then exit;end;
rechercheLigneDroite (fig,Xsouris,Ysouris,ge_segment,num,dist);
{le coefficient 0.95 sert à assurer que par exemple un cercle ne prenne
pas la place d'un arc situé dessus pour un écart infime des distances calculées}
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
rechercheLigneDroite (fig,Xsouris,Ysouris,ge_demiDroite,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
rechercheLigneDroite (fig,Xsouris,Ysouris,ge_droite,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
recherchePolyLigneDroite (fig,Xsouris,Ysouris,ge_polygoneConvexe,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
recherchePolyLigneDroite (fig,Xsouris,Ysouris,ge_polyedreConvexe,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
recherchePolyLigneDroite (fig,Xsouris,Ysouris,ge_patronPolyedre,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
rechercheCourbe(fig,Xsouris,Ysouris,ge_arc,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
rechercheCourbe(fig,Xsouris,Ysouris,ge_cercle,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
rechercheCourbe(fig,Xsouris,Ysouris,ge_courbe,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
rechercheCalotte(fig,Xsouris,Ysouris,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
rechercheSphere(fig,Xsouris,Ysouris,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
rechercheTroncDeCone(fig,Xsouris,Ysouris,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
rechercheMaillage(fig,Xsouris,Ysouris,ge_maillage,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
end;end;
{-----------------------------------------------------------------}
begin GetClientRect(GetDeskTopWindow,rect);
finesse:= round(rect.right*0.03);{24 pixels en 800x600
environ 8mm sur un écran 14 pouces}end.









