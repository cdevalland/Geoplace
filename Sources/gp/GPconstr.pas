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
unit GPconstr;  {06-04-2004}
interface
uses windows,math,GCconst,GPconst,baseType,baseProc,
	GPbasCal,GPensCm,GPnumero,GPtype,GPmodele,GPfonction;

{pour être utilisé, un blocCalcul doit être initialisé avec
 PB (pile des bytes), PR (pile des réels), CpBinitial et CpBmax
 et valeurUL si une unité de longueur est utile
HSlocal indique la validité et la valeur est PR[1](et PR[2] pour un vecteur}
type PblocCalcul=^TblocCalcul;{pour accélérer les calculs de graphes}
		 TblocCalcul=object(TblocCalculCommunPlan) {et aussi pour les calculs externes}
		 public
			 aucunCalcul,bc_HSlocal:boolean;
			 NbParamC,NbVar:byte;
		private
			placeParam:word;{place dans la pile des réels de la valeur numériqur
			du parametre pilote pour un graphe paramétrique}
			end;

procedure Milieu(fig:PfigureGeoplan;nu1,nu2:byte;var xm,ym:real);      
function PointsAlignes(fig:PfigureGeoplan;n1,n2,n3:byte):boolean;
function PointsConfondus(fig:PfigureGeoplan;n1,n2:byte):boolean;
function SegmentsConfondus(fig:PfigureGeoplan;n1,n2,n3,n4:byte;precision:real):boolean;
function pointSurDroite(fig:PfigureGeoplan;n1,n2,n3:byte):boolean;
function pointSurCercle(fig:PfigureGeoplan;n1,n2:byte):boolean;
function distPtDr(fig:PfigureGeoplan;n1,n2,n3:byte;var HS:boolean):real;
procedure coordonneesVdansRep(fig:PfigureGeoplan;nuR:byte;Xa,Ya:real;var Xn,Yn:real);
procedure coordonneesNdansRep(fig:PfigureGeoplan;nuP,nuR:byte;var Xn,Yn:real);
procedure ConstruitObjet(fig:PfigureGeoplan;num:byte);
procedure ConstruitObjetsLiesAfenetre(fig:PfigureGeoplan);
procedure calculValeurBlocCalcul(fig:PfigureGeoplan;blocCalcul:PblocCalcul);
function valeurExpression(fig:PfigureGeoplan;numObj,numRelatifExpr,numresultat:byte):real;
{exemple: X:=valeur expression(fig,num,3,5) renvoie la valeur de
la 3° expression de l'objet num, stockée aussi dans le 5° CR de cet objet.
Ce CR sert aussi à récupérer la valeur de l'expression si elle est constante
Si l'expression était vectorielle, la 2° coordonnee serait
stockée dans le CR numéro 6 et X ne serait que la première coordonnée
Le booléen HS de l'objet est affecté par l'exécution de la fonction}
{-----------------------------------------------------------------}
implementation

uses GPcreobj,GPdesfig;
var pointsLieuNonLiesAlexterieur:boolean;

{-----------------------------------------------------------------}
procedure Milieu(fig:PfigureGeoplan;nu1,nu2:byte;var xm,ym:real);
var X1,Y1,X2,Y2:real;
begin with fig^ do begin extremitesN(nu1,nu2,X1,Y1,X2,Y2);
xm:=(X1+X2)/2;ym:=(Y1+Y2)/2;end;end;
{---------------------------------------------------------------}
procedure bary2N(fig:PfigureGeoplan;nu1,nu2,num:byte;c1,c2:real);
begin with fig^ do with OC[num] do begin
CR[nuCR]:=(c1*CR1(nu1)+c2*CR1(nu2))/(c1+c2);
CR[nuCR+1]:=(c1*CR2(nu1)+c2*CR2(nu2))/(c1+c2);end;end;
{-----------------------------------------------------------------}
procedure bary3N(fig:PfigureGeoplan;nu1,nu2,nu3,num:byte;c1,c2,c3:real);
begin with fig^ do with OC[num] do begin
CR[nuCR]:=(c1*CR1(nu1)+c2*CR1(nu2)+c3*CR1(nu3))/(c1+c2+c3);
CR[nuCR+1]:=(c1*CR2(nu1)+c2*CR2(nu2)+c3*CR2(nu3))/(c1+c2+c3);end;end;
{-----------------------------------------------------------------}
function PointsAlignes(fig:PfigureGeoplan;n1,n2,n3:byte):boolean;
var X1,Y1,X2,Y2:real;
begin fig^.vecteurN(n1,n2,X1,Y1);fig^.vecteurN(n1,n3,X2,Y2);
pointsAlignes:=colineaires(X1,Y1,X2,Y2);end;
{-----------------------------------------------------------------}
function PointsConfondus(fig:PfigureGeoplan;n1,n2:byte):boolean;
begin pointsConfondus:=fig^.normeN(n1,n2)<1E-6;end;
{-----------------------------------------------------------------}
function SegmentsConfondus(fig:PfigureGeoplan;n1,n2,n3,n4:byte;precision:real):boolean;
var X1,Y1,X2,Y2,X3,Y3,X4,Y4:real;
begin with fig^ do begin extremitesN(n1,n2,X1,Y1,X2,Y2);extremitesN(n3,n4,X3,Y3,X4,Y4);
result:=((hypot(X3-X1,Y3-Y1)<precision)and(hypot(X4-X2,Y4-Y2)<precision))
	or((hypot(X4-X1,Y4-Y1)<precision)and(hypot(X3-X2,Y3-Y2)<precision));
end;end;
{-----------------------------------------------------------------}
function pointSurDroite(fig:PfigureGeoplan;n1,n2,n3:byte):boolean;
{n1 est un point ; n2 est une droite OU n2 n3 sont deux points}
var XV,YV:real;nonValable:boolean;
begin with fig^ do begin
if OC[n1].HS or OC[n2].HS or OC[n3].HS then begin pointSurDroite:=false;exit;end;
VecteurU(n2,n3,XV,YV,NonValable);
pointSurDroite:=not nonValable and
	(distPtDrPV(CR1(n1),CR2(n1),CR1(n2),CR2(n2),XV,YV)<1E-6);end;end;
{-----------------------------------------------------------------}
function pointSurCercle(fig:PfigureGeoplan;n1,n2:byte):boolean;
begin with fig^ do if OC[n1].HS or OC[n2].HS then pointSurCercle:=false
	else pointSurCercle:=
  abs(CR3(n2)-hypot(CR1(n1)-CR1(n2),CR2(n1)-CR2(n2)))<1E-4;end;
{-----------------------------------------------------------------}
procedure centreCercleCirconscritXY(fig:PfigureGeoplan;
               n1,n2,n3:byte;var X,Y:real;var HS:boolean);
var X1,Y1,X2,Y2:real;
begin with fig^ do begin vecteurU(n2,n3,X1,Y1,HS);if HS then exit;
vecteurU(n1,n3,X2,Y2,HS);if HS then exit;
interDroitesPV((CR1(n2)+CR1(n3))/2,(CR2(n2)+CR2(n3))/2,-Y1,X1,
	(CR1(n1)+CR1(n3))/2,(CR2(n1)+CR2(n3))/2,-Y2,X2,X,Y,HS);end;end;
{-----------------------------------------------------------------}
function distPtDr(fig:PfigureGeoplan;n1,n2,n3:byte;var HS:boolean):real;
{n1 point ; n2 droite OU n2 n3 deux points}
var XV,YV:real;
begin with fig^do begin distPtDr:=0;vecteurU(n2,n3,XV,YV,HS);if HS then exit;
distPtDr:=distPtDrPV(CR1(n1),CR2(n1),CR1(n2),CR2(n2),XV,YV);end;end;
{-----------------------------------------------------------------}
procedure rotationCS(fig:PfigureGeoplan;nC,n1,num:byte;cosi,sinu:real);
{nC centre ; n1 point à faire tourner ; num résultat}
var X1,Y1:real;
begin with fig^ do with OC[num] do begin vecteurN(nC,n1,X1,Y1);
CR[nuCR]:=CR1(nC)+cosi*X1-sinu*Y1;
CR[nuCR+1]:=CR2(nC)+sinu*X1+cosi*Y1;end;end;
{-----------------------------------------------------------------}
procedure similitudeCSR(fig:PfigureGeoplan;centre,antecedent,image:byte;
	Rcosinus,Rsinus:real);
var X1,Y1:real;
begin with fig^ do with OC[image] do begin vecteurN(centre,antecedent,X1,Y1);
CR[nuCR]:=CR1(centre)+Rcosinus*X1-Rsinus*Y1;
CR[nuCR+1]:=CR2(centre)+Rsinus*X1+Rcosinus*Y1;end;end;
{-----------------------------------------------------------------}
procedure interCercles(fig:PfigureGeoplan;n1,n2,num:byte);
{n1 n2 cercles ;num résultat}
var X1,Y1,R1,X2,Y2,R2,A,B,C,no:real;sens:integer;
begin with fig^ do with OC[num] do begin
X1:=CR1(n1);Y1:=CR2(n1);R1:=CR3(n1);X2:=CR1(n2);Y2:=CR2(n2);R2:=CR3(n2);
{on calcule les coefficients ABC de la droite passant par les deux points d'intersection}
A:=-2*(X1-X2);B:=-2*(Y1-Y2);C:=X1*X1+Y1*Y1-R1*R1-X2*X2-Y2*Y2+R2*R2;
no:=hypot(A,B);HS:=no<1E-6;if HS then begin numCauseHS:=er_CentresConfondus;exit;end;
A:=A/no;B:=B/no;C:=C/no;
if code=cm_InterCC2pts then begin if sensPositif then sens:=1
  else sens:=-1 end else {n3 déjà connu}
	begin HS:=not(pointSurCercle(fig,AN3(num),n1)and pointSurCercle(fig,AN3(num),n2));
		if HS then begin NumCauseHS:=er_PremierPoint;exit;end;
	vecteurN(n1,AN3(num),X2,Y2);
		if A*Y2-B*X2<0 then sens:=1 else sens:=-1;end;
interDroiteCercleEq(A,B,C,X1,Y1,R1,sens,CR[nuCR],CR[nuCR+1],HS);
if HS then numCauseHS:=er_ActCerclesNonSecants;
end;end;
{-----------------------------------------------------------------}
procedure defAnalSymPV(fig:PfigureGeoplan;XPD,YPD,XV,YV:real;num:byte);
var A,B,C:real;               {XV,YV unitaire}
begin equaDroitePV(XPD,YPD,XV,YV,A,B,C);
with fig^ do with OC[num] do begin
CR[nuCR]:=B*B-A*A;CR[nuCR+1]:=-2*A*B;CR[nuCR+2]:=-2*A*C;
CR[nuCR+3]:=CR[nuCR+1];CR[nuCR+4]:=-CR[nuCR];CR[nuCR+5]:=-2*B*C;end;end;
{-----------------------------------------------------------------}
procedure defAnalProjPV(fig:PfigureGeoplan;XPD,YPD,XV,YV:real;num:byte);
var A,B,C:real;               {XV,YV unitaire}
begin equaDroitePV(XPD,YPD,XV,YV,A,B,C);
with fig^ do with OC[num] do begin CR[nuCR]:=B*B;CR[nuCR+1]:=-A*B;
CR[nuCR+2]:=-A*C;CR[nuCR+3]:=CR[nuCR+1];CR[nuCR+4]:=A*A;
CR[nuCR+5]:=-B*C;end;end;
{-----------------------------------------------------------------}
procedure DefAnalRotCS(fig:PfigureGeoplan;cosi,sinu:real;num:byte);
var n1:byte;{numero du centre}
begin with fig^ do with OC[num] do begin CR[nuCR]:=cosi;CR[nuCR+1]:=-sinu;
CR[nuCR+3]:=sinu;CR[nuCR+4]:=cosi;n1:=AN1(num);
CR[NuCR+2]:=CR1(n1)*(1-CR1(num))-CR2(n1)*CR2(num);
CR[NuCR+5]:=CR2(n1)*(1-CR5(num))-CR4(num)*CR1(n1);end;end;
{-----------------------------------------------------------------}
procedure DefAnalSimCSR(fig:PfigureGeoplan;Rcosi,Rsinu:real;num:byte);
var n1:byte;{numero du centre}
begin with fig^ do with OC[num] do begin CR[nuCR]:=Rcosi;CR[nuCR+1]:=-Rsinu;
CR[nuCR+3]:=Rsinu;CR[nuCR+4]:=Rcosi;n1:=AN1(num);
CR[NuCR+2]:=CR1(n1)*(1-CR1(num))-CR2(n1)*CR2(num);
CR[NuCR+5]:=CR2(n1)*(1-CR5(num))-CR4(num)*CR1(n1);end;end;
{-----------------------------------------------------------------}
procedure DefAnalRotAngle(fig:PfigureGeoplan;num:byte;ang:real);
begin if fig^.OC[num].enDegres then ang:=ang*pi/180;
defAnalRotCS(fig,cos(ang),sin(ang),num);end;
{-----------------------------------------------------------------}
procedure appliqueANumCR1CR2(fig:PfigureGeoplan;X1,Y1:real;NAp,num:byte);
{applique une transformation prédéfinie NAp au point X1 Y1
pour obtenir le point de numéro num}
begin with fig^ do with OC[num] do begin
CR[nuCR]:=X1*CR1(NAp)+Y1*CR2(NAp)+CR3(NAp);
CR[nuCR+1]:=X1*CR4(NAp)+Y1*CR5(NAp)+CR6(NAp);end;end;
{-----------------------------------------------------------------}
procedure coordonneesVdansRep(fig:PfigureGeoplan;nuR:byte;Xa,Ya:real;
													var Xn,Yn:real);
var X1,Y1,X2,Y2:real;var valable:boolean;
begin with fig^ do if nuR=4 {oxy} then begin Xn:=Xa;Yn:=Ya;end
else if (CR4(nuR)=0)and(CR5(nuR)=0){Repere à axes parallèles à oxy}  then
	begin Xn:=Xa/CR3(nuR);Yn:=Ya/CR6(nuR);end
else coordonneesV(CR3(nuR),CR4(nuR),CR5(nuR),CR6(nuR),Xa,Ya,Xn,Yn,valable);
end;
{-----------------------------------------------------------------}
procedure coordonneesNdansRep(fig:PfigureGeoplan;nuP,nuR:byte;
																		var Xn,Yn:real);
var Xa,Ya:real;
begin with fig^do if nuR=4 {oxy} then begin Xn:=CR1(nuP);Yn:=CR2(nuP);end
else begin vecteurN(nuR,nuP,Xa,Ya);{normalement, vecteurN attends 2 numéros de points;
	mais comme les 2 premiers réels associés à un repère sont les coordonnées de son
	origine, l'envoi de son numero revient à l'envoi du numéro de son origine}
coordonneesVdansRep(fig,nuR,Xa,Ya,Xn,Yn);end;end;
{-----------------------------------------------------------------}
procedure EquationDroiteABC(fig:PfigureGeoplan;num:byte);
const eps=0.0005;
var nul1,nul2,reussi:boolean;intA,intB:integer;
		n1{repère},n2,n3{droite}:byte;
		X1,Y1,X2,Y2:real;{coordonnees de 2 points de la droite}
		A,B,C:real;{coefs sous la forme AX+BY=C affectés en CR4,CR5,CR6}
begin with fig^ do with OC[num] do begin
n1:=AN1(num);n2:=AN2(num);n3:=AN3(num);X1:=CR1(n2);Y1:=CR2(n2);
if n3<>0 then begin X2:=CR1(n3);Y2:=CR2(n3);end
	else begin X2:=X1+CR3(n2);Y2:=Y1+CR4(n2);end;
if n1<>4 then begin {changement de coordonnées}
	coordonneesVDansRep(fig,n1,X1-CR1(n1),Y1-CR2(n1),X1,Y1);
	coordonneesVDansRep(fig,n1,X2-CR1(n1),Y2-CR2(n1),X2,Y2);end;
A:=Y2-Y1;B:=X1-X2;HS:=not unitariseSiPossible(A,B);if HS then exit;
if abs(A)<eps then begin A:=0;B:=1;end
else if abs(B)<eps then begin A:=1;B:=0;end
else if code=cm_F9equationdroite then begin
	arrangeCouple(A,B,nul1,nul2,reussi,intA,intB);
	{on remplace A et B par des entiers simples si possible}
	if reussi then begin A:=intA;B:=intB;end;end;
C:=A*X1+B*Y1;CR[nuCR+3]:=A;CR[nuCR+4]:=B;CR[nuCR+5]:=C;end;end;
{-----------------------------------------------------------------}
procedure calculeXYminMaxRepere(fig:PfigureGeoplan;numRep:byte);
{calcule XYminMax d'un nouveau repere par rapport à Oxy et à la fenêtre}
var Xmin,Ymin,Xmax,Ymax,X,Y,X0,Y0:real;
	procedure chCoord(Xoxy,Yoxy:real;var Xrep,Yrep:real);
	begin coordonneesVdansRep(fig,numRep,Xoxy-X0,Yoxy-Y0,Xrep,Yrep);
		Xrep:=Xrep;Yrep:=Yrep;end;
begin with fig^ do with OC[numRep] do begin X0:=CR1(numRep);Y0:=CR2(numRep);
chCoord(CR[7],CR[9],Xmin,Ymin);
{CR[7]gauche,CR[9]bas de la fenêtre/repère Oxy transformés en
Xmin,Ymin de la fenêtre/nouveau repère}
chCoord(CR[8],CR[10],Xmax,Ymax);
{idem avec CR[8]droit,CR[10]haut}
{on reclasse maintenant dans le bon ordre ces Xmin,Ymin,Xmax,Ymax}
if Xmin>Xmax then begin X:=Xmin;Xmin:=Xmax;Xmax:=X;end;
if Ymin>Ymax then begin Y:=Ymin;Ymin:=Ymax;Ymax:=Y;end;
chCoord(CR[7],CR[10],X,Y);{gauche haut}
if X<Xmin then Xmin:=X else if X>Xmax then Xmax:=X;
if Y<Ymin then Ymin:=Y else if Y>Ymax then Ymax:=Y;
chCoord(CR[8],CR[9],X,Y);{droit bas}
if X<Xmin then Xmin:=X else if X>Xmax then Xmax:=X;
if Y<Ymin then Ymin:=Y else if Y>Ymax then Ymax:=Y;
CR[nuCR+6]:=Xmin;CR[nuCR+7]:=Xmax;CR[nuCR+8]:=Ymin;CR[nuCR+9]:=Ymax;
end;end;
{-----------------------------------------------------------------}
procedure calculExpression(fig:PfigureGeoplan;numOC:byte;numEx:word;
	reelsRecu:R1tab;var res1,res2:real;var echec:boolean);
var blocCalculCommunPlan:PblocCalculCommunPlan;
	i,num:byte;HSlocal:boolean;
	NbVar,Nbparam,genreResultat:byte;
	j:word;
begin with fig^,{OC[numOC],}EX[numEx] do begin
new(blocCalculCommunPlan);with blocCalculCommunPlan^ do begin
echec:=false;bcc_initBlocCalculCommun;
if constante then begin dispose(blocCalculCommunPlan);exit;end;
	 {on récupère la pile des bytes dans le tableau des BC}
j:=EXnuBC;for i:=1 to EXnoBC do begin bcc_PB[i]:=BC[j];inc(j);end;
genreResultat:=bcc_PB[1];Nbparam:=bcc_PB[2];NbVar:=bcc_PB[3];
if EXnoBC<NbParam+NbVar+5 {AUCUN CALCUL A FAIRE} then begin
	 {cas x = a ou vect u = v ou f(x,y) = a ou f(x) = vect v}
	if NbParam=1 then begin i:=bcc_PB[4];{numéro de l'unique antécédent}
		res1:=CR1(i);if genreResultat in[ge_vecteur,ge_complexe] then res2:=CR2(i);end
	 {cas f(x,y)=y ou équivalent}
	else {pas d'antécédent} begin
		i:=bcc_PB[EXnoBC];{numéro de la première valeur recue à prendre}
		res1:=ReelsRecu[i];
		if genreResultat in[ge_vecteur,ge_complexe] then res2:=ReelsRecu[i+1];end;
	dispose(blocCalculCommunPlan);exit;end;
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
	if OC[num].genre in [ge_fonction,ge_suite,ge_fonctionA2variables,ge_fonctionA3variables,
    ge_fonctionDeCdansC] then continue;
	inc(j);bcc_PR[j]:=CR1(num);
	if OC[num].genre in [ge_point,ge_vecteur,ge_complexe] then begin
		inc(j);bcc_PR[j]:=CR2(num);end; {2° coordonnée enregistrée}
	end;
bcc_valeurUL:=UniteDeLongueur(numOC);
bccPlan_fig:=fig;
bcc_CpBInitial:=NbParam+NbVar+4;
bcc_CpBMax:=EXnoBC;
HSlocal:=false;
bcc_boucleCalculExpression(HSlocal);
if not HSLocal then begin res1:=bcc_PR[1];res2:=bcc_PR[2];end;
echec:=HSLocal;end;dispose(blocCalculCommunPlan);end;end;
{-----------------------------------------------------------------}
procedure calculExpressionNumerique(fig:PfigureGeoplan;numOC:byte;
					 numExpr,numCR:word;var HS:boolean);
var reelsRecus:R1tab;res2:real;
begin with fig^ do if not EX[numExpr].constante then
 calculExpression(fig,numOC,numExpr,reelsRecus,CR[numCR],res2,HS);end;
{-----------------------------------------------------------------}
function valeurExpression(fig:PfigureGeoplan;
					 numObj,numRelatifExpr,numresultat:byte):real;
{calcule la valeur de l'expression de numéro relatif connu par rapport
à l'objet (numobj) auquel elle appartient et range le résultat dans
le bon CR calculé à partir de numresultat et dans le CR suivant s'il
s'agit d'une expression vectorielle}
var numExpr:word;reelsRecus:R1tab;res1,res2:real;
begin with fig^ do with OC[numObj] do begin
numExpr:=nuEX+numRelatifExpr-1;res1:=0;res2:=0;
if EX[numExpr].constante then valeurExpression:=CR[nuCR+numResultat-1]
else begin calculExpression(fig,numObj,numExpr,reelsRecus,res1,res2,HS);
	if HS then NumCauseHS:=er_ActCalculImpossible;
	if not HS then begin CR[nuCR+numResultat-1]:=res1;
		if BC[EX[numExpr].EXnuBC] in[ge_vecteur,ge_complexe] then
			CR[nuCR+numResultat]:=res2;{2°coordonnée vecteur}end;
	valeurExpression:=res1;end;end;end;
{-----------------------------------------------------------------}
procedure executeCalcul(fig:PfigureGeoplan;num:byte);
var UL,X1,Y1,X2,Y2,no,r1,r2:real;i,n1,n2,n3,n4,nuDr1:byte;j:word;
	function scal(nu,k:byte):real;{scal(1,3): valeur de E1 affectée dans CR3
	si c'est un scalaire et CR3,CR4 si c'est un vecteur, et dans ce cas,
	scal ne renvoie que la première coordonnée}
 		begin scal:=valeurExpression(fig,num,nu,k);end;
	procedure aff(k:byte;X:real);            {affecte X en CRk}
	begin with fig^ do CR[OC[num].nuCR+k-1]:=X;end;

begin with fig^ do with OC[num] do begin UL:=UniteDeLongueur(num);
j:=nuAN;i:=noAN;if i>0 then n1:=AN[j] else n1:=0;
if i>1 then n2:=AN[j+1] else n2:=0;
if i>2 then n3:=AN[j+2] else n3:=0;if i>3 then n4:=AN[j+3] else n4:=0;
case code of
	cm_CalLongueurSegment:r1:=normeN(n1,n2)/UL;
	cm_CalDistancePointDroite:begin	X1:=distPtDr(fig,n1,n2,n3,HS);
		if HS then numCauseHS:=er_droiteInvalide else r1:=X1/UL;
	end;
	cm_CalRayonCercle:r1:=CR3(n1)/UL;
	cm_CalAireTriangle:begin vecteurN(n1,n2,X1,Y1);vecteurN(n1,n3,X2,Y2);
		r1:=abs(X1*Y2-X2*Y1)/2/sqr(UL);end;
	cm_CalproduitScalaire:begin X1:=scal(1,2);if HS then exit;
		Y1:=CR3(num);X2:=scal(2,4);if HS then exit;
		Y2:=CR5(num);r1:=(X1*X2+Y1*Y2)/sqr(UL);end;
	cm_CalAngleVecteurs:begin X1:=scal(1,2);if HS then exit;Y1:=CR3(num);
    X2:=scal(2,4);if HS then exit;Y2:=CR5(num);
    HS:=(hypot(X1,Y1)<1E-10)or(hypot(X2,Y2)<1E-10);
    if HS then begin NumCauseHS:=er_vecteurNul;exit;end;
    r1:=ArcTan2(X1*Y2-X2*Y1,X1*X2+Y1*Y2);
		if enDegres then r1:=r1*180/pi;end;
	cm_CalAngleGeometrique:begin
		vecteurU(n2,n1,X1,Y1,HS);if HS then begin NumCauseHS:=er_PointsConfondus;exit;end;
		vecteurU(n2,n3,X2,Y2,HS);if HS then begin NumCauseHS:=er_PointsConfondus;exit;end;
		r1:=ArcCos(X1*X2+Y1*Y2);if enDegres then r1:=r1*180/pi;end;
	cm_CalAbscissePointDansPlan,cm_CalOrdonneePointDansPlan,cm_F9CoordonneesPoint:coordonneesNDansRep(fig,n2,n1,r1,r2);
	cm_CalAbscisseVecteur,cm_CalOrdonneeVecteur:begin
		X1:=scal(1,2);if HS then exit;
		Y1:=CR3(num);coordonneesVDansRep(fig,n1,X1,Y1,r1,r2);end;
	cm_CalAbscissePointSurDroite:begin vecteurN(n2,n3,X1,Y1);
		vecteurN(n2,n1,X2,Y2);HS:=not colineaires(X1,Y1,X2,Y2);
		if HS then begin NumCauseHS:=er_PointNonSurDroite;exit;end;
		if abs(X1)>1E-10 then r1:=X2/X1 else if abs(Y1)>1E-10 then r1:=Y2/Y1
		else begin HS:=true;NumCauseHS:=er_droiteInvalide;exit;end;end;
	cm_CalCoefficientDirecteur:begin vecteurU(n2,n3,X1,Y1,HS);
		if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
		coordonneesVdansRep(fig,n1,X1,Y1,X2,Y2);
		HS:=abs(X2)<1E-10;if HS then begin NumCauseHS:=er_DroiteVerticale;exit;end;
		r1:=Y2/X2;end;
	end;
case code of
	cm_CalOrdonneePointDansPlan,cm_CalOrdonneeVecteur:aff(1,r2);
	cm_F9coordonneesPoint:begin aff(4,r1);aff(5,r2);end;
	else aff(1,r1);{autres scalaires géométriques}
	end;
end;end;
{-----------------------------------------------------------------}
function cosAngleVecteurs(X1,Y1,X2,Y2:real):real;{vecteurs unitaires}
begin cosAngleVecteurs:=X1*X2+Y1*Y2;end;
function presqueMemeDirection(X1,Y1,X2,Y2:real):boolean;{vecteurs unitaires}
begin presqueMemeDirection:=X1*X2+Y1*Y2>0.95;end;
{-----------------------------------------------------------------}
procedure construitGrapheFonctionDefinieParValeurs(fig:PfigureGeoplan;numRep,numGraphe:byte);
var j,NbPt,Nmin,Nmax:word;c1,c2,c3,c4,c5,c6,XL,YL,t,tmin,tmax:real;
		casPremier,pointsIsoles,HSlocal:boolean;
	procedure enregistre;
	begin with fig^,blocPC^,OC[numGraphe],PC[nuPC+NbPt-1] do begin
	setPC(c1+c3*XL+c5*YL,c2+c4*XL+c6*YL,pointsIsoles or casPremier);
	casPremier:=false;inc(NbPt);end;end;
	{------------------------------------}
begin with fig^,PblocFonction(blocFonctions)^,OC[numGraphe],
PobjetFonctionDefinieParValeurs(objetFonction[OC[AN2(numGraphe)].nuFonction])^  do begin
HS:=nombreDeValeursDefinies=0;if HS then begin NumCauseHS:=er_AucunPointSurCourbe;exit;end;
NbPt:=1;pointsIsoles:=not avecInterpolation;
tmin:=CR3(numGraphe);tmax:=CR4(numGraphe);
if tmin>tmax then begin t:=tmin;tmin:=tmax;tmax:=t;end;
if tmin<borneInf then tmin:=borneInf;if tmax>borneSup then tmax:=borneSup;
{préparation du repère}
c1:=XorigEcr+CR1(numRep)*uXecr;{origine du repere en coordonnees écran}
c2:=YorigEcr-CR2(numRep)*uXecr;
c3:=CR3(numRep)*uXecr;c4:=-CR4(numRep)*uXecr;{vecteur 1 en coordonnees écran}
c5:=CR5(numRep)*uXecr;c6:=-CR6(numRep)*uXecr;{vecteur 2 en coordonnees écran}
{correction des bornes pour tenir compte du repère}
if tmin<CR7(numRep) then tmin:=CR7(numRep);{CR7: xmin du repère}
if tmax>CR8(numRep) then tmax:=CR8(numRep); {CR8:xmax du repère}
HS:=tmin>tmax;if HS then begin NumCauseHS:=er_BornesHorsFenetre;exit;end;
{calcul du pas ou du nombre de termes}
HS:=tmax-tmin<1E-10;
if HS then begin NumCauseHS:=er_BornesIncorrectes;exit;end;
Nmin:=1;while antecedent[Nmin]<tMin do inc(Nmin);
Nmax:=nombreDeValeursDefinies;while antecedent[Nmax]>tmax do dec(Nmax);
casPremier:=true;
if avecInterpolation and(antecedent[Nmin]>tMin+1E-6) then begin {on rajoute un point initial}
  XL:=tMin;HSlocal:=false;calculeImage(XL,0,0,HSlocal,YL);enregistre;end;
for j:=Nmin to Nmax do begin XL:=antecedent[j];YL:=image[j];enregistre;end;
if avecInterpolation and(antecedent[Nmax]<tMax-1E-6) then begin {on rajoute un point final}
  XL:=tMax;HSlocal:=false;calculeImage(XL,0,0,HSlocal,YL);enregistre;end;
dec(NbPt);HS:=NbPt=0;if HS then NumCauseHS:=er_AucunPointSurCourbe;
CR[nuCR+1]:=NbPt;
end;end;
{-----------------------------------------------------------------}
procedure construitGrapheFonctionOuSuitePredefinie(fig:PfigureGeoplan;numRep,numGraphe:byte);
var i,nu,pas,etat:byte;j,NbPt,NbPtMax:word;
		pa,c1,c2,c3,c4,c5,c6,Xdir,Ydir,XL,YL,YL2,
		Xprec,Yprec,t,tprec,tmin,tmax,cosVec:real;
		casSuite,casPremier:boolean;
		numSuiteOuFonction:byte;
		Nmin,Nmax:word;{pour les suites}
		casConstante:boolean;
	{état en entrée: 0:point précédent absent ou HS
								 1:point précédent valide mais non relié au point d'avant
								 2:point précédent lié au point d'avant
		état en sortie: 0:point HS
								 1:point valide mais non relié au point d'avant
								 2:point lié au point d'avant
	Xdir,Ydir:vecteur directeur unitaire de la dernière direction reliée
	Xprec,Yprec:dernières coordonnees calculées
	X,Y: coordonnées du nouveau point}

	procedure controleAvecMilieu;
	var X11,Y11,X21,Y21,Xmil,Ymil,Ymil2:real;HS:boolean;
	begin Xmil:=(t+tprec)/2;HS:=false;
  calculeImageFonction(fig,numSuiteOuFonction,Xmil,0,0,HS,Ymil,Ymil2);
  {le résultat de Ymil2 est inutilisé car ici les fonctions sont à valeur réelle}
  if HS then begin etat:=1;exit;end;
	X11:=Xmil-Xprec;X21:=XL-Xmil;Y11:=Ymil-Yprec;Y21:=YL-Ymil;
	if not unitariseSiPossible(X11,Y11) or not unitariseSiPossible(X21,Y21) then
		begin etat:=2;Xdir:=X21;Ydir:=Y21;exit;end;
	if presqueMemeDirection(X11,Y11,X21,Y21) then begin etat:=2;
		Xdir:=X21;Ydir:=Y21;end else etat:=1;end;
	{---------------------------------------}
	procedure traiteExpression;
	var Xdir2,Ydir2:real;HS:boolean;
	begin XL:=t;if casSuite then XL:=round(XL);HS:=false;
  calculeImageFonction(fig,numSuiteOuFonction,XL,0,0,HS,YL,YL2);
  if HS then begin etat:=0;exit;end;
	if etat=0 then begin etat:=1;exit;end;
	if casSuite then exit;
	if etat=1 then begin controleAvecMilieu;exit;end;
	Xdir2:=Xdir;Ydir2:=Ydir;Xdir:=XL-Xprec;Ydir:=YL-Yprec;
	if not unitariseSiPossible(Xdir,Ydir) then begin etat:=2;exit;end;
	cosVec:=cosAngleVecteurs(Xdir2,Ydir2,Xdir,Ydir);
	if cosVec>0.95 then etat:=2 else if cosVec<0.1 then etat:=1
	else controleAvecMilieu;end;
	{------------------------------------}
	procedure enregistre;
	begin with fig^,blocPC^,OC[numGraphe],PC[nuPC+NbPt-1] do begin
	setPC(c1+c3*XL+c5*YL,c2+c4*XL+c6*YL,casPremier or(etat=1));
	casPremier:=false;inc(NbPt);end;end;
	{------------------------------------}
	procedure construitPosition;
	begin traiteExpression;if etat=0 then exit;
	Xprec:=XL;Yprec:=YL;tprec:=t;enregistre;end;
	{------------------------------------}

begin with fig^,OC[numGraphe] do begin
casSuite:=code=cm_grapheSuite;Nmin:=0;Nmax:=0;pa:=0;NbPtMax:=0;
numSuiteOuFonction:=AN2(numGraphe);
if not casSuite then begin c1:=CR1(numGraphe);{futur NbPtMax}
 HS:=(c1<2)or(c1>NbPCmaxPC)or(c1<>round(c1));
 if HS then begin NumCauseHS:=er_DecoupageIncorrect;exit;end;
 NbPtMax:=round(c1);end;
NbPt:=1;etat:=0;
tmin:=CR3(numGraphe);tmax:=CR4(numGraphe);
if tmin>tmax then begin t:=tmin;tmin:=tmax;tmax:=t;end;
{préparation du repère}
c1:=XorigEcr+CR1(numRep)*uXecr;{origine du repere en coordonnees écran}
c2:=YorigEcr-CR2(numRep)*uXecr;
c3:=CR3(numRep)*uXecr;c4:=-CR4(numRep)*uXecr;{vecteur 1 en coordonnees écran}
c5:=CR5(numRep)*uXecr;c6:=-CR6(numRep)*uXecr;{vecteur 2 en coordonnees écran}
{correction des bornes pour tenir compte du repère}
if tmin<CR7(numRep) then tmin:=CR7(numRep);{CR7: xmin du repère}
if tmax>CR8(numRep) then tmax:=CR8(numRep); {CR8:xmax du repère}
HS:=tmin>tmax;if HS then begin NumCauseHS:=er_BornesHorsFenetre;exit;end;
{calcul du pas ou du nombre de termes}
if casSuite then begin if tmin<0 then tmin:=0;if tmax>30000 then tmax:=30000;
	HS:=tmin>tmax;if HS then begin NumCauseHS:=er_BornesIncorrectes;exit;end;
	Nmin:=round(tmin);if Nmin<tmin then inc(Nmin);
	Nmax:=round(tmax);if Nmax>tmax then dec(Nmax);
	HS:=Nmin>Nmax;if HS then begin NumCauseHS:=er_BornesIncorrectes;exit;end;
	if NbPCmaxPC<Nmax-Nmin+1 then {on ne peut représenter tous les termes}
		Nmax:=Nmin+NbPCmaxPC-1;
	tmin:=Nmin;pa:=1;NbPtMax:=Nmax-Nmin+1;
end else {pas suite} begin HS:=tmax-tmin<1E-10;
	if HS then begin NumCauseHS:=er_BornesIncorrectes;exit;end;
	if not casSuite then pa:=(tmax-tmin)/(NbPtMax-1);end;
{boucle}
casPremier:=true;
Xprec:=0;Yprec:=0;Xdir:=0;Ydir:=0;
for j:=1 to NbPtMax do begin t:=tmin+pa*(j-1);construitPosition;end;
dec(NbPt);HS:=NbPt=0;if HS then NumCauseHS:=er_AucunPointSurCourbe;
CR[nuCR+1]:=NbPt;
end;end;
{-----------------------------------------------------------------}
procedure calculValeurBlocCalcul(fig:PfigureGeoplan;
	blocCalcul:PblocCalcul);
begin with fig^ do with blocCalcul^ do begin if aucunCalcul then exit;
bc_HSlocal:=false;
bcc_boucleCalculExpression(bc_HSlocal);
end;end;
{-----------------------------------------------------------------}
procedure construitGraphe(fig:PfigureGeoplan;numRep,numGraphe:byte);
var i,nu,pas,etat:byte;j,NbPt,NbPtMax:word;
		numExprX,numExprY,numResX,numResY:word;
		 {numéros des expressions des coordonnées du point}
		pa,c1,c2,c3,c4,c5,c6,Xdir,Ydir,XL,YL,
		Xprec,Yprec,t,tprec,tmin,tmax,cosVec:real;
		blocCalculX,blocCalculY:PblocCalcul;
		casPolaire,casParam,casPremier:boolean;
		casConstante:boolean;
	{état en entrée: 0:point précédent absent ou HS
								 1:point précédent valide mais non relié au point d'avant
								 2:point précédent lié au point d'avant
		état en sortie: 0:point HS
								 1:point valide mais non relié au point d'avant
								 2:point lié au point d'avant
	Xdir,Ydir:vecteur directeur unitaire de la dernière direction reliée
	Xprec,Yprec:dernières coordonnees calculées
	X,Y: coordonnées du nouveau point}

	procedure calcul(tt:real;var XX,YY:real;var HS:boolean);
	begin with blocCalculY^ do begin bcc_PR[placeParam]:=tt;
		calculValeurBlocCalcul(fig,blocCalculY);
		HS:=bc_HSlocal;if HS then exit;
		if casPolaire then begin
		XX:=bcc_PR[1]*cos(tt);YY:=bcc_PR[1]*sin(tt);end
		else begin XX:=tt;YY:=bcc_PR[1];end;end;
	if casParam then with blocCalculX^ do begin bcc_PR[placeParam]:=tt;
		calculValeurBlocCalcul(fig,blocCalculX);
		HS:=bc_HSlocal;if HS then exit;
		XX:=bcc_PR[1];end;end;
	{---------------------------------}
	procedure controleAvecMilieu;
	var X11,Y11,X21,Y21,Xmil,Ymil:real;HS:boolean;
	begin calcul((t+tprec)/2,Xmil,Ymil,HS);if HS then begin etat:=1;exit;end;
	X11:=Xmil-Xprec;X21:=XL-Xmil;Y11:=Ymil-Yprec;Y21:=YL-Ymil;
	if not unitariseSiPossible(X11,Y11) or not unitariseSiPossible(X21,Y21) then
		begin etat:=2;Xdir:=X21;Ydir:=Y21;exit;end;
	if presqueMemeDirection(X11,Y11,X21,Y21) then begin etat:=2;
		Xdir:=X21;Ydir:=Y21;end else etat:=1;end;
	{---------------------------------------}
	procedure traiteExpression;
	var Xdir2,Ydir2:real;HS:boolean;
	begin calcul(t,XL,YL,HS);if HS then begin etat:=0;exit;end;
	if etat=0 then begin etat:=1;exit;end;
	if etat=1 then begin controleAvecMilieu;exit;end;
	Xdir2:=Xdir;Ydir2:=Ydir;Xdir:=XL-Xprec;Ydir:=YL-Yprec;
	if not unitariseSiPossible(Xdir,Ydir) then begin etat:=2;exit;end;
	cosVec:=cosAngleVecteurs(Xdir2,Ydir2,Xdir,Ydir);
	if cosVec>0.95 then etat:=2 else if cosVec<0.1 then etat:=1
	else controleAvecMilieu;end;
	{------------------------------------}
	procedure enregistre;
	begin with fig^,blocPC^,OC[numGraphe],PC[nuPC+NbPt-1] do begin
	setPC(c1+c3*XL+c5*YL,c2+c4*XL+c6*YL,casPremier or(etat=1));
	casPremier:=false;inc(NbPt);end;end;
	{------------------------------------}
	procedure construitPosition;
	begin traiteExpression;if etat=0 then exit;
	Xprec:=XL;Yprec:=YL;tprec:=t;enregistre;end;
	{------------------------------------}
	procedure initBlocCalcul(numRes,numExpr:word;var blocCalcul:PblocCalcul);
	var j:word;i,nu:byte;
	begin new(blocCalcul);with fig^,blocCalcul^,EX[numExpr] do begin
  bcc_initBlocCalculcommun;
	placeParam:=4;bc_HSlocal:=false;casConstante:=constante;
	if constante then begin aucunCalcul:=true;bcc_PR[1]:=CR[numRes];
		exit;end;
	{on récupère la pile des bytes dans le tableau des BC}
	j:=EXnuBC;for i:=1 to EXnoBC do begin bcc_PB[i]:=BC[j];inc(j);end;
	NbparamC:=bcc_PB[2];NbVar:=bcc_PB[3];
	if EXnoBC<NbParamC+NbVar+5 {pas de calculs: x=a ou x=t} then begin
		if NbParamC=1{x=a} then begin casconstante:=true;bcc_PR[1]:=CR1(bcc_PB[4]);
		end else begin {x=t}placeParam:=1;end;
		aucunCalcul:=true;exit;end;
	aucunCalcul:=false;
	{  préparation de la pile des réels}
	for i:=1 to EXnoCT do bcc_PR[i+12]:=CTEX[EXnuCT+i-1]; {récupère constantes}
	j:=40;{récupération des valeurs des paramètres antécédents}
	for i:=1 to NbParamC do begin
		nu:=bcc_PB[3+i]; {numéro du ième antécédent}
		if OC[nu].genre in [ge_fonction,ge_suite,ge_fonctionA2variables,ge_fonctionA3variables,
    ge_fonctionDeCdansC] then continue;
		inc(j);bcc_PR[j]:=CR1(nu);
		if OC[nu].genre in [ge_point,ge_vecteur] then begin
			inc(j);bcc_PR[j]:=CR2(nu);end; {2° coordonnée enregistrée}
		end;
	bcc_CpBinitial:=NbParamC+NbVar+4;bcc_CpBmax:=ExNoBC;
	bcc_valeurUL:=uniteDeLongueur(numGraphe);
  bccPlan_fig:=fig;
	end;end;
	{---------------------------------------------}

begin with fig^ do with OC[numGraphe] do begin
casPolaire:=code=cm_polaire;casParam:=code=cm_courbeParametree;
pa:=0;NbPtMax:=0;
numExprX:=0;numResX:=0;
c1:=CR1(numGraphe);{futur NbPtMax}
HS:=(c1<2)or(c1>NbPCmaxPC)or(c1<>round(c1));
if HS then begin NumCauseHS:=er_DecoupageIncorrect;exit;end;
NbPtMax:=round(c1);
NbPt:=1;etat:=0;
tmin:=CR3(numGraphe);tmax:=CR4(numGraphe);
if tmin>tmax then begin t:=tmin;tmin:=tmax;tmax:=t;end;
{préparation du repère}
c1:=XorigEcr+CR1(numRep)*uXecr;{origine du repere en coordonnees écran}
c2:=YorigEcr-CR2(numRep)*uXecr;
c3:=CR3(numRep)*uXecr;c4:=-CR4(numRep)*uXecr;{vecteur 1 en coordonnees écran}
c5:=CR5(numRep)*uXecr;c6:=-CR6(numRep)*uXecr;{vecteur 2 en coordonnees écran}
{correction des bornes pour tenir compte du repère}
if code=cm_grapheFonction then begin
	if tmin<CR7(numRep) then tmin:=CR7(numRep);{CR7: xmin du repère}
	if tmax>CR8(numRep) then tmax:=CR8(numRep); {CR8:xmax du repère}
	HS:=tmin>tmax;if HS then begin NumCauseHS:=er_BornesHorsFenetre;exit;end;
end;
{calcul du pas}
HS:=tmax-tmin<1E-10;
if HS then begin NumCauseHS:=er_BornesIncorrectes;exit;end;
pa:=(tmax-tmin)/(NbPtMax-1);
{numéros des expressions et valeurs si constantes}
if casParam then begin
	numExprX:=EX4(numGraphe);numExprY:=numExprX+1;{EX5}
	numResX:=nuCR+4;{CR5} numResY:=numResX+1;{CR6}
end else begin numExprY:=EX4(numGraphe);numResY:=nuCR+4;{CR5}end;
{preparation des blocCalculs et boucle}
casPremier:=true;
if casParam then initBlocCalcul(numResX,numExprX,blocCalculX);
initBlocCalcul(numResY,numExprY,blocCalculY);
Xprec:=0;Yprec:=0;Xdir:=0;Ydir:=0;
for j:=1 to NbPtMax do begin t:=tmin+pa*(j-1);construitPosition;end;
dec(NbPt);HS:=NbPt=0;if HS then NumCauseHS:=er_AucunPointSurCourbe;
CR[nuCR+1]:=NbPt;
if casParam then dispose(blocCalculX);
dispose(BlocCalculY);end;end;
{-----------------------------------------------------------------}
procedure remplitBlocPolyRegulier(fig:PfigureGeoplan;n1,n2,num,NbSom:byte);
var XC,YC,X1,Y1,XV,YV:real;cosi,sinu:extended;i:byte;
	procedure tourne(var XV,YV:real);
	var stock:real;
	begin stock:=XV*cosi-YV*sinu;YV:=XV*sinu+YV*cosi;XV:=stock;end;
begin with fig^,blocPC^ do with OC[num] do begin
XC:=CR1(n1);YC:=CR2(n1);X1:=CR1(n2);Y1:=CR2(n2);XV:=X1-XC;YV:=Y1-YC;
sincos(2*pi/NbSom,sinu,cosi);
for i:=1 to NbSom do with PC[nuPC+i-1] do begin
	Xec:=Xecra(X1);Yec:=Yecra(Y1);
	if i<NbSom then begin tourne(XV,YV);X1:=XC+XV;Y1:=YC+YV;end;end;
end;end;
{-----------------------------------------------------------------}
procedure construitArc(fig:PfigureGeoplan;num:byte);
var Xc,Yc,X,Y,R:real;n1,n2,n3:byte;
begin with fig^ do with OC[num] do begin
n1:=AN1(num);n2:=AN2(num);n3:=AN3(num);
Xc:=CR1(n3);Yc:=CR2(n3);X:=CR1(n1)-Xc;Y:=CR2(n1)-Yc;
if code=cm_ArcDefiniParCercle then  begin
	R:=CR3(n3);HS:=(abs(R)<1E-10) or not egaleVecteurLongueur(X,Y,R);
end else begin R:=hypot(X,Y);end;
if HS then begin
	if abs(R)<1E-10 then NumCauseHS:=er_cercleDeRayonNul else NumCauseHS:=er_PointNonSurCercle;
	exit;
end;
if R<1E-10 then begin CR[nuCR+3]:=0;CR[nuCR+4]:=0;exit;end;
CR[nuCR]:=Xc;CR[nuCR+1]:=Yc;CR[nuCR+2]:=R;CR[nuCR+3]:=anglePourArc(X/R,Y/R);
X:=CR1(n2)-Xc;Y:=CR2(n2)-Yc;HS:=not egaleVecteurLongueur(X,Y,R);
if HS then begin NumCauseHS:=er_PointNonSurCercle;exit;end;
CR[nuCR+4]:=anglePourArc(X/R,Y/R);
CR[nuCR+5]:=CR1(n1);CR[nuCR+6]:=CR2(n1);CR[nuCR+7]:=CR1(n2);CR[nuCR+8]:=CR2(n2);
end;end;
{-----------------------------------------------------------------}
procedure ConstruitPoint(fig:PfigureGeoplan;num:byte);
var X0,Y0,X1,Y1,X2,Y2,u,v,w,t,det,R:real;sens:integer;
		i,n1,n2,n3,n4,n5:byte;j:word;
	function scal(nu,k:byte):real;{scal(1,3): valeur de EX1 affectée dans CR3
	si c'est un scalaire et CR3,CR4 si c'est un vecteur, et dans ce cas,
	scal ne renvoie que la première coordonnée}
		begin scal:=valeurExpression(fig,num,nu,k);end;
	procedure aff(X,Y:real);            {affecte X en CR1 et Y en CR2}
		begin with fig^ do with OC[num] do begin
		CR[nuCR]:=X;CR[nuCR+1]:=Y;end;end;
begin with fig^ do with OC[num] do begin n1:=0;n2:=0;n3:=0;n4:=0;n5:=0;
j:=nuAN;i:=noAN;if i>0 then n1:=AN[j];if i>1 then n2:=AN[j+1];
if i>2 then n3:=AN[j+2];if i>3 then n4:=AN[j+3];if i>4 then n5:=AN[j+4];
case code of
{points mobiles}
	cm_PointACoordonneesEntieres{repère n1}:begin u:=CR3(num);v:=CR4(num);
		if n1=4 {oxy} then aff(u,v) else
			aff(CR1(n1)+u*CR3(n1)+v*CR5(n1),CR2(n1)+u*CR4(n1)+v*CR6(n1));
	end;
	cm_PointMobileSurSegment:begin t:=CR3(num);
    extremitesN(n1,n2,X1,Y1,X2,Y2);aff(X1+t*(X2-X1),Y1+t*(Y2-Y1));
  	end;
	cm_PointMobileSurDroite,cm_PointaAbscisseEntiere:begin
		vecteurN(n1,n2,X1,Y1);HS:=hypot(X1,Y1)<1E-10;
		if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
		t:=CR3(num);aff(CR1(n1)+t*X1,CR2(n1)+t*Y1);
	end;
	cm_PointMobileSurdemiDroite:begin vecteurN(n1,n2,X1,Y1);HS:=hypot(X1,Y1)<1E-10;
		if HS then begin NumCauseHS:=er_demiDroiteInvalide;exit;end;
		t:=CR3(num);aff(CR1(n1)+t*X1,CR2(n1)+t*Y1);
	end;
	cm_PointMobileSurCercle:{cercle n1, paramètre CR3 radians}begin
		t:=CR3(num);R:=CR3(n1);aff(CR1(n1)+R*cos(t),CR2(n1)+R*sin(t));
	end;
	cm_PointMobileSurArc:{pt/arc n1 extrémités stockées en degrés}begin
		X1:=CR4(n1);X2:=CR5(n1);if X2<X1 then X2:=X2+360;
		t:=(X1+(X2-X1)*CR3(num))*pi/180;
		aff(CR1(n1)+CR3(n1)*cos(t),CR2(n1)+CR3(n1)*sin(t));
	end;
	cm_PointDansCadre:{cadre n1, paramètres relatifs en CR3,CR4}begin
		X1:=CR1(n1);Y1:=CR2(n1);
		aff(X1+(CR3(n1)-X1)*CR3(num),Y1+(CR4(n1)-Y1)*CR4(num));
	end;
{points repérés}
	cm_PointRepereSurCercle:{cerc n1, angle E1,CR3/ox}begin
		R:=CR3(n1);t:=scal(1,3);if HS then exit;
		if enDegres then t:=t*pi/180;{conversion en radians}
		aff(CR1(n1)+R*cos(t),CR2(n1)+R*sin(t));end;
	cm_PointRepereSurDroite:begin t:=scal(1,3);if HS then exit;
		vecteurN(n1,n2,X1,Y1);HS:=hypot(X1,Y1)<1E-10;if HS then begin NumCauseHS:=er_droiteInvalide;;exit;end;
		aff(CR1(n1)+t*X1,CR2(n1)+t*Y1);end;
	cm_PointRepereDansPlan{coord(E1/CR3;E2/CR4) repère n1}:begin
		u:=scal(1,3);if HS then exit;v:=scal(2,4);if HS then exit;
		if n1=4 {oxy} then aff(u,v) else
		aff(CR1(n1)+u*CR3(n1)+v*CR5(n1),CR2(n1)+u*CR4(n1)+v*CR6(n1));end;
{intersections}
	cm_Interdroites:begin vecteurU(n1,n2,X1,Y1,HS);if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
		vecteurU(n3,n4,X2,Y2,HS);if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
		interDroitesPV(CR1(n1),CR2(n1),X1,Y1,CR1(n3),CR2(n3),X2,Y2,X0,Y0,HS);
		if HS then numCauseHS:=er_ActDroitesNonSecantes else aff(X0,Y0);end;
	cm_InterDC2pts:{interDr(n1,n2)Ce(n3)}begin
		if sensPositif then sens:=1 else sens:=-1;
		vecteurU(n1,n2,X1,Y1,HS);if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
		interDroiteCerclePV(CR1(n1),CR2(n1),X1,Y1,CR1(n3),CR2(n3),CR3(n3),sens,
												 CR[nuCR],CR[nuCR+1],HS);
		if HS then NumCauseHS:=er_ActDroiteCercleNonSecants;
		end;
	cm_InterCC2pts,cm_InterCC1pt:interCercles(fig,n1,n2,num);
	cm_InterDC1pt:{Dr(n1,n2) Ce(n3) n4 connu} begin
		vecteurU(n1,n2,X1,Y1,HS);if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
		vecteurN(n3,n4,X2,Y2);if X1*X2+Y1*Y2<0 then sens:=1 else sens:=-1;
		HS:=not(pointSurDroite(fig,n4,n1,n2)and pointSurCercle(fig,n4,n3));
		if HS then begin NumCauseHS:=er_PremierPoint;exit;end;
		interDroiteCerclePV(CR1(n1),CR2(n1),X1,Y1,CR1(n3),CR2(n3),CR3(n3),
				 sens,CR[nuCR],CR[nuCR+1],HS);
		if HS then numCauseHS:=er_ActDroiteCercleNonSecants;
	end;
{milieu}
	cm_Milieu:milieu(fig,n1,n2,CR[nuCR],CR[nuCR+1]);
{barycentre}
	cm_barycentre:begin X1:=0;Y1:=0;t:=0;
		for i:=1 to NoAN do begin u:=scal(i,i+2);
			if HS then exit;
			t:=t+u;n1:=AN[nuAN+i-1];X1:=X1+u*CR1(n1);Y1:=Y1+u*CR2(n1);end;
		HS:=abs(t)<1E-10;if HS then begin numCauseHS:=er_BarycentreInexistant;exit;end;
		aff(X1/t,Y1/t);end;
{point placé par distance sur demi-droite}
	cm_PointRepereSurDemiDroite:{sur [n1n2) ou ox ou oy, à E1/CR3 de n1} begin
		t:=scal(1,3);if HS then exit;
		HS:=t<0;if HS then begin NumCauseHS:=er_ActDistanceNegative;exit;end;
		vecteurU(n1,n2,X1,Y1,HS);if HS then begin NumCauseHS:=er_demiDroiteInvalide;exit;end;
		t:=t*uniteDeLongueur(num);aff(CR1(n1)+t*X1,CR2(n1)+t*Y1);end;

{centres}
	cm_CentreDeGravite:begin HS:=pointsAlignes(fig,n1,n2,n3);
		if HS then begin NumCauseHS:=er_pointsAlignes;exit;end;
		bary3N(fig,n1,n2,n3,num,1,1,1);end;
	cm_CentreCercleInscrit:begin HS:=pointsAlignes(fig,n1,n2,n3);
		if HS then begin NumCauseHS:=er_pointsAlignes;exit;end;
		bary3N(fig,n1,n2,n3,num,normeN(n2,n3),normeN(n1,n3),normeN(n1,n2));end;
	cm_CentreCercleCirconscrit:begin
		centreCercleCirconscritXY(fig,n1,n2,n3,CR[nuCR],CR[nuCR+1],HS);
		if HS then numCauseHS:=er_PointsAlignes;
	end;
	cm_Orthocentre:begin vecteurU(n2,n3,X1,Y1,HS);
		if HS then begin NumCauseHS:=er_pointsAlignes;exit;end;
		vecteurU(n1,n3,X2,Y2,HS);if HS then begin NumCauseHS:=er_PointsAlignes;exit;end;
		interDroitesPV(CR1(n1),CR2(n1),Y1,-X1,CR1(n2),CR2(n2),-Y2,X2,CR[nuCR],CR[nuCR+1],HS);
		if HS then numCauseHS:=er_PointsAlignes;
	end;
	cm_CentreCerclePredefini:aff(CR1(n1),CR2(n1));

{images: n1 est toujours le numéro de l'antécédent}
	cm_ParPredefinie:{n2}appliqueANumCR1CR2(fig,CR1(n1),CR2(n1),n2,num);
	cm_ParTranslation:begin scal(1,3);if HS then exit;
		aff(CR1(n1)+CR3(num),CR2(n1)+CR4(num));end;
	cm_parTranslationPointImage:{Tn2n3(n1)}bary3N(fig,n1,n2,n3,num,1,-1,1);
	cm_ParSymetrieCentrale:{centre n2}bary2N(fig,n1,n2,num,-1,2);
	cm_ParSymetrieAxiale:{axe n2n3}begin vecteurU(n2,n3,X1,Y1,HS);
		if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
		symetrieAxialePV(CR1(n2),CR2(n2),X1,Y1,CR1(n1),CR2(n1),CR[nuCR],CR[nuCR+1]);end;
	cm_ParProjection:{proj.orthog. /(n2n3)}begin
		vecteurU(n2,n3,X1,Y1,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		projectionOrthogonalePV(CR1(n2),CR2(n2),X1,Y1,CR1(n1),CR2(n1),CR[nuCR],CR[nuCR+1]);end;
	cm_ParHomRapport:{hom(n2,E1/CR3)}begin
		R:=scal(1,3);if HS then exit;
		HS:=abs(R)<1E-10;if HS then begin NumCauseHS:=er_RapportHomothetieNonNul;exit;end;
		bary2N(fig,n1,n2,num,R,1-R);end;
	cm_ParHomImage:{homothetie de centre n2 telle que n3 donne n4}begin
		vecteurN(n2,n3,X1,Y1);HS:=hypot(X1,Y1)<1E-10;
		if HS then begin NumCauseHS:=er_RapportHomothetieNonDefini;exit;end;
		vecteurN(n2,n4,X2,Y2);HS:=hypot(X2,Y2)<1E-10;
		if HS then begin NumCauseHS:=er_RapportHomothetieNonDefini;exit;end;
		HS:=not colineaires(X1,Y1,X2,Y2);if HS then begin NumCauseHS:=er_PointsNonAlignes;exit;end;
		if abs(X1)>abs(Y1) then t:=X2/X1 else t:=Y2/Y1;
		if (abs(t)>1E10) then begin HS:=true;numCauseHS:=er_RapportHomothetieHorsLimites;exit;end;
		if (abs(t)<1E-10) then begin HS:=true;numCauseHS:=er_RapportHomothetieNonNul;exit;end;
		bary2N(fig,n1,n2,num,t,1-t);
	end;
  cm_ParProjectionSurDroiteParallelementADroite:{sur droite n2n3 parallèlement à droite n4n5}
    begin
     vecteurU(n4,n5,X1,Y1,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		 vecteurU(n2,n3,X2,Y2,HS);if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
		 interDroitesPV(CR1(n1),CR2(n1),X1,Y1,CR1(n2),CR2(n2),X2,Y2,X0,Y0,HS);
		if HS then numCauseHS:=er_ActDroitesNonSecantes else aff(X0,Y0);
    end;
	cm_ParRotAngleNum:{rot(n2,E1/CR3)}begin
		t:=scal(1,3);if HS then exit;
		if enDegres then t:=t*pi/180;
		rotationCS(fig,n2,n1,num,cos(t),sin(t));end;
	cm_ParRotAngle3pt:{rotation(n2,(n3n4,n3n5))}begin
		vecteurU(n3,n4,X1,Y1,HS);if HS then begin NumCauseHS:=er_AngleRotationNonDefini;exit;end;
		vecteurU(n3,n5,X2,Y2,HS);if HS then begin NumCauseHS:=er_AngleRotationNonDefini;exit;end;
		rotationCS(fig,n2,n1,num,X1*X2+Y1*Y2,X1*Y2-X2*Y1);end;
	cm_ParSimilitudeCentreAngleRapport:{centre n2,angle E1/CR3),rapport E2/CR4)}
		begin t:=scal(1,3);if HS then exit;
		if enDegres then t:=t*pi/180;
		R:=scal(2,4);if HS then exit;
		HS:=R<1E-10;if HS then exit;
		similitudeCSR(fig,n2,n1,num,R*cos(t),R*sin(t));end;
	cm_ParSimilitudeCentrePointImage:{rotation(centre n2, n3 donne n4)}begin
		vecteurN(n2,n3,X1,Y1);vecteurN(n2,n4,X2,Y2);
		t:=sqr(X1)+sqr(Y1);HS:=t<1E-10;
		if HS then begin NumCauseHS:=er_AngleSimilitudeNondefini;exit;end;
		HS:=(sqr(X2)+sqr(Y2)<1E-10);if HS then begin NumCauseHS:=er_AngleSimilitudeNondefini;exit;end;
		similitudeCSR(fig,n2,n1,num,(X1*X2+Y1*Y2)/t,(X1*Y2-X2*Y1)/t);end;
end;{of case}
if libre and not HS then scal(NoEX,NoCR);
	{mise à jour du pas: dernière EX dans dernier CR}
end;end;
{-----------------------------------------------------------------}
procedure CalculeHS(fig:PfigureGeoplan;num:byte);
var i,NbAnte:byte;listeAnte:array40byte;ensAnteHorsExpression:byteSet;
begin with fig^ do with OC[num] do begin
if code in enscmObjetsDonnes then begin HS:=true;exit;end;
if (blocImportFig<>nil)and(code=cm_variableReelleLibre)
	and(num in blocImportFig^.ensembleDesVariablesModifiees) then exit;
HS:=false;
{provisoireif numacro<>0 then begin HS:=true;exit;end;}
if code in [cm_comTrace,cm_comTraceAlaDemande] then exit;
ListeAntecedents(fig,num,NbAnte,listeAnte);
{cas particulier: commande de tableau de valeurs:
les variables à afficher peuvent être HS pour la valeur actuelle du pilote,
mais ne le seront peut-être pas pour toutes les valeurs du tableau}
if code=cm_comTableauDeValeurs then begin ensAnteHorsExpression:=[];
  for i:=1 to NbAnte do include(ensAnteHorsExpression,AN[nuAN+i-1]);
	for i:=1 to NbAnte do HS:=HS or (not (listeAnte[i] in ensAnteHorsExpression) and OC[listeAnte[i]].HS);
  end
else for i:=1 to NbAnte do HS:=HS or OC[listeAnte[i]].HS;
if HS and(code=cm_CourbeLieu)and(nuModele=0)and OC[AN1(num)].HS then HS:=false;
if HS then NumCauseHS:=er_antecedentInvalide;
end;end;
{-----------------------------------------------------------------}
procedure ConstruitNonLieu(fig:PfigureGeoplan;num:byte);
var X1,Y1,X2,Y2,u,v,t,det:real;sens:integer;
		i,n1,n2,n3,n4,n5:byte;j:word;
	function scal(nu,k:byte):real;{scal(1,3): valeur de E1 affectée dans CR3
	si c'est un scalaire et CR3,CR4 si c'est un vecteur, et dans ce cas,
	scal ne renvoie que la première coordonnée}
		begin scal:=valeurExpression(fig,num,nu,k);end;
	procedure aff(k:byte;X:real);            {affecte X en CRk}
		begin with fig^ do CR[OC[num].nuCR+k-1]:=X;end;
begin with fig^ do with OC[num] do begin
n1:=0;n2:=0;n3:=0;n4:=0;n5:=0;
calculeHS(fig,num);if HS then exit;
if code in ensCmMenuPoints then begin construitPoint(fig,num);exit;end;
j:=nuAN;i:=noAN;if i>0 then n1:=AN[j];if i>1 then n2:=AN[j+1];
if i>2 then n3:=AN[j+2];if i>3 then n4:=AN[j+3];if i>4 then n5:=AN[j+4];
case code of
{droites demi-droites}
  cm_Segments,cm_segmentNomme:begin aff(1,CR1(n1));aff(2,CR2(n1));
    aff(3,CR1(n2));aff(4,CR2(n2));end;
	cm_Droites2pts,cm_DroiteNommeeDeuxPoints:begin aff(1,CR1(n1));aff(2,CR2(n1));
		vecteurU(n1,n2,X1,Y1,HS);if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
		aff(3,X1);aff(4,Y1);end;
	cm_DemiDroites,cm_demiDroiteNommee:begin aff(1,CR1(n1));aff(2,CR2(n1));vecteurU(n1,n2,X1,Y1,HS);
	if HS then begin NumCauseHS:=er_demiDroiteInvalide;exit;end;
		aff(3,X1);aff(4,Y1);end;
	cm_Parallele:{parallele à n1n2 passant par n3}
		 begin aff(1,CR1(n3));aff(2,CR2(n3));
		 vecteurU(n1,n2,X1,Y1,HS);if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
		 aff(3,X1);aff(4,Y1);end;
	cm_Perpendiculaire:{perpendiculaire à n1n2 passant par n3}
		begin aff(1,CR1(n3));aff(2,CR2(n3));vecteurU(n1,n2,X1,Y1,HS);
		if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
		aff(3,-Y1);aff(4,X1);end;
	cm_DroitePtCoef:{repère n1, passant par n2, coefDir en E1/CR5}begin
		X1:=1;Y1:=scal(1,5);if HS then exit;
		aff(1,CR1(n2));aff(2,CR2(n2));
		if n1=4 {oxy} then begin X2:=X1;Y2:=Y1;end
		else begin X2:=X1*CR3(n1)+Y1*CR5(n1);Y2:=X1*CR4(n1)+Y1*CR6(n1);end;
		unitarise(X2,Y2);aff(3,X2);aff(4,Y2);end;
	cm_Bissectrice:{sommet n2}begin vecteurU(n2,n1,X1,Y1,HS);
		if HS then begin NumCauseHS:=er_ActAngleNonDefini;exit;end;
		vecteurU(n2,n3,X2,Y2,HS);
		if HS then begin NumCauseHS:=er_ActAngleNonDefini;exit;end;
		u:=X1+X2;v:=Y1+Y2;
		if not unitariseSiPossible(u,v) then begin u:=Y1;v:=-X1;{angle plat}end;
		aff(1,CR1(n2));aff(2,CR2(n2));aff(3,u);aff(4,v);end;
	cm_DroiteEquation:
		{repere n1, équation complète en E1, A+C en E2/CR5, B+C en E3/CR6,
		C en E4,CR7}
		begin u:=scal(2,5);if HS then exit;	v:=scal(3,6);if HS then exit;
		t:=scal(4,7);if HS then exit;u:=u-t;v:=v-t;t:=-t;{on se ramène à uX+vY=t}
		HS:=(abs(u)<1E-10)and(abs(v)<1E-10);if HS then begin NumCauseHS:=er_ActAetBtousDeuxNuls;exit;end;
		X1:=CR3(n1);Y1:=CR4(n1);X2:=CR5(n1);Y2:=CR6(n1);
		if abs(u)>abs(v) then begin aff(1,CR1(n1)+X1*t/u);aff(2,CR2(n1)+Y1*t/u);
				 {pt(t/u,0) ou (O,t/v) selon les cas, /n1}
			end else begin aff(1,CR1(n1)+X2*t/v);aff(2,CR2(n1)+Y2*t/v);end;
		X2:=v*X1-u*X2;Y2:=v*Y1-u*Y2;{vecteur directeur (v,-u)/n1}
		unitarise(X2,Y2);aff(3,X2);aff(4,Y2);end;
	cm_Mediatrice:begin milieu(fig,n1,n2,CR[nuCR],CR[nuCR+1]);
			vecteurU(n1,n2,X1,Y1,HS);if HS then begin numCauseHS:=er_pointsConfondus;exit;end;
			aff(3,-Y1);aff(4,X1);end;
	cm_DroiteImage:{image de (n1n2) par n3}begin
		appliqueANumCR1CR2(fig,CR1(n1),CR2(n1),n3,num);
		vecteurU(n1,n2,X1,Y1,HS);if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
		X2:=X1*CR1(n3)+Y1*CR2(n3);Y2:=X1*CR4(n3)+Y1*CR5(n3);
		HS:=not unitariseSiPossible(X2,Y2);{le vecteur image du vecteur directeur est nul
					précaution supplémentaire car en principe ça ne doit pas arriver...}
		aff(3,X2);aff(4,Y2);end;
	cm_DroiteAvecRepere:begin aff(1,CR1(n1));aff(2,CR2(n1));{origine n1}
		scal(1,5);{vecteur unité en E1/ CR5,CR6}if HS then exit;
		X1:=CR5(num);Y1:=CR6(num);t:=hypot(X1,Y1);HS:=t<1E-10;
		if HS then begin NumCauseHS:=er_VecteurDuRepereNul;exit;end;
		aff(3,X1/t);aff(4,Y1/t);
		{vecteur unitaire/oxy en CR3 CR4}
		scal(2,7);{pas de graduation en E2/ CR7}if HS then exit;
	end;
{polygone}
	cm_PolygoneParSommets:with blocPC^ do for i:=1 to NoAN do with PC[nuPC+i-1] do begin
		n5:=AN[nuAN+i-1];xec:=Xecra(CR1(n5));yec:=Yecra(CR2(n5));end;
	cm_PolygoneRegulier:{centre n1 passant par n2, E1/CR1 sommets}begin
		t:=scal(1,1);if HS then exit;
		HS:=(t<3)or(t>noPC)or(t<>round(t));if HS then begin NumCauseHS:=er_ActNombreDeSommetsIncorrect;exit;end;
		aff(1,t);remplitBlocPolyRegulier(fig,n1,n2,num,round(t));end;
{demi-plans}
	cm_DemiPlanInequation:{repere n1,équation complète en E1, A+C en E2/CR5,
		 B+C en E3/CR6, C en E4,CR7}
		begin u:=scal(2,5);if HS then exit;v:=scal(3,6);if HS then exit;
		t:=scal(4,7);if HS then exit;u:=u-t;v:=v-t;t:=-t;{on se ramène à uX+vY=t}
		HS:=(abs(u)<1E-10)and(abs(v)<1E-10);if HS then begin NumCauseHS:=er_ActAetBtousDeuxNuls;exit;end;
		X1:=CR3(n1);Y1:=CR4(n1);X2:=CR5(n1);Y2:=CR6(n1);
		if abs(u)>abs(v) then begin aff(1,CR1(n1)+X1*t/u);aff(2,CR2(n1)+Y1*t/u);
				 {pt(t/u,0) ou (O,t/v) selon les cas, /n1}
			end else begin aff(1,CR1(n1)+X2*t/v);aff(2,CR2(n1)+Y2*t/v);end;
		X2:=v*X1-u*X2;Y2:=v*Y1-u*Y2;{vecteur directeur (v,-u)/n1}
		if not sensPositif then begin X2:=-X2;Y2:=-Y2;end;
		{on se ramène à ux+vy>t avec CR3=v et CR4=-u}
		unitarise(X2,Y2);aff(3,X2);aff(4,Y2);end;
	cm_demiPlanDroitePoint:{ouvert, limité par n1n2 et contenant n3}
		begin vecteurU(n1,n2,X1,Y1,HS);if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
		HS:=PointSurDroite(fig,n3,n1,n2);if HS then begin NumCauseHS:=er_PointActuellementSurDroite;exit;end;
		vecteurN(n1,n3,X2,Y2);
		if X1*Y2-X2*Y1<0 then begin X1:=-X1;Y1:=-Y1;end;
		aff(3,X1);aff(4,Y1);aff(1,CR1(n1));aff(2,CR2(n1));end;
{cadre,rectangle}
	cm_Cadre,cm_RectDiagonale:{diagonale n1n2}begin
    extremitesN(n1,n2,X1,Y1,X2,Y2);
		if X1>X2 then begin t:=X1;X1:=X2;X2:=t;end;
		if Y1>Y2 then begin t:=Y1;Y1:=Y2;Y2:=t;end;
		aff(1,X1);aff(2,Y1);aff(3,X2);aff(4,Y2);end;
	cm_RectNumerique:{repere n1, gauche E1/CR5, bas E2/CR6,
	largeur E3/CR7, hauteur E4/CR8}begin
		HS:=(n1<>4)and(CR4(n1)<>0)or(CR5(n1)<>0);
		if HS then begin NumCauseHS:=er_AxesRepereNonConforme;exit;end;
		{le repère doit avoir des axes parallèles aux bords de l'écran}
		X1:=scal(1,5);if HS then exit;Y1:=scal(2,6);if HS then exit;
		X2:=scal(3,7);if HS then exit;Y2:=scal(4,8);if HS then exit;
		HS:=(X2<0)or(Y2<0);if HS then begin NumCauseHS:=er_HauteurLargeurPositives;exit;end;
		u:=CR3(n1);v:=CR6(n1);X1:=CR1(n1)+X1*u;Y1:=CR2(n1)+Y1*v;
		aff(1,X1);aff(2,Y1);aff(3,X1+X2*u);aff(4,Y1+Y2*v);end;

{repère: origine en (CR1,CR2), premier vecteur de base en (CR3,CR4),
	deuxième vecteur de base en (CR5,CR6), Xmin en CR7, Xmax en CR8,
	Ymin en CR9, Ymax en CR10, pas de graduation en CR11, CR12 }
	cm_Repere:{origine n1, vecteur 1 en E1/CR3,CR4, vecteur 2 en E2/CR5,CR6,
		pas de graduation horizontal en E3/CR11, vertical en E4/CR12}begin
		scal(1,3);if HS then exit;scal(2,5);if HS then exit;
		HS:=colineaires(CR3(num),CR4(num),CR5(num),CR6(num));
		if HS then begin NumCauseHS:=er_VecteursColineaires;exit;end;
    X1:=CR3(num);Y1:=CR4(num);X2:=CR5(num);Y2:=CR6(num);
		u:=hypot(X1,Y1);X1:=X1/u;Y1:=Y1/u;
		u:=hypot(X2,Y2);X2:=X2/u;Y2:=Y2/u;
		HS:=abs(X1*X2+Y1*Y2)>0.9995;
		if HS then begin NumCauseHS:=er_VecteursColineaires;exit;end;
		scal(3,11);if HS then exit;scal(4,12);if HS then exit;
		aff(1,CR1(n1));aff(2,CR2(n1));{coordonnées de l'origine n1}
		calculeXYminMaxRepere(fig,num);end;

{pour toutes courbes:NbPtMax en E3/CR1,
	{sauf pour graphe d'une suite pour lequel CR1 sera inutilisé et mis à 0
	NbPt effectif en CR2, repère n1,
	bornes en E1/CR3, E2,CR4
 pour cm_courbeGraphe,cm_grapheSuite: fonction ou suite n2
 pour cm_Polaire,cm_grapheFonction,cm_CourbeParametree:calcul 1 en E4/CR5
 pour cm_CourbeParametree:calcul 2 en E5/CR6}
	cm_CourbeGraphe,cm_grapheSuite:
		begin if (not GD.Adessiner) then exit;
		if code<>cm_grapheSuite then scal(3,1);if HS then exit;scal(2,4);if HS then exit;
		scal(1,3);if HS then exit;
    if OC[n2].code=cm_fonctionDefinieParValeurs then construitGrapheFonctionDefinieParValeurs(fig,n1,num)
     else construitGrapheFonctionOuSuitePredefinie(fig,n1,num);end;
  cm_Polaire,cm_grapheFonction,cm_CourbeParametree:
		begin if (not GD.Adessiner) then exit;
		if code<>cm_grapheSuite then scal(3,1);if HS then exit;scal(2,4);if HS then exit;
		scal(1,3);if HS then exit;construitGraphe(fig,n1,num);end;

{arc centre en CR1,CR2, rayon en CR3, angles en CR4,CR5 en degrés,
coordonnées de l'origine en CR6,CR7 et de l'extrémité en CR8 CR9}
        cm_DemiCercle:{diamètre[n1,n2]}begin vecteurN(n2,n1,X1,Y1);
		t:=hypot(X1,Y1);{diamètre} aff(3,t/2);
		aff(1,(CR1(n1)+CR1(n2))/2);aff(2,(CR2(n1)+CR2(n2))/2);
		if t<1E-10 then begin aff(4,0);aff(5,0);end
		else begin t:=anglePourArc(X1/t,Y1/t);aff(4,t);
		t:=t+180;if t>=360 then t:=t-360;aff(5,t);
		aff(6,CR1(n1));aff(7,CR2(n1));aff(8,CR1(n2));aff(9,CR2(n2));end;end;
	cm_ArcDefiniParCercle,cm_ArcDefiniParCentre:
		{arc n1n2 sur cercle n3 ou de centre n3}construitArc(fig,num);

{cercle centre en CR1,CR2, rayon en CR3}
	cm_CerCentrePoint:{centre n1, point n2}begin vecteurN(n1,n2,X1,Y1);
		aff(1,CR1(n1));aff(2,CR2(n1));aff(3,hypot(X1,Y1));end;
	cm_CerCirconscrit:{n1n2n3} begin
		centreCercleCirconscritXY(fig,n1,n2,n3,X1,Y1,HS);
		if HS then begin NumCauseHS:=er_PointsAlignes;exit;end;
		aff(1,X1);aff(2,Y1);aff(3,hypot(CR1(n1)-X1,CR2(n1)-Y1));
	end;
	cm_CerInscrit:{n1n2n3} begin HS:=pointsAlignes(fig,n1,n2,n3);
		if HS then begin NumCauseHS:=er_PointsAlignes;exit;end;
		vecteurU(n2,n3,X1,Y1,HS);
		bary3N(fig,n1,n2,n3,num,normeN(n2,n3),normeN(n1,n3),normeN(n1,n2));
		aff(3,distPtDrPV(CR[nuCR],CR[nuCR+1],CR1(n2),CR2(n2),X1,Y1));end;
	cm_CerCentreTangente:{centre n1, tangente (n2n3)} begin
			X1:=CR1(n1);Y1:=CR2(n1);aff(1,X1);aff(2,Y1);
			vecteurU(n2,n3,X2,Y2,HS);if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
			aff(3,distPtDrPV(X1,Y1,CR1(n2),CR2(n2),X2,Y2));end;
	cm_CerDiametre:{diametre [n1n2]}begin milieu(fig,n1,n2,CR[nuCR],CR[nuCR+1]);
		aff(3,normeN(n1,n2)/2);end;
	cm_CerCentreRayon:{centre n1, rayon E1/CR4}begin
		t:=scal(1,4);if HS then exit;
		HS:=t<0;if HS then begin NumCauseHS:=er_RayonPositif;exit;end;
		aff(1,CR1(n1));aff(2,CR2(n1));aff(3,t*uniteDeLongueur(num));end;
	cm_CerImage:{n2(n1)}begin appliqueANumCR1CR2(fig,CR1(n1),CR2(n1),n2,num);
		aff(3,hypot(CR1(n2),CR4(n2))*CR3(n1));end;

	cm_CalculVectoriel:scal(1,1);{vecteur E1 en CR1,CR2}
	cm_VecteurRepere:{repère n1 coordonnees en E1/CR3 et E2/CR4}begin
		u:=scal(1,3);if HS then exit;
		v:=scal(2,4);if HS then exit;
		if n1=4 {oxy} then begin aff(1,u);aff(2,v);end
		else begin aff(1,u*CR3(n1)+v*CR5(n1));
			aff(2,u*CR4(n1)+v*CR6(n1));end;end;
	cm_UniteDeLongueur:begin scal(1,2);if HS then exit;
		t:=hypot(CR2(num),CR3(num));HS:=t<1E-10;
		if HS then begin NumCauseHS:=er_UniteDeLongueurNonNul;exit;end;
		aff(1,t);
	end;

{scalaires valeur en CR1}
	cm_CalculAlgebrique:{E1/CR1}scal(1,1);
	cm_VariableEntiere:{abscisse CR4 sur [E1/CR2,E2/CR3]}
		begin X1:=scal(1,2);if HS then exit;X2:=scal(2,3);if HS then exit;
		 Y1:=X1;Y2:=X2;if X1>X2 then begin Y1:=X2;Y2:=X1;end;{Y1: min Y2: max}
		 {La nécessité d'arrondir le résultat peut provoquer la sortie de
		 l'intervalle, il faut donc une étude minutieuse du problème}
		 HS:=(Y1<-1E9)or(Y2>1E9);if HS then begin NumCauseHS:=er_BornesIncorrectes;exit;end;
		 u:=X2-X1;v:=X1+CR4(num)*u;
		 HS:=(abs(v)>3E4);if HS then begin NumCauseHS:=er_ValeurHorsLimites;exit;end;
		 v:=round(v);if v<Y1 then v:=v+1;if v>Y2 then v:=v-1;
		 HS:=(v<Y1)or(v>Y2);if HS then begin NumCauseHS:=er_ValeurHorsLimites;exit;end;
		 aff(1,v);if u<>0 then aff(4,(v-X1)/u);
	end;
	cm_VariableReelle:{abscisse CR4 sur [E1/CR2,E2/CR3]}begin
		X1:=scal(1,2);if HS then exit;X2:=scal(2,3);if HS then exit;
		aff(1,X1+CR4(num)*(X2-X1));end;
	cm_CalLongueurSegment,cm_CalRayonCercle,cm_CalAireTriangle,cm_CalCoefficientDirecteur,
		cm_CalDistancePointDroite,cm_CalProduitScalaire,cm_CalAbscissePointSurDroite,
		cm_CalAngleGeometrique,cm_CalAngleVecteurs,cm_CalAbscissePointDansPlan,
		cm_CalOrdonneePointDansPlan,cm_CalAbscisseVecteur,cm_CalOrdonneeVecteur:
		executeCalcul(fig,num);
  cm_indicePremierNul:begin calculIndicePremierNul(fig,n1,HS,sens);{ici sens=nPremier}
    if HS then numCauseHS:=er_indicePremierNulInvalide;
    if not HS then aff(1,sens);end;

cm_fonctionNumerique,cm_fonctionExpression2var,cm_fonctionExpression3var:
	construitFonctionParExpression(fig,num);
	{suites premier indice en E1,CR1, expression/valeur de Un en E2,CR2;
	 (E2 fait l'objet d'une analyse très particulière au terme de laquelle
	 U(n)=3n+2U(n-1)-U(n-2) devient 3A+2B-C et réciproquement)
	 Pour les suites récurrentes:
	 CR3 contient l'indice du premier terme calculé HS (0 si aucun)
	 CR4 contient l'indice du dernier terme calculé (0 si aucun)
	 CR5 contient la valeur du dernier terme calculé
	 E3,CR6 sont l'expression/la valeur du premier terme
	 Pour une récurrence d'ordre 2:
	 E4/CR7 sont l'expression/la valeur du deuxième terme
	 CR8 contient la valeur de l'avant dernier terme calculé}
	cm_suitenonRecurrente:begin X1:=scal(1,1);if HS then exit;
		HS:=(X1<0)or(X1>30000)or(X1<>round(X1));
    if HS then begin NumCauseHS:=er_IndicePremierTermeIncorrect;exit;end;
    construitFonctionSuiteNonRecurrente(fig,num);
		end;
	cm_suiteRecurrenteDordre1:begin X1:=scal(1,1);if HS then exit;
		HS:=(X1<0)or(X1>30000)or(X1<>round(X1));if HS then begin NumCauseHS:=er_IndicePremierTermeIncorrect;exit;end;
		scal(3,6);{premier terme}if HS then exit;
		CR[nuCR+3]:=CR[nuCR];{CR4 indice du dernier calculé := indice initial}
		CR[nuCR+4]:=CR[nuCR+5];{CR5 dernier calculé := CR6 premier terme}
		CR[nuCR+2]:=0;{CR3=0 car pas de terme HS}
    construitFonctionSuiteRecurrente(fig,num);
		end;
	cm_suiteRecurrenteDordre2:begin X1:=scal(1,1);if HS then exit;
		HS:=(X1<0)or(X1>30000)or(X1<>round(X1));if HS then begin NumCauseHS:=er_IndicePremierTermeIncorrect;exit;end;
		scal(3,6);{premier terme}if HS then exit;scal(4,7);{deuxième  terme}if HS then exit;
		CR[nuCR+3]:=CR[nuCR]+1;{CR4 indice du dernier calculé:=indice initial+1}
		CR[nuCR+4]:=CR[nuCR+6];{CR5 dernier calculé := CR7 deuxième terme}
		CR[nuCR+2]:=0;{CR3=0 car pas de terme HS}
		CR[nuCR+7]:=CR[nuCR+5];{CR8 avant-dernier calculé := CR6 premier terme}
    construitFonctionSuiteRecurrente(fig,num);
		end;
{transformations: X'= CR1*X +CR2*Y +CR3 et Y'= CR4*X +CR5*Y +CR6}
	cm_Translation:{vecteur E1/CR3,CR6}begin scal(1,3);if HS then exit;
	{scal envoie la 2° coordonnée en CR4 au lieu de CR6, il faut corriger}
	 aff(6,CR[nuCR+3]);aff(4,0);end;
	cm_translationPointImage:begin vecteurN(n1,n2,X1,Y1);aff(3,X1);aff(6,Y1);end;
	cm_Composee:{n2 o n1}begin X2:=CR1(n2);Y2:=CR2(n2);
		aff(1,CR1(n1)*X2+CR4(n1)*Y2);aff(2,CR2(n1)*X2+CR5(n1)*Y2);
		aff(3,CR3(n1)*X2+CR6(n1)*Y2+CR3(n2));X2:=CR4(n2);Y2:=CR5(n2);
		aff(4,CR1(n1)*X2+CR4(n1)*Y2);aff(5,CR2(n1)*X2+CR5(n1)*Y2);
		aff(6,CR3(n1)*X2+CR6(n1)*Y2+CR6(n2));end;
	cm_SymetrieCentrale:{/n1}begin aff(3,2*CR1(n1));aff(6,2*CR2(n1));end;
	cm_SymetrieAxiale:{/(n1n2)}begin
		 vecteurU(n1,n2,X1,Y1,HS);if HS then begin NumCauseHS:=er_droiteInvalide;exit;end;
		 defAnalSymPV(fig,CR1(n1),CR2(n1),X1,Y1,num);end;
	cm_HomothetieDefinieParRapport:{centre n1 rapport E1/CR1}begin
		t:=scal(1,1);{rapport t}if HS then exit;
		HS:=abs(t)<1E-6;if HS then begin NumCauseHS:=er_RapportHomothetieNonNul;exit;end;
		u:=1-t;aff(3,u*CR1(n1));aff(6,u*CR2(n1));aff(5,t);end;
	cm_HomothetieDefinieParImage:{centre n1, n2 donne n3)}begin
		vecteurN(n1,n2,X1,Y1);HS:=(hypot(X1,Y1)<1E-10);
		if HS then begin NumCauseHS:=er_RapportHomothetieNonDefini;exit;end;
		vecteurN(n1,n3,X2,Y2);HS:=(hypot(X2,Y2)<1E-10);
		if HS then begin NumCauseHS:=er_RapportHomothetieNonDefini;exit;end;
		HS:=not colineaires(X1,Y1,X2,Y2);if HS then begin NumCauseHS:=er_PointsNonAlignes;exit;end;
		if abs(X1)>abs(Y1) then t:=X2/X1 else t:=Y2/Y1;
		if (abs(t)>1E10) then begin HS:=true;numCauseHS:=er_RapportHomothetieHorsLimites;exit;end;
		if (abs(t)<1E-10) then begin HS:=true;numCauseHS:=er_RapportHomothetieNonNul;exit;end;
		aff(1,t);aff(5,t);u:=1-t;aff(3,u*CR1(n1));aff(6,u*CR2(n1));end;
	cm_RotAngleNum:{centre n1, angle en E1/CR7}begin
		t:=scal(1,7);if HS then exit;
		defAnalRotAngle(fig,num,t);end;
	cm_RotAngle3pt:{centre n1, angle(n2n3,n2n4)}begin
		vecteurU(n2,n3,X1,Y1,HS);if HS then begin NumCauseHS:=er_AngleRotationNonDefini;exit;end;
		vecteurU(n2,n4,X2,Y2,HS);if HS then begin NumCauseHS:=er_AngleRotationNonDefini;exit;end;
		defAnalRotCS(fig,X1*X2+Y1*Y2,X1*Y2-X2*Y1,num);end;
	cm_SimilitudeCentreAngleRapport:{centre n1, angle E1/CR7, rapport E2/CR8}
		begin t:=scal(1,7);if HS then exit;u:=scal(2,8);if HS then exit;
		HS:=u<1E-10;if HS then begin NumCauseHS:=er_RapportSimilitudeNonNul;exit;end;
		if enDegres then t:=t*pi/180;
		defAnalSimCSR(fig,u*cos(t),u*sin(t),num);end;
	cm_SimilitudeCentrePointImage:{centre n1, antécédent n2, image n3}
		begin vecteurN(n1,n2,X1,Y1);t:=sqr(X1)+sqr(Y1);
		HS:=t<1E-10;if HS then begin NumCauseHS:=er_AngleSimilitudeNonDefini;exit;end;
		vecteurN(n1,n3,X2,Y2);HS:=(sqr(X2)+sqr(Y2)<1E-10);
		if HS then begin NumCauseHS:=er_AngleSimilitudeNonDefini;exit;end;
		defAnalRotCS(fig,(X1*X2+Y1*Y2)/t,(X1*Y2-X2*Y1)/t,num);end;

	{affichages: coordonnées écran en CR1,CR2; Nb décimales en E1/CR3}
	cm_F9ScalaireDejaDefini:{scalaire n1}begin t:=scal(1,3);if HS then exit;
		if t<0 then t:=0;if t>6 then t:=6;t:=round(t);aff(3,t);end;
	cm_F9CoordonneesPoint:{repere n1, point n2, coordonnees en CR4,CR5}
		begin t:=scal(1,3);if HS then exit;
		if t<0 then t:=0;if t>6 then t:=6;
		t:=round(t);aff(3,t);executeCalcul(fig,num);end;
	cm_F9equationDroite,cm_F9equationReduite:{repere n1, droite n2n3,
		A,B,C de la forme AX+BY=C enCR4,CR5,CR6 5}begin t:=scal(1,3);if HS then exit;
		if t<0 then t:=0;if t>6 then t:=6;t:=round(t);aff(3,t);
		equationDroiteABC(fig,num);end;
	cm_AffichageLongueurSegment:{segment n1n2, longueur en CR4}begin
		t:=scal(1,3);if HS then exit;if t<0 then t:=0;
		if t>6 then t:=6;t:=round(t);aff(3,t);
		aff(4,normeN(n1,n2)/uniteDeLongueur(num));end;
  cm_AffichageAireTriangle:{triangle n1n2n3, aire en CR4}begin
		t:=scal(1,3);if HS then exit;if t<0 then t:=0;
		if t>6 then t:=6;t:=round(t);aff(3,t);
    vecteurN(n1,n2,X1,Y1);vecteurN(n1,n3,X2,Y2);
		aff(4,abs(X1*Y2-X2*Y1)/2/sqr(UniteDeLongueur(num)));end;
  cm_AffichageAngleGeometrique:{angle n1n2n3, aire en CR4}begin
    t:=scal(1,3);if HS then exit;if t<0 then t:=0;
		if t>6 then t:=6;t:=round(t);aff(3,t);
    vecteurU(n2,n1,X1,Y1,HS);if HS then begin NumCauseHS:=er_PointsConfondus;exit;end;
		vecteurU(n2,n3,X2,Y2,HS);if HS then begin NumCauseHS:=er_PointsConfondus;exit;end;
    if enDegres then aff(4,ArcCos(X1*X2+Y1*Y2)*180/pi) else aff(4,ArcCos(X1*X2+Y1*Y2));end;
	cm_ComZoomSurPoint:begin t:=scal(1,1);if HS then exit;
		HS:=(t<0.01)or(t>100);if HS then NumCauseHS:=er_ValeurHorsLimites;end;
	cm_comRepetition:begin t:=scal(1,1);if HS then exit;
		HS:=(t<1)or(t>1E8)or(t<>round(t));if HS then NumCauseHS:=er_ValeurHorsLimites;end;
  cm_comTableauDeValeurs:begin scal(1,1){valeur initiale};if HS then exit;
    scal(2,2){pas de calcul};if HS then exit;
    t:=scal(3,3){nombre de lignes};if HS then exit;
    HS:=(t<1)or(t>500)or(abs(t-round(t))>1E-8);if HS then NumCauseHS:=er_ValeurHorsLimites;
    if HS then exit;
    for i:=1 to NoAN do begin t:=scal(i+3,i+3);if HS then exit;
      HS:=(t<-0.1)or(t>6.1)or(abs(t-round(t))>1E-8);
      if HS then NumCauseHS:=er_ValeurHorsLimites;
    	if HS then exit;end;
    end;
  {dans le plan complexe}
  cm_pointRepereAffixe,cm_vecteurRepereAffixe,cm_affixeVecteur,
    cm_expressionComplexe:begin scal(1,1);if HS then exit;end;
  cm_affixePoint:begin aff(1,CR1(n1));aff(2,CR2(n1));end;
  cm_fonctionDeCdansC:construitFonctionParExpression(fig,num);
	end; {case code of}
if libre and not HS then scal(NoEX,NoCR);
	{mise à jour du pas: dernière EX dans dernier CR}
end;end;
{-----------------------------------------------------------------}
procedure rechercheIntermediaires(fig:PfigureGeoplan;num1,num2:byte;
	var independants:boolean;var NbInt:byte;var numInt:array250byte);
{EnsAsc contient les ascendants(antécédents des suivants) de num2 à num1+1
EnsDes contient les descendants(ceux qui ont un antécédent dans ce qui
précède) de num1 à num2
Les intermédiaires doivent être dans les deux ensembles car
si dans ensAsc mais pas dans ensDes, c'est un ascendant indépendant de num1
si dans ensDes mais pas dans EnsAsc, c'est un descendant de num1 qui ne sert
à rien pour num2}
var ensDes,ensAsc,ensAnte:byteSet;i:byte;
begin NbInt:=0;ensAsc:=[num2];ensDes:=[num1];
for i:=num2 downto num1+1 do if i in ensAsc then begin
	ensembleAntecedents(fig,i,ensAnte);ensAsc:=ensAsc+ensAnte;end;
independants:=not(num1 in ensAsc);if independants then exit;
for i:=num1+1 to num2 do begin ensembleAntecedents(fig,i,ensAnte);
	if ensDes*ensAnte<>[] then include(ensDes,i);end;
ensAsc:=ensAsc*ensDes;
for i:=num1+1 to num2 do if i in ensAsc then begin inc(NbInt);
	numInt[NbInt]:=i;end;
end;
{----------------------------------------------------------------}
procedure construitLieu(fig:PfigureGeoplan;num:byte);
{le nombre maximum de points Nmax puis NbPtMax est lu en E1/CR1
 le nombre effectif après calculs NbPt est stocké en CR2
 numDecrivant=AN1(num) est le numéro de l'objet qui décrit le lieu
 numPilote=AN2(num) est le numéro de l'objet qui pilote le lieu
 etat devient 0 si le point est HS (le point suivant ne sera pas à l'état 2)
   1 si le point ne doit pas être lié au point précédent
   2 si le point doit être lié au point précédent
 nuCRparam est le numéro dans le tableau des CR où doit être envoyé
		la valeur du paramètre	(ce CR appartient au pilote)
 nuPCaRemplir est le numéro dans le tableau des PC où sera stocké le
		prochain point enregistré}
var i,numPilote,numDecrivant,etat:byte;NbPt,NbPtMax:word;
	 k,nuCRparam,nuPCaRemplir,nuXdecrivant,nuYdecrivant:word;
	 Nmax,pasParam,param,Xdir,Ydir,Xprec,Yprec,Xdir2,Ydir2,XP,YP,ancienneValeurDuParametreDuPilote:real;
	 {protection contre les modif causées par la construction du lieu}
	 numInt:array250byte;NbInt:byte;indep,pHS:boolean;
	 pointsLieuNonLies:boolean;
	 casVariableEntiere,casPremier:boolean;

	procedure calculePosition(parametre:real;var X,Y:real;var ptHS:boolean);
	var j:byte;
	begin with fig^ do begin CR[nuCRparam]:=parametre;
	construitNonLieu(fig,numPilote);
	for j:=1 to NbInt do construitObjet(fig,numInt[j]);
	ptHS:=OC[numDecrivant].HS;if ptHS then exit;
	X:=CR[nuXdecrivant];Y:=CR[nuYdecrivant];end;end;

 procedure controleAvecMilieu;
 var Xmi,Ymi,X1,Y1,X2,Y2:real;milieuHS:boolean;
 begin calculePosition(param-pasParam/2,Xmi,Ymi,milieuHS);
 if milieuHS then begin etat:=1;exit;end;
 X1:=Xmi-Xprec;Y1:=Ymi-Yprec;X2:=XP-Xmi;Y2:=YP-Ymi;
 if not unitariseSiPossible(X1,Y1) or not unitariseSiPossible(X2,Y2) then
	begin etat:=1;exit;end;
 if presqueMemeDirection(X1,Y1,X2,Y2) then begin etat:=2;
	Xdir:=X2;Ydir:=Y2;end else etat:=1;end;

 procedure enregistre;
 begin with fig^,blocPC^ do with PC[nuPCaRemplir] do begin
 setPC(XorigEcr+XP*uXecr,YorigEcr-YP*uXecr,casPremier or(etat=1));
 casPremier:=false;inc(NbPt);inc(nuPCaRemplir);
 Xprec:=XP;Yprec:=YP;end;end;

 procedure construitPosition;
 begin calculePosition(param,XP,YP,pHS);
 if pHS then begin etat:=0;exit;end;
 if pointsLieuNonLies then begin enregistre;exit;end;
 if etat=0 then begin etat:=1;enregistre;exit;end;
 if casVariableEntiere then begin etat:=2;enregistre;exit;end;
 if etat=1 then begin controleAvecMilieu;enregistre;exit;end;
 Xdir2:=Xdir;Ydir2:=Ydir;Xdir:=XP-Xprec;Ydir:=YP-Yprec;
 if not unitariseSiPossible(Xdir,Ydir) then begin etat:=1;exit;end;
 if presqueMemeDirection(Xdir2,Ydir2,Xdir,Ydir) then etat:=2
	 else controleAvecMilieu;
 enregistre;end;

begin with fig^ do begin
with OC[num] do begin if not GD.Adessiner then exit;
	numPilote:=AN2(num);numDecrivant:=AN1(num);
	nuPCaRemplir:=nuPC;{incrémenté après chaque création}
	rechercheIntermediaires(fig,numPilote,numDecrivant,indep,NbInt,numInt);
	HS:=OC[numPilote].HS;if HS then begin NumCauseHS:=er_piloteInvalide;exit;end;
	HS:=indep;if HS then begin NumCauseHS:=er_piloteIndependant;exit;end;
	Nmax:=valeurExpression(fig,num,1,1);if HS then exit;
	HS:=(Nmax<2)or(Nmax>NbPCmaxPC)or(Nmax<>round(Nmax));if HS then begin NumCauseHS:=er_ActDecoupageIncorrect;exit;end;
	pointsLieuNonLies:=GD.pointsNonLies and pointsLieuNonLiesAlexterieur;
	casVariableEntiere:=OC[numPilote].code=cm_variableEntiere;
	end;
NbPt:=0;etat:=0;NbPtMax:=round(Nmax);pasParam:=1/(NbPtMax-1);
with OC[numPilote] do begin
	if code=cm_PointMobileSurCercle then pasParam:=2*pi*pasParam;
	if genre=ge_scalaire then nuCRParam:=nuCR+3 else nuCRparam:=nuCR+2;end;
ancienneValeurDuParametreDuPilote:=CR[nuCRparam];
nuXdecrivant:=OC[numDecrivant].nuCR;nuYdecrivant:=nuXdecrivant+1;
casPremier:=true;
for k:=0 to NbPtMax-1 do begin param:=k*pasParam;construitPosition;end;
calculePosition(ancienneValeurDuParametreDuPilote,XP,YP,PHS);
with OC[num] do begin HS:=(NbPt=0);if HS then NumCauseHS:=er_AucunPointSurCourbe;
	CR[nuCR+1]:=NbPt;end;
end;end;
{-----------------------------------------------------------------}
procedure ConstruitObjet(fig:PfigureGeoplan;num:byte);
var i,noCR1,noEX1,noAN1,numAnte,numAnte2,numac:byte;X1,Y1,X2,Y2:real;j,nuPC2:word;
  procedure envoieObjetFonction(source:PobjetFonction;nuFonctionDansModele:byte);
  begin with fig^,PblocModeles(figureMere^.blocModeles)^,modele[numac]^,figureDuModele^ do begin
  if PBlocFonction(blocFonctions)^.objetFonction[nuFonctionDansModele]<>nil then begin
  	if PBlocFonction(blocFonctions)^.proprietaireFonction[nuFonctionDansModele] then
    	disposeFonction(PBlocFonction(blocFonctions)^.objetFonction[nuFonctionDansModele]);
    PBlocFonction(blocFonctions)^.objetFonction[nuFonctionDansModele]:=nil;
    PBlocFonction(blocFonctions)^.proprietaireFonction[nuFonctionDansModele]:=false;
    end;
  PBlocFonction(blocFonctions)^.proprietaireFonction[nuFonctionDansModele]:=false;
  PBlocFonction(blocFonctions)^.objetFonction[nuFonctionDansModele]:=source;
  end;end;
  procedure RenvoieObjetFonction(var dest:PobjetFonction;nuFonctionDansModele:byte);
  begin with fig^,PblocModeles(figureMere^.blocModeles)^,modele[numac]^,figureDuModele^ do begin
  copieObjetFonction(PBlocFonction(blocFonctions)^.objetFonction[nuFonctionDansModele],dest);
  end;end;
	procedure envoieCR(numDep,numArr:word;nombre:byte);
	var i:byte;
	begin with fig^,PblocModeles(figureMere^.blocModeles)^,modele[numac]^,figureDuModele^ do
	for i:=1 to nombre do CR[numArr+i]:=fig^.CR[numDep+i];end;
  procedure installeHSDansModele(HSrecu:boolean);
	var i:byte;
	begin with fig^,PblocModeles(figureMere^.blocModeles)^,modele[numac]^,figureDuModele^ do
	for i:=NbOCpredef+1 to NbOCpredef+NbPseudosAntecedents do OC[i].HS:=HSrecu;end;
	procedure RenvoieCR(numDep,numArr:word;nombre:byte);
	var i:byte;
	begin with fig^,PblocModeles(figureMere^.blocModeles)^,modele[numac]^,figureDuModele^ do
	for i:=1 to nombre do fig^.CR[numArr+i]:=CR[numDep+i];end;
begin with fig^,OC[num] do begin try
if numodele<>0 then with PblocModeles(figureMere^.blocModeles)^,modele[numodele]^ do begin
	calculeHS(fig,num);
  if HS then begin NumCauseHS:=er_antecedentInvalide;{installeHSdansModele(true);}exit;end;
  {installeHSdansModele(false);}
	noCR1:=noCRresultat;noAN1:=0;noEX1:=0;numac:=numodele;
  if codeResultat=cm_courbeLieu then pointsLieuNonLiesAlexterieur:=GD.pointsNonLies;
	if codeResultat in ensCmAreconstruireSiNouveauCadre then begin
		figureDuModele^.XorigEcr:=XorigEcr;
		figureDuModele^.YorigEcr:=YorigEcr;
		figureDuModele^.uXEcr:=uXEcr;
		figureDuModele^.CR[7]:=CR[7];
		figureDuModele^.CR[8]:=CR[8];
		figureDuModele^.CR[9]:=CR[9];
		figureDuModele^.CR[10]:=CR[10];
	end;
  for i:=1 to NbPseudosAntecedents do case genreAntecedent[i] of
		ge_point:begin inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
			envoieCR(OC[numAnte].nuCR-1,numCR[i]-1,2);end;
		ge_droite,ge_demiDroite:begin inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
			envoieCR(OC[numAnte].nuCR-1,numCR[i]-1,6);
			inc(noAN1);vecteurU(numAnte,AN[nuAN+noAN1-1],X1,Y1,HS);
			if HS then exit;
			with figureDuModele^ do begin CR[numCR[i]+2]:=X1;CR[numCR[i]+3]:=Y1;end;
			end;
    ge_segment:begin inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
			inc(noAN1);extremitesN(numAnte,AN[nuAN+noAN1-1],X1,Y1,X2,Y2);
			if HS then exit;
			with figureDuModele^ do begin CR[numCR[i]]:=X1;CR[numCR[i]+1]:=Y1;
      	CR[numCR[i]+2]:=X2;CR[numCR[i]+3]:=Y2;end;
			end;
		ge_cercle:begin inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
			envoieCR(OC[numAnte].nuCR-1,numCR[i]-1,3);end;
		ge_arc:begin inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
			envoieCR(OC[numAnte].nuCR-1,numCR[i]-1,9);end;
		ge_transformation:begin inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
			envoieCR(OC[numAnte].nuCR-1,numCR[i]-1,6);end;
		ge_repere:begin inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
			envoieCR(OC[numAnte].nuCR-1,numCR[i]-1,10);end;
		ge_uniteDeLongueur:begin inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
			envoieCR(OC[numAnte].nuCR-1,numCR[i]-1,1);end;
		ge_scalaire:begin inc(noEX1);inc(noCR1);valeurExpression(fig,num,noEX1,noCR1);
			if HS then exit;envoieCR(nuCR+noCR1-2,numCR[i]-1,1);end;
		ge_vecteur,ge_complexe:begin inc(noEX1);inc(noCR1);valeurExpression(fig,num,noEX1,noCR1);
			if HS then exit;
			envoieCR(nuCR+noCR1-2,numCR[i]-1,2);inc(noCR1);end;
    ge_fonction,ge_suite,ge_fonctionA2variables,ge_fonctionA3variables,
      ge_fonctionDeCdansC:begin
    	inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
    	envoieObjetFonction(PblocFonction(blocFonctions)^.objetFonction[OC[numAnte].nuFonction],numCR[i]);end;
		end;
    for i:=NbOCpreDef+1 to NbOCpreDef+NbPseudosAntecedents do figureDuModele^.OC[i].HS:=false;
		for i:=premierAconstruire to figureDuModele^.NbOC do
			construitObjet(figureDuModele,i);
    pointsLieuNonLiesAlexterieur:=true;
    if PrototypeCouleurVariable then begin
    	actualiseCouleur(figureDuModele,figureDuModele^.NbOC);
      GD.setCouleurHS(figureDuModele^.OC[figureDuModele^.NbOC].GD.couleurHS);
      if not GD.couleurHS then GD.recoitCouleurEnRVB(
      	figureDuModele^.OC[figureDuModele^.NbOC].GD.RVBrouge,
    		figureDuModele^.OC[figureDuModele^.NbOC].GD.RVBvert,
        figureDuModele^.OC[figureDuModele^.NbOC].GD.RVBbleu,0,0,0);
  		end;
    if protoNbVariablesMuettes>0 then {le prototype définit une fonction}
      with PobjetFonctionDefinieParPrototype(PBlocFonction(blocFonctions)^.objetFonction[nuFonction])^
      do begin foncNbVariablesMuettes:=protoNbVariablesMuettes;
      for i:=1 to protoNbVariablesMuettes do foncNumCR1VarMu[i]:=protoNumCR1VarMu[i];
      foncPremierAcalculerPourImage:=protoPremierAcalculerPourImage;
      foncEnsAreconstruirePourFonction:=protoEnsAreconstruirePourFonction;
      foncNuCRresultat:=figureDuModele^.OC[figureDuModele^.NbOC].nuCR;
      HS:=false;
      for i:=1 to figureDuModele^.NbOC do if (i in protoEnsPourHS)and(figureDuModele^.OC[i].HS)
         then begin HS:=true;break;end;
      if not HS then dupliqueFigurePourFonctionDefinieParPrototype(figureDuModele,foncFigure);
    	exit;end;
		HS:=figureDuModele^.OC[figureDuModele^.NbOC].HS;
		if HS then NumCauseHS:=figureDuModele^.OC[figureDuModele^.NbOC].NumCauseHS;
    if HS then exit;
    if genre in [ge_suite,ge_fonction,ge_fonctionA2variables,ge_fonctionA3variables,
      ge_fonctionDeCdansC] then begin
      if PBlocFonction(blocFonctions)^.objetFonction[nuFonction]<>nil then begin
  			if PBlocFonction(blocFonctions)^.proprietaireFonction[nuFonction] then
  	  		disposeFonction(PBlocFonction(blocFonctions)^.objetFonction[nuFonction]);
	  	  PBlocFonction(blocFonctions)^.objetFonction[nuFonction]:=nil;
    		PBlocFonction(blocFonctions)^.proprietaireFonction[nuFonction]:=false;
    		end;
  		PBlocFonction(blocFonctions)^.proprietaireFonction[nuFonction]:=true;
      renvoieObjetFonction(PblocFonction(blocFonctions)^.objetFonction[nuFonction],numCRresultat);
      end;
		if noCRresultat>0 then renvoieCR(numCRresultat-1,nuCR-1,noCRresultat);
		if noPC<>0 then begin nuPC2:=figureDuModele^.OC[figureDuModele^.NbOC].nuPC;
			for j:=0 to noPC-1 do with blocPC^ do
				PC[nuPC+j]:=figureDuModele^.blocPC^.PC[nuPC2+j];
		end;
		exit;end;
if code=cm_CourbeLieu then begin
	calculeHS(fig,num);if HS then begin NumCauseHS:=er_antecedentInvalide;exit;end;
	construitLieu(fig,num);
end else construitNonLieu(fig,num);
except HS:=true;end;end;end;
{-----------------------------------------------------------------}
procedure ConstruitObjetsLiesAfenetre(fig:PfigureGeoplan);
var i:byte;
begin with fig^ do for i:=premOC to NbOC do with OC[i] do if
	code in ensCmAreconstruireSiNouveauCadre then construitObjet(fig,i);end;
{-----------------------------------------------------------------}
begin pointsLieuNonLiesAlexterieur:=true;end.









