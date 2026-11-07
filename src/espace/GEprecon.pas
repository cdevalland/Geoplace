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
{version delphi du 10-07-2003}
unit Geprecon;
interface
uses windows,math,GCconst,Geconst,baseType,baseProc,
	GPbasCal,GEbascal,GeensCm,Genumero,Getype,GEcovex0,GEcovex2,GEfonction;

{pour être utilisé, un blocCalcul doit être initialisé avec
 bcc_PB (pile des bytes), bcc_PR (pile des réels), bcc_CpBinitial et bcc_CpBmax
 et bcc_valeurUL et bcc_fig
HSlocal indique la validité et la valeur de retour est bcc_PR[1]
	(et bcc_PR[2] et bcc_PR[3] pour un vecteur} 
type PblocCalcul=^TblocCalcul;{pour accélérer les calculs de graphes}
		 TblocCalcul=object(TblocCalculCommunEspace) {et aussi pour les calculs externes}
			 aucunCalcul,bc_HSlocal:boolean;
			 NbParamC,NbVar:byte;
			placeParam:word;{place dans la pile des réels de la valeur numériqur
			du parametre pilote pour un graphe paramétrique}
			numexFonc:word;numFoncUt:byte;{fonction incluse dans l'expression}
			reelsEnvoyes:R1tab;           {}
			end;

procedure Milieu(fig:PfigureGeospace;nu1,nu2:byte;var xm,ym,zm:real);
procedure bary2N(fig:PfigureGeospace;nu1,nu2,num:byte;c1,c2:real);
procedure bary3N(fig:PfigureGeospace;nu1,nu2,nu3,num:byte;c1,c2,c3:real);
function PointsConfondus(fig:PfigureGeospace;n1,n2:byte):boolean;
function SegmentsConfondus(fig:PfigureGeospace;n1,n2,n3,n4:byte;precision:real):boolean;
function pointSurDroite(fig:PfigureGeospace;n1,n2,n3:byte):boolean;
procedure interDroiteCerclePointAutre(fig:PfigureGeospace;num:byte);
procedure interDroiteCercleDeuxPoints(fig:PfigureGeospace;num:byte);
procedure interCerclesPointAutre(fig:PfigureGeospace;num:byte);
procedure interCerclesDeuxPoints(fig:PfigureGeospace;num:byte);
procedure interDroiteSphereDeuxPoints(fig:PfigureGeospace;num:byte);
procedure interDroiteSpherePointAutre(fig:PfigureGeospace;num:byte);
procedure centreOuCercleDivers(fig:PfigureGeospace;num:byte);
function distPtDr(fig:PfigureGeospace;n1,n2,n3:byte;var HS:boolean):real;
procedure DefAnalRotCS(fig:PfigureGeospace;cosi,sinu,XV,YV,ZV:real;num:byte);
procedure DefAnalRotAngle(fig:PfigureGeospace;num:byte;ang,XV,YV,ZV:real);
procedure transformePoint(fig:PfigureGeospace;Nap:byte;X1,Y1,Z1:real;var X,Y,Z:real);
procedure transformeVecteur(fig:PfigureGeospace;Nap:byte;X1,Y1,Z1:real;var X,Y,Z:real);
procedure coordonneesVdansRep3D(fig:PfigureGeospace;nuR:byte;Xa,Ya,Za:real;
													var Xn,Yn,Zn:real);
procedure coordonneesVdansRxyz(fig:PfigureGeospace;nuR:byte;Xa,Ya,Za:real;
													var Xn,Yn,Zn:real);
procedure coordonneesPdansRxyz(fig:PfigureGeospace;nuR:byte;Xa,Ya,Za:real;
													var Xn,Yn,Zn:real);
procedure coordonneesNdansRep3D(fig:PfigureGeospace;nuP,nuR:byte;
																		var Xn,Yn,Zn:real);
procedure coordonneesPlanVersEspace(fig:PfigureGeospace;n1,n2,n3,num:byte);
{pour pointLibreDansPlan ou pointRepereDansPlan}
procedure calculValeurBlocCalcul(fig:PfigureGeospace;blocCalcul:PblocCalcul);
procedure executeCalcul(fig:PfigureGeospace;num:byte);
function valeurExpression(fig:PfigureGeospace;
					 numObj,numRelatifExpr,numresultat:byte):real;
{exemple: X:=valeurExpression(fig,num,3,5) renvoie la valeur de
la 3° expression de l'objet num, stockée aussi dans le 5° CR de cet objet.
Ce CR sert aussi à récupérer la valeur de l'expression si elle est constante
Si l'expression était vectorielle, la 2° coordonnee serait
stockée dans le CR numéro 6 et X ne serait que la première coordonnée
Le booléen HS de l'objet est affecté par l'exécution de la fonction}
function presqueMemeDirection3D(X1,Y1,Z1,X2,Y2,Z2:real):boolean;{vecteurs unitaires}
procedure construitGraphe(fig:PfigureGeospace;numGraphe:byte);
procedure construitArc(fig:PfigureGeospace;num:byte);
procedure CalculeEquationPlanPourAffichage(fig:PfigureGeospace;num:byte);
function TexteEquationPlan(fig:PfigureGeospace;num:byte):mot;
{-----------------------------------------------------------------}
implementation

procedure Milieu(fig:PfigureGeospace;nu1,nu2:byte;var xm,ym,zm:real);
var X1,Y1,Z1,X2,Y2,Z2:real;
begin with fig^ do begin extremitesN(nu1,nu2,X1,Y1,Z1,X2,Y2,Z2);
xm:=(X1+X2)/2;ym:=(Y1+Y2)/2;zm:=(Z1+Z2)/2;end;end;
{---------------------------------------------------------------}
procedure bary2N(fig:PfigureGeospace;nu1,nu2,num:byte;c1,c2:real);
begin with fig^ do with OC[num] do begin
CR[nuCR]:=(c1*CR1(nu1)+c2*CR1(nu2))/(c1+c2);
CR[nuCR+1]:=(c1*CR2(nu1)+c2*CR2(nu2))/(c1+c2);
CR[nuCR+2]:=(c1*CR3(nu1)+c2*CR3(nu2))/(c1+c2);end;end;
{-----------------------------------------------------------------}
procedure bary3N(fig:PfigureGeospace;nu1,nu2,nu3,num:byte;c1,c2,c3:real);
begin with fig^ do with OC[num] do begin
CR[nuCR]:=(c1*CR1(nu1)+c2*CR1(nu2)+c3*CR1(nu3))/(c1+c2+c3);
CR[nuCR+1]:=(c1*CR2(nu1)+c2*CR2(nu2)+c3*CR2(nu3))/(c1+c2+c3);
CR[nuCR+2]:=(c1*CR3(nu1)+c2*CR3(nu2)+c3*CR3(nu3))/(c1+c2+c3);end;end;
{-----------------------------------------------------------------}
function PointsConfondus(fig:PfigureGeospace;n1,n2:byte):boolean;
begin pointsConfondus:=fig^.normeN(n1,n2)<1E-6;end;
{-----------------------------------------------------------------}
function SegmentsConfondus(fig:PfigureGeospace;n1,n2,n3,n4:byte;precision:real):boolean;
var X1,Y1,Z1,X2,Y2,Z2,X3,Y3,Z3,X4,Y4,Z4:real;
begin with fig^ do begin extremitesN(n1,n2,X1,Y1,Z1,X2,Y2,Z2);
extremitesN(n3,n4,X3,Y3,Z3,X4,Y4,Z4);
result:=((norme3D(X3-X1,Y3-Y1,Z3-Z1)<precision)and(norme3D(X4-X2,Y4-Y2,Z4-Z2)<precision))
	or((norme3D(X4-X1,Y4-Y1,Z4-Z1)<precision)and(norme3D(X3-X2,Y3-Y2,Z3-Z2)<precision));
end;end;
{-----------------------------------------------------------------}
function pointSurDroite(fig:PfigureGeospace;n1,n2,n3:byte):boolean;
{n1 est un point ; n2 est une droite OU n2 n3 sont deux points}
var XV,YV,ZV:real;nonValable:boolean;
begin with fig^ do begin
if OC[n1].HS or OC[n2].HS or OC[n3].HS then begin pointSurDroite:=false;exit;end;
VecteurU(n2,n3,XV,YV,ZV,NonValable);
pointSurDroite:=not nonValable and
	(distPtDrPV3D(CR1(n1)-CR1(n2),CR2(n1)-CR2(n2),CR3(n1)-CR3(n2),XV,YV,ZV)<1E-6);end;end;
{-----------------------------------------------------------------}
procedure interDroiteCerclePointAutre(fig:PfigureGeospace;num:byte);
var n1:byte;nuCR2:word;XPD,YPD,ZPD,XV,YV,ZV,ps,XI,YI,ZI:real;
begin with fig^,PblocConvexe(blocConvexe)^,OC[num],
	PcercleConvexe(convexe[OC[AN3(num)].nuCvx])^  do begin
n1:=AN1(num);vecteurU(n1,AN2(num),XV,YV,ZV,HS);
if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
XPD:=CR1(n1);YPD:=CR2(n1);ZPD:=CR3(n1);
{on cherche si le 1er pt est à l'intersection}
nuCR2:=OC[AN4(num)].nuCR;XI:=CR[nuCR2];YI:=CR[nuCR2+1];ZI:=CR[nuCR2+2];
HS:=not colineaires3D(XI-XPD,YI-YPD,ZI-ZPD,XV,YV,ZV)or
(abs(cer_a*XI+cer_b*YI+cer_c*ZI+cer_d)>1E-6)or(abs(norme3D(XI-cer_XC,YI-cer_YC,ZI-cer_ZC)-rayon)>1E-6);
if HS then begin NumCauseHS:=er_premierPoint;exit;end;
{on cherche si la droite et le cercle sont coplanaires}
HS:=abs(XV*cer_a+YV*cer_b+ZV*cer_c)>1E-6;
if HS then begin NumCauseHS:=er_droiteCercleSecantsEnUnSeulPoint;exit;end;
{symétrie par rapport au plan orth. à la droite passant par le centre du cercle}
ps:=-(cer_XC*XV+cer_YC*YV+cer_ZC*ZV);{dernier coef de l'équation du plan: XV,YV,ZV,ps}
ps:=-2*(XV*XI+YV*YI+ZV*ZI+ps);
CR[nuCR]:=XI+ps*XV;CR[nuCR+1]:=YI+ps*YV;CR[nuCR+2]:=ZI+ps*ZV;
end;end;
{-----------------------------------------------------------------}
procedure interDroiteCercleDeuxPoints(fig:PfigureGeospace;num:byte);
var n1:byte;XPD,YPD,ZPD,XV,YV,ZV,XCPt,YCPt,ZCPt,ps,delt:real;
begin with fig^,PblocConvexe(blocConvexe)^,OC[num],
	PcercleConvexe(convexe[OC[AN3(num)].nuCvx])^  do begin
n1:=AN1(num);vecteurU(n1,AN2(num),XV,YV,ZV,HS);
if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
XPD:=CR1(n1);YPD:=CR2(n1);ZPD:=CR3(n1);
ps:=XV*cer_a+YV*cer_b+ZV*cer_c;
if abs(ps)>1E-6 then begin {la droite coupe le plan du cercle}
	ps:=-(cer_a*XPD+cer_b*YPD+cer_c*ZPD+cer_d)/ps;
	XPD:=XPD+ps*XV;YPD:=YPD+ps*YV;ZPD:=ZPD+ps*ZV;
	HS:=abs(norme3D(cer_XC-XPD,cer_YC-YPD,cer_ZC-ZPD)-rayon)>1E-6;
	if HS then begin NumCauseHS:=er_ActDroiteCercleNonSecants;exit;end;
	if not sensPositif then begin HS:=true;
		numCauseHS:=er_droiteCercleSecantsEnUnSeulPoint;exit;end;
	CR[nuCR]:=XPD;CR[nuCR+1]:=YPD;CR[nuCR+2]:=ZPD;
	exit;end;{fin du cas droite et plan sécants}
{droite parallèle au plan du cercle:on cherche si la droite est dans le plan}
HS:=abs(cer_a*XPD+cer_b*YPD+cer_c*ZPD+cer_d)>1E-6;
if HS then begin NumCauseHS:=er_ActDroiteCercleNonSecants;exit;end;
XCPt:=XPD-cer_XC;YCPt:=YPD-cer_YC;ZCPt:=ZPD-cer_ZC;
ps:=XV*XCPt+YV*YCPt+ZV*ZCPt;
delt:=sqr(ps)+sqr(rayon)-sqr(XCPt)-sqr(YCPt)-sqr(ZCPt);
if delt<0 then if delt<-1E-6 then begin HS:=true;
	NumCauseHS:=er_ActDroiteCercleNonSecants;exit;end else delt:=0;
if sensPositif then ps:=-ps+sqrt(delt) else ps:=-ps-sqrt(delt);
CR[nuCR]:=XPD+ps*XV;CR[nuCR+1]:=YPD+ps*YV;CR[nuCR+2]:=ZPD+ps*ZV;
end;end;
{-----------------------------------------------------------------}
procedure interCerclesPointAutre(fig:PfigureGeospace;num:byte);
var C1,C2:PcercleConvexe;axesParalleles:boolean;nuCR2:word;
	XO1O2,YO1O2,ZO1O2,aa,bb,cc,dd,XI,YI,ZI,ps:real;
begin with fig^,PblocConvexe(blocConvexe)^,OC[num] do begin
C1:=PcercleConvexe(convexe[OC[AN1(num)].nuCvx]);
C2:=PcercleConvexe(convexe[OC[AN2(num)].nuCvx]);
nuCR2:=OC[AN3(num)].nuCR;XI:=CR[nuCR2];YI:=CR[nuCR2+1];ZI:=CR[nuCR2+2];
{on cherche si le point connu est sur les deux cercles}
with C1^ do HS:=(abs(cer_a*XI+cer_b*YI+cer_c*ZI+cer_d)>1E-6)or
	(abs(norme3D(XI-cer_XC,YI-cer_YC,ZI-cer_ZC)-rayon)>1E-6);
if not HS then with C2^ do HS:=(abs(cer_a*XI+cer_b*YI+cer_c*ZI+cer_d)>1E-6)or
	(abs(norme3D(XI-cer_XC,YI-cer_YC,ZI-cer_ZC)-rayon)>1E-6);
if HS then begin NumCauseHS:=er_premierPoint;exit;end;
{on cherche si les axes définissent un plan}
XO1O2:=C2^.cer_XC-C1^.cer_XC;YO1O2:=C2^.cer_YC-C1^.cer_YC;ZO1O2:=C2^.cer_ZC-C1^.cer_ZC;
produitVectoriel(C1^.cer_a,C1^.cer_b,C1^.cer_c,C2^.cer_a,C2^.cer_b,C2^.cer_c,aa,bb,cc);
axesParalleles:=not unitariseSiPossible3D(aa,bb,cc);
if axesParalleles then begin {parallèles, on vérifie qu'ils ne sont pas confondus}
	with C1^ do produitVectoriel(cer_a,cer_b,cer_c,XO1O2,YO1O2,ZO1O2,aa,bb,cc);
	HS:=not unitariseSiPossible3D(aa,bb,cc);
	if HS then begin NumCauseHS:=er_ActCerclesNonSecants;exit;end;
end else begin {non parallèles, on cherche si les axes sont concourants}
	HS:=abs(aa*XO1O2+bb*YO1O2+cc*ZO1O2)>1E-6;
	if HS then begin {un seul point d'intersection}
	NumCauseHS:=er_cerclesSecantsEnUnSeulPoint;exit;end;
end;
{on prend le symétrique du point connu par rapport au plan contenant les axes}
with C1^ do dd:=-(aa*cer_XC+bb*cer_YC+cc*cer_ZC);ps:=-2*(aa*XI+bb*YI+cc*ZI+dd);
CR[nuCR]:=XI+ps*aa;CR[nuCR+1]:=YI+ps*bb;CR[nuCR+2]:=ZI+ps*cc;
end;end;
{-----------------------------------------------------------------}
procedure interCerclesDeuxPoints(fig:PfigureGeospace;num:byte);
var C1,C2:PcercleConvexe;axesConcourants,axesParalleles:boolean;
	XO1O2,YO1O2,ZO1O2,O1O2,aa,bb,cc,dd,XI,YI,ZI,det,delt,
	XV,YV,ZV,XH,YH,ZH,paramH,HI,ps:real;{H milieu de la corde commune [IJ]}
begin with fig^,PblocConvexe(blocConvexe)^,OC[num] do begin
C1:=PcercleConvexe(convexe[OC[AN1(num)].nuCvx]);
C2:=PcercleConvexe(convexe[OC[AN2(num)].nuCvx]);
produitVectoriel(C1^.cer_a,C1^.cer_b,C1^.cer_c,C2^.cer_a,C2^.cer_b,C2^.cer_c,aa,bb,cc);
XO1O2:=C2^.cer_XC-C1^.cer_XC;YO1O2:=C2^.cer_YC-C1^.cer_YC;ZO1O2:=C2^.cer_ZC-C1^.cer_ZC;
axesParalleles:=not unitariseSiPossible3D(aa,bb,cc);
{*** cas des axes parallèles ***}
if axesParalleles then begin
	with c1^ do produitVectoriel(cer_a,cer_b,cer_c,XO1O2,YO1O2,ZO1O2,aa,bb,cc);
	HS:=not unitariseSiPossible3D(aa,bb,cc);{cercles coaxiaux}
	if HS then begin NumCauseHS:=er_ActCerclesNonSecants;exit;end;
	with C1^ do HS:=abs(cer_a*XO1O2+cer_b*YO1O2+cer_c*ZO1O2)>1E-6;{cercles non coplanaires}
	if HS then begin NumCauseHS:=er_ActCerclesNonSecants;exit;end;
	O1O2:=norme3D(XO1O2,YO1O2,ZO1O2);
	paramH:=(sqr(C1^.rayon)-sqr(C2^.rayon)+sqr(O1O2))/(2*O1O2);{mes alg de O1H}
	HI:=sqr(C1^.rayon)-sqr(paramH);{en fait HI²}
	if HI<0 then if HI<-1E-6 then begin HS:=true;NumCauseHS:=er_ActCerclesNonSecants;
		exit;end else HI:=0;
	paramH:=paramH/O1O2;{paramètre de H sur O1O2}
	if sensPositif then HI:=sqrt(HI) else HI:=-sqrt(HI);
	with C1^ do begin CR[nuCR]:=cer_XC+paramH*XO1O2+HI*aa;
		CR[nuCR+1]:=cer_YC+paramH*YO1O2+HI*bb;CR[nuCR+2]:=cer_ZC+paramH*ZO1O2+HI*cc;end;
	exit;end;{cas des axes parallèles}

{on cherche si les axes sont concourants}
axesConcourants:=abs(aa*XO1O2+bb*YO1O2+cc*ZO1O2)<1E-6;
{*** cas des axes concourants ***}
if axesConcourants then begin
	{on cherche l'intersection des plans des cercles et du plan des axes}
	with C1^ do produitVectoriel(cer_a,cer_b,cer_c,aa,bb,cc,XV,YV,ZV);
	with C2^ do paramH:=-(cer_a*C1^.cer_XC+cer_b*C1^.cer_YC+cer_c*C1^.cer_ZC+cer_d)/(cer_a*XV+cer_b*YV+cer_c*ZV);
	with C1^ do begin XH:=cer_XC+paramH*XV;YH:=cer_YC+paramH*YV;ZH:=cer_ZC+paramH*ZV;
		HI:=sqr(rayon)-sqr(paramH);{en fait HI²}end;
	if HI<0 then if HI<-1E-6 then begin HS:=true;NumCauseHS:=er_ActCerclesNonSecants;
		exit;end else HI:=0;
	with C2^ do HS:=abs(sqr(rayon)-sqr(XH-cer_XC)-sqr(YH-cer_YC)-sqr(ZH-cer_ZC)-HI)>1E-6;
	if HS then begin NumCauseHS:=er_ActCerclesNonSecants;exit;end;
	if sensPositif then HI:=sqrt(HI) else HI:=-sqrt(HI);
	CR[nuCR]:=XH+HI*aa;CR[nuCR+1]:=YH+HI*bb;CR[nuCR+2]:=ZH+HI*cc;
	exit;end;{cas des axes concourants}

{*** cas des axes non coplanaires ***}
{on cherche la droite d'intersection des 2 plans des cercles}
{calcul d'un point H sur la droite d'intersection des 2 plans}
if abs(aa)>abs(bb) then begin
	if abs(aa)>abs(cc) then begin XH:=0;det:=C1^.cer_b*C2^.cer_c-C2^.cer_b*C1^.cer_c;
		YH:=(C1^.cer_c*C2^.cer_d-C2^.cer_c*C1^.cer_d)/det;ZH:=(C2^.cer_b*C1^.cer_d-C1^.cer_b*C2^.cer_d)/det;
	end else begin ZH:=0;det:=C1^.cer_a*C2^.cer_b-C2^.cer_a*C1^.cer_b;
		XH:=(C1^.cer_b*C2^.cer_d-C2^.cer_b*C1^.cer_d)/det;YH:=(C2^.cer_a*C1^.cer_d-C1^.cer_a*C2^.cer_d)/det;end;
end else if abs(bb)>abs(cc) then begin YH:=0;det:=C1^.cer_c*C2^.cer_a-C2^.cer_c*C1^.cer_a;
	XH:=(C2^.cer_c*C1^.cer_d-C1^.cer_c*C2^.cer_d)/det;ZH:=(C1^.cer_a*C2^.cer_d-C2^.cer_a*C1^.cer_d)/det;
end else begin ZH:=0;det:=C1^.cer_a*C2^.cer_b-C2^.cer_a*C1^.cer_b;
	XH:=(C1^.cer_b*C2^.cer_d-C2^.cer_b*C1^.cer_d)/det;YH:=(C2^.cer_a*C1^.cer_d-C1^.cer_a*C2^.cer_d)/det;end;
{calcul de l'intersection de cette droite avec le cercle C1}
XV:=XH-C1^.cer_XC;YV:=YH-C1^.cer_YC;ZV:=ZH-C1^.cer_ZC;
ps:=aa*XV+bb*YV+cc*ZV;
delt:=sqr(ps)+sqr(C1^.rayon)-sqr(XV)-sqr(YV)-sqr(ZV);
if delt<0 then if delt<-1E-6 then begin HS:=true;
	NumCauseHS:=er_ActCerclesNonSecants;exit;end else delt:=0;
delt:=sqrt(delt);
{l'un au plus des 2 points peut être sur le cercle C2 et on va le choisir dans ce cas}
XI:=XH+(-ps+delt)*aa;YI:=YH+(-ps+delt)*bb;ZI:=ZH+(-ps+delt)*cc;
with C2^ do if abs(norme3D(XI-cer_XC,YI-cer_YC,ZI-cer_ZC)-rayon)<1E-6 then begin
	if not sensPositif then begin HS:=true;
		NumCauseHS:=er_cerclesSecantsEnUnSeulPoint;exit;end;
	CR[nuCR]:=XI;CR[nuCR+1]:=YI;CR[nuCR+2]:=ZI;exit;end;
XI:=XH+(-ps-delt)*aa;YI:=YH+(-ps-delt)*bb;ZI:=ZH+(-ps-delt)*cc;
with C2^ do if abs(norme3D(XI-cer_XC,YI-cer_YC,ZI-cer_ZC)-rayon)<1E-6 then begin
	if not sensPositif then begin HS:=true;
		NumCauseHS:=er_cerclesSecantsEnUnSeulPoint;exit;end;
	CR[nuCR]:=XI;CR[nuCR+1]:=YI;CR[nuCR+2]:=ZI;exit;end;
HS:=true;NumCauseHS:=er_ActCerclesNonSecants;
end;end;
{-----------------------------------------------------------------}
procedure interDroiteSpherePointAutre(fig:PfigureGeospace;num:byte);
var n1:byte;nuCR2:word;XPD,YPD,ZPD,XV,YV,ZV,ps,XI,YI,ZI:real;
begin with fig^,PblocConvexe(blocConvexe)^,OC[num],
	PsphereConvexe(convexe[OC[AN3(num)].nuCvx])^  do begin
n1:=AN1(num);vecteurU(n1,AN2(num),XV,YV,ZV,HS);
if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
XPD:=CR1(n1);YPD:=CR2(n1);ZPD:=CR3(n1);
{on cherche si le 1er pt est à l'intersection}
nuCR2:=OC[AN4(num)].nuCR;XI:=CR[nuCR2];YI:=CR[nuCR2+1];ZI:=CR[nuCR2+2];
HS:=not colineaires3D(XI-XPD,YI-YPD,ZI-ZPD,XV,YV,ZV)or
(abs(sph_a*XI+sph_b*YI+sph_c*ZI+sph_d)>1E-6)or(abs(norme3D(XI-sph_XC,YI-sph_YC,ZI-sph_ZC)-rayon)>1E-6);
if HS then begin NumCauseHS:=er_premierPoint;exit;end;
{symétrie par rapport au plan orth. à la droite passant par le centre du cercle}
ps:=-(sph_XC*XV+sph_YC*YV+sph_ZC*ZV);{dernier coef de l'équation du plan: XV,YV,ZV,ps}
ps:=-2*(XV*XI+YV*YI+ZV*ZI+ps);
CR[nuCR]:=XI+ps*XV;CR[nuCR+1]:=YI+ps*YV;CR[nuCR+2]:=ZI+ps*ZV;
end;end;
{-----------------------------------------------------------------}
procedure interDroiteSphereDeuxPoints(fig:PfigureGeospace;num:byte);
var n1:byte;XA,YA,ZA,XV,YV,ZV,XAC,YAC,ZAC,ps,delt:real;
begin with fig^,PblocConvexe(blocConvexe)^,OC[num],
	PsphereConvexe(convexe[OC[AN3(num)].nuCvx])^  do begin
n1:=AN1(num);vecteurU(n1,AN2(num),XV,YV,ZV,HS);
if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
XA:=CR1(n1);YA:=CR2(n1);ZA:=CR3(n1);{A point de la droite}
XAC:=sph_XC-XA;YAC:=sph_YC-YA;ZAC:=sph_ZC-ZA;
{paramètre sur la droite du projeté orthogonal du centre de la sphère}
ps:=XV*XAC+YV*YAC+ZV*ZAC;
delt:=sqr(ps)+sqr(rayon)-sqr(XAC)-sqr(YAC)-sqr(ZAC);
if delt<0 then if delt<-1E-6 then begin HS:=true;
	NumCauseHS:=er_ActDroiteSphereNonSecantes;exit;end else delt:=0;
if sensPositif then ps:=ps+sqrt(delt) else ps:=ps-sqrt(delt);
CR[nuCR]:=XA+ps*XV;CR[nuCR+1]:=YA+ps*YV;CR[nuCR+2]:=ZA+ps*ZV;
end;end;
{-----------------------------------------------------------------}
procedure centreOuCercleDivers(fig:PfigureGeospace;num:byte);
{orthocentre, centre du cercle circonscrit, cercle circonscrit,cercle inscrit}
var X1,Y1,Z1,X2,Y2,Z2,u,v,w,t,t1,t2:real;n1,n2,n3:byte;
begin with fig^,OC[num] do begin n1:=AN1(num);n2:=AN2(num);n3:=AN3(num);
equaplanN(n1,n2,n3,u,v,w,t,HS);
if HS then begin NumCauseHS:=er_pointsAlignes;exit;end;
t:=-t;{pour la forme uX+vY+wZ=t}
if genre=ge_cercle then begin CR[nuCR+3]:=u;CR[nuCR+4]:=v;CR[nuCR+5]:=w;end;
if code =cm_cerInscrit then
	bary3N(fig,n1,n2,n3,num,normeN(n2,n3),normeN(n1,n3),normeN(n1,n2))
else begin vecteurN(n1,n2,X1,Y1,Z1);unitarise3D(X1,Y1,Z1);
	vecteurN(n1,n3,X2,Y2,Z2);unitarise3D(X2,Y2,Z2);
	if code=cm_orthocentre then begin t1:=X1*CR1(n3)+Y1*CR2(n3)+Z1*CR3(n3);
		t2:=X2*CR1(n2)+Y2*CR2(n2)+Z2*CR3(n2);end
	else begin t1:=(X1*(CR1(n1)+CR1(n2))+Y1*(CR2(n1)+CR2(n2))+Z1*(CR3(n1)+CR3(n2)))/2;
		t2:=(X2*(CR1(n1)+CR1(n3))+Y2*(CR2(n1)+CR2(n3))+Z2*(CR3(n1)+CR3(n3)))/2;end;
	inter3plans(u,v,w,t,X1,Y1,Z1,t1,X2,Y2,Z2,t2,u,v,w);
	CR[nuCR]:=u;CR[nuCR+1]:=v;CR[nuCR+2]:=w;
	if genre=ge_point then exit;
	end;
if code=cm_cerCirconscrit then begin CR[nuCR+7]:=CR1(n1);CR[nuCR+8]:=CR2(n1);
	CR[nuCR+9]:=CR3(n1);end
else begin {point du cercle inscrit}
	vecteurU(n1,n2,u,v,w,HS);t1:=-(u*CR1(num)+v*CR2(num)+w*CR3(num));
	t:=-(u*CR1(n1)+v*CR2(n1)+w*CR3(n1)+t1);
	CR[nuCR+7]:=CR1(n1)+t*u;CR[nuCR+8]:=CR2(n1)+t*v;CR[nuCR+9]:=CR3(n1)+t*w;end;
CR[nuCR+6]:=norme3D(CR[nuCR+7]-CR[nuCR],CR[nuCR+8]-CR[nuCR+1],CR[nuCR+9]-CR[nuCR+2]);
end;end;
{-----------------------------------------------------------------}
function distPtDr(fig:PfigureGeospace;n1,n2,n3:byte;var HS:boolean):real;
{n1 point ; n2 droite OU n2 n3 deux points}
var XV,YV,ZV:real;
begin with fig^do begin result:=0;vecteurU(n2,n3,XV,YV,ZV,HS);if HS then exit;
result:=distPtDrPV3D
	(CR1(n1)-CR1(n2),CR2(n1)-CR2(n2),CR3(n1)-CR3(n2),XV,YV,ZV);end;end;
{-----------------------------------------------------------------}
procedure DefAnalRotCS(fig:PfigureGeospace;cosi,sinu,XV,YV,ZV:real;num:byte);
var n1:byte;{numero d'un point de l'axe}XP,YP,ZP,XN,YN,ZN,ps,un_co:real;
begin with fig^ do with OC[num] do begin n1:=AN1(num);un_co:=1-cosi;
XP:=CR1(n1);YP:=CR2(n1);ZP:=CR3(n1);ps:=-(XV*XP+YV*YP+ZV*ZP)*un_co;
produitVectoriel(XP,YP,ZP,XV,YV,ZV,XN,YN,ZN);
CR[nuCR]:=un_co*XP+ps*XV+sinu*XN;
CR[nuCR+1]:=un_co*sqr(XV)+cosi;
CR[nuCR+2]:=un_co*XV*YV-sinu*ZV;
CR[nuCR+3]:=un_co*XV*ZV+sinu*YV;

CR[nuCR+4]:=un_co*YP+ps*YV+sinu*YN;
CR[nuCR+5]:=un_co*XV*YV+sinu*ZV;
CR[nuCR+6]:=un_co*sqr(YV)+cosi;
CR[nuCR+7]:=un_co*ZV*YV-sinu*XV;

CR[nuCR+8]:=un_co*ZP+ps*ZV+sinu*ZN;
CR[nuCR+9]:=un_co*ZV*XV-sinu*YV;
CR[nuCR+10]:=un_co*ZV*YV+sinu*XV;
CR[nuCR+11]:=un_co*sqr(ZV)+cosi;

end;end;
{-----------------------------------------------------------------}
procedure DefAnalRotAngle(fig:PfigureGeospace;num:byte;ang,XV,YV,ZV:real);
begin if fig^.OC[num].enDegres then ang:=ang*pi/180;
defAnalRotCS(fig,cos(ang),sin(ang),XV,YV,ZV,num);end;
{-----------------------------------------------------------------}
procedure transformePoint(fig:PfigureGeospace;Nap:byte;X1,Y1,Z1:real;var X,Y,Z:real);
begin with fig^,OC[Nap] do begin
X:=CR[nuCR]+X1*CR[nuCR+1]+Y1*CR[nuCR+2]+Z1*CR[nuCR+3];
Y:=CR[nuCR+4]+X1*CR[nuCR+5]+Y1*CR[nuCR+6]+Z1*CR[nuCR+7];
Z:=CR[nuCR+8]+X1*CR[nuCR+9]+Y1*CR[nuCR+10]+Z1*CR[nuCR+11];end;end;
{-----------------------------------------------------------------}
procedure transformeVecteur(fig:PfigureGeospace;Nap:byte;X1,Y1,Z1:real;var X,Y,Z:real);
begin with fig^,OC[Nap] do begin
X:=X1*CR[nuCR+1]+Y1*CR[nuCR+2]+Z1*CR[nuCR+3];
Y:=X1*CR[nuCR+5]+Y1*CR[nuCR+6]+Z1*CR[nuCR+7];
Z:=X1*CR[nuCR+9]+Y1*CR[nuCR+10]+Z1*CR[nuCR+11];end;end;
{-----------------------------------------------------------------}
procedure coordonneesVdansRep3D(fig:PfigureGeospace;nuR:byte;Xa,Ya,Za:real;
													var Xn,Yn,Zn:real);
var valable:boolean;
begin with fig^ do if nuR=numRxyz then begin Xn:=Xa;Yn:=Ya;Zn:=Za;end
else with OC[nuR] do if {Repere à axes parallèles à Rxyz}(CR[nuCR+4]=0)
		and(CR[nuCR+5]=0)and(CR[nuCR+6]=0)and(CR[nuCR+8]=0)and(CR[nuCR+9]=0)
		and(CR[nuCR+10]=0) then begin
			Xn:=Xa/CR[nuCR+3];Yn:=Ya/CR[nuCR+7];Zn:=Za/CR[nuCR+11];end
else coordonneesV3DR3D(CR[nuCR+3],CR[nuCR+4],CR[nuCR+5],CR[nuCR+6],CR[nuCR+7],
	CR[nuCR+8],CR[nuCR+9],CR[nuCR+10],CR[nuCR+11],Xa,Ya,Za,Xn,Yn,Zn,valable);
end;
{-----------------------------------------------------------------}
procedure coordonneesVdansRxyz(fig:PfigureGeospace;nuR:byte;Xa,Ya,Za:real;
													var Xn,Yn,Zn:real);
begin with fig^ do if nuR=numRxyz then begin Xn:=Xa;Yn:=Ya;Zn:=Za;end
else with OC[nuR] do begin
Xn:=Xa*CR[nuCR+3]+Ya*CR[nuCR+6]+Za*CR[nuCR+9];
Yn:=Xa*CR[nuCR+4]+Ya*CR[nuCR+7]+Za*CR[nuCR+10];
Zn:=Xa*CR[nuCR+5]+Ya*CR[nuCR+8]+Za*CR[nuCR+11];end;end;
{-----------------------------------------------------------------}
procedure coordonneesPdansRxyz(fig:PfigureGeospace;nuR:byte;Xa,Ya,Za:real;
													var Xn,Yn,Zn:real);
begin with fig^ do if nuR=numRxyz then begin Xn:=Xa;Yn:=Ya;Zn:=Za;end
else with OC[nuR] do begin
Xn:=CR[nuCR]+Xa*CR[nuCR+3]+Ya*CR[nuCR+6]+Za*CR[nuCR+9];
Yn:=CR[nuCR+1]+Xa*CR[nuCR+4]+Ya*CR[nuCR+7]+Za*CR[nuCR+10];
Zn:=CR[nuCR+2]+Xa*CR[nuCR+5]+Ya*CR[nuCR+8]+Za*CR[nuCR+11];end;end;
{-----------------------------------------------------------------}
procedure coordonneesNdansRep3D(fig:PfigureGeospace;nuP,nuR:byte;var Xn,Yn,Zn:real);
var Xa,Ya,Za:real;
begin with fig^ do if nuR=numRxyz then begin
	Xn:=CR1(nuP);Yn:=CR2(nuP);Zn:=CR3(nuP);end
else begin vecteurN(nuR,nuP,Xa,Ya,Za);
{normalement, vecteurN attends 2 numéros de points, mais comme les 3 premiers
 réels associés à un repère sont les coordonnées de son
	origine, l'envoi de son numero revient à l'envoi du numéro de son origine}
coordonneesVdansRep3D(fig,nuR,Xa,Ya,Za,Xn,Yn,Zn);end;end;
{-----------------------------------------------------------------}
procedure coordonneesPlanVersEspace(fig:PfigureGeospace;n1,n2,n3,num:byte);
{pour pointLibreDansPlan ou pointRepereDansPlan}
var X0,Y0,Z0,X1,Y1,Z1,X2,Y2,Z2,XP,YP:real;nuCR1:word;
begin with fig^,OC[num] do begin XP:=CR4(num);YP:=CR5(num);nuCR1:=OC[n1].nuCR;
if n2<>0 then {3 points}bary3N(fig,n1,n2,n3,num,1-XP-YP,XP,YP)
else if (OC[n1].code=cm_planRepere)or((OC[n1].code=cm_planDonne)and(n1 in ensDonnesReperes))
then begin
	CR[nuCR]:=CR[nuCR1+10]+XP*CR[nuCR1+4]+YP*CR[nuCR1+7];
	CR[nuCR+1]:=CR[nuCR1+11]+XP*CR[nuCR1+5]+YP*CR[nuCR1+8];
	CR[nuCR+2]:=CR[nuCR1+12]+XP*CR[nuCR1+6]+YP*CR[nuCR1+9];
end else begin {plan créé sans repère}
	repereOrthonormeDePlan(CR1(n1),CR2(n1),CR3(n1),CR4(n1),X0,Y0,Z0,X1,Y1,Z1,X2,Y2,Z2);
	CR[nuCR]:=X0+XP*X1+YP*X2;CR[nuCR+1]:=Y0+XP*Y1+YP*Y2;CR[nuCR+2]:=Z0+XP*Z1+YP*Z2;
end;
end;end;
{-----------------------------------------------------------------}
procedure calculExpression(fig:PfigureGeospace;numOC:byte;numEx:word;
	reelsRecu:R1tab;var res1,res2,res3:real;var echec:boolean);
var blocCalculCommunEspace:PblocCalculCommunEspace;i,num:byte;j:word;  HSlocal:boolean;
   r4:real;reelsEnvoyes:R1tab;NbVar,Nbparam,genreResultat:byte;

begin with fig^,{OC[numOC],}EX[numEx] do begin new(blocCalculCommunEspace);
with blocCalculCommunEspace^ do begin bcc_initBlocCalculCommun;
echec:=false;
	 {cas f(x,y) = constante, la pile des bytes est alors inexistante}
if constante then begin dispose(blocCalculCommunEspace);exit;end;
	 {on récupère la pile des bytes dans le tableau des BC}
j:=EXnuBC;for i:=1 to EXnoBC do begin bcc_PB[i]:=BC[j];inc(j);end;
genreResultat:=bcc_PB[1];Nbparam:=bcc_PB[2];NbVar:=bcc_PB[3];
if EXnoBC<NbParam+NbVar+5 {AUCUN CALCUL A FAIRE} then begin
	 {cas x = a ou vect u = v ou f(x,y) = a ou f(x) = vect v}
	if NbParam=1 then begin i:=bcc_PB[4];{numéro de l'unique antécédent}
		res1:=CR1(i);if genreResultat=ge_vecteur then begin res2:=CR2(i);res3:=CR3(i);end;
		end
	 {cas f(x,y)=y ou équivalent}
	else {pas d'antécédent} begin
		i:=bcc_PB[EXnoBC];{numéro de la première valeur recue à prendre}
		res1:=ReelsRecu[i];
		if genreResultat=ge_vecteur then begin res2:=ReelsRecu[i+1];
		res3:=ReelsRecu[i+2];end;end;
	dispose(blocCalculCommunEspace);exit;end;
{  préparation de la pile des réels:
	1 à 3: résultat;
	4 à 12: variables muettes;
	13 à 40: valeurs des constantes (max 28)
	41 à 80: valeurs des paramètres (max 26 avec au maximum 40 places)
	81 à 180: résultats intermédiaires (100 places au maximum)}
for i:=1 to 9 do bcc_PR[i+3]:=reelsRecu[i]; {enregistre réels reçus}
for i:=1 to EXnoCT do bcc_PR[i+12]:=CTEX[EXnuCT+i-1]; {récupère constantes}
j:=40;{récupération des valeurs des paramètres antécédents}
for i:=1 to NbParam do begin
	num:=bcc_PB[3+i]; {numéro du ième antécédent}
	if OC[num].genre in [ge_fonction,ge_suite,ge_fonctionA2variables,ge_fonctionA3variables] then continue;
	inc(j);bcc_PR[j]:=CR1(num);
	if OC[num].genre in [ge_point,ge_vecteur] then begin
		inc(j);bcc_PR[j]:=CR2(num);inc(j);bcc_PR[j]:=CR3(num);end; {2°,3° coordonnées}
	end;
bcc_valeurUL:=UniteDeLongueur(numOC);
bccEspace_fig:=fig;
bcc_CpBMax:=EXnoBC;
HSlocal:=false;
bcc_CpBInitial:=NbParam+NbVar+4;
bcc_boucleCalculExpression(HSlocal);
if not HSLocal then begin res1:=bcc_PR[1];res2:=bcc_PR[2];res3:=bcc_PR[3];end;
echec:=HSLocal;end;dispose(blocCalculCommunEspace);end;end;
{-----------------------------------------------------------------}
procedure calculExpressionNumerique(fig:PfigureGeospace;numOC:byte;
					 numExpr,numCR:word;var HS:boolean);
var reelsRecus:R1tab;res2,res3:real;
begin with fig^ do if not EX[numExpr].constante then
 calculExpression(fig,numOC,numExpr,reelsRecus,CR[numCR],res2,res3,HS);end;
{-----------------------------------------------------------------}
function valeurExpression(fig:PfigureGeospace;
					 numObj,numRelatifExpr,numresultat:byte):real;
{calcule la valeur de l'expression de numéro relatif connu par rapport
à l'objet (numobj) auquel elle appartient et range le résultat dans
le bon CR calculé à partir de numresultat et dans les 2 CR suivants s'il
s'agit d'une expression vectorielle}
var numExpr:word;reelsRecus:R1tab;res1,res2,res3:real;
begin with fig^ do with OC[numObj] do begin
numExpr:=nuEX+numRelatifExpr-1;res1:=0;res2:=0;
if EX[numExpr].constante then valeurExpression:=CR[nuCR+numResultat-1]
else begin calculExpression(fig,numObj,numExpr,reelsRecus,res1,res2,res3,HS);
	if not HS then begin
		CR[nuCR+numResultat-1]:=res1;
		if BC[EX[numExpr].EXnuBC]=ge_vecteur then begin
			CR[nuCR+numResultat]:=res2;{2°coordonnée vecteur}
			CR[nuCR+numResultat+1]:=res3;{3°coordonnée vecteur}
		end;
	end else NumCauseHS:=er_ActCalculImpossible;
	valeurExpression:=res1;end;
end;end;
{-----------------------------------------------------------------}
procedure executeCalcul(fig:PfigureGeospace;num:byte);
var UL,X1,Y1,Z1,X2,Y2,Z2,r1,r2,r3:real;i,n1,n2,n3,n4:byte;j:word;

	procedure aff(k:byte;X:real);            {affecte X en CRk}
		begin with fig^ do CR[OC[num].nuCR+k-1]:=X;end;

begin with fig^ do with OC[num] do begin UL:=UniteDeLongueur(num);
j:=nuAN;i:=noAN;if i>0 then n1:=AN[j]else n1:=0;;
if i>1 then n2:=AN[j+1] else n2:=0;if i>2 then n3:=AN[j+2]else n3:=0;
if i>3 then n4:=AN[j+3]else n4:=0;
case code of
	cm_CalDistancePointDroite:begin
		X1:=distPtDr(fig,n1,n2,n3,HS);
		if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
		r1:=X1/UL;end;
	cm_CalRayonCercle:r1:=CR7(n1)/UL;
	cm_CalAireTriangle:begin vecteurN(n1,n2,X1,Y1,Z1);vecteurN(n1,n3,X2,Y2,Z2);
		produitVectoriel(X1,Y1,Z1,X2,Y2,Z2,X1,Y1,Z1);
		r1:=sqrt(sqr(X1)+sqr(Y1)+sqr(Z1))/2/sqr(UL);end;
	cm_CalAireConvexe:	r1:=aireSolide(fig,n1)/sqr(UL);
	cm_CalVolumeSolide:r1:=volumeSolide(fig,n1)/sqr(UL)/UL;
	cm_perimetrePolygone:r1:=
		PpolyedreConvexe(PblocConvexe(blocConvexe)^.convexe[OC[n1].nuCvx])^.perimetre/UL;
	cm_CalAngleGeometrique:begin
		vecteurU(n2,n1,X1,Y1,Z1,HS);if HS then begin NumCauseHS:=er_pointsConfondus;exit;end;
		vecteurU(n2,n3,X2,Y2,Z2,HS);if HS then begin NumCauseHS:=er_pointsConfondus;exit;end;
		r1:=ArcCos(X1*X2+Y1*Y2+Z1*Z2);if enDegres then r1:=r1*180/pi;end;
	cm_CalAbscissePointEspace,cm_CalOrdonneePointEspace,cm_calCotePointEspace,
		cm_F9CoordonneesPoint:coordonneesNDansRep3D(fig,n2,n1,r1,r2,r3);
	cm_CalAbscisseVecteur,cm_CalOrdonneeVecteur,cm_calCoteVecteur:begin
		X1:=valeurExpression(fig,num,1,2);if HS then exit;Y1:=CR3(num);Z1:=CR4(num);
		coordonneesVDansRep3D(fig,n1,X1,Y1,Z1,r1,r2,r3);end;
	cm_CalAbscissePointSurDroite:begin vecteurN(n2,n3,X1,Y1,Z1);
		vecteurN(n2,n1,X2,Y2,Z2);HS:=not colineaires3D(X1,Y1,Z1,X2,Y2,Z2);
		if HS then begin NumCauseHS:=er_pointNonSurDroite;exit;end;
		if abs(X1)>1E-10 then r1:=X2/X1 else if abs(Y1)>1E-10 then r1:=Y2/Y1
		else if abs(Z1)>1E-10 then r1:=Z2/Z1
		else begin HS:=true;numCauseHS:=er_droiteInvalide;exit;end;end;
	cm_CalDistancePointPlan:begin equaPlanN(n2,n3,n4,X1,Y1,Z1,r3,HS);
		if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
		r1:=abs(X1*CR1(n1)+Y1*CR2(n1)+Z1*CR3(n1)+r3);r1:=r1/UL;end;
	cm_F9ScalaireDejaDefini:r1:=CR1(n1);
	end;
case code of
	cm_CalOrdonneePointEspace,cm_CalOrdonneeVecteur:aff(1,r2);
	cm_calCotePointEspace,cm_calCoteVecteur:aff(1,r3);
	cm_F9coordonneesPoint:begin aff(4,r1);aff(5,r2);aff(6,r3);end;
	else aff(1,r1);{autres scalaires géométriques}
	end;
end;end;
{-----------------------------------------------------------------}
procedure calculValeurBlocCalcul(fig:PfigureGeospace;
	blocCalcul:PblocCalcul);
var i:byte;
begin with fig^ do with blocCalcul^ do begin if aucunCalcul then exit;
bc_HSlocal:=false;bcc_boucleCalculExpression(bc_HSlocal);
end;end;
{-----------------------------------------------------------------}
function presqueMemeDirection(X1,Y1,X2,Y2:real):boolean;{vecteurs unitaires}
begin presqueMemeDirection:=X1*X2+Y1*Y2>0.95;end;
{-----------------------------------------------------------------}
function presqueMemeDirection3D(X1,Y1,Z1,X2,Y2,Z2:real):boolean;{vecteurs unitaires}
begin presqueMemeDirection3D:=X1*X2+Y1*Y2+Z1*Z2>0.95;end;
{-----------------------------------------------------------------}
procedure construitGraphe(fig:PfigureGeospace;numGraphe:byte);
var etat,numRep:byte;j,NbPt,NbPtMax:word;
		numExprX,numExprY,numExprZ,numResX,numResY,numResZ,nuCRLoc:word;
		 {numéros des expressions des coordonnées du point}
		X0,Y0,Z0,XV1,YV1,ZV1,XV2,YV2,ZV2,XV3,YV3,ZV3:real;{origine et vecteurs du repère}
		pa,c1,Xdir,Ydir,Zdir,XL,YL,ZL,Xprec,Yprec,Zprec,t,tprec,tmin,tmax:real;
		blocCalculX,blocCalculY,blocCalculZ:PblocCalcul;
		dessinLimite,casFonction:boolean;nuFonc:byte;
	{état en entrée: 0:point précédent absent ou HS
								 1:point précédent valide mais non relié au point d'avant
								 2:point précédent lié au point d'avant
		état en sortie: 0:point HS
								 1:point valide mais non relié au point d'avant
								 2:point lié au point d'avant
	Xdir,Ydir,Zdir:vecteur directeur unitaire de la dernière direction reliée
	Xprec,Yprec,Zprec:dernières coordonnees calculées
	X,Y,Z: coordonnées du nouveau point}

	procedure calculGrapheFonction(tt:real;var XX,YY,ZZ:real;var HSL:boolean);
	begin with fig^,OC[numGraphe],blocCalculX^ do begin
	bcc_PR[placeParam]:=tt;calculValeurBlocCalcul(fig,blocCalculX);
	HSL:=bc_HSlocal;if HSL then exit;
	XX:=X0+tt*XV1+bcc_PR[1]*XV2;YY:=Y0+tt*YV1+bcc_PR[1]*YV2;ZZ:=Z0+tt*ZV1+bcc_PR[1]*ZV2;
	HSL:= dehors(XX)or dehors(YY)or dehors(ZZ);
	end;end;
	{---------------------------------}
	procedure calcul(tt:real;var XX,YY,ZZ:real;var HSL:boolean);
	var XX1,YY1,ZZ1:real;
	begin with fig^,OC[numGraphe] do begin
	if code=cm_grapheFonction then begin calculGrapheFonction(tt,XX,YY,ZZ,HSL);exit;end;
	with blocCalculX^ do begin bcc_PR[placeParam]:=tt;calculValeurBlocCalcul(fig,blocCalculX);
		HSL:=bc_HSlocal;if HSL then exit;XX:=bcc_PR[1];end;
	with blocCalculY^ do begin bcc_PR[placeParam]:=tt;calculValeurBlocCalcul(fig,blocCalculY);
		HSL:=bc_HSlocal;if HSL then exit;YY:=bcc_PR[1];end;
	with blocCalculZ^ do begin bcc_PR[placeParam]:=tt;calculValeurBlocCalcul(fig,blocCalculZ);
		HSL:=bc_HSlocal;if HSL then exit;ZZ:=bcc_PR[1];end;
	if numRep=numRxyz then begin
		HSL:= dehors(XX)or dehors(YY)or dehors(ZZ);
		exit;end;
	XX1:=X0+XX*XV1+YY*XV2+ZZ*XV3;YY1:=Y0+XX*YV1+YY*YV2+ZZ*YV3;ZZ1:=Z0+XX*ZV1+YY*ZV2+ZZ*ZV3;
	XX:=XX1;YY:=YY1;ZZ:=ZZ1;HSL:= dehors(XX)or dehors(YY)or dehors(ZZ);
	end;end;
	{---------------------------------}
	procedure controleAvecMilieu;
	var X11,Y11,Z11,X21,Y21,Z21,Xmil,Ymil,Zmil:real;HS:boolean;
	begin calcul((t+tprec)/2,Xmil,Ymil,Zmil,HS);if HS then begin etat:=1;exit;end;
	X11:=Xmil-Xprec;X21:=XL-Xmil;Y11:=Ymil-Yprec;Y21:=YL-Ymil;
	Z11:=Zmil-Zprec;Z21:=ZL-Zmil;
	if not unitariseSiPossible3D(X11,Y11,Z11) or not unitariseSiPossible3D(X21,Y21,Z21)
		then begin etat:=2;Xdir:=X21;Ydir:=Y21;Zdir:=Z21;exit;end;
	if presqueMemeDirection3D(X11,Y11,Z11,X21,Y21,Z21) then begin etat:=2;
		Xdir:=X21;Ydir:=Y21;Zdir:=Z21;end else etat:=1;end;
	{---------------------------------------}
	procedure traiteExpression;
	var Xdir2,Ydir2,Zdir2:real;HS:boolean;
	begin calcul(t,XL,YL,ZL,HS);if HS then begin etat:=0;exit;end;
	if etat=0 then begin etat:=1;exit;end;
	if etat=1 then begin controleAvecMilieu;exit;end;
	Xdir2:=Xdir;Ydir2:=Ydir;Zdir2:=Zdir;Xdir:=XL-Xprec;Ydir:=YL-Yprec;Zdir:=ZL-Zprec;
	if not unitariseSiPossible3D(Xdir,Ydir,Zdir) then begin etat:=2;exit;end;
	if presqueMemeDirection3D(Xdir2,Ydir2,Zdir2,Xdir,Ydir,Zdir) then etat:=2
	else controleAvecMilieu;end;
	{------------------------------------}
	procedure construitPosition;
	begin with fig^,OC[numGraphe],blocPC^,PC[nuPC+NbPt-1],Pt do begin
	traiteExpression;if etat=0 then exit;
	Xprec:=XL;Yprec:=YL;Zprec:=ZL;tprec:=t;debutT:=etat=1;
	X:=XT(XL);Y:=XT(YL);Z:=XT(ZL);inc(NbPt);end;end;
	{------------------------------------}
	procedure initBlocCalcul(numRes,numExpr:word;var blocCalcul:PblocCalcul);
	var j:word;i,nu:byte;
	begin new(blocCalcul);with fig^,blocCalcul^,EX[numExpr] do begin
	placeParam:=4;bc_HSlocal:=false;bcc_initBlocCalculCommun;
	if constante then begin aucunCalcul:=true;bcc_PR[1]:=CR[numRes];exit;end;
	{on récupère la pile des bytes dans le tableau des BC}
	j:=EXnuBC;for i:=1 to EXnoBC do begin bcc_PB[i]:=BC[j];inc(j);end;
	NbparamC:=bcc_PB[2];NbVar:=bcc_PB[3];
	if EXnoBC<NbParamC+NbVar+5 {pas de calculs: x=a ou x=t} then begin
		if NbParamC=1{x=a} then bcc_PR[1]:=CR1(bcc_PB[4]) else {x=t}placeParam:=1;
		aucunCalcul:=true;exit;end;
	aucunCalcul:=false;
	{  préparation de la pile des réels}
	for i:=1 to EXnoCT do bcc_PR[i+12]:=CTEX[EXnuCT+i-1]; {récupère constantes}
	j:=40;{récupération des valeurs des paramètres antécédents}
	for i:=1 to NbParamC do begin
		nu:=bcc_PB[3+i]; {numéro du ième antécédent}
    if OC[nu].genre in [ge_fonction,ge_suite,ge_fonctionA2variables,ge_fonctionA3variables] then continue;
		inc(j);bcc_PR[j]:=CR1(nu);
		if OC[nu].genre in [ge_point,ge_vecteur] then begin
			inc(j);bcc_PR[j]:=CR2(nu);inc(j);bcc_PR[j]:=CR3(nu);end; {2° et 3° coordonnées}
		end;
	bcc_CpBinitial:=NbParamC+NbVar+4;bcc_CpBmax:=ExNoBC;
	bcc_valeurUL:=uniteDeLongueur(numGraphe);
  bccEspace_fig:=fig;
	end;end;
	{---------------------------------------------}
begin with fig^,OC[numGraphe] do begin
{initialisations}
dessinLimite:=(nuCdr<>0)and not OC[nuCdr].HS;
casFonction:=code=cm_grapheFonction;
Xprec:=0;Yprec:=0;Zprec:=0;Xdir:=0;Ydir:=0;Zdir:=0;etat:=0;
{préparation du découpage et des bornes}
c1:=CR1(numGraphe);{futur NbPtMax}
HS:=(c1<2)or(c1>NbPCmaxPC)or(c1<>round(c1));
if HS then begin NumCauseHS:=er_DecoupageIncorrect;exit;end;
NbPtMax:=round(c1);NbPt:=1;
tmin:=CR3(numGraphe);tmax:=CR4(numGraphe);pa:=(tmax-tmin)/(NbPtMax-1);
HS:=abs(tmax-tmin)<1E-10;
if HS then begin NumCauseHS:=er_BornesIncorrectes;exit;end;
{préparation du repère, des expressions et des blocs-calcul}
numExprX:=EX4(numGraphe);numResX:=nuCR+4;{CR5}
initBlocCalcul(numResX,numExprX,blocCalculX);
numRep:=AN1(numGraphe);nuCRLoc:=OC[numRep].nuCR;
if code=cm_courbeParametree then begin
	X0:=CR[nuCRLoc];Y0:=CR[nuCRLoc+1];Z0:=CR[nuCRLoc+2];
	XV1:=CR[nuCRLoc+3];YV1:=CR[nuCRLoc+4];ZV1:=CR[nuCRLoc+5];
	XV2:=CR[nuCRLoc+6];YV2:=CR[nuCRLoc+7];ZV2:=CR[nuCRLoc+8];
	XV3:=CR[nuCRLoc+9];YV3:=CR[nuCRLoc+10];ZV3:=CR[nuCRLoc+11];
	numExprY:=numExprX+1;{EX5}numExprZ:=numExprX+2;{EX6}
	numResY:=numResX+1;{CR6} numResZ:=numResX+2;{CR7}
	initBlocCalcul(numResY,numExprY,blocCalculY);
	initBlocCalcul(numResZ,numExprZ,blocCalculZ);
end else begin {cm_grapheFonction}
	if AN2(numGraphe)=0 then begin {plan muni d'un repère}
		X0:=CR[nuCRLoc+10];Y0:=CR[nuCRLoc+11];Z0:=CR[nuCRLoc+12];
		XV1:=CR[nuCRLoc+4];YV1:=CR[nuCRLoc+5];ZV1:=CR[nuCRLoc+6];
		XV2:=CR[nuCRLoc+7];YV2:=CR[nuCRLoc+8];ZV2:=CR[nuCRLoc+9];
	end else begin {repère défini par 3 points}
		X0:=CR[nuCRLoc];Y0:=CR[nuCRLoc+1];Z0:=CR[nuCRLoc+2];
		nuCRLoc:=OC[AN2(numGraphe)].nuCR;
		XV1:=CR[nuCRLoc]-X0;YV1:=CR[nuCRLoc+1]-Y0;ZV1:=CR[nuCRLoc+2]-Z0;
		nuCRLoc:=OC[AN3(numGraphe)].nuCR;
		XV2:=CR[nuCRLoc]-X0;YV2:=CR[nuCRLoc+1]-Y0;ZV2:=CR[nuCRLoc+2]-Z0;
		HS:=colineaires3D(XV1,YV1,ZV1,XV2,YV2,ZV2);
		if HS then begin dispose(blocCalculX);numCauseHS:=er_pointsAlignes;exit;end;
	end;
end;
{boucle}
for j:=1 to NbPtMax do begin t:=tmin+pa*(j-1);construitPosition;end;
dec(NbPt);HS:=NbPt=0;
CR[nuCR+1]:=NbPt;
dispose(blocCalculX);
if code=cm_courbeParametree then begin
	dispose(BlocCalculY);dispose(BlocCalculZ);end;
end;end;
{-----------------------------------------------------------------}
procedure construitArc(fig:PfigureGeospace;num:byte);
var u,v,w,t,Xc,Yc,Zc,X1,Y1,Z1,X2,Y2,Z2,R,t2:real;n1,n2,n3,n4:byte;
	nuCRMoins1:word;{OC[num].nuCR-1}
	procedure aff(k:byte;X:real);            {affecte X en CRk}
		begin fig^.CR[nuCRmoins1+k]:=X;end;
begin with fig^,OC[num] do begin nuCRMoins1:=nuCR-1;
n1:=AN1(num);n2:=AN2(num);n3:=AN3(num);n4:=AN4(num);
vecteurU(n1,n2,u,v,w,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
X1:=CR1(n3);Y1:=CR2(n3);Z1:=CR3(n3);t:=-(u*X1+v*Y1+w*Z1);
t2:=-(u*CR1(n1)+v*CR2(n1)+w*CR3(n1)+t);{paramètre du centre sur l'axe}
Xc:=CR1(n1)+t2*u;Yc:=CR2(n1)+t2*v;Zc:=CR3(n1)+t2*w;{coord. centre}
R:=norme3D(X1-Xc,Y1-Yc,Z1-Zc);HS:=abs(R)<1E-10;{rayon}
if HS then begin NumCauseHS:=er_PointSurAxe;exit;end;
X2:=CR1(n4);Y2:=CR2(n4);Z2:=CR3(n4);
HS:=not pointDansPlanEq(u,v,w,t,X2,Y2,Z2);
if HS then begin NumCauseHS:=er_PointNonDansPlanPerpendiculaireAxe;exit;end;
X2:=(X2-Xc)/R;Y2:=(Y2-Yc)/R;Z2:=(Z2-Zc)/R;
HS:=not egaleVecteurLongueur3D(X2,Y2,Z2,1);
if HS then begin NumCauseHS:=er_PointsNonEquidistantsAxe;exit;end;
aff(1,Xc);aff(2,Yc);aff(3,Zc);aff(4,u);aff(5,v);aff(6,w);aff(7,R);
aff(8,X1);aff(9,Y1);aff(10,Z1);
{calcul de l'angle}
X1:=(X1-Xc)/R;Y1:=(Y1-Yc)/R;Z1:=(Z1-Zc)/R;
produitVectoriel(u,v,w,X1,Y1,Z1,u,v,w);
t:=arcCos(produitScalaire3D(X1,Y1,Z1,X2,Y2,Z2));
if produitScalaire3D(u,v,w,X2,Y2,Z2)<0 then t:=2*pi-t;aff(11,t);
end;end;
{-----------------------------------------------------------------}
procedure arrangeTriplet(var r1,r2,r3:real);
var reussi:boolean;num1,num2,den:integer;
	procedure arrange2reels(var x,y:real);
	begin if (x=0)or(y=0) then exit;
	if abs(x)>abs(y)then chercheFractionSimple(x/y,reussi,num1,num2)
		else chercheFractionSimple(y/x,reussi,num2,num1);
	if reussi then begin x:=num1;y:=num2;end;end;
	procedure chercheDoubleFractionSimple(x,y:real); 	var i:byte;
	begin reussi:=false;if abs(x)>20 then exit;for i:=1 to 20 do begin
		reussi:=(abs(x*i-round(x*i))<1E-5)and(abs(y*i-round(y*i))<1E-5);
		if reussi then begin den:=i;num1:=round(x*i);num2:=round(y*i);exit;end;end;end;
	procedure arrange3reels(var x,y,z:real);{x le plus petit en valeur absolue}
	begin chercheDoubleFractionSimple(y/x,z/x);
	if reussi then begin x:=den;y:=num1;z:=num2;end;end;
begin if r1=0 then arrange2reels(r2,r3)
else if r2=0 then arrange2reels(r1,r3)
else if r3=0 then arrange2reels(r1,r2)
else if (abs(r1)<abs(r2)) then begin
	if (abs(r1)<abs(r3)) then arrange3reels(r1,r2,r3) else arrange3reels(r3,r1,r2);end
else if (abs(r2)<abs(r3)) then arrange3reels(r2,r1,r3) else arrange3reels(r3,r1,r2);
end;
{-----------------------------------------------------------------}
procedure CalculeEquationPlanPourAffichage(fig:PfigureGeospace;num:byte);
const eps=0.0005;
var nRep:byte;X1,Y1,Z1:real;{point du plan} X2,Y2,Z2:real;
		A,B,C,D:real;{coefs sous la forme AX+BY+CZ=D affectés en CR4,CR5,CR6,CR7}
begin with fig^,OC[num] do begin nRep:=AN1(num);
equaplanN(AN2(num),AN3(num),AN4(num),A,B,C,D,HS);
if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
pointDePlan(A,B,C,D,X1,Y1,Z1);
if nRep<>numRxyz then begin {changement de coordonnées}
	coordonneesVDansRep3D(fig,nRep,X1-CR1(nRep),Y1-CR2(nRep),Z1-CR3(nRep),X1,Y1,Z1);
	vecteurOrthogonalUnitaire(A,B,C,X2,Y2,Z2);
	produitVectoriel(A,B,C,X2,Y2,Z2,A,B,C);
	coordonneesVDansRep3D(fig,nRep,X2,Y2,Z2,X2,Y2,Z2);
	coordonneesVDansRep3D(fig,nRep,A,B,C,A,B,C);
	produitVectoriel(A,B,C,X2,Y2,Z2,A,B,C);unitarise3D(A,B,C);end;
if abs(A)<eps then begin A:=0;unitarise(B,C);end;
if abs(B)<eps then begin B:=0;unitarise(A,C);end;
if abs(C)<eps then begin C:=0;unitarise(A,B);end;
if abs(A+B+C)<>1 then arrangeTriplet(A,B,C);
{on remplace A, B et C par des entiers simples si possible}
if (A<0)or((A=0)and(B<0))or((A=0)and(B=0)and(C<0)) then begin A:=-A;B:=-B;C:=-C;end;
CR[nuCR+3]:=A;CR[nuCR+4]:=B;CR[nuCR+5]:=C;CR[nuCR+6]:=A*X1+B*Y1+C*Z1;end;end;
{-----------------------------------------------------------------}
function TexteEquationPlan(fig:PfigureGeospace;num:byte):mot;
var nbDec:integer;equa:mot;bout:chaine10;
begin with fig^ do begin nbDec:=round(CR3(num));
equa:='= '+chaineArrondie(CR7(num),nbDec);
bout:=chaineArrondie(CR6(num),NbDec);
if bout<>'0' then begin
	if bout='1' then bout:='' else if bout='-1' then bout:='-';
	if bout[1]<>'-' then bout:='+'+bout;equa:=bout+'Z '+equa;end;
bout:=chaineArrondie(CR5(num),NbDec);
if bout<>'0' then begin
	if bout='1' then bout:='' else if bout='-1' then bout:='-';
	if bout[1]<>'-' then bout:='+'+bout;equa:=bout+'Y '+equa;end;
bout:=chaineArrondie(CR4(num),nbDec);
if bout<>'0' then begin
	if bout='1' then bout:='' else if bout='-1' then bout:='-';
	equa:=bout+'X '+equa;end;
if equa[1]='+' then delete(equa,1,1);
texteEquationPlan:=' '+equa;end;end;
{-----------------------------------------------------------------}
begin end.









