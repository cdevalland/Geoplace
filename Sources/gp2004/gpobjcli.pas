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
}
{Version delphi du 26-03-2000}
unit GPobjCli;
interface
uses Windows,GCconst,GPconst,BaseType,BaseProc,GPbasCal,GPnumero,GPtype,
	GPconstr,GPpredes,GPdesFig,GPSelect,fenExpr;

procedure rechercheObjet(Fig:Pfiguregeoplan;Xsouris,Ysouris:integer;var numero:byte);
var finesse : integer;

implementation

var Selection :byteset;		rect : Trect;

function tresPres(dist:real):boolean;
begin tresPres:=dist<finesse/16;end;{0.5 mm en 14 pouces, 1.5 pixels en 800x600}
{-----------------------------------------------------------------}
function assezPres(dist:real):boolean;
begin assezPres:=dist<finesse/4;end;{2 mm en 14 pouces, 6 pixels en 800x600}
{-----------------------------------------------------------------}
function DansCadre(Fig:Pfiguregeoplan;X,Y:integer;cadre:byte):boolean;
{recherche si la souris est dans le cadre}
var XS,YS: real;
begin with fig^ do begin if cadre=0 then begin dansCadre:=true;exit;end;
XS:=Xreal(X);YS:=Yreal(Y);
DansCadre:=(CR1(cadre)<XS)and(XS<CR3(cadre))and(CR2(cadre)<YS)and(YS<CR4(cadre));
end;end;
{-----------------------------------------------------------------}
procedure rechercheAffichage(fig:Pfiguregeoplan;Xsouris,Ysouris:integer;
	var numero:byte);{numero=0 si aucun affichage trouve}
var i:byte;
begin with fig^ do begin numero:=0;
with PblocDessin(blocAdessiner)^ do for i:=NbOC downto premOC
	do if (i in Selection)and(OC[i].genre=ge_affichage) then
	with PaffichageAdessiner(EL[i])^ do
	if (Xsouris>xG)and(Xsouris<xG+largeurAffichage)
		and(Ysouris>yH)and(Ysouris<yH+hauteurAffichage)
		then begin numero:=i;exit;end;
end;end;
{-----------------------------------------------------------------}
procedure recherchePoint(Fig:Pfiguregeoplan;Xsouris,Ysouris:integer;
	var numero:byte;var distMin:real);
{numero=0 si aucun point trouve}
var i:byte;dist:real;
begin with fig^ do begin numero:=0;distMin:=finesse;
for i:=1 to NbOC do with OC[i] do if (i in Selection)and(genre=ge_point)
	then begin dist:=distanceEcran(Xsouris,Ysouris,Xecra(CR1(i)),Yecra(CR2(i)));
	if dist<distMin then begin distMin:=dist;numero:=i;end;
	end;
end;end;
{-----------------------------------------------------------------}
function distSourisBipAB(X,Y,XA,YA,XB,YB:integer):real;
var d1,d2:real;
begin d1:=distanceEcran(X,Y,XA,YA);d2:=distanceEcran(X,Y,XB,YB);
if d2<d1 then d1:=d2;distSourisBipAB:=d1;end;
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
function distSourisSegABReal(Fig:Pfiguregeoplan;X,Y :integer; XA,YA,XB,YB :real):real;
begin with fig^ do distSourisSegABReal:=
	distSourisSegAB(X,Y,Xecra(XA),Yecra(YA),Xecra(XB),Yecra(YB));end;
{-----------------------------------------------------------------}
procedure rechercheSegment(Fig:Pfiguregeoplan;Xsouris,Ysouris:integer;
	var numero:byte;var distMin:real);
{numero=0 si aucun segment trouve}
var i:byte;dist:real;
begin numero:=0;distMin:=finesse;
with fig^ do for i:=premOC to NbOC do with OC[i] do if (i in Selection)and(genre=ge_segment)
	then begin {if (nomOCAvecVecEtCrochets(i)='[NN2]') then info('Vu','');}
  if code=cm_segments then
    dist:=distSourisSegABReal
		(fig,Xsouris,Ysouris,CR1(AN1(i)),CR2(AN1(i)),CR1(AN2(i)),CR2(AN2(i)))
  	else dist:=distSourisSegABReal
		(fig,Xsouris,Ysouris,CR1(i),CR2(i),CR3(i),CR4(i));
		if dist<distMin then begin distMin:=dist;numero:=i;end;
	end;
end;
{-----------------------------------------------------------------}
procedure rechercheDroite(Fig:Pfiguregeoplan;Xsouris,Ysouris:integer;
	var numero:byte;var distMin:real);
{numero=0 si aucune droite trouve}
var i:byte;dist:real;
	function distanceSourisDroite(Fig:Pfiguregeoplan;num:byte):real;
	var XA,YA,XV,YV,XS,YS : real;
	Begin with fig^ do begin
	XA:=CR1(num);YA:=CR2(num);XV:=CR3(num);YV:=CR4(num);
	XS:=Xreal(Xsouris);YS:=Yreal(Ysouris);
	distanceSourisDroite:=distPtDrPV(XS,YS,XA,YA,XV,YV)*UxEcr;
	end;end;
begin numero:=0;distMin:=finesse;
with fig^ do for i:=1 to NbOC do with OC[i] do if (i in Selection) and(genre=ge_droite)
	then begin dist:=distanceSourisDroite(fig,i);
	if dist<distMin then begin distMin:=dist;numero:=i;end;
	end;end;
{-----------------------------------------------------------------}
procedure rechercheDemiDroite(Fig:Pfiguregeoplan;Xsouris,Ysouris:integer;
	var numero:byte;var distMin:real);
{numero=0 si aucune demi-droite trouve}
var i:byte;dist:real;
	function distanceSourisDemiDroite(Fig:Pfiguregeoplan;num:byte):real;
	var XA,YA,XV,YV,XS,YS,prosca : real;
	Begin with fig^ do begin
	XA:=CR1(num);YA:=CR2(num);XV:=CR3(num);YV:=CR4(num);
	XS:=Xreal(Xsouris);YS:=Yreal(Ysouris);
	prosca:=(XS-XA)*XV+(YS-YA)*YV;
	if prosca <=0 then distanceSourisDemiDroite:=distanceEcran(Xsouris,Ysouris,Xecra(XA),Yecra(YA))
		 else distanceSourisDemiDroite:=distPtDrPV(XS,YS,XA,YA,XV,YV)*UxEcr;
	end;end;

begin numero:=0;distMin:=finesse;
with fig^ do for i:=premOC to NbOC do with OC[i]do if (i in Selection)and(genre=ge_demidroite)
	then begin dist:=distanceSourisDemiDroite(fig,i);
	if dist<distMin then begin distMin:=dist;numero:=i;end;
	end;end;
{-----------------------------------------------------------------}
procedure rechercheArc(Fig:Pfiguregeoplan;Xsouris,Ysouris:integer;
	var numero:byte;var distMin:real);
{numero=0 si aucun arc trouve}
var i:byte;dist:real;

	function distanceSourisArc(Fig:Pfiguregeoplan;num:byte):real;
	var XC,YC,R,angD,angF,XD,YD,XF,YF,XS,YS,XV,YV,angS,a: real;
	Begin with fig^ do begin
	XC:=CR1(num);YC:=CR2(num);R:=CR3(num);angD:=CR4(num);angF:=CR5(num);
	with OC[num] do begin
		XD:=CR1(AN1(num));YD:=CR2(AN1(num));XF:=CR1(AN2(num));YF:=CR2(AN2(num));end;
	XS:=Xreal(Xsouris);YS:=Yreal(Ysouris);
	XV:=XS-XC;YV:=YS-YC;
	if not unitariseSiPossible(XV,YV)then begin distanceSourisArc:=finesse;exit;end;
	angS:=anglePourArc(XV,YV);
	if ((angD<=angF)and(angS<=angF)and(angS>=angD))or((angD>=angF)and((angS<=angF)or(angS>=angD)))
		then distanceSourisArc:=Abs(R-sqrt(sqr(XS-XC)+sqr(YS-YC)))*UxEcr
		else distanceSourisArc:=
			distSourisBipAB(Xsouris,Ysouris,Xecra(XD),Yecra(YD),Xecra(XF),Yecra(YF));
	end;end;

begin with fig^ do begin numero:=0;distMin:=finesse;
for i:=premOC to NbOC do with OC[i] do if (i in Selection) and(genre=ge_arc)
	then begin dist:=distanceSourisArc(fig,i);
	if dist<distMin then begin distMin:=dist;numero:=i;end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure rechercheCercle(Fig:Pfiguregeoplan;Xsouris,Ysouris:integer;
	var numero:byte;var distMin:real);
{numero=0 si aucune cercle trouve}
var i:byte;dist:real;
	function distanceSourisCercle(Fig:Pfiguregeoplan;num:byte):real;
	var XC,YC,R,XS,YS : real;
	Begin with fig^ do begin
	XC:=CR1(num);YC:=CR2(num);R:=CR3(num);
	XS:=Xreal(Xsouris);YS:=Yreal(Ysouris);
	distanceSourisCercle:=Abs(R-sqrt(sqr(XS-XC)+sqr(YS-YC)))*fig^.UxEcr;
	end;end;
begin with fig^ do begin numero:=0;distMin:=finesse;
for i:=premOC to NbOC do with OC[i] do if (i in Selection) and(genre=ge_cercle)
	then begin dist:=distanceSourisCercle(fig,i);
	if dist<distMin then begin distMin:=dist;numero:=i;end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure rechercheRectangle(Fig:Pfiguregeoplan;Xsouris,Ysouris:integer;
	var numero:byte;var distMin:real);
{numero=0 si aucun rectangle trouve}
var i:byte;dist:real;
	function distanceSourisRectangle(Fig:Pfiguregeoplan;num:byte):real;
	var d1,d2,d3,d4:real;
	begin with fig^ do begin
	d1:= distSourisSegABReal(fig,Xsouris,Ysouris,CR1(num),CR2(num),CR1(num),CR4(num));
	d2:= distSourisSegABReal(fig,Xsouris,Ysouris,CR1(num),CR2(num),CR3(num),CR2(num));
	d3:= distSourisSegABReal(fig,Xsouris,Ysouris,CR3(num),CR2(num),CR3(num),CR4(num));
	d4:= distSourisSegABReal(fig,Xsouris,Ysouris,CR1(num),CR4(num),CR3(num),CR4(num));
	distanceSourisRectangle:=min(min(d1,d2),min(d3,d4));
	end;end;
begin with fig^ do begin numero:=0;distMin:=finesse;
for i:=premOC to NbOC do with OC[i] do if (i in Selection)
	and((genre=ge_rectangle)or (genre=ge_cadre))
	then begin dist:=distanceSourisRectangle(fig,i);
	if dist<distMin then begin distMin:=dist;numero:=i;end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure recherchePolygone(Fig:Pfiguregeoplan;Xsouris,Ysouris:integer;
	var numero:byte;var distMin:real);
{numero=0 si aucun polygone trouve}
var i:byte;dist:real;
	function distanceSourisPolygone(Fig:Pfiguregeoplan;num:byte):real;
	var d:real;		XA,YA,XB,YB,k,n : integer;
	begin with fig^,Pblocdessin(blocAdessiner)^,PpolygoneADessiner(El[num])^ do begin
	d:= finesse+10;
	for k:=1 to NbPt-1 do	begin
		XA:=Pt[k].x;YA:=Pt[k].y;XB:=Pt[k+1].x;YB:=Pt[k+1].y;
		{coordonnées de deux sommets consécutifs}
		if d > distSourisSegAB(Xsouris,Ysouris,XA,YA,XB,YB)then
			d:=distSourisSegAB(Xsouris,Ysouris,XA,YA,XB,YB);
		end;
	XA:=Pt[NbPt].x;YA:=Pt[NbPt].y;XB:=Pt[1].x;YB:=Pt[1].y;
	if d > distSourisSegAB(Xsouris,Ysouris,XA,YA,XB,YB)then
		d:=distSourisSegAB(Xsouris,Ysouris,XA,YA,XB,YB);
	distanceSourisPolygone:=d;
	end;end;
begin with fig^ do begin numero:=0;distMin:=finesse;
for i:=premOC to NbOC do with OC[i] do if(i in Selection)and(genre=ge_polygone)
	then begin dist:=distanceSourisPolygone(fig,i);
	if dist<distMin then begin distMin:=dist;numero:=i;end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure rechercheCourbe(Fig:Pfiguregeoplan;Xsouris,Ysouris:integer;
	var numero:byte;var distMin:real);
{numero=0 si aucune courbe trouvée}
var i:byte;dist:real;
	function CourbeProche(Fig:Pfiguregeoplan;num:byte):boolean;
	var k:integer;
	begin with fig^,blocPC^,OC[num] do begin CourbeProche:=false;
	for k:=nuPC+1 to nuPC+round(CR2(num)) do with PC[k] do begin
		if debut or GD.pointsNonLies then dist:=distanceEcran(Xsouris,Ysouris,Xec,Yec)
		else dist:=distSourisSegAB(Xsouris,Ysouris,PC[k-1].Xec,PC[k-1].Yec,Xec,Yec);
		if dist<distMin then begin courbeProche:=true;distMin:=dist;numero:=num;end;
		end;
	end;end;
begin with fig^ do begin numero:=0;distMin:=finesse;
for i:=premOC to NbOC do with OC[i] do if (i in Selection) and(genre=ge_courbe)
	then if CourbeProche(fig,i) and tresPres(distMin) then exit;
end;end;
{-----------------------------------------------------------------}
procedure rechercheRepere(Fig:Pfiguregeoplan;Xsouris,Ysouris:integer;
	var numero:byte;var distMin:real);
{numero=0 si aucun repère trouve}
var i:byte;Xpt,Ypt:integer;dist:real;
	function distanceSourisRepere(Fig:Pfiguregeoplan;num:byte):real;
	var XO,YO,Xi,Yi,Xj,Yj,XS,YS : real;
	Begin with fig^ do begin
	XO:=CR1(num);YO:=CR2(num);
	XS:=Xreal(Xsouris);YS:=Yreal(Ysouris);
	Xi:=CR3(num);Yi:=CR4(num); unitarise(Xi,Yi);
	Xj:=CR5(num);Yj:=CR6(num); unitarise(Xj,Yj);
	distanceSourisRepere:=Min(distPtDrPV(XS,YS,XO,YO,Xi,Yi),distPtDrPV(XS,YS,XO,YO,Xj,Yj))*UxEcr;
	end;end;
begin with fig^ do begin numero:=0;distMin:=finesse;
for i:=1 to NbOC do with OC[i] do if (i in Selection) and(genre=ge_repere)
	then begin dist:=distanceSourisRepere(fig,i);
	if dist<distMin then begin distMin:=dist;numero:=i;end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure rechercheDemiPlan(Fig:Pfiguregeoplan;Xsouris,Ysouris:integer;var numero:byte);
var i:byte;
	function SourisDansdemiPlan(Fig:Pfiguregeoplan;num:byte):boolean;
	var XO,YO,Xi,Yi,Xj,Yj,XS,YS : real;
	Begin with fig^ do begin
	XO:=CR1(num);YO:=CR2(num);
	XS:=Xreal(Xsouris);YS:=Yreal(Ysouris);
	Xi:=CR3(num);Yi:=CR4(num);
	SourisDansdemiPlan:= (Xs-XO)*Yi-(Ys-YO)*Xi < 0
	end;end;
Begin with fig^ do begin numero:=0;
for i:=premOC to NbOC do with OC[i] do if (i in Selection) and(genre=ge_demiPlan)
	 and (SourisDansdemiPlan(fig,i)) then numero:=i;
end;end;
{-----------------------------------------------------------------}

procedure rechercheObjet(Fig:Pfiguregeoplan;Xsouris,Ysouris:integer;var numero:byte);
var dist,distMin:real;num:byte;
begin with fig^,PblocDessin(blocAdessiner)^,tableDesVariablesPartagees^ do begin
numero:=0;distMin:=2*finesse;
if fenetreAnnexeOuverte and(handleFenetreFigure=fenetreCourrier)then case codeFenetreAnnexe of
	cf_gpdialog:with LeDialogue^,lDlg[numLigne] do ConstruitSelection(fig,typeRep,true,Selection);
	cf_gpStyle:ConstruitSelection(fig,codeSelectionSelonStyle(fig^.styleSelectionne),true,selection);
	else ConstruitSelection(fig,Sel_Dessinable,true,Selection);
	end else ConstruitSelection(fig,Sel_Dessinable,true,selection);
{on élimine les objets non dessinés ou limités à un cadre dans lequel la souris
ne serait pas}
for num:=1 to 3 do if (num in selection)and(EL[4]=nil)
	or not dansCadre(fig,Xsouris,Ysouris,OC[4].nuCdr) then
	exclude(selection,num);
for num:=4 to NbOC do if (num in selection) then with OC[num] do
	if (EL[num]=nil)or not dansCadre(fig,Xsouris,Ysouris,nuCdr) then
	exclude(selection,num);
{Recherche dans la zone des affichages}
if (Ycloison>0) and (Ysouris<Ycloison) then begin
	 rechercheAffichage(fig,Xsouris,Ysouris,numero);exit;end;
{recherche dans la zone de la figure}
recherchePoint(fig,Xsouris,Ysouris,num,dist);
if (num>0) then begin distMin:=0.4*dist;numero:=num;
{le coefficient 0.4 set à assurer que par exemple un point ne soit pas détroné
trop facilement par la ligne à laquelle il appartient. Il faudra pour cela
que la souris soit au moins 2 fois et demi plus près de la ligne que du point}
	if assezPres(dist){prime pour les points plus durs à viser} then exit;end;
rechercheSegment (fig,Xsouris,Ysouris,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
rechercheDemiDroite(fig,Xsouris,Ysouris,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
rechercheDroite(fig,Xsouris,Ysouris,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
rechercheArc(fig,Xsouris,Ysouris,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
rechercheCercle(fig,Xsouris,Ysouris,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
rechercheRectangle(fig,Xsouris,Ysouris,num,dist);{recherche aussi les cadres}
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
recherchePolygone(fig,Xsouris,Ysouris,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
rechercheCourbe(fig,Xsouris,Ysouris,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
rechercheRepere(fig,Xsouris,Ysouris,num,dist);
if (num>0) then begin if dist<0.95*distMin then begin numero:=num;distMin:=dist;end;
	if tresPres(dist) then exit;end;
{pour les demi-plans, on ne tient pas compte de la distance}
if numero>0 then exit;
rechercheDemiPlan(fig,Xsouris,Ysouris,numero);
end;end;
{-----------------------------------------------------------------}
begin GetClientRect(GetDeskTopWindow,rect);finesse:= round(rect.right*0.03);
{24 pixels en 800x600 environ 8mm sur un écran 14 pouces}end.










