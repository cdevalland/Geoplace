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
{version delphi du 27-03-2001}
unit GEtronc;
interface
uses windows,baseType,baseProc,GPbascal,GEbascal,GEconst,GEtype,
	geEnsCm,GEnumero,gecovex0;

type

	PtroncDeConeConvexe=^TtroncDeConeConvexe;
	TtroncDeConeConvexe=object typeConvexe:byte;
		casCone,CasCylindre:boolean;
		XC1,YC1,ZC1,XC2,YC2,ZC2,{coordonnées des centres des cercles de base}
		XS,YS,ZS,{coordonnées du sommet}
		cosCone,{cosinus du demi angle au sommet}
		cosCone2,{carré du précédent}
		XC2C1,YC2C1,ZC2C1, {vecteur de C2 vers C1}
		hauteurCone,hauteurTronc,hauteurCoupee,hauteurTroncT,hauteurConeT,
		rayon1,rayon1Carre,rayon2,rayon2Carre:real;
		ab,bb,cb,db:real;{plan de la base 1, vecteur normal vers l'extérieur}
		a3,b3,c3,d3,a4,b4,c4,d4:real;{équations de plans diamétraux orthogonaux}
		{coordonnées de points des cercles de base}
		XP1C1,YP1C1,ZP1C1,XP2C1,YP2C1,ZP2C1,XP1C2,YP1C2,ZP1C2,XP2C2,YP2C2,ZP2C2,
		{vecteurs correspondants à 2 rayons orthogonaux de la base}
		XR1C1,YR1C1,ZR1C1,XR2C1,YR2C1,ZR2C1,XR1C2,YR1C2,ZR1C2,XR2C2,YR2C2,ZR2C2:real;

		{champs destinés à la gestion des parties cachées}
		cosAxeDeBout,sinAxeDeBout:real;{angle entre l'axe et le vecteur de bout}
		base1Visible,sommetDansContourBase,basesDeFace,basesSurLaTranche:boolean;
		Xaxe,Yaxe,Zaxe:real;{unitaire et dirigé vers l'avant}
		{extremites des génératrices du contour apparent}
		X1G,Y1G,Z1G,X2G,Y2G,Z2G:array[1..2] of real;
		Xmil,Ymil,Zmil,{milieu des points précédents}
		demiCord,{demi distance entre ces points}
		distCmil,{distance du centre du cercle à cette corde}

		{P1: plan sur la tranche contenant l'axe}
		uP1,vP1,wP1,tP1:real;{équation de P1 en coordonnées tournables}
		n1P1,nVP1:real;{niveau d'un point /P1 en coordonnées tournables}
		uP7,vP7,wP7,{vecteur normal au précédent dans le plan de base
		et dirigé du centre du cercle vers le projeté apparent du sommet vers la base}
		XSP,YSP,ZSP,{projeté apparent du sommet sur la base 1}
		distCSP,{distance du centre du cercle au projeté précédent}

		{P2: plan formé par les génératrices du contour apparent, avec un vecteur
		normal dirigé vers l'avant. Ce plan n'est pas défini si le sommet est vu
		dans le contour de la base (sommetDansContourBase=true)}
		uP2,vP2,wP2,tP2:real;{équation de P2 en coordonnées tournables}
		n1P2,nVP2:real;{niveau d'un point / P2 en coordonnées tournables}

		{P3: plan de la base 1 avec un vecteur normal dirigé vers l'extérieur}
		uP3,vP3,wP3,tP3:real;{équation de P3 en coordonnées tournables}
		n1P3,nVP3:real;{niveau d'un point / P3 en coordonnées tournables}

		{P4: plan sur la tranche, orthogonal à P1, passant par le centre de la base 1,
			avec un vecteur normal du côté opposé au sommet}
		uP4,vP4,wP4,tP4,{équation de P4 en coordonnées tournables}
		niveauMinP4,niveauMaxP4,{niveau des plans tangents parallèles à P4}
		niveauC2P4,{niveau de C2 par rapport à P4}
		niv1GP4,niv2GP4:real;{niveaux des extrémités des génératrices du contour apparent}
		n1P4,nVP4:real;{position d'un point ou ligne / P4 en coordonnées tournables}

		{P5,P6: plans sur la tranche contenant les génératrices du contour apparent}
		uP5,vP5,wP5,tP5:real;{équation de P5 en coordonnées tournables}
		uP6,vP6,wP6,tP6:real;{équation de P6 en coordonnées tournables}

		{P8: plan orthogonal à P1 et P3 contenant l'axe et formant avec eux
		un repère orthonormé}
		uP8,vP8,wP8,tP8:real;{équation de P8 en coordonnées tournables}
		n1P8,nVP8:real;{niveau d'un point / P8 en coordonnées tournables}

		XTR,YTR,ZTR:real;{pour translater les points dans le plan du cercle,
		parallèlement au vecteur normal de l'écran}
		R1Tmin:real;{rayon de la base 1 légèrement minoré en coordonnées tournables}
		R1TminCarre:real;{carré du précédent}
		R2Tmin:real;{rayon de la base 2 légèrement minoré en coordonnées tournables}
		R2TminCarre:real;{carré du précédent}
		{hauteurs légèrement minorée en coordonnées tournables}
		HauteurConeTmin,hauteurTroncTmin:real;
		R1CarreT:real;{carré du rayon de la base 1 en coordonnées tournables}
		R2CarreT:real;{carré du rayon de la base 2 en coordonnées tournables}
		XC1T,YC1T,ZC1T,XC2T,YC2T,ZC2T,{centre des bases	en coordonnées tournables}
		coPP3:real;{coefficient de projection sur P3 selon le vecteurDeBout}
		n1PP2,nVPP2:real;{niveau d'un point projeté sur P3, / P2}
		paralleleAP4:boolean;{indique un segment parallèle à P4}
		EF2,CEEF,AB2,delta,k1,k2:real;
		XAB,YAB,ZAB,XCA,YCA,ZCA,CAAB:real;
		Arecouper:boolean;
		psSAAB,distSA,distAB,SA2,psSAV,psABV,psSAV2,psABV2,
		coefA,coefB,coefC:real;

		function cachePoint(X,Y,Z:real):boolean;
		procedure cacheSegment(ligneAemietter:PligneAemietter);
		function PointDedansOuDessus(X,Y,Z:real):boolean;
		procedure limiteSegment(fig:PfigureGeospace;var X1,Y1,Z1,X2,Y2,Z2:real;var segmentHS:boolean);
		procedure prepareCalculPartiesCachees(fig:PfigureGeospace);
		function aire:real;
		function volume:real;
		end;

implementation

function TtroncDeConeConvexe.cachePoint(X,Y,Z:real):boolean;
begin cachePoint:=false;
{P1 plan sur la tranche contenant l'axe}
{position/P1 et limitation par les plans  tangents parallèles à P1}
n1P1:=abs(uP1*X+vP1*Y+wP1*Z+tP1);if n1P1>R1Tmin then exit;
{P4 plan sur la tranche orthogonal à P1 et passant par le centre de la base 1}
{position/P4 et limitation par les plan tangents parallèles à P4}
n1P4:=uP4*X+vP4*Y+wP4*Z+tP4;
if (n1P4>niveauMaxP4-1)or(n1P4<niveauMinP4+1) then exit;
{P5 et P6 plans sur la tranche tangents aux génératrices du contour apparent}
{limitation par les plans P5 et P6}
if not casCylindre and not sommetDansContourBase
	and((uP5*X+vP5*Y+wP5*Z+tP5>-1)or(uP6*X+vP6*Y+wP6*Z+tP6>-1)) then exit;
{P3: plan de la base 1 avec un vecteur normal dirigé vers l'extérieur}
{position/P3 et limitation par le plan de la face visible}
n1P3:=uP3*X+vP3*Y+wP3*Z+tP3;
if (base1Visible and(n1P3>-1))or(not base1visible and(n1P3<-hauteurTroncT+1)) then exit;
{P8: plan orthogonal à P1 et P3 contenant l'axe et formant avec eux
		un repère orthonormé}
{position/P8}
n1P8:=uP8*X+vP8*Y+wP8*Z+tP8;
if basesDeFace then begin
	if base1Visible or(n1P3>-1) or casCylindre then begin
		cachePoint:=sqr(n1P1)+sqr(n1P8)<R1TminCarre;exit;end
	else begin n1P8:=sqrt(sqr(n1P1)+sqr(n1P8));{distance à l'axe}
		if n1P8>R1Tmin then exit;
		cachePoint:=n1P8/R1Tmin-n1P3/HauteurConeTmin<0.9999;exit;end;
	end;
if basesSurLaTranche then begin
	if uP2*X+vP2*Y+wP2*Z+tP2<0 then begin cachePoint:=true;exit;end;
	n1P8:=sqrt(sqr(n1P1)+sqr(n1P8));{distance à l'axe}
	if casCylindre then cachePoint:=n1P8/R1Tmin<0.9999
	else cachePoint:=n1P8/R1Tmin-n1P3/HauteurConeTmin<0.9999;exit;end;
if sommetDansContourBase then begin
	if base1Visible or(n1P3>-1) then begin {derriere ou à côté}
		cachePoint:=sqr(X-n1P3*XTR-XC1T)+sqr(Y-n1P3*YTR-YC1T)+sqr(Z-n1P3*ZTR-ZC1T)<R1TMinCarre;
		exit;end
	else begin {dedans ou non caché}
		n1P8:=sqrt(sqr(n1P1)+sqr(n1P8));{distance à l'axe}
		cachePoint:=n1P8/R1Tmin-n1P3/HauteurConeTmin<0.9999;exit;end;
	end;
{cas où le sommet déborde de la base}
if n1P4>niv1GP4{point hors du trapèze des génératrices vers la base 1}then
	begin
	if base1Visible or(n1P3>-1) then begin {derriere ou à côté}
		cachePoint:=sqr(X-n1P3*XTR-XC1T)+sqr(Y-n1P3*YTR-YC1T)+sqr(Z-n1P3*ZTR-ZC1T)<R1TMinCarre;
		exit;end
		else begin {dedans ou non caché}
		n1P8:=sqrt(sqr(n1P1)+sqr(n1P8));{distance à l'axe}
		if casCylindre then cachePoint:=n1P8/R1Tmin<0.9999
		else cachePoint:=n1P8/R1Tmin-n1P3/HauteurConeTmin<0.9999;exit;end;
end else if not casCone and(n1P4<niv2GP4) then begin
	{point hors du trapèze des génératrices vers la base 2}
	if not base1Visible or(n1P3<-hauteurTroncTmin) then begin {derriere ou à côté}
		n1P3:=n1P3+hauteurTroncT;
		cachePoint:=sqr(X-n1P3*XTR-XC2T)+sqr(Y-n1P3*YTR-YC2T)+sqr(Z-n1P3*ZTR-ZC2T)<R2TMinCarre;
		exit;end
		else begin {dedans ou non caché}
		n1P8:=sqrt(sqr(n1P1)+sqr(n1P8));{distance à l'axe}
		if casCylindre then cachePoint:=n1P8/R1Tmin<0.9999
		else cachePoint:=n1P8/R1Tmin-n1P3/HauteurConeTmin<0.9999;exit;end;
end else begin{point dans le trapèze des génératrices}
	if uP2*X+vP2*Y+wP2*Z+tP2<0 then begin cachePoint:=true;exit;end;
	n1P8:=sqrt(sqr(n1P1)+sqr(n1P8));{distance à l'axe}
	if casCylindre then cachePoint:=n1P8/R1Tmin<0.9999
	else cachePoint:=n1P8/R1Tmin-n1P3/HauteurConeTmin<0.9999;exit;
	end;
end;
{-----------------------------------------------------------------}
procedure TtroncDeConeConvexe.cacheSegment(ligneAemietter:PligneAemietter);
{t1 et t2 sont les paramètres sur [0,1] de début et de fin de partie cachée dans le
	repère d'origine P1 et de point unité P2}
begin with ligneAemietter^ do begin t1:=0;t2:=1;
{P1 plan sur la tranche contenant l'axe}
{position/P1 et limitation par les plans tangents parallèles à P1}
n1P1:=uP1*X1+vP1*Y1+wP1*Z1+tP1;nVP1:=uP1*XV+vP1*YV+wP1*ZV;
if abs(nVP1)<2 then begin if (n1P1>R1Tmin)or(n1P1<-R1Tmin) then exit;end
else begin m:=-(n1P1-R1Tmin)/nVP1;
	if nVP1>0 then begin if m<t1 then exit else if m<t2 then t2:=m;end
	else begin if m>t2 then exit else if m>t1 then t1:=m;end;
	m:=-(n1P1+R1Tmin)/nVP1;
	if nVP1>0 then begin if m>t2 then exit else if m>t1 then t1:=m;end
	else begin if m<t1 then exit else if m<t2 then t2:=m;end;
	end;
{P4 plan sur la tranche orthogonal à P1 et passant par le centre de la base 1}
{position/P4 et limitation par les plan tangents parallèles à P4}
n1P4:=uP4*X1+vP4*Y1+wP4*Z1+tP4;nVP4:=uP4*XV+vP4*YV+wP4*ZV;
paralleleAP4:=abs(nVP4)<2;
if paralleleAP4 then begin
	if (n1P4-niveauMaxP4>-1)or(n1P4-niveauMinP4<1) then exit;
	end
else begin m:=-(n1P4-niveauMaxP4)/nVP4;
	if nVP4>0 then begin if m<t1 then exit else if m<t2 then t2:=m;end
	else begin if m>t2 then exit else if m>t1 then t1:=m;end;
	m:=-(n1P4-niveauMinP4)/nVP4;
	if nVP4>0 then begin if m>t2 then exit else if m>t1 then t1:=m;end
	else begin if m<t1 then exit else if m<t2 then t2:=m;end;
	end;
{P5 et P6 plans sur la tranche tangents aux génératrices du contour apparent}
{limitation par les plans P5 et P6}
if not casCylindre and not sommetDansContourBase then begin
	{recoupe par P5}
	n1P3:=uP5*X1+vP5*Y1+wP5*Z1+tP5;nVP3:=uP5*XV+vP5*YV+wP5*ZV;
	if abs(nVP3)<2 then begin if n1P3>-1 then exit;end
	else begin m:=-n1P3/nVP3;
		if nVP3>0 then begin if m<t1 then exit else if m<t2 then t2:=m;end
		else begin if m>t2 then exit else if m>t1 then t1:=m;end;
		end;
	{recoupe par P6}
	n1P3:=uP6*X1+vP6*Y1+wP6*Z1+tP6;nVP3:=uP6*XV+vP6*YV+wP6*ZV;
	if abs(nVP3)<2 then begin if n1P3>-1 then exit;end
	else begin m:=-n1P3/nVP3;
		if nVP3>0 then begin if m<t1 then exit else if m<t2 then t2:=m;end
		else begin if m>t2 then exit else if m>t1 then t1:=m;end;
		end;
	end;
{P3: plan de la base 1 avec un vecteur normal dirigé vers l'extérieur}
{niveau/P3 et limitation par le plan de la base visible}
if basesSurLaTranche then begin n1P3:=n1P4;nVP3:=nVP4;end
else begin
	n1P3:=uP3*X1+vP3*Y1+wP3*Z1+tP3;nVP3:=uP3*XV+vP3*YV+wP3*ZV;
	if base1Visible then begin
		if abs(nVP3)<2 then begin if n1P3>-1 then exit;end
		else begin m:=-n1P3/nVP3;
			if nVP3>0 then begin if m<t1 then exit else if m<t2 then t2:=m;end
			else begin if m>t2 then exit else if m>t1 then t1:=m;end;
			end;
		end;
	{recoupe par le plan de la base 2 si base 1 non visible}
	if not base1Visible then begin
		if abs(nVP3)<2 then begin if n1P3<-HauteurTroncTmin then exit;end
		else begin m:=-(n1P3+HauteurTroncT)/nVP3;
			if nVP3>0 then begin if m>t2 then exit else if m>t1 then t1:=m;end
			else begin if m<t1 then exit else if m<t2 then t2:=m;end;
			end;
		end;
	end;
{position par rapport à P8}
{limitation par un plan tangent au-dessus parallèle à P8}
n1P8:=uP8*X1+vP8*Y1+wP8*Z1+tP8;nVP8:=uP8*XV+vP8*YV+wP8*ZV;
if abs(nVP8)<2 then begin if n1P8>R1Tmin then exit;end
else begin m:=-(n1P8-R1Tmin)/nVP8;
	if nVP8>0 then begin if m<t1 then exit else if m<t2 then t2:=m;end
	else begin if m>t2 then exit else if m>t1 then t1:=m;end;
	end;
{position éventuelle par rapport à P2}
if not sommetDansContourBase then begin
	n1P2:=uP2*X1+vP2*Y1+wP2*Z1+tP2;nVP2:=uP2*XV+vP2*YV+wP2*ZV;end;
{recoupe éventuelle par la partie visible de la base 1}
if not basesSurLaTranche then begin
	if sommetDansContourBase then Arecouper:=true
	else if paralleleAP4 then Arecouper:=n1P4>niv1GP4
	else begin m:=-(n1P4-niv1GP4)/nVP4;
		if nVP4>0 then Arecouper:=m<t2 else Arecouper:=m>t1;
		end;
	if Arecouper then begin n1PP2:=n1P8+n1P3*coPP3;nVPP2:=nVP8+nVP3*coPP3;
		EF2:=sqr(nVP1)+sqr(nVPP2);CEEF:=n1P1*nVP1+n1PP2*nVPP2;
		delta:=sqr(CEEF)-EF2*(sqr(n1P1)+sqr(n1PP2)-R1CarreT);
		if delta<1 then exit
		else begin delta:=sqrt(delta);
			k1:=(-CEEF-delta)/EF2;
			if paralleleAP4 or sommetDansContourBase
				or((nVP4>0)and(k1>m))or((nVP4<0)and(k1<m)) then
				if k1>t2 then exit else if k1>t1 then t1:=k1;
			k2:=(-CEEF+delta)/EF2;
			if paralleleAP4 or sommetDansContourBase
				or((nVP4>0)and(k2>m))or((nVP4<0)and(k2<m)) then
				if k2<t1 then exit else if k2<t2 then t2:=k2;
			end;
		end;
end;
{recoupe éventuelle par la partie visible de la base 2}
if not basesSurLaTranche and not casCone then begin
	if sommetDansContourBase then Arecouper:=false
	else if paralleleAP4 then Arecouper:=n1P4<niv2GP4
	else begin m:=-(n1P4-niv2GP4)/nVP4;
		if nVP4>0 then Arecouper:=m>t1 else Arecouper:=m<t2;
		end;
	if Arecouper then begin n1PP2:=n1P8+(n1P3+hauteurTroncT)*coPP3;
		nVPP2:=nVP8+nVP3*coPP3;
		EF2:=sqr(nVP1)+sqr(nVPP2);CEEF:=n1P1*nVP1+n1PP2*nVPP2;
		delta:=sqr(CEEF)-EF2*(sqr(n1P1)+sqr(n1PP2)-R2CarreT);
		if delta<1 then exit
		else begin delta:=sqrt(delta);
			k1:=(-CEEF-delta)/EF2;
			if paralleleAP4 or sommetDansContourBase
				or((nVP4>0)and(k1<m))or((nVP4<0)and(k1>m)) then
				if k1>t2 then exit else if k1>t1 then t1:=k1;
			k2:=(-CEEF+delta)/EF2;
			if paralleleAP4 or sommetDansContourBase
				or((nVP4>0)and(k2<m))or((nVP4<0)and(k2>m)) then
				if k2<t1 then exit else if k2<t2 then t2:=k2;
			end;
		end;
end;
{recoupe éventuelle par le corps du tronc de cône}
if casCylindre then begin
	if sommetDansContourBase then begin interclasse;exit;end;
	{recoupe éventuelle par le corps du cylindre}
	if abs(nVP2)<2 then Arecouper:=n1P2>-1
	else begin m:=-(n1P2)/nVP2;if nVP2>0 then Arecouper:=m<t2 else Arecouper:=m>t1;end;
	if Arecouper then begin EF2:=sqr(nVP1)+sqr(nVP2);
		if EF2<2 then begin if (n1P2<1)or(sqr(n1P1)+sqr(n1P2)<R2TminCarre) then interclasse;
			exit;end;
		CEEF:=n1P1*nVP1+n1P2*nVP2;
		delta:=sqr(CEEF)-EF2*(sqr(n1P1)+sqr(n1P2)-R1CarreT);
		if delta<1 then exit;
		if delta>1 then begin delta:=sqrt(delta);
			k1:=(-CEEF-delta)/EF2;
			if (abs(nVP2)<2)or((nVP2>0)and(k1>m))or((nVP2<0)and(k1<m)) then
				if k1>t2 then exit else if k1>t1 then t1:=k1;
			k2:=(-CEEF+delta)/EF2;
			if (abs(nVP2)<2)or((nVP2>0)and(k2>m))or((nVP2<0)and(k2<m)) then
				if k2<t1 then exit else if k2<t2 then t2:=k2;
			end;
		end;
	interclasse;exit;end;
if not base1Visible or not sommetDansContourBase then begin
	if sommetDansContourBase then begin
		if abs(nVP3)<2 then Arecouper:=n1P3<-1
		else begin m:=-n1P3/nVP3;if nVP3>0 then Arecouper:=m>t1+1E-6
			else Arecouper:=m<t2-1E-6;
			end;
	end else if abs(nVP2)<2 then Arecouper:=n1P2>-1
	else begin m:=-(n1P2)/nVP2;
		if nVP2>0 then Arecouper:=m<t2-1E-3 else Arecouper:=m>t1+1E-3;end;
		{info(chaine(nVP2),'nVP2');
		info(chaine(m),'m');
		info(chaine(t1),'t1');
		info(chaine(t2),'t2');}
	if Arecouper then begin {début de l'atroce calcul}
		{dans le repère lié au cône, on a A(n1P1,n1P8,n1P3) AB(nVP1,nVP8,nVP3),
		S(0,0,-hauteurT) et pour l'axe du cône le vecteur unitaire du sommet
		vers la base V(0,0,1)
		On cherche k paramètre de M sur AB tel que cos(SM,V)=cos(V,génératrice)
		On aboutit à un équation en général du second degré de la forme
		coefA*k²+2*coefB*k+coefC=0 avec
		coefA:=cosCone²-ps(AB,V)²/AB²
		coefB:=cosCone²*ps(SA,AB)/AB-ps(SA,V)*ps(AB,V)/AB²
		coefC:=(cosCone²*SA²-ps(SA,V)²)/AB²}
		AB2:=sqr(nVP1)+sqr(nVP8)+sqr(nVP3);
		distAB:=sqrt(AB2);
		psSAV:=n1P3+HauteurConeT;psSAV2:=sqr(psSAV);
		psABV:=nVP3;psABV2:=sqr(psABV);
		psSAAB:=nVP1*n1P1+nVP8*n1P8+nVP3*psSAV;
		coefA:=cosCone2-psABV2/AB2;
		SA2:=sqr(n1P1)+sqr(n1P8)+psSAV2;
		distSA:=sqrt(SA2);
		if (distSA<1)or(1-abs(psSAAB)/(distSA*distAB)<1E-6) then begin
		{droite passant par le sommet}
		{info(chaine(coefA),'coefA');}
		if coefA<-1E-3 {droite incluse} then interclasse;exit;end;
		coefB:=(cosCone2*psSAAB-psSAV*psABV)/AB2;
		coefC:=(cosCone2*SA2-psSAV2)/AB2;
		{cas premier degré}
		if abs(coefA)<1E-3 then {droite parallèle à une génératrice: premier degré}
			begin if abs(coefB)<1E-3 then exit;
			k1:=-coefC/(2*coefB);
			if nVP3>0 then begin{AB dirigé plutôt du sommet vers la base}
				{if k1<t1 then exit;{intersection dans l'autre nappe}
				if sommetDansContourBase then begin
					if (k1>m)or(k1>t2) then exit else if k1>t1 then t1:=k1;
				end else begin
					if (abs(nVP2)<2)or((nVP2>0)and(k1>m))or((nVP2<0)and(k1<m)) then
						if k1>t2 then exit else if k1>t1 then t1:=k1;
				end;
			end else begin {AB dirigé plutôt de la base vers le sommet}
				{if k1>t2 then exit;{intersection dans l'autre nappe}
				if sommetDansContourBase then begin
					if (k1<m)or(k1<t1) then exit else if k1<t2 then t2:=k1;
				end else begin
					if (abs(nVP2)<2)or((nVP2>0)and(k1>m))or((nVP2<0)and(k1<m)) then
						if k1<t1 then exit else if k1<t2 then t2:=k1;
				end;
			end;
			interclasse;exit;end;{fin du cas équation du premier degré}
		{cas général}
		delta:=sqr(coefB)-coefA*coefC;
		if delta<1E-8 then exit;{droite passant devant}
		delta:=sqrt(delta);
		{Si coefA>0 alors la droite fait avec le cône un angle supérieur à celui des
		génératrices et les deux points d'intersection sont dans la même nappe
		sinon, un seul est à prendre en compte}
		k1:=(-coefB-delta)/coefA;
		k2:=(-coefB+delta)/coefA;
		if coefA>0 then begin {deux points dans la même nappe}
			if sommetDansContourBase then begin
				if (abs(nVP3)<2)or((nVP3>0)and(k1<m))or((nVP3<0)and(k1>m)) then
					if k1>t2 then exit else if k1>t1 then t1:=k1;
				if (abs(nVP3)<2)or((nVP3>0)and(k2>m))or((nVP3<0)and(k2<m)) then
					if k2<t1 then exit else if k2<t2 then t2:=k2;
			end else begin
				if (abs(nVP2)<2)or((nVP2>0)and(k1>m))or((nVP2<0)and(k1<m)) then
					if k1>t2 then exit else if k1>t1 then t1:=k1;
				if (abs(nVP2)<2)or((nVP2>0)and(k2>m))or((nVP2<0)and(k2<m)) then
					if k2<t1 then exit else if k2<t2 then t2:=k2;
			end;
			interclasse;exit;end;{fin du cas deux points dans la même nappe}
		{cas un point dans chaque nappe on retient le bon}
		{k1 est au départ le plus grand puisque coefA<0}
		if nVP3>0 then begin{AB dirigé plutôt du sommet vers la base}
			if sommetDansContourBase then begin
					if (k1>m)or(k1>t2) then exit else if k1>t1 then t1:=k1;
			end else begin
				if (abs(nVP2)<2)or((nVP2>0)and(k1>m))or((nVP2<0)and(k1<m)) then
					if k1>t2 then exit else if k1>t1 then t1:=k1;
			end;
		end else begin {AB dirigé plutôt de la base vers le sommet}
			if sommetDansContourBase then begin
					if (k2<m)or(k2<t1) then exit else if k2<t2 then t2:=k2;
			end else begin
				if (abs(nVP2)<2)or((nVP2>0)and(k2>m))or((nVP2<0)and(k2<m)) then
					if k2<t1 then exit else if k2<t2 then t2:=k2;
			end;
			end;
		end;{fin de l'atroce calcul}
end;
interclasse;end;end;
{-----------------------------------------------------------------}
function TtroncDeConeConvexe.PointDedansOuDessus(X,Y,Z:real):boolean;
begin n1P1:=ab*X+bb*Y+cb*Z+db;
if (n1P1>1E-6)or(n1P1<-HauteurTronc-1E-6) then begin pointDedansOuDessus:=false;
	exit;end;
if casCylindre then
	pointDedansOuDessus:=sqr(X-XC1)+sqr(Y-YC1)+sqr(Z-ZC1)-sqr(n1P1)<sqr(rayon1+1E-6)
else pointDedansOuDessus:=
	sqr(X-XC1)+sqr(Y-YC1)+sqr(Z-ZC1)-sqr(n1P1)<rayon1Carre*sqr(1+1E-6+n1P1/HauteurCone);
end;
{-----------------------------------------------------------------}
procedure TtroncDeConeConvexe.limiteSegment(fig:PfigureGeospace;
	var X1,Y1,Z1,X2,Y2,Z2:real;var segmentHS:boolean);
var m,t1,t2,XV,YV,ZV:real;
{t1 et t2 sont les paramètres sur [0,1] de début et de fin de partie cachée dans le
	repère d'origine P1 et de point unité P2}
begin with fig^ do begin
t1:=0;t2:=1;segmentHS:=true;XV:=X2-X1;YV:=Y2-Y1;ZV:=Z2-Z1;
{position par rapport au plan de base}
n1P3:=ab*X1+bb*Y1+cb*Z1+db;nVP3:=ab*XV+bb*YV+cb*ZV;
if abs(nVP3)<1E-6 {segment parallèle à la base} then begin
	if (n1P3>1E-6)or(n1P3<-HauteurTronc-1E-6) then exit;
		XCA:=X1-XC1-n1P3*ab;
		YCA:=Y1-YC1-n1P3*bb;
		ZCA:=Z1-ZC1-n1P3*cb;
	CAAB:=produitScalaire3D(XCA,YCA,ZCA,XV,YV,ZV);
	AB2:=sqr(XV)+sqr(YV)+sqr(ZV);
	if casCylindre then delta:=
		sqr(CAAB)-AB2*(sqr(XCA)+sqr(YCA)+sqr(ZCA)-sqr(rayon1))
	else delta:=
		sqr(CAAB)-AB2*(sqr(XCA)+sqr(YCA)+sqr(ZCA)-sqr(rayon1*(1+n1P3/HauteurCone)));
	segmentHS:=delta<1E-4;if segmentHS then exit;delta:=sqrt(delta);
	k1:=(-CAAB-delta)/AB2;k2:=(-CAAB+delta)/AB2;
	segmentHS:=(k2<=0)or(k1>=1);
	if (k2<=0)or(k1>=1) then exit;if segmentHS then exit;
	if k1<0 then k1:=0;if k2>1 then k2:=1;
	if k2<1 then begin X2:=X1+k2*XV;Y2:=Y1+k2*YV;Z2:=Z1+k2*ZV;end;
	if k1>0 then begin X1:=X1+k1*XV;Y1:=Y1+k1*YV;Z1:=Z1+k1*ZV;end;
	exit;end;{fin du cas segment parallele à la base}
{recoupe par le plan de base et son parallèle passant par l'autre base}
m:=-n1P3/nVP3;
if nVP3>0 then begin if m<t1 then exit else if m<t2 then t2:=m;end
	else if m>t2 then exit else if m>t1 then t1:=m;
m:=-(n1P3+HauteurTronc)/nVP3;
if nVP3<0 then begin if m<t1 then exit else if m<t2 then t2:=m;end
	else if m>t2 then exit else if m>t1 then t1:=m;
{recoupe par le cône: on se repère sur la base}
n1P1:=a3*X1+b3*Y1+c3*Z1+d3;nVP1:=a3*XV+b3*YV+c3*ZV;
n1P8:=a4*X1+b4*Y1+c4*Z1+d4;nVP8:=a4*XV+b4*YV+c4*ZV;
{casCylindre}
if casCylindre then begin
	EF2:=sqr(nVP1)+sqr(nVP8);
	if EF2<1E-10 {segment parallèle à l'axe} then begin
		if sqr(n1P1)+sqr(n1P8)>sqr(rayon1+1E-6) then exit;
		segmentHS:=false;
		X2:=X1+t2*XV;Y2:=Y1+t2*YV;Z2:=Z1+t2*ZV;X1:=X1+t1*XV;Y1:=Y1+t1*YV;Z1:=Z1+t1*ZV;
		exit;end;
	CEEF:=n1P1*nVP1+n1P8*nVP8;
	delta:=sqr(CEEF)-EF2*(sqr(n1P1)+sqr(n1P8)-rayon1Carre);
	if delta<1E-10 then exit;delta:=sqrt(delta);
	k1:=(-CEEF-delta)/EF2;if k1>t2 then exit;
	k2:=(-CEEF+delta)/EF2;if k2<t1 then exit;
	if k1>t1 then t1:=k1;if k2<t2 then t2:=k2;
	segmentHS:=false;
	X2:=X1+t2*XV;Y2:=Y1+t2*YV;Z2:=Z1+t2*ZV;X1:=X1+t1*XV;Y1:=Y1+t1*YV;Z1:=Z1+t1*ZV;
	exit;
	end;
{premiers calculs}
AB2:=sqr(nVP1)+sqr(nVP8)+sqr(nVP3);		distAB:=sqrt(AB2);
psSAV:=n1P3+HauteurCone;psSAV2:=sqr(psSAV);
psABV:=nVP3;psABV2:=sqr(psABV);
psSAAB:=nVP1*n1P1+nVP8*n1P8+nVP3*psSAV;
coefA:=cosCone2-psABV2/AB2;
SA2:=sqr(n1P1)+sqr(n1P8)+psSAV2;
distSA:=sqrt(SA2);
if (distSA<1E-6)or(1-abs(psSAAB)/(distSA*distAB)<1E-8) then begin
	{droite passant par le sommet}
	if coefA<1E-5 {droite incluse} then begin segmentHS:=false;
		X2:=X1+t2*XV;Y2:=Y1+t2*YV;Z2:=Z1+t2*ZV;X1:=X1+t1*XV;Y1:=Y1+t1*YV;Z1:=Z1+t1*ZV;end;
	exit;end;
coefB:=(cosCone2*psSAAB-psSAV*psABV)/AB2;
coefC:=(cosCone2*SA2-psSAV2)/AB2;
{cas premier degré}
if abs(coefA)<1E-5 then {droite parallèle à une génératrice: premier degré}
	begin k1:=-coefC/(2*coefB);
	if nVP3>0 then begin{AB dirigé plutôt du sommet vers la base}
		if k1>t2 then exit else if k1>t1 then t1:=k1;
	end else begin {AB dirigé plutôt de la base vers le sommet}
		if k1<t1 then exit else if k1<t2 then t2:=k1;end;
	segmentHS:=false;
	X2:=X1+t2*XV;Y2:=Y1+t2*YV;Z2:=Z1+t2*ZV;X1:=X1+t1*XV;Y1:=Y1+t1*YV;Z1:=Z1+t1*ZV;
	exit;end;{fin du cas équation du premier degré}
delta:=sqr(coefB)-coefA*coefC;
if delta<1E-8 then exit;{droite passant à côté}
delta:=sqrt(delta);
{Si coefA>0 alors la droite fait avec le cône un angle supérieur à celui des
génératrices et les deux points d'intersection sont dans la même nappe
sinon, un seul est à prendre en compte}
k1:=(-coefB-delta)/coefA;
k2:=(-coefB+delta)/coefA;
if coefA>0 then begin {deux points dans la même nappe}
	if k1>t2 then exit else if k1>t1 then t1:=k1;
	if k2<t1 then exit else if k2<t2 then t2:=k2;
	segmentHS:=false;
	X2:=X1+t2*XV;Y2:=Y1+t2*YV;Z2:=Z1+t2*ZV;X1:=X1+t1*XV;Y1:=Y1+t1*YV;Z1:=Z1+t1*ZV;
	exit;end;{fin du cas deux points dans la même nappe}
{cas un point dans chaque nappe on retient le bon}
{k1 est au départ le plus grand puisque coefA<0}
if nVP3>0 then begin{AB dirigé plutôt du sommet vers la base}
			if k1>t2 then exit else if k1>t1 then t1:=k1;
end else begin {AB dirigé plutôt de la base vers le sommet}
			if k2<t1 then exit else if k2<t2 then t2:=k2;
	end;
segmentHS:=false;
X2:=X1+t2*XV;Y2:=Y1+t2*YV;Z2:=Z1+t2*ZV;X1:=X1+t1*XV;Y1:=Y1+t1*YV;Z1:=Z1+t1*ZV;
end;end;
{-----------------------------------------------------------------}
procedure TtroncDeConeConvexe.prepareCalculPartiesCachees(fig:PfigureGeospace);
begin with fig^ do begin
R1CarreT:=sqr(rayon1*coefReelsEntiers);
R2CarreT:=sqr(rayon2*coefReelsEntiers);
R1Tmin:=rayon1*coefReelsEntiers-1;
R1TminCarre:=sqr(R1Tmin);
R2Tmin:=rayon2*coefReelsEntiers-1;
R2TminCarre:=sqr(R2Tmin);
HauteurConeT:=HauteurCone*coefReelsEntiers;
HauteurTroncT:=HauteurTronc*coefReelsEntiers;
HauteurConeTmin:=HauteurConeT-1;
HauteurTroncTmin:=HauteurTroncT-1;
Xaxe:=ab;Yaxe:=bb;Zaxe:=cb;
cosAxeDeBout:=produitScalaire3D(Xaxe,Yaxe,Zaxe,Xdebout,Ydebout,Zdebout);
basesSurLaTranche:=abs(cosAxeDeBout)<1E-6;
if basesSurLaTranche then cosAxeDeBout:=0;
base1Visible:=cosAxeDeBout>=0;
{pour les translations sur les bases}
if not basesSurLaTranche then begin XTR:=Xdebout/cosAxeDeBout;
	YTR:=Ydebout/cosAxeDeBout;ZTR:=Zdebout/cosAxeDeBout;end;
if not base1Visible then begin cosAxeDeBout:=-cosAxeDeBout;
	Xaxe:=-Xaxe;Yaxe:=-Yaxe;Zaxe:=-Zaxe;end;
basesDeFace:=cosAxeDeBout>1-1E-6;
if basesDeFace then cosAxeDeBout:=1;
sinAxeDeBout:=sqrt(1-sqr(cosaxeDeBout));
{P1 plan sur la tranche contenant l'axe}
if basesDeFace then vecteurOrthogonalUnitaire(Xaxe,Yaxe,Zaxe,uP1,vP1,wP1)
else begin produitVectoriel(Xaxe,Yaxe,Zaxe,Xdebout,Ydebout,Zdebout,uP1,vP1,wP1);
	unitarise3D(uP1,vP1,wP1);end;
tP1:=-(uP1*XC1+vP1*YC1+wP1*ZC1)*coefReelsEntiers;
{P4 plan sur la tranche, orthogonal à P1, passant par le centre de la base
avec un vecteur normal dirigé du côté opposé au sommet}
produitVectoriel(uP1,vP1,wP1,Xdebout,Ydebout,Zdebout,uP4,vP4,wP4);
tP4:=-(uP4*XC1+vP4*YC1+wP4*ZC1);
if uP4*XS+vP4*YS+wP4*ZS+tP4>0 then begin uP4:=-uP4;vP4:=-vP4;wP4:=-wP4;tP4:=-tP4;end;
tP4:=tP4*coefReelsEntiers;
niveauMaxP4:=rayon1*cosAxeDeBout*coefReelsEntiers;
niveauC2P4:=(uP4*XC2+vP4*YC2+wP4*ZC2)*coefReelsEntiers+tP4;
{calcul du contour apparent et de l'équation de
P2, plan contenant les génératrices, vecteur normal vers l'avant}
if basesDeFace then sommetDansContourBase:=true
else if basesSurLaTranche or casCylindre then begin sommetDansContourBase:=false;
	if basesSurLaTranche then begin uP2:=Xdebout;vP2:=Ydebout;wP2:=Zdebout;end
	else produitVectoriel(uP1,vP1,wP1,Xaxe,Yaxe,Zaxe,uP2,vP2,wP2);
	tP2:=-(uP2*XC1+vP2*YC1+wP2*ZC1)*coefReelsEntiers;
	X1G[1]:=XC1+uP1*rayon1;Y1G[1]:=YC1+vP1*rayon1;Z1G[1]:=ZC1+wP1*rayon1;
	X1G[2]:=XC1-uP1*rayon1;Y1G[2]:=YC1-vP1*rayon1;Z1G[2]:=ZC1-wP1*rayon1;
	X2G[1]:=XC2+uP1*rayon2;Y2G[1]:=YC2+vP1*rayon2;Z2G[1]:=ZC2+wP1*rayon2;
	X2G[2]:=XC2-uP1*rayon2;Y2G[2]:=YC2-vP1*rayon2;Z2G[2]:=ZC2-wP1*rayon2;
	niv1GP4:=(uP4*X1G[1]+vP4*Y1G[1]+wP4*Z1G[1])*coefReelsEntiers+tP4;
	niv2GP4:=(uP4*X2G[1]+vP4*Y2G[1]+wP4*Z2G[1])*coefReelsEntiers+tP4;
end else begin {cas général}
	distCSP:=abs(HauteurCone*sqrt(1-sqr(cosAxeDeBout))/cosAxeDeBout);
	sommetDansContourBase:=distCSP<rayon1+1E-6;
	if not sommetDansContourBase then begin
		produitVectoriel(uP1,vP1,wP1,ab,bb,cb,uP7,vP7,wP7);
		distCmil:=rayon1Carre/distCSP;
		Xmil:=XC1+uP7*distCmil;Ymil:=YC1+vP7*distCmil;Zmil:=ZC1+wP7*distCmil;
		demiCord:=sqrt(rayon1Carre-sqr(distCmil));
		X1G[1]:=Xmil+demiCord*uP1;Y1G[1]:=Ymil+demiCord*vP1;Z1G[1]:=Zmil+demiCord*wP1;
		X1G[2]:=Xmil-demiCord*uP1;Y1G[2]:=Ymil-demiCord*vP1;Z1G[2]:=Zmil-demiCord*wP1;
		produitVectoriel(XS-Xmil,YS-Ymil,ZS-Zmil,uP1,vP1,wP1,uP2,vP2,wP2);
		unitarise3D(uP2,vP2,wP2);
		if not base1Visible then begin uP2:=-uP2;vP2:=-vP2;wP2:=-wP2;end;
		tP2:=-(uP2*XS+vP2*YS+wP2*ZS)*coefReelsEntiers;
		if casCone then begin
			X2G[1]:=XS;Y2G[1]:=YS;Z2G[1]:=ZS;X2G[2]:=XS;Y2G[2]:=YS;Z2G[2]:=ZS;
		end else if casCylindre then begin
			X2G[1]:=X1G[1]-XC2C1;Y2G[1]:=Y1G[1]-YC2C1;Z2G[1]:=Z1G[1]-ZC2C1;
		end else begin X2G[1]:=XS+(X1G[1]-XS)*hauteurCoupee/hauteurcone;
			Y2G[1]:=YS+(Y1G[1]-YS)*hauteurCoupee/hauteurcone;
			Z2G[1]:=ZS+(Z1G[1]-ZS)*hauteurCoupee/hauteurcone;
			X2G[2]:=XS+(X1G[2]-XS)*hauteurCoupee/hauteurcone;
			Y2G[2]:=YS+(Y1G[2]-YS)*hauteurCoupee/hauteurcone;
			Z2G[2]:=ZS+(Z1G[2]-ZS)*hauteurCoupee/hauteurcone;end;
		niv1GP4:=(uP4*X1G[1]+vP4*Y1G[1]+wP4*Z1G[1])*coefReelsEntiers+tP4;
		niv2GP4:=(uP4*X2G[1]+vP4*Y2G[1]+wP4*Z2G[1])*coefReelsEntiers+tP4;
		end;
	end;{fin du cas général du calcul du contour apparent}

if sommetDansContourBase then niveauMinP4:=-niveauMaxP4
else niveauMinP4:=(-hauteurTronc*sinAxeDeBout-rayon2*cosAxeDeBout)*coefReelsEntiers;

{P3 plan de base vers l'extérieur}
uP3:=ab;vP3:=bb;wP3:=cb;tP3:=db*coefReelsEntiers;

{P5,P6: plans sur la tranche contenant les génératrices de contour apparent}
if not sommetDansContourBase then begin
	produitVectoriel
		(X1G[1]-X2G[1],Y1G[1]-Y2G[1],Z1G[1]-Z2G[1],Xdebout,Ydebout,Zdebout,uP5,vP5,wP5);
	if not base1Visible then begin uP5:=-uP5;vP5:=-vP5;wP5:=-wP5;end;
	unitarise3D(uP5,vP5,wP5);tP5:=-(uP5*XS+vP5*YS+wP5*ZS)*coefReelsEntiers;
	produitVectoriel
		(X1G[2]-X2G[2],Y1G[2]-Y2G[2],Z1G[2]-Z2G[2],Xdebout,Ydebout,Zdebout,uP6,vP6,wP6);
	if base1Visible then begin uP6:=-uP6;vP6:=-vP6;wP6:=-wP6;end;
	unitarise3D(uP6,vP6,wP6);tP6:=-(uP6*XS+vP6*YS+wP6*ZS)*coefReelsEntiers;
	end;

{P8 plan orthogonal à P1 et P3 pour avoir un repère orthonormé lié au cône
d'origine le centre de la base}
produitVectoriel(uP1,vP1,wP1,uP3,vP3,wP3,uP8,vP8,wP8);
if produitScalaire3D(uP8,vP8,wP8,Xdebout,Ydebout,Zdebout)<0 then begin
	uP8:=-uP8;vP8:=-vP8;wP8:=-wP8;end;{vecteur vers l'avant}
tP8:=-(uP8*XC1+vP8*YC1+wP8*ZC1)*coefReelsEntiers;
if not basesSurLaTranche then
	coPP3:=-(uP8*Xdebout+vP8*Ydebout+wP8*Zdebout)/(uP3*Xdebout+vP3*Ydebout+wP3*Zdebout);
XC1T:=XC1*coefReelsEntiers;YC1T:=YC1*coefReelsEntiers;ZC1T:=ZC1*coefReelsEntiers;
XC2T:=XC2*coefReelsEntiers;YC2T:=YC2*coefReelsEntiers;ZC2T:=ZC2*coefReelsEntiers;
end;end;
{-----------------------------------------------------------------}
function TtroncDeConeConvexe.aire:real;
begin if casCylindre then aire:=2*pi*rayon1*(rayon1+hauteurTronc)
else if casCone then aire:=2*pi*rayon1*(rayon1+HauteurCone)
else aire:=2*pi*(rayon1Carre+rayon2Carre+rayon1*HauteurCone-rayon2*HauteurCoupee);end;
{-----------------------------------------------------------------}
function TtroncDeConeConvexe.volume:real;
begin if casCylindre then volume:=pi*rayon1Carre*HauteurTronc
else if casCone then volume:=HauteurCone*pi*rayon1Carre/3
else volume:=pi*(HauteurCone*rayon1Carre-HauteurCoupee*rayon2Carre)/3;end;
{-----------------------------------------------------------------}
begin end.








