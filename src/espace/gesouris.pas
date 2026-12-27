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
{version delphi du 02-01-2003}
unit GEsouris;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,math,SysUtils,gcconst,Geconst,BaseProc,GEatome,GPbasCal,GEnumero,
	GEtype,basetype,GEprecon,GEconstr,GEDesFig,GEpremob,GEobjCli,GEctrl,
	Gebascal,GEpreDes,GEcovex0,GEcreobj,GEanobj,geLibre,GPGEimpor, Types, WinCompat;

procedure boutonDroitAppuye(fig:PfigureGeospace;var msg:Tmessage);
procedure disposeBlocSouris(fig:PfigureGeospace);
procedure boutonGaucheAppuye(fig:PfigureGeospace;var msg:Tmessage);
procedure boutonGaucheLache(fig:PfigureGeospace;var msg:Tmessage);
procedure changeStyleClique(fig:PfigureGeospace;var msg:Tmessage);
function objetClique(fig:PfigureGeospace;var msg:Tmessage;
	var numOb:byte):boolean;
procedure SourisDeplacee(fig:PfigureGeospace;var msg:Tmessage);
function elementDeplacableSurvole(fig:PfigureGeospace;X,Y:integer):integer;

var AltAppuye,MAJappuye,CTRLappuye:boolean;
    stockNLibreActif:byte;{pour le remettre après la souris à celui
									du clavier}

implementation

uses GEstyle,GERaPour,gedialog,geFenCom,GEcurseur;
{procédures concernant le blocSouris}

procedure disposeBlocSouris(fig:PfigureGeospace);
begin with fig^ do if blocSouris<>nil then with PblocSouris(blocSouris)^ do begin
deplacementAffichageenCours:=false;
NlibreActif:=stockNlibreActif;
if (NlibreActif>0) then recalculeMobilite(fig);
ReleaseCapture;
boutonDroitEnService:=false;boutonGaucheEnService:=false;
DeplacementAffichageEnCours:=false;
mainTournanteEnCours:=false;mainGlissanteEnCours:=false;
deplacementCloisonEnCours:=false;
deplacementCadreImpressionCopieEnCours:=false;
setCursor(LoadCursor(0,idc_arrow));
destroyCursor(HcurseurMainGlissante);
destroyCursor(HcurseurMainPincee);
destroyCursor(HcurseurMainTournante);
destroyCursor(HcurseurMainPlateTournante);
dispose(PblocSouris(blocsouris));blocSouris:=nil;end;end;
{-----------------------------------------------------------------}
procedure newEtInitBlocSouris(fig:PfigureGeospace);
begin with fig^ do begin if blocSouris<>nil then disposeBlocSouris(fig);
new(PblocSouris(blocSouris));
with PblocSouris(blocSouris)^ do begin
boutonDroitEnService:=false;boutonGaucheEnService:=false;
DeplacementAffichageEnCours:=false;numeroCurseurAdeplacer:=0;
mainTournanteEnCours:=false;mainGlissanteEnCours:=false;
deplacementCloisonEnCours:=false;
deplacementCadreImpressionCopieEnCours:=false;
planSurLaTranche:=false;
HcurseurMainGlissante:=LoadCursor(HInstance,'main');
HcurseurMainPincee:=LoadCursor(HInstance,'mainPincee');
HcurseurMainTournante:=LoadCursor(HInstance,'mainTournante');
HcurseurMainPlateTournante:=LoadCursor(HInstance,'mainPlateTournante');
stockNlibreActif:=NlibreActif;
SetCapture(fenetre);
end;end;end;
{-----------------------------------------------------------------}

{************* procédures de calcul souris/paramètres}

{il s'agit de reconstituer les coordonnées d'un point par rapport à Rxyz
à partir de l'équation par rapport à Rxyz du plan auquel appartient le point
et des coordonnées écran de la souris
	Dans un 2° temps, on peut en déduire les paramètres de l'objet libre}
procedure calculCR1CR2CR3(fig:PfigureGeospace);
begin with fig^,PblocSouris(blocSouris)^,OC[NlibreActif] do begin
coordonneesV3DR3D(
	coefHX*coefReelsEntiers,coefVX*coefReelsEntiers,Aplan,
	coefHY*coefReelsEntiers,coefVY*coefReelsEntiers,Bplan,
	coefHZ*coefReelsEntiers,coefVZ*coefReelsEntiers,Cplan,
	Xsouris-XorigEcr,Ysouris-YorigEcr,-Dplan,
	XS,YS,ZS,possible);
if code=cm_pointLibreSurSphere then begin
	{on ramène le point dans le grand cercle de base}
	psX:=norme3D(XS-X0,YS-Y0,ZS-Z0);
	if psX>rayon then begin XS:=X0+(XS-X0)*rayon/psX;YS:=Y0+(YS-Y0)*rayon/psX;
		ZS:=Z0+(ZS-Z0)*rayon/psX;psX:=rayon;end;
	{on projette le point sur la sphère}
	if psX<rayon then begin psY:=sqrt(sqr(rayon)-sqr(psX));
		if not versLavant then psY:=-psY;
		XS:=XS+psY*Xdebout;YS:=YS+psY*Ydebout;ZS:=ZS+psY*Zdebout;
		end;
	end;
possible:=possible and not dehors(XS) and not dehors(YS) and not dehors(ZS);
if possible and planSurLaTranche then begin {il faut projeter orthogonalement
	le point (XS,YS,ZS) sur la droite sélectionnée dans PrepareCalculsDansPlan}
	param3:=XVtranche*(XS-XPtranche)+YVtranche*(YS-YPtranche)+ZVtranche*(ZS-ZPtranche);
	XS:=XPtranche+param3*XVtranche;YS:=YPtranche+param3*YVtranche;
	ZS:=ZPtranche+param3*ZVtranche;
	end
end;end;
{-----------------------------------------------------------------}
procedure calculeParametresAvecXYZ(fig:PfigureGeospace);
begin with fig^,PblocSouris(blocSouris)^,OC[NlibreActif] do begin
if not possible then exit;
case code of
	cm_PointLibre:begin possible:=true;param1:=XS;param2:=YS;param3:=ZS;end;
	cm_pointMobileDansPlan,cm_pointLibreSurSphere:begin codeErreurSouris:=0;
		controleAffectation(fig,NlibreActif,XS,YS,ZS,param1,param2,param3,codeErreurSouris);
		possible:=codeErreurSouris=0;end;
	cm_PointACoordonneesEntieres:begin
		coordonneesVdansRep3D(fig,n1,XS-CR1(n1),YS-CR2(n1),ZS-CR3(n1),param1,param2,param3);
		param1:=round(param1);param2:=round(param2);param3:=round(param3);
		coordonneesPdansRxyz(fig,n1,param1,param2,param3,XS,YS,ZS);
		possible:= not dehors(XS) and not dehors(YS) and not dehors(ZS);
		end;
	cm_pointMobileSurCercle:begin X3:=XS-X0;Y3:=YS-Y0;Z3:=ZS-Z0;
		possible:=unitariseSiPossible3D(X3,Y3,Z3);if not possible then exit;
		possible:= not dehors(X0+X3*rayon) and not dehors(Y0+Y3*rayon)
			and not dehors(Z0+Z3*rayon);if not possible then exit;
		psX:=produitScalaire3D(X1,Y1,Z1,X3,Y3,Z3);
		param1:=arcCos(psX);
		if produitScalaire3D(X2,Y2,Z2,X3,Y3,Z3)<0 then param1:=-param1;
		end;
	cm_pointMobileSurArc:begin X3:=XS-X0;Y3:=YS-Y0;Z3:=ZS-Z0;
		possible:=unitariseSiPossible3D(X3,Y3,Z3);if not possible then exit;
		possible:= not dehors(X0+X3*rayon) and not dehors(Y0+Y3*rayon)
			and not dehors(Z0+Z3*rayon);if not possible then exit;
		psX:=produitScalaire3D(X1,Y1,Z1,X3,Y3,Z3);
		param1:=arcCos(psX);
		if produitScalaire3D(X2,Y2,Z2,X3,Y3,Z3)<0 then param1:=2*pi-param1;
		if param1<=angleArc then param1:=param1/angleArc
		else if param1<pi+angleArc/2 then param1:=1 else param1:=0;
		end;
	cm_pointLibreDansPolygone:calculeParametres(fig,NlibreActif,XS,YS,ZS,param1,param2);
	end; {of case}
end;end;
{-----------------------------------------------------------------}
procedure calculeParametresAvecSouris(fig:PfigureGeospace);
begin calculCR1CR2CR3(fig);calculeParametresAvecXYZ(fig);end;
{-----------------------------------------------------------------}


{*************  partie concernant le mode MOUVOIR  ************}
procedure rechercheMobile(fig:PfigureGeospace;Xsouris,Ysouris:integer;
	var numero:byte);
{numero=0 si aucun point mobile trouve}
var i:byte;

	function presQueConfondus(n1,n2:byte):boolean;
	var X1,Y1:integer;
	begin with fig^,Pblocdessin(blocAdessiner)^ do
	if (EL[n1]<>nil)and(EL[n2]<>nil) then begin
	with PpointAdessiner(EL[n1])^,Pt do begin X1:=X;Y1:=Y;end;
	with PpointAdessiner(EL[n2])^,Pt do
		presQueConfondus:=distanceEcran(X1,Y1,X,Y)<4;end
	else presqueConfondus:=false;end;

	function TropPres(n1,n2:byte):boolean;
	var X1,Y1:integer;
	begin with fig^,Pblocdessin(blocAdessiner)^ do
	if (EL[n1]<>nil)and(EL[n2]<>nil) then begin
	with PpointAdessiner(EL[n1])^,Pt do begin X1:=X;Y1:=Y;end;
	with PpointAdessiner(EL[n2])^,Pt do
		TropPres:=distanceEcran(X1,Y1,X,Y)<10;end else tropPres:=false;end;

	function distanceSouris(num:byte):real;
	begin with fig^,Pblocdessin(blocAdessiner)^,PpointAdessiner(EL[num])^,Pt
		 do distanceSouris:=distanceEcran
		(Xsouris,Ysouris,X,Y);end;

	function procheSouris(num:byte):boolean;
	begin procheSouris:=distanceSouris(num)<20;end;

begin with fig^,Pblocdessin(blocAdessiner)^ do begin numero:=0;
for i:=premOC to NbOC do if EL[i]<>nil then with OC[i],GD do if
	libre and not bloque then with PpointAdessiner(EL[i])^ do if
	procheSouris(i){il ne doit pas etre trop loin de la souris}
	and((numero=0){aucun mobile n'a été trouvé avant lui}
		or presqueConfondus(numero,i){ambiguité: on prend le dernier créé}
		or(distanceSouris(numero)>distanceSouris(i))){plus près de la souris}
	and not((code=cm_PointMobileSurSegment)and tropPres(AN1(i),AN2(i))){coincé}
	and not((code=cm_PointMobileSurArc)and tropPres(AN3(AN1(i)),AN4(AN1(i))))
		{coincé}
		then numero:=i;
end;end;
{-----------------------------------------------------------------}
procedure rechercheAffichage(fig:PfigureGeospace;Xsouris,Ysouris:integer;
	var numero:byte);{numero=0 si aucun affichage trouve}
var i:byte;
begin with fig^ do begin numero:=0;
with PblocDessin(blocAdessiner)^ do for i:=NbOC downto premOC
	do if ((OC[i].genre=ge_affichage)or OC[i].avecCurseur)and(EL[i]<>nil) then
	with PaffichageAdessiner(EL[i])^ do
	if (Xsouris>xG)and(Xsouris<xG+largeurAffichage)
		and(Ysouris>yH)and(Ysouris<yH+hauteurAffichage)
		then begin numero:=i;exit;end;
end;end;
{-----------------------------------------------------------------}
procedure NoteParametresPrecedents(fig:PfigureGeospace);
begin with fig^,OC[NlibreActif],PblocSouris(blocSouris)^ do case code of
	cm_pointLibre:begin XXprecedent:=CR[nuCR];YYprecedent:=CR[nuCR+1];ZZprecedent:=CR[nuCR+2];
      Dplan:=-(XXprecedent*Aplan+YYprecedent*Bplan+ZZprecedent*Cplan);end;
	cm_PointaCoordonneesEntieres:begin XXprecedent:=CR[nuCR+3];YYprecedent:=CR[nuCR+4];
			ZZprecedent:=CR[nuCR+5];end;
	cm_pointMobileDansPlan,cm_pointLibreDansPolygone,cm_pointLibreSurSphere:begin
		XXprecedent:=CR[nuCR+3];YYprecedent:=CR[nuCR+4];ZZprecedent:=0;end;
	else begin XXprecedent:=CR[nuCR+3];YYprecedent:=0;ZZprecedent:=0;end;
end;end;
{-----------------------------------------------------------------}
procedure prepareCalculsSurLigneDroite(fig:PfigureGeospace;num:byte);
	procedure enregistre;
	begin with fig^,PblocSouris(blocSouris)^ do begin
	if tmin>XminVis then XminVis:=tmin;if tmax<XmaxVis then XmaxVis:=tmax;end;end;
begin with fig^,OC[num],PblocSouris(blocSouris)^ do begin
n1:=AN1(num);n2:=AN2(Num);vecteurN(n1,n2,X1,Y1,Z1);
psX:=produitScalaire3D(X1,Y1,Z1,coefHX,coefHY,coefHZ);
psY:=produitScalaire3D(X1,Y1,Z1,coefVX,coefVY,coefVZ);
possible:=(abs(psX)>1E-10)or(abs(psY)>1E-10);
if not possible then exit;
XminVis:=-1E10;XmaxVis:=1E10;
{pour ne pas sortir du cube de visibilité}
if X1>1E-6 then begin tmin:=(0.999*coordMin-CR1(n1))/X1;
		tmax:=(0.999*coordMax-CR1(n1))/X1;enregistre;end
else if X1<-1E-6 then begin tmin:=(0.999*coordMax-CR1(n1))/X1;
		tmax:=(0.999*coordMin-CR1(n1))/X1;enregistre;end;
if Y1>1E-6 then begin tmin:=(0.999*coordMin-CR2(n1))/Y1;
		tmax:=(0.999*coordMax-CR2(n1))/Y1;enregistre;end
else if Y1<-1E-6 then begin tmin:=(0.999*coordMax-CR2(n1))/Y1;
		tmax:=(0.999*coordMin-CR2(n1))/Y1;enregistre;end;
if Z1>1E-6 then begin tmin:=(0.999*coordMin-CR3(n1))/Z1;
		tmax:=(0.999*coordMax-CR3(n1))/Z1;enregistre;end
else if Z1<-1E-6 then begin tmin:=(0.999*coordMax-CR3(n1))/Z1;
		tmax:=(0.999*coordMin-CR3(n1))/Z1;enregistre;end;
plutotH:=abs(psX)>abs(psY);
if plutotH then unite:=psX else unite:=psY;
unite:=unite*coefReelsEntiers;
{unite est le coefficient de passage du paramètre sur la ligne
	à l'abscisse-écran ou l'ordonnée-écran}
if plutotH then X0:=XorigEcr
	+coefReelsEntiers*(CR1(n1)*coefHX+CR2(n1)*coefHY+CR3(n1)*coefHZ)
else X0:=YorigEcr
	+coefReelsEntiers*(CR1(n1)*coefVX+CR2(n1)*coefVY+CR3(n1)*coefVZ)
{X0 est l'abscisse-écran ou l'ordonnée-écran de l'origine sur la ligne}
end;end;
{-----------------------------------------------------------------}
procedure prepareCalculsPointLibre(fig:PfigureGeospace;numOb:byte);
begin with fig^,PblocSouris(blocSouris)^ do begin possible:=true;
{if (abs(Xdebout)>abs(Ydebout))and(abs(Xdebout)>abs(Zdebout)) then
	begin Aplan:=1;Bplan:=0;Cplan:=0;Dplan:=-CR1(numOb);end
else if (abs(Ydebout)>=abs(Xdebout))and(abs(Ydebout)>abs(Zdebout)) then
	begin Aplan:=0;;Bplan:=1;Cplan:=0;;Dplan:=-CR2(numOb);end
else begin Aplan:=0;Bplan:=0;Cplan:=1;Dplan:=-CR3(numOb);end;}
Aplan:=Xdebout;Bplan:=Ydebout;Cplan:=Zdebout;
Dplan:=-(CR1(numOb)*Aplan+CR2(numOb)*Bplan+CR3(numOb)*Cplan);
end;end;
{-----------------------------------------------------------------}
procedure prepareCalculsPointAcoordonneesEntieres(fig:PfigureGeospace;numOb:byte);
begin with fig^,PblocSouris(blocSouris)^ do begin n1:=AN1(numOb);
possible:=true;
{produitVectoriel(CR7(n1),CR8(n1),CR9(n1),CR10(n1),CR11(n1),CR12(n1),
	X1,Y1,Z1);unitarise3D(X1,Y1,Z1);
psX:=abs(produitScalaire3D(X1,Y1,Z1,Xdebout,Ydebout,Zdebout));
produitVectoriel(CR4(n1),CR5(n1),CR6(n1),CR10(n1),CR11(n1),CR12(n1),
	X2,Y2,Z2);unitarise3D(X2,Y2,Z2);
psY:=abs(produitScalaire3D(X2,Y2,Z2,Xdebout,Ydebout,Zdebout));
produitVectoriel(CR4(n1),CR5(n1),CR6(n1),CR7(n1),CR8(n1),CR9(n1),X3,Y3,Z3);
unitarise3D(X3,Y3,Z3);
psZ:=abs(produitScalaire3D(X3,Y3,Z3,Xdebout,Ydebout,Zdebout));
if (psX>psY)and(psX>psZ) then
	begin Aplan:=X1;Bplan:=Y1;Cplan:=Z1;end
else if (psY>=psX)and(psY>psZ) then
	begin Aplan:=X2;Bplan:=Y2;Cplan:=Z2;end
else begin Aplan:=X3;Bplan:=Y3;Cplan:=Z3;end;}
Aplan:=Xdebout;Bplan:=Ydebout;Cplan:=Zdebout;
Dplan:=-(CR1(numOb)*Aplan+CR2(numOb)*Bplan+CR3(numOb)*Cplan);
end;end;
{-----------------------------------------------------------------}
procedure prepareCalculsSurCercle(fig:PfigureGeospace;numOb:byte);
begin with fig^,PblocSouris(blocSouris)^ do begin n1:=AN1(numOb);
Aplan:=CR4(n1);Bplan:=CR5(n1);Cplan:=CR6(n1);
possible:=abs(produitScalaire3D(Aplan,Bplan,Cplan,Xdebout,Ydebout,Zdebout))>1E-2;
if not possible then exit;{plan trop orthogonal à l'écran}
X0:=CR1(n1);Y0:=CR2(n1);Z0:=CR3(n1);
Dplan:=-(Aplan*X0+Bplan*Y0+Cplan*Z0);
X1:=CR8(n1)-X0;Y1:=CR9(n1)-Y0;Z1:=CR10(n1)-Z0;
unitarise3D(X1,Y1,Z1);
produitVectoriel(Aplan,Bplan,Cplan,X1,Y1,Z1,X2,Y2,Z2);
rayon:=CR7(n1);
end;end;
{-----------------------------------------------------------------}
procedure prepareCalculsSurSphere(fig:PfigureGeospace;numOb:byte);
begin with fig^,PblocSouris(blocSouris)^ do begin n1:=AN1(numOb);
Aplan:=Xdebout;Bplan:=Ydebout;Cplan:=Zdebout;
X0:=CR1(n1);Y0:=CR2(n1);Z0:=CR3(n1);rayon:=CR4(n1);
Dplan:=-(Aplan*X0+Bplan*Y0+Cplan*Z0);
versLavant:=Aplan*CR1(numOb)+Bplan*CR2(numOb)+Cplan*CR3(numOb)+Dplan>-1E-6;
possible:=true;planSurLaTranche:=false;end;end;
{-----------------------------------------------------------------}
procedure prepareCalculsDansPlan(fig:PfigureGeospace;numOb:byte);
begin with fig^,PblocSouris(blocSouris)^ do begin n1:=AN1(numOb);
equaplanN(AN1(numOb),AN2(numOb),AN3(numOb),Aplan,Bplan,Cplan,Dplan,possible{HS});
possible:=true;
planSurLaTranche:=abs(produitScalaire3D(Aplan,Bplan,Cplan,Xdebout,Ydebout,Zdebout))<1E-2;
if planSurLaTranche then begin {on sélectionne la droite contenant la position
	actuelle du point, contenue dans le plan et parallèle à l'écran}
	XPtranche:=CR1(numOb);YPtranche:=CR2(numOb);ZPtranche:=CR3(numOb);
	produitVectoriel(Aplan,Bplan,Cplan,Xdebout,Ydebout,Zdebout,XVtranche,YVtranche,ZVtranche);
	unitarise3D(XVtranche,YVtranche,ZVtranche);
	{la souris sera projetée dans un premier temps dans un plan contenant cette droite
	et parallèle à l'écran, puis projeté orthogonalement sur cette droite}
	Aplan:=Xdebout;Bplan:=YdeBout;Cplan:=Zdebout;
	Dplan:=-(Aplan*XPtranche+Bplan*YPtranche+Cplan*ZPtranche);
	end;
end;end;
{-----------------------------------------------------------------}
procedure prepareCalculsDansPolygone(fig:PfigureGeospace;numOb:byte);
begin with fig^,
PblocSouris(blocSouris)^,OC[NumOb],PblocLibre(blocLibre)^,
	PlibreDansPolygone(objetLibre[nuCvx])^  do begin
Aplan:=Uplan;Bplan:=Vplan;Cplan:=Wplan;Dplan:=Tplan;
possible:=true;
planSurLaTranche:=abs(produitScalaire3D(Aplan,Bplan,Cplan,Xdebout,Ydebout,Zdebout))<1E-2;
if planSurLaTranche then begin {on sélectionne la droite contenant la position
	actuelle du point, contenue dans le plan et parallèle à l'écran}
	XPtranche:=CR1(numOb);YPtranche:=CR2(numOb);ZPtranche:=CR3(numOb);
	produitVectoriel(Aplan,Bplan,Cplan,Xdebout,Ydebout,Zdebout,XVtranche,YVtranche,ZVtranche);
	unitarise3D(XVtranche,YVtranche,ZVtranche);
	{la souris sera projetée dans un premier temps dans un plan contenant cette droite
	et parallèle à l'écran, puis projeté orthogonalement sur cette droite}
	Aplan:=Xdebout;Bplan:=YdeBout;Cplan:=Zdebout;
	Dplan:=-(Aplan*XPtranche+Bplan*YPtranche+Cplan*ZPtranche);
	end;
end;end;
{-----------------------------------------------------------------}
procedure prepareCalculsSurArc(fig:PfigureGeospace;numOb:byte);
begin with fig^,PblocSouris(blocSouris)^ do begin n1:=AN1(numOb);
Aplan:=CR4(n1);Bplan:=CR5(n1);Cplan:=CR6(n1);
possible:=abs(produitScalaire3D(Aplan,Bplan,Cplan,Xdebout,Ydebout,Zdebout))>1E-2;
if not possible then exit;{plan trop orthogonal à l'écran}
X0:=CR1(n1);Y0:=CR2(n1);Z0:=CR3(n1);
Dplan:=-(Aplan*X0+Bplan*Y0+Cplan*Z0);
X1:=CR8(n1)-X0;Y1:=CR9(n1)-Y0;Z1:=CR10(n1)-Z0;
unitarise3D(X1,Y1,Z1);
produitVectoriel(Aplan,Bplan,Cplan,X1,Y1,Z1,X2,Y2,Z2);
rayon:=CR7(n1);angleArc:=CR11(n1);
end;end;
{-----------------------------------------------------------------}
procedure boutonGaucheAppuyePourMobile(fig:PfigureGeospace;var msg:Tmessage);
var numob:byte;P:Tpoint;
begin with fig^,PblocDessin(blocAdessiner)^,PblocSouris(blocSouris)^ do begin
if boutonDroitEnService or boutonGaucheEnService then exit;
with msg do rechercheMobile(fig,LparamLo,LparamHi,numob);
possible:=numOb>0;if not possible then exit;
case  OC[numob].code of
	cm_pointLibre:prepareCalculsPointLibre(fig,numOb);
	cm_PointMobileDansPlan:prepareCalculsDansPlan(fig,numOb);
	cm_PointMobileSurSegment,cm_PointMobileSurDroite,cm_PointMobileSurDemiDroite,
		cm_pointAabscisseEntiere:prepareCalculsSurLigneDroite(fig,numOb);
	cm_PointACoordonneesEntieres:prepareCalculsPointAcoordonneesEntieres(fig,numOb);
	cm_PointMobileSurCercle:prepareCalculsSurCercle(fig,numOb);
	cm_PointMobileSurArc:prepareCalculsSurArc(fig,numOb);
	cm_PointLibreDansPolygone:prepareCalculsDansPolygone(fig,numOb);
	cm_PointLibreSurSphere:prepareCalculsSurSphere(fig,numOb);
	end;
if not possible then exit;
setCursor(HCurseurMainPincee);MainPinceeEnCours:=true;
boutonGaucheEnService:=true;
dernierLibreBouge:=numOb;
ExporteMouvement(fig,16);
prepareMobilite(fig,numob);
PsourisApplique.X:=PpointAdessiner(EL[numOb])^.Pt.X;
PsourisApplique.Y:=PpointAdessiner(EL[numOb])^.Pt.Y;
P.X:=PsourisApplique.X;P.Y:=PsourisApplique.Y;
clientToScreen(fenetre,P);setCursorPos(P.X,P.Y);
noteParametresPrecedents(fig);
end;end;
{-----------------------------------------------------------------}
procedure boutonGaucheAppuyePourCurseur(fig:PfigureGeospace;var msg:Tmessage);
{portage : la variable du curseur est traitée comme un point mobile ; un clic sur la barre y amène
le bouton}
var numob:byte;xClic:integer;
begin with fig^,PblocSouris(blocSouris)^ do begin
if boutonDroitEnService or boutonGaucheEnService then exit;
xClic:=smallint(msg.LparamLo);
numob:=curseurSousSouris(fig,xClic,smallint(msg.LparamHi));
if numob=0 then exit;
setCursor(HCurseurMainPincee);MainPinceeEnCours:=true;
boutonGaucheEnService:=true;
dernierLibreBouge:=numob;
ExporteMouvement(fig,16);
prepareMobilite(fig,numob);
numeroCurseurAdeplacer:=numob;dyAff:=0;
with PblocDessin(blocAdessiner)^,PaffichageAdessiner(EL[numob])^ do
	if abs(xClic-xG-xBouton)<=rayonBouton+1 then dxAff:=xClic-xG-xBouton else dxAff:=0;
if curseurSuitSouris(fig,numob,xClic-dxAff) then ExporteMouvement(fig,0);
end;end;
{-----------------------------------------------------------------}
procedure boutonGaucheAppuyePourAffichage(fig:PfigureGeospace;var tmsg:Tmessage); {D2}
begin with fig^,tmsg,PblocSouris(blocSouris)^ do begin  {D2}
rechercheAffichage(fig,LparamLo,LparamHi,numeroAffichageAdeplacer);
if numeroAffichageAdeplacer=0 then exit;
{portage : zone tassée (tasseAffichages) : les affichages ne se déplacent pas à la souris}
if affichagesTasses then begin numeroAffichageAdeplacer:=0;exit;end;
boutonGaucheEnService:=true;deplacementAffichageEnCours:=true;
with PblocDessin(blocAdessiner)^ do
	with PaffichageAdessiner(EL[numeroAffichageAdeplacer])^ do
	begin dxAff:=LparamLo-xG;dyAff:=tmsg.LparamHi-yH;end;   {D2}
end;end;
{-----------------------------------------------------------------}
procedure boutonGaucheAppuyePourCloison(fig:PfigureGeospace;var msg:Tmessage);
begin with fig^,msg,PblocSouris(blocSouris)^ do begin
if affichagesTasses then exit;{portage : hauteur calculée (tasseAffichages)}
if (Ycloison=0)or(LparamHi<Ycloison-2)or(LparamHi>Ycloison+2) then exit;
boutonGaucheEnService:=true;setCursor(LoadCursor(0,idc_sizeNS));
deplacementCloisonEnCours:=true;end;end;
{-----------------------------------------------------------------}
procedure boutonGaucheAppuyePourCadreImpressionCopie(fig:PfigureGeospace;var msg:Tmessage);
procedure Termine;
begin with fig^,PBlocSouris(blocSouris)^ do begin
	boutonGaucheEnService:=true;deplacementCadreImpressionCopieEnCours:=true;
	case numCote of
		1,3:setCursor(LoadCursor(0,idc_sizeNS));
		2,4:setCursor(LoadCursor(0,idc_sizeWE));
	end;
end;end;
{..........}
begin with fig^,msg,PblocSouris(blocSouris)^,CadreImpressionCopie do begin
if not CadreImpressionCopieAffiche then exit;
X1:=round(XG*largCadre);Y1:=round(YG*hautCadre);
X2:=round(XD*largCadre);Y2:=round(YD*hautCadre);
if (LparamHi>=Y1-2)and(LparamHi<=Y1+4) and (LParamLo>X1-2) and (LParamLo<X2+2) then begin
	NumCote:=1;Termine;exit;end;
if (LparamHi>=Y2-4)and(LparamHi<=Y2+2) and (LParamLo>X1-2) and (LParamLo<X2+2) then begin
	NumCote:=3;Termine;exit;end;
if (LparamLo>=X1-2)and(LparamLo<=X1+4) and (LParamHi>Y1-2) and (LParamHi<Y2+2) then begin
	NumCote:=2;Termine;exit;end;
if (LparamLo>=X2-4)and(LparamLo<=X2+2) and (LParamHi>Y1-2) and (LParamHi<Y2+2) then begin
	NumCote:=4;Termine;exit;end;
end;end;
{-----------------------------------------------------------------}
procedure calculePositionEffective(fig:PfigureGeospace);

	procedure XXSurDroite;
	begin with fig^,PblocSouris(blocSouris)^ do begin
	if plutotH then param1:=Xsouris else param1:=Ysouris;
	param1:=(param1-X0)/unite;if param1>XmaxVis then param1:=XmaxVis;
	if param1<XminVis then param1:=XminVis;end;end;

begin with fig^,OC[NlibreActif],PblocSouris(blocSouris)^,PsourisApplique do begin
param1:=XXprecedent;param2:=YYprecedent;param3:=ZZprecedent;
case code of
	cm_PointLibre,cm_PointACoordonneesEntieres,cm_PointMobileSurCercle,
		cm_PointMobileSurArc,cm_pointMobileDansPlan,cm_pointLibreDansPolygone,
		cm_pointLibreSurSphere:	calculeParametresAvecSouris(fig);
	cm_PointMobileSurSegment:begin XXsurDroite;if param1<0 then param1:=0;
		if param1>1 then param1:=1;end;
	cm_PointMobileSurDroite:XXsurDroite;
	cm_PointAabscisseEntiere:begin XXsurDroite;param1:=round(param1);end;
	cm_PointMobileSurDemiDroite:begin XXsurDroite;if param1<0 then param1:=0;end;
end;end;end;
{-----------------------------------------------------------------}
procedure executeMouvement(fig:PfigureGeospace);
var X0,Y0,Z0:real;colleAvant:boolean;P:Tpoint;M:Tpoint3DEntier;ens:byteSet;
  Xec,Yec:integer;
  function pointHorsEcranLocal(XP,YP,ZP:real):boolean;
  begin with fig^,PblocSouris(blocSouris)^,OC[NlibreActif] do begin
  if dehors(XP)or dehors(YP)or dehors(ZP) then begin pointHorsEcranLocal:=true;exit;end;
  M.x:=XT(XP);M.y:=XT(YP);M.z:=XT(ZP);Xec:=Xecra(M);Yec:=Yecra(M);
  pointHorsEcranLocal:=(Xec<2)or(Xec>largCadre-2)or(Yec<Ycloison+2)or(Yec>hautCadre-2);
  end;end;
begin with fig^,PblocSouris(blocSouris)^,OC[NlibreActif] do begin
if NLibreActif=0 then exit;
case code of
	cm_PointLibre:begin if numeroAimant<>0 then begin X0:=CR[nuCR];Y0:=CR[nuCR+1];Z0:=CR[nuCR+2];
       colleAvant:=not OC[numeroAimant].HS and pointsConfondus(fig,NlibreActif,numeroAimant);
       end;
    CR[nuCR]:=param1;CR[nuCR+1]:=param2;CR[nuCR+2]:=param3;end;
	cm_PointMobileDansPlan,cm_pointLibreDansPolygone,cm_pointLibreSurSphere:
		begin CR[nuCR+3]:=param1;CR[nuCR+4]:=param2;end;
	cm_PointACoordonneesEntieres:begin CR[nuCR+3]:=param1;CR[nuCR+4]:=param2;
		CR[nuCR+5]:=param3;end;
	else CR[nuCR+3]:=param1;
	end;
if numeroAimant<>0 then begin reconstruitPartieMobile(fig);
  if OC[numeroAimant].HS or pointHorsEcranLocal(CR1(numeroAimant),CR2(numeroAimant)
     ,CR3(numeroAimant)) then if not colleAvant then begin {on renonce à coller}
      reDessinePartieMobile(fig);noteParametresPrecedents(fig);
      ExporteMouvement(fig,0);exit;end
    else begin {on renonce à bouger}
      CR[nuCR]:=X0;CR[nuCR+1]:=Y0;CR[nuCR+2]:=Z0;reconstruitPartieMobile(fig);
      exit;end;
	{à partir d'ici, l'aimant n'est pas HS}
  X0:=CR[nuCR];Y0:=CR[nuCR+1];Z0:=CR[nuCR+2];{ex coordonnées du point à coller}
  CR[nuCR]:=CR1(numeroAimant);CR[nuCR+1]:=CR2(numeroAimant);CR[nuCR+2]:=CR3(numeroAimant);
  reconstruitPartieMobile(fig);
  if OC[numeroAimant].HS or not pointsConfondus(fig,NlibreActif,numeroAimant) then begin
     {on renonce à coller}
     CR[nuCR]:=X0;CR[nuCR+1]:=Y0;CR[nuCR+2]:=Z0;reconstruitPartieMobile(fig);
     reDessinePartieMobile(fig);noteParametresPrecedents(fig);ExporteMouvement(fig,0);
     exit;end
  else begin P.X:=Xec;P.Y:=Yec;PsourisApplique.X:=P.X;PsourisApplique.Y:=P.Y;
			{clientToScreen(fenetre,winTypes.Tpoint(P));setCursorPos(P.X,P.Y);}
		recolleCollesSaufLibreActif(fig,ens);
		redessineEnsemble(fig,ens);
		noteParametresPrecedents(fig);
    ExporteMouvement(fig,0);
		exit;end;
	exit;end;
reconstruitPartieMobile(fig);reDessinePartieMobile(fig);noteParametresPrecedents(fig);
ExporteMouvement(fig,0);end;end;
{-----------------------------------------------------------------}
procedure deplaceMobile(fig:PfigureGeospace);
begin with fig^,PblocSouris(blocSouris)^,OC[NlibreActif] do begin
if (Xsouris=PsourisApplique.X)and(Ysouris=PsourisApplique.Y) then exit;
if (XSouris<2)or(YSouris<Ycloison+2)or(XSouris>largCadre-2)or(YSouris>hautCadre-2) then exit;
calculePositionEffective(fig);
if not possible or((param1=XXprecedent)and(param2=YYprecedent)and(param3=ZZprecedent)) then	exit;
executeMouvement(fig);end;end;
{-----------------------------------------------------------------}
procedure tourneFigureSouris(fig:PfigureGeospace);
var P:Tpoint;Xr,Yr,no,dX,dY,ang,xn:real;i:integer;
begin with fig^,PblocSouris(blocSouris)^ do begin
if planDeFaceMaintenu then begin {rotation fontale}
	Xr:=Xsouris-XorigEcr;Yr:=Ysouris-YorigEcr;no:=hypot(Xr,Yr);
	if no<1 then exit;Xr:=Xr/no;Yr:=Yr/no;
	with PsourisApplique do begin dX:=x-XorigEcr;dY:=y-yorigEcr;end;
	no:=hypot(dX,dY);if no<1 then exit;dX:=dX/no;dY:=dY/no;
	ang:=arcCos(Xr*dX+Yr*dY);
	if dX*Yr-dY*Xr>0 then xn:=-1 else xn:=1;
	dX:=0;dY:=0;
	if ang<0.01 then ang:=ang/10;
end else begin {autre rotation}
	with PsourisApplique do begin dX:=Xsouris-x;dY:=Ysouris-y;end;
	no:=hypot(dX,dY);if no<1 then exit;
	ang:=3*exp(1.3*ln(no/hypot(largCadre,hautCadre)));
	dX:=dX/no;dY:=dy/no;xn:=0;
	if plandeFaceMaintenu then begin {rotation frontale}
		if dY>0 then xn:=-1 else xn:=1;
	end else if (dX=0)or(abs(dY/dX)>5) then begin dX:=0;{rotation verticale}
		if dY>0 then dY:=1 else dy:=-1;
		{if Xsouris>0.8*largCadre then begin xn:=-dY;dX:=0;dY:=0;
			ang:=ang*0.2;end;{frontale}
	end else if (dY=0)or(abs(dX/dY)>5) then begin dY:=0;{rotation horizontale}
		if dX>0 then dX:=1 else dX:=-1;end;
	end;
prepareTourneFigure(fig,xn,dY,dX,ang);
getCursorPos(P);screenToClient(fenetre,P);
if boutonDroitEnservice and(distanceEcran(Xsouris,Ysouris,P.X,P.Y)>20)
	then begin exit;end;
	{le dessin est remis a plus tard}
miseAjourFenetre(fig);
enregistreVue(fig);
with PsourisApplique do begin x:=Xsouris;y:=Ysouris;end;
transmetOrientation(fig);end;end;
{-----------------------------------------------------------------}
procedure glisseFigureSouris(fig:PfigureGeospace);
var dX,dY:real;
begin with fig^,PblocSouris(blocSouris)^ do begin
with PsourisApplique do begin dX:=Xsouris-x;dY:=Ysouris-y;x:=xsouris;y:=ySouris;end;
glisseFigure(fig,dx,dy);end;end;
{-----------------------------------------------------------------}
procedure SourisDeplacee(fig:PfigureGeospace;var msg:Tmessage);
var XSL,YSL:integer;
begin  with fig^ do if blocSouris<>nil then with PblocSouris(blocSouris)^,msg do begin
XSL:=SmallInt(LparamLo);YSL:=SmallInt(LparamHi);
Xsouris:=XSL;Ysouris:=YSL;
if mainTournanteEnCours then tourneFigureSouris(fig)
else if mainGlissanteEnCours then glisseFigureSouris(fig)
else if boutonGaucheEnService and(numeroCurseurAdeplacer<>0) then begin
	if curseurSuitSouris(fig,numeroCurseurAdeplacer,Xsouris-dxAff) then ExporteMouvement(fig,0);end
else if boutonGaucheEnService {and not GPTableDesVariablesPartagees^.boitePrincipaleOuverte} then
if deplacementAffichageEnCours then
	deplaceAffichage(fig,numeroAffichageAdeplacer,
	Xsouris-dxAff,Ysouris-dyAff)
else if deplacementCloisonEnCours then
	deplaceCloison(fig,Ysouris)
else if deplacementCadreImpressionCopieEnCours then
	deplaceCadreImpressionCopie(fig,XSouris,YSouris,NumCote)
else deplaceMobile(fig);
figureModifiee:=true;end;end;
{-----------------------------------------------------------------}

{**********  partie concernant les dialogues  ***********}

function elementDeplacableSurvole(fig:PfigureGeospace;X,Y:integer):integer;
{portage : ce qu'un clic gauche en (X,Y) commencerait à déplacer, pour adapter le curseur au
survol : 0 rien, 1 point mobile, 2 cloison ou bord horizontal du cadre d'impression ou de copie,
3 bord vertical de ce cadre, 4 curseur d'une variable, à déplacer par son texte (1 pour son bouton).
Mêmes conditions et même ordre que boutonGaucheAppuye, sans rien modifier.}
var numob:byte;X1,Y1,X2,Y2:integer;
begin result:=0;with fig^ do begin
if (blocSouris<>nil)or(blocAdessiner=nil) then exit;{glisser en cours ou figure non dessinée}
if word(getAsyncKeyState(Vk_Control))>255 then exit;{Ctrl+clic : informations}
if fenetreStyleOuverte and(fenetreCourrier=GPtableDesVariablesPartagees^.handleFenetreFigure)
	then exit;{un clic y changerait le style d'un objet}
with GPtableDesVariablesPartagees^ do
	if (codeFenetreAnnexe=cf_gedialog)and(fenetreCourrier=handleFenetreFigure) then exit;
	{un clic y désignerait un objet}
if curseurSousSouris(fig,X,Y)<>0 then exit(1);
rechercheMobile(fig,X,Y,numob);if numob<>0 then exit(1);
if CadreImpressionCopieAffiche then with CadreImpressionCopie do begin
	X1:=round(XG*largCadre);Y1:=round(YG*hautCadre);
	X2:=round(XD*largCadre);Y2:=round(YD*hautCadre);
	if (Y>=Y1-2)and(Y<=Y1+4)and(X>X1-2)and(X<X2+2) then exit(2);
	if (Y>=Y2-4)and(Y<=Y2+2)and(X>X1-2)and(X<X2+2) then exit(2);
	if (X>=X1-2)and(X<=X1+4)and(Y>Y1-2)and(Y<Y2+2) then exit(3);
	if (X>=X2-4)and(X<=X2+2)and(Y>Y1-2)and(Y<Y2+2) then exit(3);
	end;
if (Ycloison<>0)and not affichagesTasses and(Y>=Ycloison-2)and(Y<=Ycloison+2) then exit(2);
if (Ycloison<>0)and not affichagesTasses and(Y<Ycloison) then begin rechercheAffichage(fig,X,Y,numob);
	if (numob<>0)and OC[numob].avecCurseur then exit(4);end;
end;end;
{-----------------------------------------------------------------}
function objetCliqueXY(fig:PfigureGeospace;X,Y:integer;var numOb:byte):boolean;
begin rechercheObjet(fig,X,Y,numOb);objetCliqueXY:=numOb<>0;end;
{-----------------------------------------------------------------}
function objetClique(fig:PfigureGeospace;var msg:Tmessage;var numOb:byte):boolean;
begin with msg do objetClique:=ObjetCliqueXY(fig,LparamLo,LparamHi,numOb);end;
{-----------------------------------------------------------------}
procedure changeStyleClique(fig:PfigureGeospace;var msg:Tmessage);
var numOb:byte;P,Q:array[0..255]of char;
begin fig^.TypeSelection:=TypSel_FenStyle;
if objetClique(fig,msg,numOb) then with fig^,OC[numOb] do if not protege then begin
  styleSelectionne:=FenetreStyleSelectionne;
  if (styleSelectionne in [0..15,sty_RVBmin..sty_RVBmax])
   	and not GD.couleurStandard then begin
     GPtableDesVariablesPartagees^.montreFenetreAnnexe(fig^.fenetreCourrier);
     messageBoxAppele:=true;
		AffectePcharSelonNumero(PhrSuppUneCouleurStandard,P);
		AffectePcharSelonNumero(MessGoSaisieAttention,Q);
     if messageBox(0,P,Q,mb_taskModal or mb_yesNo)<>id_yes then begin
        GPtableDesVariablesPartagees^.montreFenetreAnnexe(fig^.fenetreCourrier);
        messageBoxAppele:=false;exit;end;
      messageBoxAppele:=false;
   	end;
  GD.recoitStyle(styleSelectionne);
  figureModifiee:=true;
	if (styleSelectionne in [sty_dessine,Sty_ContinuFin,Sty_ContinuEpais])and(genre=ge_courbe) then construitObjet(fig,numOb);
  redessineBrutal(fig);
  actualiserTexteSelonFig(numeroFigure,false);
	end;
GPtableDesVariablesPartagees^.montreFenetreAnnexe(fig^.fenetreCourrier);
end;
{-----------------------------------------------------------------}

{**********  partie commune  ************}

procedure boutonGaucheAppuye(fig:PfigureGeospace;var msg:Tmessage);
var X,Y:real;numobj,cas:byte;P:Tpoint;ch:string;
begin with fig^ do if blocSouris=nil then begin
CTRLAppuye:=word(getAsyncKeyState(Vk_Control))>255;
MajAppuye:=word(getAsyncKeyState(Vk_Shift))>255;
AltAppuye:=word(getAsyncKeyState(Vk_Menu))>255;
if CTRLappuye then begin
	if objetClique(fig,msg,numObj) then with OC[numObj] do begin
    P.X:=Smallint(msg.LparamLo);P.Y:=Smallint(msg.LparamHi);
    clientToScreen(fenetre,P);
    if accesInterdit then ch:='$r'+phraseDeNumero(MotGoInfobjAccesInterdit)
    else begin ch:=phraseObjetSansAttributs(fig,numObj);cas:=0;
    	if bloque then cas:=2;
			if protege then cas:=3;
			if bloque and protege then cas:=4;
			if rappelLimite then cas:=5;
			if protegeSaufRedefinition then cas:=6;
      if cas>0 then ch:=ch+#13+'$r';
      if cas=2 then ch:=ch+PhraseDeNumero(MotGoInfobjBloque);
      if cas=3 then ch:=ch+PhraseDeNumero(MotGoInfobjProtege);
      if cas=4 then ch:=ch+PhraseDeNumero(MotGoInfobjBloqueEtProtege);
      if cas=5 then ch:=ch+PhraseDeNumero(MotGoInfobjProtegeRappelLimite);
      if cas=6 then ch:=ch+PhraseDeNumero(MotGoInfobjProtegeSaufRedefinition);
    	end;
    afficheInfoObj(P.X,P.Y,ch);
    end;
	exit;end;
if fenetreStyleOuverte and(fenetreCourrier=GPtableDesVariablesPartagees^.handleFenetreFigure)
	 then begin changeStyleClique(fig,msg);exit;end;
with GPtableDesVariablesPartagees^ do
	if (codeFenetreAnnexe=cf_gedialog)and(fenetreCourrier=handleFenetreFigure)
 then begin ensembleSelectionne:=[];
  if objetClique(fig,msg,numObj) then include(ensembleSelectionne,numObj);
  montreFenetreAnnexe(fenetreCourrier);
  if ensembleSelectionne<>[] then postMessage(handleFenetreAnnexe,wm_user+wm_Saisie,0,id_SaisieOk);
	exit;end;
newEtInitBlocSouris(fig);
with PblocSouris(blocSouris)^ do begin
boutonGaucheAppuyePourCurseur(fig,msg);
if not boutonGaucheEnService then boutonGaucheAppuyePourMobile(fig,msg);
if not boutonGaucheEnService then	boutonGaucheAppuyePourCadreImpressionCopie(fig,msg);
if not boutonGaucheEnService then	boutonGaucheAppuyePourCloison(fig,msg);
if not boutonGaucheEnService then boutonGaucheAppuyePourAffichage(fig,msg);
if not boutonGaucheEnService then begin disposeBlocSouris(fig);exit;end;
end;end;end;{fin de procédure}
{-----------------------------------------------------------------}

procedure boutonGaucheLache(fig:PfigureGeospace;var msg:Tmessage);
var X,Y:real;
begin with fig^ do begin fermeInfoObj;
if blocSouris<>nil then with PblocSouris(blocSouris)^ do begin
if not boutonGaucheEnService then exit;
if deplacementAffichageEnCours then	with PblocDessin(blocAdessiner)^,
	PaffichageAdessiner(EL[numeroAffichageAdeplacer])^,OC[numeroAffichageAdeplacer] do
	begin if avecCurseur then begin xCurseur:=xG;yCurseur:=yH;end
	else begin CR[nuCR]:=xG;CR[nuCR+1]:=yH;end;
	disposeBlocSouris(fig);exit;end;
if deplacementCloisonEnCours or mainTournanteEnCours or DeplacementCadreImpressionCopieEnCours then	begin
	disposeBlocSouris(fig);exit;end;
boutonGaucheEnService:=false;
disposeBlocSouris(fig);end;end;end;
{-----------------------------------------------------------------}
procedure boutonDroitAppuye(fig:PfigureGeospace;var msg:Tmessage);
begin with fig^ do if blocSouris=nil then begin {GEmontreCommentaire(numeroFigure);}
newEtInitBlocSouris(fig);
CTRLAppuye:=word(getAsyncKeyState(Vk_Control))>255;
MajAppuye:=word(getAsyncKeyState(Vk_Shift))>255;
AltAppuye:=word(getAsyncKeyState(Vk_Menu))>255;
with PblocSouris(blocSouris)^,msg,PsourisApplique do begin
if (to_Main in EnsTouchesInterdites) or changementDeCadrageInterdit
	or(not changementDeVueAutorise and not CTRLappuye and not MajAppuye) then
	begin disposeBlocSouris(fig);exit;end;
if CTRLappuye or MajAppuye then mainGlissanteEnCours:=true else mainTournanteEnCours:=true;
BoutonDroitEnService:=true;X:=LparamLo;Y:=LparamHi;
if mainTournanteEnCours then
	if planDeFaceMaintenu then setCursor(HCurseurMainPlateTournante) else setCursor(HCurseurMainTournante)
	else setCursor(HCurseurMainGlissante);
end;end;end;
{-----------------------------------------------------------------}
begin MAJappuye:=false;CTRLappuye:=false;end.









