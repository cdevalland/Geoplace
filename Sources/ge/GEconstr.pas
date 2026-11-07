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
{version delphi du 01-01-2003}
unit Geconstr;
interface
uses windows,math,GCconst,Geconst,baseType,baseProc,GPbasCal,GEbascal,GeensCm,Genumero,
	Getype,GEcovex0,GEtronc,GEcovex2,GEprecon,geLibre,GEfonction,GEmodele,GEmaillage;

procedure ConstruitObjet(fig:PfigureGeospace;num:byte);
procedure ConstruitObjetsLiesAuZoom(fig:PfigureGeospace);
{-----------------------------------------------------------------}
implementation
uses GEcreobj,GEpredes,GEdesfig;
var pointsLieuNonLiesAlexterieur:boolean;

procedure ConstruitPoint(fig:PfigureGeospace;num:byte);
var X0,Y0,Z0,X1,Y1,Z1,X2,Y2,Z2,u,v,w,t,det,R:real;
		i,n1,n2,n3,n4,n5,n6:byte;j:word;
{pour tous les points CR1,CR2,CR3 sont les coordonnées /oxyz}
	function scal(nu,k:byte):real;{scal(1,3): valeur de EX1 affectée dans CR3
	si c'est un scalaire et CR3,CR4,CR5 si c'est un vecteur, et dans ce cas,
	scal ne renvoie que la première coordonnée}
		begin scal:=valeurExpression(fig,num,nu,k);end;
	procedure aff(X,Y,Z:real);{affecte X en CR1,Y en CR2, Z en CR3}
		begin with fig^ do with OC[num] do begin
		CR[nuCR]:=X;CR[nuCR+1]:=Y;CR[nuCR+2]:=Z;end;end;
begin with fig^ do with OC[num] do begin n1:=0;n2:=0;n3:=0;n4:=0;n5:=0;n6:=0;
j:=nuAN;i:=noAN;if i>0 then n1:=AN[j];if i>1 then n2:=AN[j+1];
if i>2 then n3:=AN[j+2];if i>3 then n4:=AN[j+3];
if i>4 then n5:=AN[j+4];if i>5 then n6:=AN[j+5];
case code of
{points mobiles}
	cm_pointLibre:;
	cm_pointMobileDansPlan:coordonneesPlanVersEspace(fig,n1,n2,n3,num);
	cm_PointACoordonneesEntieres{repère n1; coord/n1 en CR4,CR5,CR6}:begin
		coordonneesPdansRxyz(fig,n1,CR4(num),CR5(num),CR6(num),u,v,w);aff(u,v,w);end;
	cm_PointMobileSurSegment:{paramètre en CR4}
		begin t:=CR4(num);extremitesN(n1,n2,X1,Y1,Z1,X2,Y2,Z2);
    aff(X1+t*(X2-X1),Y1+t*(Y2-Y1),Z1+t*(Z2-Z1));end;
	cm_PointMobileSurDroite,cm_PointMobileSurdemiDroite,
		cm_PointaAbscisseEntiere:{paramètre en CR4}begin
		vecteurN(n1,n2,X1,Y1,Z1);HS:=norme3D(X1,Y1,Z1)<1E-10;
		if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		t:=CR4(num);aff(CR1(n1)+t*X1,CR2(n1)+t*Y1,CR3(n1)+t*Z1);end;
	cm_PointMobileSurCercle:{cercle n1, paramètre CR4 radians}
		with PblocConvexe(blocConvexe)^,PcercleConvexe(convexe[OC[n1].nuCvx])^ do begin
		det:=CR4(num);X0:=cos(det);Y0:=sin(det);
		aff(cer_XC+X0*XCP+Y0*XCQ,cer_YC+X0*YCP+Y0*YCQ,cer_ZC+X0*ZCP+Y0*ZCQ);end;
	cm_pointLibreSurSphere:{sphere n1;longitude CR4 degrés;latitude CR5 degrés}
    with PblocConvexe(blocConvexe)^,PsphereConvexe(convexe[OC[n1].nuCvx])^ do begin
		{det longitude en radian, t latitude en radians, R rayon du parallèle}
		det:=CR4(num)*pi/180;t:=CR5(num)*pi/180;R:=rayon*cos(t);
		aff(sph_XC+R*cos(det),sph_YC+R*sin(det),sph_ZC+rayon*sin(t));end;
	cm_PointMobileSurArc:{pt/arc n1 paramètre en CR4}begin
		X0:=CR1(n1);Y0:=CR2(n1);Z0:=CR3(n1);
		X1:=CR8(n1)-X0;Y1:=CR9(n1)-Y0;Z1:=CR10(n1)-Z0;
		produitVectoriel(CR4(n1),CR5(n1),CR6(n1),X1,Y1,Z1,X2,Y2,Z2);
		t:=CR4(num)*CR11(n1);;u:=cos(t);v:=sin(t);
		aff(X0+u*X1+v*X2,Y0+u*Y1+v*Y2,Z0+u*Z1+v*Z2);end;
	cm_pointLibreDansPolygone:begin construitLibreDansPolygone(fig,num);end;
{points repérés}
 {	cm_PointRepereSurCercle:{cerc n1, angle E1,CR3/ox}{begin
		R:=CR3(n1);t:=scal(1,3);if HS then exit;
		if enDegres then t:=t*pi/180;{conversion en radians}
		{aff(CR1(n1)+R*cos(t),CR2(n1)+R*sin(t));end;}
	cm_PointRepereSurDroite:{abscisse en E1/CR4}
		begin t:=scal(1,4);if HS then exit;
		vecteurN(n1,n2,X1,Y1,Z1);HS:=norme3D(X1,Y1,Z1)<1E-10;
		if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		aff(CR1(n1)+t*X1,CR2(n1)+t*Y1,CR3(n1)+t*Z1);end;
	cm_PointRepereEspace{coord(E1/CR4;E2/CR5;E3/CR6) repère n1}:begin
		u:=scal(1,4);if HS then exit;v:=scal(2,5);if HS then exit;
		w:=scal(3,6);if HS then exit;
		coordonneesPdansRxyz(fig,n1,u,v,w,u,v,w);aff(u,v,w);end;
	cm_PointRepereDansPlan{coord(E1/CR4;E2/CR5) plan repéré n1n2n3}:begin
		scal(1,4);if HS then exit;scal(2,5);if HS then exit;
		coordonneesPlanVersEspace(fig,n1,n2,n3,num);end;
{intersections}
	cm_Interdroites:begin vecteurU(n1,n2,X1,Y1,Z1,HS);
		if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		vecteurU(n3,n4,X2,Y2,Z2,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		vecteurN(n1,n3,X0,Y0,Z0);
		produitVectoriel(X1,Y1,Z1,X2,Y2,Z2,u,v,w);
		HS:=norme3D(u,v,w)<1E-8;if HS then begin NumCauseHS:=er_DroitesParalleles;exit;end;
		HS:=abs(produitScalaire3D(X0,Y0,Z0,u,v,w))>1E-8;
		if HS then begin NumCauseHS:=er_DroitesNonCoplanaires;exit;end;
		if abs(u)>1E-10 then t:=(Y0*Z2-Z0*Y2)/u
		else if abs(v)>1E-10 then t:=(Z0*X2-X0*Z2)/v else t:=(X0*Y2-Y0*X2)/w;
		aff(CR1(n1)+t*X1,CR2(n1)+t*Y1,CR3(n1)+t*Z1);end;
	cm_interDroitePlan:begin vecteurU(n1,n2,X1,Y1,Z1,HS);
		if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		equaPlanN(n3,n4,n5,u,v,w,R,HS);if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
		det:=produitScalaire3D(u,v,w,X1,Y1,Z1);
		HS:=abs(det)<1E-8;if HS then begin NumCauseHS:=er_PlanDroiteNonSecants;exit;end;
		t:=-(u*CR1(n1)+v*CR2(n1)+w*CR3(n1)+R)/det;
		aff(CR1(n1)+t*X1,CR2(n1)+t*Y1,CR3(n1)+t*Z1);end;
	cm_InterCC1pt:{cercles n1,n2 n3 connu}interCerclesPointAutre(fig,num);
	cm_InterCC2pts:{cercles n1,n2}interCerclesDeuxPoints(fig,num);
	cm_InterDC1pt:{Dr(n1,n2) Ce(n3) n4 connu}interdroiteCerclePointAutre(fig,num);
	cm_InterDC2pts:{Dr(n1,n2) Ce(n3)}interdroiteCercleDeuxPoints(fig,num);
	cm_InterDroiteSphere1pt:{Dr(n1,n2) S(n3) n4 connu}interdroiteSpherePointAutre(fig,num);
	cm_InterDroiteSphere2pts:{Dr(n1,n2) S(n3)}interdroiteSphereDeuxPoints(fig,num);
{milieu}
	cm_Milieu:milieu(fig,n1,n2,CR[nuCR],CR[nuCR+1],CR[nuCR+2]);
{barycentre}
	cm_barycentre:begin X1:=0;Y1:=0;Z1:=0;t:=0;
		for i:=1 to NoAN do begin u:=scal(i,i+3);if HS then exit;t:=t+u;
			n1:=AN[nuAN+i-1];X1:=X1+u*CR1(n1);Y1:=Y1+u*CR2(n1);Z1:=Z1+u*CR3(n1);end;
		HS:=abs(t)<1E-10;if HS then begin NumCauseHS:=er_BarycentreInexistant;exit;end;
		aff(X1/t,Y1/t,Z1/t);end;
{point placé par distance sur demi-droite}
	cm_PointRepereSurDemiDroite:{sur [n1n2) ou ox ou oy, à E1/CR4 de n1} begin
		t:=scal(1,4);if HS then exit;HS:=t<0;
		if HS then begin NumCauseHS:=er_ActDistanceNegative;exit;end;
		vecteurU(n1,n2,X1,Y1,Z1,HS);if HS then begin NumCauseHS:=er_DemiDroiteInvalide;exit;end;
		t:=t*uniteDeLongueur(num);aff(CR1(n1)+t*X1,CR2(n1)+t*Y1,CR3(n1)+t*Z1);end;

{centres}
	cm_CentreDeGravite:begin HS:=pointsAlignes(fig,n1,n2,n3);
		if HS then begin NumCauseHS:=er_pointsAlignes;exit;end;
		bary3N(fig,n1,n2,n3,num,1,1,1);end;
	cm_CentreCercleInscrit:begin HS:=pointsAlignes(fig,n1,n2,n3);
		if HS then begin NumCauseHS:=er_pointsAlignes;exit;end;
		bary3N(fig,n1,n2,n3,num,normeN(n2,n3),normeN(n1,n3),normeN(n1,n2));end;
	cm_orthocentre,cm_CentreCercleCirconscrit:centreOuCercleDivers(fig,num);
	cm_CentreCerclePredefini:with PblocConvexe(blocConvexe)^,PcercleConvexe(convexe[OC[n1].nuCvx])^ do
  	aff(cer_XC,cer_YC,cer_ZC);

{images: n1 est toujours le numéro de l'antécédent}
	cm_ParPredefinie:{n2}transformePoint
		(fig,n2,CR1(n1),CR2(n1),CR3(n1),CR[nuCR],CR[nuCR+1],CR[nuCR+2]);
	cm_ParTranslation:{vecteur en E1/CR4CR5CR6}begin scal(1,4);if HS then exit;
		aff(CR1(n1)+CR4(num),CR2(n1)+CR5(num),CR3(n1)+CR6(num));end;
	cm_parTranslationPointImage:{Tn2n3(n1)}bary3N(fig,n1,n2,n3,num,1,-1,1);
	cm_ParSymetrieCentrale:{centre n2}bary2N(fig,n1,n2,num,-1,2);
	cm_ParSymetriePlane:{plan n2n3n4}begin
		equaPlanN(n2,n3,n4,u,v,w,R,HS);if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
		t:=-2*(u*CR1(n1)+v*CR2(n1)+w*CR3(n1)+R);
		aff(CR1(n1)+t*u,CR2(n1)+t*v,CR3(n1)+t*w);end;
	cm_ParSymetrieAxiale:{axe n2n3}begin vecteurU(n2,n3,u,v,w,HS);
		if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		t:=u*(CR1(n1)-CR1(n2))+v*(CR2(n1)-CR2(n2))+w*(CR3(n1)-CR3(n2));
		aff(2*(CR1(n2)+t*u)-CR1(n1),2*(CR2(n2)+t*v)-CR2(n1),2*(CR3(n2)+t*w)-CR3(n1));end;
	cm_parRotationAxeAngle:{axe n2n3, angle E1/CR4}begin t:=scal(1,4);if HS then exit;
		vecteurU(n2,n3,u,v,w,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		X0:=CR1(n2);Y0:=CR2(n2);Z0:=CR3(n2);{point de l'axe}
		X1:=CR1(n1);Y1:=CR2(n1);Z1:=CR3(n1);{antécédent}
		det:=u*(X1-X0)+v*(Y1-Y0)+w*(Z1-Z0);{paramètre du projeté sur l'axe}
		X0:=X0+det*u;Y0:=Y0+det*v;Z0:=Z0+det*w;{coordonnées du projeté}
		X1:=X1-X0;Y1:=Y1-Y0;Z1:=Z1-Z0;
		produitVectoriel(u,v,w,X1,Y1,Z1,X2,Y2,Z2);
		if enDegres then t:=t*pi/180;det:=cos(t);R:=sin(t);
		aff(X0+det*X1+R*X2,Y0+det*Y1+R*Y2,Z0+det*Z1+R*Z2);end;
	cm_ParProjectionOrthogonaleSurDroite:{droite n2n3}begin
		vecteurU(n2,n3,u,v,w,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		t:=u*(CR1(n1)-CR1(n2))+v*(CR2(n1)-CR2(n2))+w*(CR3(n1)-CR3(n2));
		aff(CR1(n2)+t*u,CR2(n2)+t*v,CR3(n2)+t*w);end;
	cm_ParProjectionOrthogonaleSurPlan:{plan n2n3n4}begin
		equaPlanN(n2,n3,n4,u,v,w,R,HS);if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
		t:=-(u*CR1(n1)+v*CR2(n1)+w*CR3(n1)+R);
		aff(CR1(n1)+t*u,CR2(n1)+t*v,CR3(n1)+t*w);end;
	cm_ParHomRapport:{hom(n2,E1/CR4)}begin R:=scal(1,4);if HS then exit;
		HS:=abs(R)<1E-10;if HS then begin NumCauseHS:=er_RapportHomothetieNonNul;exit;end;
		bary2N(fig,n1,n2,num,R,1-R);end;
	cm_ParHomImage:{homothetie de centre n2 telle que n3 donne n4}begin
		vecteurN(n2,n3,X1,Y1,Z1);HS:=norme3D(X1,Y1,Z1)<1E-10;
		if HS then begin NumCauseHS:=er_RapportHomothetieNonDefini;exit;end;
		vecteurN(n2,n4,X2,Y2,Z2);HS:=norme3D(X2,Y2,Z2)<1E-10;
		if HS then begin NumCauseHS:=er_RapportHomothetieNonDefini;exit;end;
		HS:=not colineaires3D(X1,Y1,Z1,X2,Y2,Z2);
		if HS then begin NumCauseHS:=er_PointsNonAlignes;exit;end;
		if abs(X1)>abs(Y1) then if abs(X1)>abs(Z1) then t:=X2/X1 else t:=Z2/Z1
			else if abs(Y1)>abs(Z1) then t:=Y2/Y1 else t:=Z2/Z1;
		if (abs(t)>1E10) then begin HS:=true;numCauseHS:=er_RapportHomothetieHorsLimites;exit;end;
		if (abs(t)<1E-10) then begin HS:=true;numCauseHS:=er_RapportHomothetieNonNul;exit;end;
		bary2N(fig,n1,n2,num,t,1-t);end;
	cm_ParProjectionSurPlanParallelementADroite:{plan n2n3n4, droite n5n6}begin
		equaPlanN(n2,n3,n4,u,v,w,R,HS);if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
		vecteurU(n5,n6,X1,Y1,Z1,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		det:=produitScalaire3D(u,v,w,X1,Y1,Z1);
		HS:=abs(det)<1E-8;if HS then begin NumCauseHS:=er_DroiteParalleleAuPlan;exit;end;
		t:=-(u*CR1(n1)+v*CR2(n1)+w*CR3(n1)+R)/det;
		aff(CR1(n1)+t*X1,CR2(n1)+t*Y1,CR3(n1)+t*Z1);
		end;
	else HS:=true;{provisoire}
end;{of case}
if libre then scal(NoEX,NoCR);
	{mise à jour du pas: dernière EX dans dernier CR}
end;end;
{-----------------------------------------------------------------}
procedure ConstruitLigne(fig:PfigureGeospace;num:byte);
var X1,Y1,Z1,X2,Y2,Z2,u,v,w,t,t2,det:real;
		i,n1,n2,n3,n4,n5,n6:byte;j:word;
    S1,S2:PsphereConvexe;
	function scal(nu,k:byte):real;{scal(1,3): valeur de E1 affectée dans CR3
	si c'est un scalaire et CR3,CR4,CR5 si c'est un vecteur, et dans ce cas,
	scal ne renvoie que la première coordonnée}
		begin scal:=valeurExpression(fig,num,nu,k);end;
	procedure aff(k:byte;X:real);            {affecte X en CRk}
		begin with fig^ do CR[OC[num].nuCR+k-1]:=X;end;
begin with fig^ do with OC[num] do begin n1:=0;n2:=0;n3:=0;n4:=0;n5:=0;n6:=0;
j:=nuAN;i:=noAN;if i>0 then n1:=AN[j];if i>1 then n2:=AN[j+1];
if i>2 then n3:=AN[j+2];if i>3 then n4:=AN[j+3];if i>4 then n5:=AN[j+4];
if i>5 then n6:=AN[j+5];
case code of
{droites demi-droites: point en CR1,CR2,CR3
		vecteur directeur unitaire en CR4,CR5,CR6}
  cm_Segments,cm_SegmentNomme:begin aff(1,CR1(n1));aff(2,CR2(n1));aff(3,CR3(n1));
    aff(4,CR1(n2));aff(5,CR2(n2));aff(6,CR3(n2));end;
	cm_Droites2pts,cm_DemiDroites,cm_demiDroiteNommee,cm_DroiteNommeeDeuxPoints:begin
  	aff(1,CR1(n1));aff(2,CR2(n1));aff(3,CR3(n1));vecteurU(n1,n2,X1,Y1,Z1,HS);
		if HS then begin
			if code=cm_DemiDroites then NumCauseHS:=er_DemiDroiteInvalide else NumCauseHS:=er_DroiteInvalide;
			exit;
		end;
		aff(4,X1);aff(5,Y1);aff(6,Z1);end;
	cm_Parallele:{parallele à n1n2 passant par n3}
		 begin aff(1,CR1(n3));aff(2,CR2(n3));aff(3,CR3(n3));
		 vecteurU(n1,n2,X1,Y1,Z1,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		 aff(4,X1);aff(5,Y1);aff(6,Z1);end;
	cm_droitePerpendiculaireAdroite:{perpendiculaire à n1n2 passant par n3}
		begin vecteurU(n1,n2,u,v,w,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		t2:=-(u*CR1(n3)+v*CR2(n3)+w*CR3(n3));
		t:=-(u*CR1(n1)+v*CR2(n1)+w*CR3(n1)+t2);
		X1:=CR1(n1)+t*u-CR1(n3);
		Y1:=CR2(n1)+t*v-CR2(n3);Z1:=CR3(n1)+t*w-CR3(n3);
		HS:=not unitariseSiPossible3D(X1,Y1,Z1);
		if HS then begin NumCauseHS:=er_PointActuellementSurDroite;exit;end;
		aff(1,CR1(n3));aff(2,CR2(n3));aff(3,CR3(n3));aff(4,X1);aff(5,Y1);aff(6,Z1);end;
	cm_droitePerpendiculaireAplan:{perpendiculaire à n1n2n3 passant par n4}
		begin vecteurNU(n1,n2,n3,u,v,w,HS);if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
		aff(1,CR1(n4));aff(2,CR2(n4));aff(3,CR3(n4));aff(4,u);aff(5,v);aff(6,w);end;
	cm_droiteInterPlans:{plan 1 en n1n2n3, plan 2 en n4n5n6}begin
		equaPlanN(n1,n2,n3,X1,Y1,Z1,t,HS);if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
		equaplanN(n4,n5,n6,X2,Y2,Z2,t2,HS);if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
		produitVectoriel(X1,Y1,Z1,X2,Y2,Z2,u,v,w);
		HS:=not unitariseSiPossible3D(u,v,w);if HS then begin NumCauseHS:=er_PlanNonSecants;exit;end;
		aff(4,u);aff(5,v);aff(6,w);
		if abs(u)>abs(v) then begin
			if abs(u)>abs(w) then begin aff(1,0);det:=Y1*Z2-Y2*Z1;
				aff(2,(Z1*t2-Z2*t)/det);aff(3,(Y2*t-Y1*t2)/det);
			end else begin aff(3,0);det:=X1*Y2-X2*Y1;
				aff(1,(Y1*t2-Y2*t)/det);aff(2,(X2*t-X1*t2)/det);
			end;
		end else if abs(v)>abs(w) then begin aff(2,0);det:=Z1*X2-Z2*X1;
			aff(1,(Z2*t-Z1*t2)/det);aff(3,(X1*t2-X2*t)/det);
		end else begin aff(3,0);det:=X1*Y2-X2*Y1;
			aff(1,(Y1*t2-Y2*t)/det);aff(2,(X2*t-X1*t2)/det);end;
		end;
	cm_Bissectrice:{de n1n2n3, sommet n2}begin
		vecteurU(n2,n1,X1,Y1,Z1,HS);if HS then begin NumCauseHS:=er_ActAngleNonDefini;exit;end;
		vecteurU(n2,n3,X2,Y2,Z2,HS);if HS then begin NumCauseHS:=er_ActAngleNonDefini;exit;end;

		X1:=X1+X2;Y1:=Y1+Y2;Z1:=Z1+Z2;
		HS:=not unitariseSiPossible3D(X1,Y1,Z1);{angle plat}
		if HS then begin NumCauseHS:=er_BissectriceNonDefinie;exit;end;
		aff(1,CR1(n2));aff(2,CR2(n2));aff(3,CR3(n2));aff(4,X1);aff(5,Y1);aff(6,Z1);end;
	cm_DroiteImage:{image de (n1n2) par n3}begin
		vecteurU(n1,n2,X1,Y1,Z1,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		transformeVecteur(fig,n3,X1,Y1,Z1,X1,Y1,Z1);
		HS:=not unitariseSiPossible3D(X1,Y1,Z1);if HS then exit;
		{je laisse motif indéterminé car en principe cela ne doit pas se produire}
		aff(4,X1);aff(5,Y1);aff(6,Z1);
		transformePoint(fig,n3,CR1(n1),CR2(n1),CR3(n1),X1,Y1,Z1);
		aff(1,X1);aff(2,Y1);aff(3,Z1);end;
	cm_droiteVecteurDirecteur:begin X1:=scal(1,4);if HS then exit;
		{vecteur directeur en E1/CR4,CR5,CR6}Y1:=CR5(num);Z1:=CR6(num);
		HS:=not unitariseSiPossible3D(X1,Y1,Z1);if HS then begin NumCauseHS:=er_VecteurNul;exit;end;
		aff(1,CR1(n1));aff(2,CR2(n1));aff(3,CR3(n1));
		aff(4,X1);aff(5,Y1);aff(6,Z1);end;
	cm_DroiteAvecRepere:begin
		aff(1,CR1(n1));aff(2,CR2(n1));aff(3,CR3(n1));{origine n1}
		scal(1,7);{vecteur unité en E1/ CR7,CR8,CR9}if HS then exit;
		X1:=CR7(num);Y1:=CR8(num);Z1:=CR9(num);
		t:=norme3D(X1,Y1,Z1);HS:=t<1E-10;
		if HS then begin NumCauseHS:=er_VecteurDuRepereNul;exit;end;
		aff(4,X1/t);aff(5,Y1/t);aff(6,Z1/t);{vect.unitaire/oxyz en CR4,CR5,CR6}
		scal(2,10){pas de graduation en E2/ CR10};if HS then exit;
		scal(3,11){Xmin};if HS then exit;scal(4,12){Xmax};if HS then exit;end;

{courbes NbPtMax en E3/CR1, NbPt effectif en CR2, repère n1,(+n2n3 pour graphe)
	bornes en E1/CR3, E2,CR4, calculs en E4/CR5, E5/CR6, E6/CR7}
	cm_CourbeParametree,cm_grapheFonction:begin if not GD.Adessiner then exit;
		scal(1,3);if HS then exit;scal(2,4);if HS then exit;scal(3,1);if HS then exit;
		construitGraphe(fig,num);end;

{arc centre en CR1,CR2,CR3,	vecteur normal unitaire en CR4,CR5,CR6,
	 rayon en CR7, origine en CR8,CR9,CR10, angle en radians en CR11}
	cm_ArcAxeOrigineExtremite:{axe n1n2, origine n3, extrémité n4}construitArc(fig,num);

{cercle centre en CR1,CR2,CR3,	vecteur normal unitaire en CR4,CR5,CR6,
	 rayon en CR7, point du cercle en CR8,CR9,CR10
   Ces 10 nombres sont présents pour des cercles issus de prototypes.
   Ils sont aussi dans l'objet convexe associé qui contient les mêmes données:
   cer_XC,cer_YC,cer_ZC,cer_a,cer_b,cer_c,rayon,cer_XP,cer_YP,cer_ZP.
   Pour les cercles définis ci-dessous, le transfert des 10 nombres aux champs
   de l'objet convexe est assuré par la procédure calculeCercleConvexe de GEcovex2
   appelée à la fin de cette procédure construitLigne}
	cm_CerPlanCentreRayon:{plan n1n2n3, centre n4, rayon E1/CR11} begin
		equaPlanN(n1,n2,n3,u,v,w,t,HS);if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
		X1:=CR1(n4);Y1:=CR2(n4);Z1:=CR3(n4);
		HS:=abs(u*X1+v*Y1+w*Z1+t)>1E-6;if HS then begin NumCauseHS:=er_CentreNonDansPlan;exit;end;
		det:=scal(1,11);if HS then exit;
		HS:=det<1E-10;if HS then begin NumCauseHS:=er_RayonPositifouNul;exit;end;
		aff(1,X1);aff(2,Y1);aff(3,Z1);aff(4,u);aff(5,v);aff(6,w);
		det:=det*uniteDeLongueur(num);aff(7,det);{rayon}
		vecteurOrthogonalUnitaire(u,v,w,X2,Y2,Z2);
		aff(8,X1+det*X2);aff(9,Y1+det*Y2);aff(10,Z1+det*Z2);{point du cercle}
		end;
	cm_cerPlanCentrePoint:{plan n1n2n3, centre n4, point n5}begin
		equaPlanN(n1,n2,n3,u,v,w,t,HS);if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
		X1:=CR1(n4);Y1:=CR2(n4);Z1:=CR3(n4);
		HS:=abs(u*X1+v*Y1+w*Z1+t)>1E-6;if HS then begin NumCauseHS:=er_CentreNonDansPlan;exit;end;
		X2:=CR1(n5);Y2:=CR2(n5);Z2:=CR3(n5);
		HS:=abs(u*X2+v*Y2+w*Z2+t)>1E-6;if HS then begin NumCauseHS:=er_PointNonDansPlan;exit;end;
		det:=norme3D(X2-X1,Y2-Y1,Z2-Z1);HS:=det=0;if HS then begin NumCauseHS:=er_PointCentreConfondus;exit;end;
		aff(1,X1);aff(2,Y1);aff(3,Z1);aff(4,u);aff(5,v);aff(6,w);
		aff(7,det);aff(8,X2);aff(9,Y2);aff(10,Z2);end;
	cm_cerAxePoint:{axe n1n2, point n3}begin
		vecteurU(n1,n2,u,v,w,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		aff(4,u);aff(5,v);aff(6,w);{vecteur normal unitaire}
		X2:=CR1(n3);Y2:=CR2(n3);Z2:=CR3(n3);
		aff(8,X2);aff(9,Y2);aff(10,Z2);{point du cercle}
		t:=-(u*X2+v*Y2+w*Z2);{4° coef de l'équation du plan}
		t2:=-(u*CR1(n1)+v*CR2(n1)+w*CR3(n1)+t);{paramètre du centre sur l'axe}
		X1:=CR1(n1)+t2*u;Y1:=CR2(n1)+t2*v;Z1:=CR3(n1)+t2*w;{coord. centre}
		aff(1,X1);aff(2,Y1);aff(3,Z1);
		det:=norme3D(X2-X1,Y2-Y1,Z2-Z1);HS:=det=0;{rayon}
		if HS then begin NumCauseHS:=er_PointSurAxe;exit;end;
		aff(7,det);end;
	cm_CerCirconscrit,cm_CerInscrit:{n1n2n3} centreOuCercleDivers(fig,num);
	cm_interPlanSphere:{sphere n1 plan n2n3n4}
  	with PblocConvexe(blocConvexe)^,PsphereConvexe(convexe[OC[n1].nuCvx])^ do begin
		equaPlanN(n2,n3,n4,u,v,w,t,HS);if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
		X1:=sph_XC;Y1:=sph_YC;Z1:=sph_ZC;
		t2:=u*X1+v*Y1+w*Z1+t;
		det:=sqr(rayon)-sqr(t2);
		HS:=det<=0;if HS then begin NumCauseHS:=er_PlanSphereNonSecants;exit;end;
		det:=sqrt(det);
		aff(4,u);aff(5,v);aff(6,w);aff(7,det);{vecteur normal et rayon}
		{centre}X1:=X1-t2*u;Y1:=Y1-t2*v;Z1:=Z1-t2*w;
		aff(1,X1);aff(2,Y1);aff(3,Z1);
		vecteurOrthogonalUnitaire(u,v,w,X2,Y2,Z2);
		aff(8,X1+det*X2);aff(9,Y1+det*Y2);aff(10,Z1+det*Z2);{point du cercle}
		end;
	cm_cercleInterSpheres:	with PblocConvexe(blocConvexe)^ do begin {sphères n1 et n2}
    S1:=PsphereConvexe(convexe[OC[n1].nuCvx]);S2:=PsphereConvexe(convexe[OC[n2].nuCvx]);
    X1:=S2.sph_XC-S1.sph_XC;Y1:=S2.sph_YC-S1.sph_YC;Z1:=S2.sph_ZC-S1.sph_ZC;{Vecteur O1O2}
		det:=norme3D(X1,Y1,Z1);HS:=det<1E-6;{det=O1O2 sphères concentriques}
		if HS then begin numCauseHS:=er_spheresNonSecantes;exit;end;
		t2:=(sqr(S1.rayon)-sqr(S2.rayon)+sqr(det))/(2*det);{mes alg de O1H}
		u:=X1/det;v:=Y1/det;w:=z1/det;{vecteur normal du cercle}
		X1:=CR1(n1)+u*t2;Y1:=CR2(n1)+v*t2;Z1:=CR3(n1)+w*t2;{centre du cercle}
		det:=sqr(S1.rayon)-sqr(t2);{carré du rayon}
		HS:=det<=0;if HS then begin NumCauseHS:=er_spheresNonSecantes;exit;end;
		det:=sqrt(det);
		aff(1,X1);aff(2,Y1);aff(3,Z1);{centre}
		aff(4,u);aff(5,v);aff(6,w);aff(7,det);{vecteur normal et rayon}
		vecteurOrthogonalUnitaire(u,v,w,X2,Y2,Z2);
		aff(8,X1+det*X2);aff(9,Y1+det*Y2);aff(10,Z1+det*Z2);{point du cercle}
		end;
	cm_polygoneRegulier:{axe n1n2, base de sommet n3, nombre de côtés E1/CR1}
		 begin t:=scal(1,1);if HS then exit;calculePolyedreConvexe(fig,num);end;
	cm_polygoneConvexeParSommets,cm_sectionPlanPolyedre,cm_polygoneImage,
		cm_polygoneEnveloppe:calculePolyedreConvexe(fig,num);
  cm_grapheFonctionA2variables:begin scal(1,1);if HS then exit;scal(2,2);if HS then exit;
    scal(3,3);if HS then exit;scal(4,4);if HS then exit;
    scal(5,5);if HS then exit;scal(6,6);if HS then exit;
  	construitMaillageGrapheFonctionA2variables(fig,num);end;
end; {case code of}
if (genre=ge_cercle)and not HS then calculeCercleConvexe(fig,num);
end;end;
{-----------------------------------------------------------------}
procedure CalculeHS(fig:PfigureGeospace;num:byte);
var i,NbAnte:byte;listeAnte:array40byte;ensAnteHorsExpression:byteSet;
begin with fig^ do with OC[num] do begin HS:=false;
if code in enscmObjetsDonnes then begin HS:=true;exit;end;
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
if HS and(code=cm_LieuA2pilotes)and (OC[AN1(num)].HS or OC[AN2(num)].HS)then HS:=false;
if HS then NumCauseHS:=er_antecedentInvalide;
end;end;
{-----------------------------------------------------------------}
procedure ConstruitNonLieu(fig:PfigureGeospace;num:byte);
var X1,Y1,Z1,X2,Y2,Z2,u,v,w,t:real;npremier:integer;
		i,n1,n2,n3,n4,n5{,n6}:byte;j,n:word;
	function scal(nu,k:byte):real;{scal(1,3): valeur de E1 affectée dans CR3
	si c'est un scalaire et CR3,CR4,CR5 si c'est un vecteur, et dans ce cas,
	scal ne renvoie que la première coordonnée}
		begin scal:=valeurExpression(fig,num,nu,k);end;
	procedure aff(k:byte;X:real);            {affecte X en CRk}
		begin with fig^ do CR[OC[num].nuCR+k-1]:=X;end;
begin with fig^ do with OC[num] do begin
n1:=0;n2:=0;n3:=0;n4:=0;n5:=0;
calculeHS(fig,num);
if HS then begin NumCauseHS:=er_AntecedentInvalide;exit;end;
if genre=ge_point then begin construitPoint(fig,num);exit;end;
if code =cm_Segments then exit;
if code in ensCmLignes then begin construitLigne(fig,num);exit;end;
j:=nuAN;i:=noAN;if i>0 then n1:=AN[j];if i>1 then n2:=AN[j+1];
if i>2 then n3:=AN[j+2];if i>3 then n4:=AN[j+3];if i>4 then n5:=AN[j+4];
{if i>5 then n6:=AN[j+5];}
case code of
{repère: origine en (CR1,CR2,CR3), premier vecteur de base en (CR4,CR5,CR6),
	deuxième vecteur de base en (CR7,CR8,CR9),
	troisième vecteur de base en (CR10,CR11,CR12)}
 cm_Repere:{origine n1, vecteur 1 en E1/CR4,CR5,CR6, vecteur 2 en E2/CR7,CR8,CR9
		vecteur 3 en E3/CR10,CR11,CR12}begin
		scal(1,4);if HS then exit;scal(2,7);if HS then exit;scal(3,10);if HS then exit;
		HS:=abs(determinant(CR4(num),CR5(num),CR6(num),CR7(num),CR8(num),CR9(num),
			CR10(num),CR11(num),CR12(num)))<1E-6;
		if HS then begin NumCauseHS:=er_VecteursCoplanaires;exit;end;
		aff(1,CR1(n1));aff(2,CR2(n1));aff(3,CR3(n1));{coordonnées de l'origine n1}
	end;
	{plans: vecteur normal unitaire en CR1,CR2,CR3
	et en CR4, dernier coefficient de l'équation sous la forme aX+bY+cZ+d=0]}
	cm_planParallele:{point n1, plan en n2,n3,n4}begin
		vecteurNU(n2,n3,n4,X1,Y1,Z1,HS);if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
		aff(1,X1);aff(2,Y1);aff(3,Z1);aff(4,-(X1*CR1(n1)+Y1*CR2(n1)+Z1*CR3(n1)));end;
	cm_planPerpendiculaire:{point n1, droite n2,n3}begin
		vecteurU(n2,n3,X1,Y1,Z1,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		aff(1,X1);aff(2,Y1);aff(3,Z1);aff(4,-(X1*CR1(n1)+Y1*CR2(n1)+Z1*CR3(n1)));end;
	cm_planMediateur:begin vecteurU(n1,n2,u,v,w,HS);
		if HS then begin NumCauseHS:=er_PointsConfondus;exit;end;
		aff(1,u);aff(2,v);aff(3,w);milieu(fig,n1,n2,X1,Y1,Z1);
		aff(4,-(u*X1+v*Y1+w*Z1));end;
	cm_planEquation:begin{repere n1, équation complète en E1,
		A+D en E2/CR5, B+D en E3/CR6, C+D en E4/CR7, D en E5/CR8}
		u:=scal(2,5);if HS then exit;v:=scal(3,6);if HS then exit;
		w:=scal(4,7);if HS then exit;t:=scal(5,8);if HS then exit;
		u:=u-t;v:=v-t;w:=w-t;{on se ramène à uX+vY+wZ+t=0}
		X1:=norme3D(u,v,w);HS:=X1<1E-10;if HS then begin NumCauseHS:=er_ActABCtousTroisNuls;exit;end;
		u:=u/X1;v:=v/X1;w:=w/X1;t:=t/X1;
		if n1<>numRxyz then begin
			pointDePlan(u,v,w,t,X1,Y1,Z1);coordonneesPdansRxyz(fig,n1,X1,Y1,Z1,X1,Y1,Z1);
			vecteurOrthogonalUnitaire(u,v,w,X2,Y2,Z2);
			produitVectoriel(u,v,w,X2,Y2,Z2,u,v,w);
			coordonneesVdansRxyz(fig,n1,u,v,w,u,v,w);
			coordonneesVdansRxyz(fig,n1,X2,Y2,Z2,X2,Y2,Z2);
			produitVectoriel(u,v,w,X2,Y2,Z2,u,v,w);
			unitarise3D(u,v,w);t:=-(u*X1+v*Y1+w*Z1);end;
		aff(1,u);aff(2,v);aff(3,w);aff(4,t);end;
	cm_planRepere:begin{origine n1 en CR11CR12CR13, V1 en E1/CR5CR6CR7,
		V2 en E2/CR8CR9CR10}
		scal(1,5);if HS then exit;scal(2,8);if HS then exit;
		produitVectoriel(CR5(num),CR6(num),CR7(num),CR8(num),CR9(num),CR10(num),u,v,w);
		HS:=not unitariseSiPossible3D(u,v,w);
		if HS then begin NumCauseHS:=er_VecteursColineaires;exit;end;
		aff(1,u);aff(2,v);aff(3,w);aff(4,-(u*CR1(n1)+v*CR2(n1)+w*CR3(n1)));
		aff(11,CR1(n1));aff(12,CR2(n1));aff(13,CR3(n1));end;
	cm_planParalleleA2droites:begin{point n1 droites n2n3 et n4n5}
		vecteurU(n2,n3,X1,Y1,Z1,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		vecteurU(n4,n5,X2,Y2,Z2,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		produitVectoriel(X1,Y1,Z1,X2,Y2,Z2,u,v,w);
		HS:=not unitariseSiPossible3D(u,v,w);if HS then begin NumCauseHS:=er_DroitesParalleles;exit;end;
		aff(1,u);aff(2,v);aff(3,w);aff(4,-(u*CR1(n1)+v*CR2(n1)+w*CR3(n1)));
		end;
	cm_PlanNommeTroisPoints:{plan n1n2n3} begin
		vecteurNU(n1,n2,n3,u,v,w,HS);if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
		aff(1,u);aff(2,v);aff(3,w);aff(4,-(u*CR1(n1)+v*CR2(n1)+w*CR3(n1)));end;
	cm_planPointDroite:{point n1, droite (n2n3)}begin
		vecteurU(n2,n3,X1,Y1,Z1,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		X2:=CR1(n2)-CR1(n1);Y2:=CR2(n2)-CR2(n1);Z2:=CR3(n2)-CR3(n1);
		produitVectoriel(X1,Y1,Z1,X2,Y2,Z2,u,v,w);
		HS:=not unitariseSiPossible3D(u,v,w);
		if HS then begin NumCauseHS:=er_pointActuellementSurDroite;exit;end;
		aff(1,u);aff(2,v);aff(3,w);aff(4,-(u*CR1(n1)+v*CR2(n1)+w*CR3(n1)));
		end;
	cm_planDeuxDroites:{droites (n1n2) et (n3n4)}begin
		vecteurU(n1,n2,X1,Y1,Z1,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		vecteurU(n3,n4,X2,Y2,Z2,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		produitVectoriel(X1,Y1,Z1,X2,Y2,Z2,u,v,w);
		X2:=CR1(n3)-CR1(n1);Y2:=CR2(n3)-CR2(n1);Z2:=CR3(n3)-CR3(n1);
		HS:=not unitariseSiPossible3D(u,v,w);{pas encore HS en fait droites parallèles}
		if HS then begin{droites parallèles}
			produitVectoriel(X1,Y1,Z1,X2,Y2,Z2,u,v,w);
			HS:=not unitariseSiPossible3D(u,v,w);{ce coup-ci, c'est sûr: droites confondues}
			if HS then begin numCauseHS:=er_droitesConfondues;exit;end;
		end else begin{droites non parallèles}
			HS:=abs(produitScalaire3D(X2,Y2,Z2,u,v,w))>1E-8;
		if HS then begin NumCauseHS:=er_DroitesNonCoplanaires;exit;end;
			end;
		aff(1,u);aff(2,v);aff(3,w);aff(4,-(u*CR1(n1)+v*CR2(n1)+w*CR3(n1)));
		end;

	{vecteurs: coordonnées/Roxyz en CR1,CR2,CR3}
	cm_CalculVectoriel:scal(1,1);{vecteur E1 en CR1,CR2,CR3}
	cm_VecteurRepere:{repère n1 coordonnees en E1/CR4, E2/CR5, E3,CR6}begin
		X1:=scal(1,4);if HS then exit;Y1:=scal(2,5);if HS then exit;
		Z1:=scal(3,6);if HS then exit;
		coordonneesVdansRxyz(fig,n1,X1,Y1,Z1,X1,Y1,Z1);
		aff(1,X1);aff(2,Y1);aff(3,Z1);end;
	cm_UniteDeLongueur:begin scal(1,2);if HS then exit;
		t:=norme3D(CR2(num),CR3(num),CR4(num));HS:=t<1E-10;
		if HS then NumCauseHS:=er_UniteDeLongueurNonNul;
		aff(1,t);end;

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
		 aff(1,v);if u<>0 then aff(4,(v-X1)/u);end;
	cm_VariableReelle:
		{abscisse CR4 sur [E1/CR2,E2/CR3]}begin
		X1:=scal(1,2);if HS then exit;
		X2:=scal(2,3);if HS then exit;
		aff(1,X1+CR4(num)*(X2-X1));
		end;
	cm_CalRayonCercle,cm_CalAireTriangle,cm_CalDistancePointPlan,
		cm_CalDistancePointDroite,cm_CalAireConvexe,cm_CalAbscissePointSurDroite,
		cm_CalAngleGeometrique,cm_CalVolumeSolide,cm_CalAbscissePointEspace,
		cm_CalOrdonneePointEspace,cm_CalAbscisseVecteur,cm_CalOrdonneeVecteur,
		cm_calCoteVecteur,cm_calCotePointEspace,cm_perimetrePolygone:
		executeCalcul(fig,num);
 cm_indicePremierNul:begin calculIndicePremierNul(fig,n1,HS,npremier);
    if HS then numCauseHS:=er_indicePremierNulInvalide;
    if not HS then aff(1,npremier);end;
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
{transformations:
	X'= CR1+CR2*X +CR3*Y +CR4*Z
	Y'= CR5+CR6*X +CR7*Y +CR8*Z
	Y'= CR9+CR10*X +CR11*Y +CR12*Z}
	cm_Translation:{vecteur E1/CR1,CR5,CR9}begin scal(1,1);if HS then exit;
	{scal envoie les 2°3° coordonnée en CR2,CR3 au lieu de CR5,CR9, il faut corriger}
	 aff(5,CR[nuCR+1]);aff(9,CR[nuCR+2]);aff(2,1);aff(3,0);end;
	cm_translationPointImage:begin vecteurN(n1,n2,X1,Y1,Z1);
		aff(1,X1);aff(5,Y1);aff(9,Z1);end;
	cm_Composee:{n2 o n1}begin j:=OC[n2].nuCR-1;n:=OC[n1].nuCR-1;
		aff(1,CR[j+1]+CR[j+2]*CR[n+1]+CR[j+3]*CR[n+5]+CR[j+4]*CR[n+9]);
		aff(2,CR[j+2]*CR[n+2]+CR[j+3]*CR[n+6]+CR[j+4]*CR[n+10]);
		aff(3,CR[j+2]*CR[n+3]+CR[j+3]*CR[n+7]+CR[j+4]*CR[n+11]);
		aff(4,CR[j+2]*CR[n+4]+CR[j+3]*CR[n+8]+CR[j+4]*CR[n+12]);
		aff(5,CR[j+5]+CR[j+6]*CR[n+1]+CR[j+7]*CR[n+5]+CR[j+8]*CR[n+9]);
		aff(6,CR[j+6]*CR[n+2]+CR[j+7]*CR[n+6]+CR[j+8]*CR[n+10]);
		aff(7,CR[j+6]*CR[n+3]+CR[j+7]*CR[n+7]+CR[j+8]*CR[n+11]);
		aff(8,CR[j+6]*CR[n+4]+CR[j+7]*CR[n+8]+CR[j+8]*CR[n+12]);
		aff(9,CR[j+9]+CR[j+10]*CR[n+1]+CR[j+11]*CR[n+5]+CR[j+12]*CR[n+9]);
		aff(10,CR[j+10]*CR[n+2]+CR[j+11]*CR[n+6]+CR[j+12]*CR[n+10]);
		aff(11,CR[j+10]*CR[n+3]+CR[j+11]*CR[n+7]+CR[j+12]*CR[n+11]);
		aff(12,CR[j+10]*CR[n+4]+CR[j+11]*CR[n+8]+CR[j+12]*CR[n+12]);end;
	cm_SymetrieCentrale:{/n1}begin aff(1,2*CR1(n1));aff(5,2*CR2(n1));
		aff(9,2*CR3(n1));end;
	cm_SymetrieAxiale:{/(n1n2)}begin
		vecteurU(n1,n2,X2,Y2,Z2,HS);
		if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		X1:=CR1(n1);Y1:=CR2(n1);Z1:=CR3(n1);u:=X1*X2+Y1*Y2+Z1*Z2;
		CR[nuCR]:=2*(X1-X2*u); CR[nuCR+4]:=2*(Y1-Y2*u);CR[nuCR+8]:=2*(Z1-Z2*u);
		CR[nuCR+1]:=2*sqr(X2)-1;CR[nuCR+2]:=2*X2*Y2;CR[nuCR+3]:=2*X2*Z2;
		CR[nuCR+5]:=2*Y2*X2;CR[nuCR+6]:=2*sqr(Y2)-1;CR[nuCR+7]:=2*Y2*Z2;
		CR[nuCR+9]:=2*Z2*X2;CR[nuCR+10]:=2*Z2*Y2;CR[nuCR+11]:=2*sqr(Z2)-1;end;
	cm_SymetriePlane:{/(n1n2n3)}begin
		equaplanN(n1,n2,n3,u,v,w,t,HS);
		if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
		CR[nuCR]:=-2*t*u; CR[nuCR+4]:=-2*t*v;CR[nuCR+8]:=-2*t*w;
		CR[nuCR+1]:=1-2*sqr(u);CR[nuCR+2]:=-2*u*v;CR[nuCR+3]:=-2*u*w;
		CR[nuCR+5]:=-2*u*v;CR[nuCR+6]:=1-2*sqr(v);CR[nuCR+7]:=-2*v*w;
		CR[nuCR+9]:=-2*u*w;CR[nuCR+10]:=-2*v*w;CR[nuCR+11]:=1-2*sqr(w);end;
	cm_HomothetieDefinieParRapport:{centre n1 rapport E1/CR1}begin
		t:=scal(1,2);if HS then exit;{rapport t}
		HS:=abs(t)<1E-6;if HS then begin NumCauseHS:=er_RapportHomothetieNonNul;exit;end;
		u:=1-t;aff(1,u*CR1(n1));aff(5,u*CR2(n1));aff(9,u*CR3(n1));
		aff(7,t);aff(12,t);end;
	cm_HomothetieDefinieParImage:{centre n1, n2 donne n3)}begin
		vecteurN(n1,n2,X1,Y1,Z1);HS:=norme3D(X1,Y1,Z1)<1E-10;
		if HS then begin NumCauseHS:=er_RapportHomothetieNonDefini;exit;end;
		vecteurN(n1,n3,X2,Y2,Z2);HS:=norme3D(X2,Y2,Z2)<1E-10;
		if HS then begin NumCauseHS:=er_RapportHomothetieNonDefini;exit;end;
		HS:=not colineaires3D(X1,Y1,Z1,X2,Y2,Z2);
		if HS then begin NumCauseHS:=er_PointsNonAlignes;exit;end;
		if abs(X1)>abs(Y1) then if abs(X1)>abs(Z1) then t:=X2/X1 else t:=Z2/Z1
			else if abs(Y1)>abs(Z1) then t:=Y2/Y1 else t:=Z2/Z1;
		if (abs(t)>1E10) then begin HS:=true;numCauseHS:=er_RapportHomothetieHorsLimites;exit;end;
		if (abs(t)<1E-10) then begin HS:=true;numCauseHS:=er_RapportHomothetieNonNul;exit;end;
		aff(2,t);aff(7,t);aff(12,t);u:=1-t;
		aff(5,u*CR1(n1));aff(9,u*CR2(n1));aff(9,u*CR3(n1));end;
	cm_RotAngleNum:{axe n1n2, angle en E1/CR13}begin
		vecteurU(n1,n2,X1,Y1,Z1,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		t:=scal(1,13);if HS then exit;defAnalRotAngle(fig,num,t,X1,Y1,Z1);end;
	cm_RotAxePointImage:{axe n1n2, points du dièdre n3 et n4}begin
		vecteurU(n1,n2,u,v,w,HS);if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
		vecteurN(n1,n3,X1,Y1,Z1);produitVectoriel(X1,Y1,Z1,u,v,w,X1,Y1,Z1);
		HS:=not unitariseSiPossible3D(X1,Y1,Z1);
		if HS then begin NumCauseHS:=er_AngleRotationNonDefini;exit;end;
		vecteurN(n1,n4,X2,Y2,Z2);produitVectoriel(X2,Y2,Z2,u,v,w,X2,Y2,Z2);
		HS:=not unitariseSiPossible3D(X2,Y2,Z2);
		if HS then begin NumCauseHS:=er_AngleRotationNonDefini;exit;end;
		t:=arcCos(X1*X2+Y1*Y2+Z1*Z2);
		if determinant(X1,Y1,Z1,X2,Y2,Z2,u,v,w)<0 then t:=-t;
		defAnalRotAngle(fig,num,t,u,v,w);end;
	{affichages: coordonnées écran en CR1,CR2; Nb décimales en E1/CR3}
	cm_F9ScalaireDejaDefini:{scalaire n1}begin t:=scal(1,3);if HS then exit;
		if t<0 then t:=0;if t>6 then t:=6;t:=round(t);aff(3,t);end;
	cm_affichageLongueurSegment:{segment n1n2, longueur en CR4}begin
		t:=scal(1,3);if HS then exit;if t<0 then t:=0;
		if t>6 then t:=6;t:=round(t);aff(3,t);
		aff(4,normeN(n1,n2)/uniteDeLongueur(num));end;
	cm_F9CoordonneesPoint:{repere n1, point n2, coordonnees en CR4,CR5,CR6}
		begin t:=scal(1,3);if HS then exit;if t<0 then t:=0;if t>6 then t:=6;
		t:=round(t);aff(3,t);executeCalcul(fig,num);end;
	cm_AffichageEquationPlan:{repere n1, plan n2n3n4,
		A,B,C,D de la forme AX+BY+CZ=D enCR4,CR5,CR6,CR7}begin
		t:=scal(1,3);if HS then exit;
		if t<0 then t:=0;if t>6 then t:=6;t:=round(t);aff(3,t);
		calculeEquationPlanPourAffichage(fig,num);end;

	cm_comRepetition:begin t:=scal(1,1);if HS then exit;
		HS:=(t<1)or(t>1E8)or(t<>round(t));end;
	cm_comPlanDeFace:{plan n1n2n3}begin equaPlanN(n1,n2,n3,u,v,w,t,HS);
		if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
		aff(1,u);aff(2,v);aff(3,w);{vecteur normal en CR1,CR2,CR3}end;
	cm_comRotationRelative:{vecteur unitaire en E1,CR1,CR2,CR3 angle en E2,CR5,
		angle en radian en CR4}begin scal(1,1);if HS then exit;
		t:=scal(2,5);if HS then exit;
		u:=CR1(num);v:=CR2(num);w:=CR3(num);HS:=not unitariseSiPossible3D(u,v,w);
		if HS then begin NumCauseHS:=er_VecteurAxial;exit;end;
		aff(1,u);aff(2,v);aff(3,w);if enDegres then t:=t*pi/180;aff(4,t);end;
	cm_comRotationAbsolue:{vecteur en E1/CR5,E2/CR6,E3/CR7, unitaire en CR1,CR2,CR3
		angle en E4,CR8, angle en radian en CR4}begin u:=scal(1,5);if HS then exit;
		v:=scal(2,6);if HS then exit;w:=scal(3,7);if HS then exit;
		t:=scal(4,8);if HS then exit;HS:=not unitariseSiPossible3D(u,v,w);
		if HS then begin NumCauseHS:=er_VecteurAxial;exit;end;
		aff(1,u);aff(2,v);aff(3,w);if enDegres then t:=t*pi/180;aff(4,t);end;
	cm_comProjectionOblique:begin t:=scal(1,1);if HS then exit;
		HS:=abs(t)>2;if HS then begin NumCauseHS:=er_ValeurHorsLimites;exit;end;
		t:=scal(2,2);if HS then exit;
		HS:=abs(t)>2;if HS then NumCauseHS:=er_ValeurHorsLimites
		end;
  cm_comTableauDeValeurs:begin scal(1,1){valeur initiale};if HS then exit;
    scal(2,2){pas de calcul};if HS then exit;
    t:=scal(3,3){nombre de lignes};if HS then exit;
    HS:=(t<1)or(t>500)or(abs(t-round(t))>1E-8);if HS then NumCauseHS:=er_ValeurHorsLimites;
    if HS then exit;
    for i:=1 to NoAN do begin t:=scal(i+3,i+3);if HS then exit;
      HS:=(t<-0.1)or(t>6.1)or(abs(t-round(t))>1E-8);if HS then NumCauseHS:=er_ValeurHorsLimites;
    	if HS then exit;end;
    end;  
	cm_polyedreConvexe,cm_InterPolyedreDemiEspace,cm_InterPolyedres,cm_polyedreImage,
		cm_polyedreEnveloppe:calculePolyedreConvexe(fig,num);
	cm_prismeRegulier,cm_pyramideReguliere:{axe n1n2, hauteur E1/CR1 puis CR3 en tenant
		 compte de l'unité de longueur, base de sommet n3, nombre de côtés E2/CR2}
		 begin t:=scal(1,1);if HS then exit;scal(2,2);if HS then exit;
		 HS:=t<1E-6;if HS then begin NumCauseHS:=er_HauteurPositive;exit;end;
		 aff(3,t*uniteDeLongueur(num));{hauteur}
		 calculePolyedreConvexe(fig,num);end;
	cm_patronPolyedre:begin t:=scal(1,1);if HS then exit;
		HS:=(t<0)or(t>1);if HS then begin NumCauseHS:=er_ValeurHorsLimites;exit;end;
		calculePatronPolyedre(fig,num);end;
	cm_cylindreAxeRayon:{axe n1n2;rayon E1/CR1}begin
		scal(1,1);if HS then exit;calculeTroncDeCone{calculeCylindre}(fig,num);end;
	cm_cone:{sommet n1;centre de la base n2;rayon E1/CR1}begin
		scal(1,1);if HS then exit;calculeTroncDeCone{calculeCone}(fig,num);end;
	cm_troncDeCone:{centres n1,n2;rayons E1/CR1 E2/CR2}begin
		scal(1,1);if HS then exit;scal(2,2);if HS then exit;
		calculeTroncDeCone(fig,num);end;
	{Sphères: centre en CR1,CR2,CR3, rayon en CR4}
	cm_sphereCentreRayon:{centre n1 rayon E1,CR5}begin
		t:=scal(1,5);if HS then exit;
		HS:=t<1E-10;if HS then begin NumCauseHS:=er_RayonPositifouNul;exit;end;
		aff(1,CR1(n1));aff(2,CR2(n1));aff(3,CR3(n1));
		aff(4,t*uniteDeLongueur(num));{rayon}
		calculeSphereConvexe(fig,num);end;
	cm_calotteSpherique:{demi-espace(n1n2n3,n4);sphere n5}
		calculeCalotteConvexe(fig,num);
end; {case code of}
if libre then scal(NoEX,NoCR);
	{mise à jour du pas: dernière EX dans dernier CR}
end;end;
{-----------------------------------------------------------------}
procedure rechercheIntermediaires(fig:PfigureGeospace;num1,num2:byte;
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
procedure construitLieu(fig:PfigureGeospace;num:byte);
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
var numPilote,numDecrivant,etat:byte;NbPt,NbPtMax:word;
	 k,nuCRparam,nuPCaRemplir,nuXdecrivant,nuYdecrivant,nuZdecrivant:word;
	 Nmax,pasParam,param,Xdir,Ydir,Zdir,Xprec,Yprec,Zprec,
	 Xdir2,Ydir2,Zdir2,XP,YP,ZP,paramPrecedent:real;
	 numInt:array250byte;NbInt:byte;indep,pHS:boolean;
	 pointsLieuNonLies:boolean;
	 casVariableEntiere:boolean;
	 dessinLimite:boolean;
	 numObjLim:byte;

	procedure calculePosition(parametre:real;var X,Y,Z:real;var ptHS:boolean);
	var j:byte;
	begin with fig^ do begin CR[nuCRparam]:=parametre;
  construitObjet(fig,numPilote);
	for j:=1 to NbInt do construitObjet(fig,numInt[j]);
	ptHS:=OC[numDecrivant].HS;if ptHS then exit;
	X:=CR[nuXdecrivant];Y:=CR[nuYdecrivant];Z:=CR[nuZdecrivant];
	ptHS:=dehors(X)or dehors(Y)or dehors(Z);
  end;end;

 procedure controleAvecMilieu;
 var Xmi,Ymi,Zmi,X1,Y1,Z1,X2,Y2,Z2:real;milieuHS:boolean;
 begin calculePosition(param-pasParam/2,Xmi,Ymi,Zmi,milieuHS);
 if milieuHS then begin etat:=1;exit;end;
 X1:=Xmi-Xprec;Y1:=Ymi-Yprec;Z1:=Zmi- Zprec;
 X2:=XP-Xmi;Y2:=YP-Ymi;Z2:=ZP-Zmi;
 if not unitariseSiPossible3D(X1,Y1,Z1) or not unitariseSiPossible3D(X2,Y2,Z2)
	then begin etat:=1;exit;end;
 if presqueMemeDirection3D(X1,Y1,Z1,X2,Y2,Z2) then begin etat:=2;
	Xdir:=X2;Ydir:=Y2;Zdir:=Z2;end else etat:=1;end;

 procedure enregistre;
 begin with fig^,blocPC^,PC[nuPCaRemplir],Pt do begin debutT:=etat=1;
 X:=XT(XP);Y:=XT(YP);Z:=XT(ZP);inc(NbPt);inc(nuPCaRemplir);
 Xprec:=XP;Yprec:=YP;Zprec:=ZP;end;end;

 procedure construitPosition;
 begin calculePosition(param,XP,YP,ZP,pHS);
 if pHS then begin etat:=0;exit;end;
 if pointsLieuNonLies then begin enregistre;exit;end;
 if etat=0 then begin etat:=1;enregistre;exit;end;
 if casVariableEntiere then begin etat:=2;enregistre;exit;end;
 if etat=1 then begin controleAvecMilieu;enregistre;exit;end;
 Xdir2:=Xdir;Ydir2:=Ydir;Zdir2:=Zdir;
 Xdir:=XP-Xprec;Ydir:=YP-Yprec;Zdir:=ZP-Zprec;
 if not unitariseSiPossible3D(Xdir,Ydir,Zdir) then begin etat:=1;exit;end;
 if presqueMemeDirection3D(Xdir2,Ydir2,Zdir2,Xdir,Ydir,Zdir) then etat:=2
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
	HS:=(Nmax<2)or(Nmax>NbPCmaxPC)or(Nmax<>round(Nmax));
	if HS then begin NumCauseHS:=er_ActDecoupageIncorrect;exit;end;
	pointsLieuNonLies:=GD.pointsNonLies and pointsLieuNonLiesAlexterieur;
	casVariableEntiere:=OC[numPilote].code=cm_variableEntiere;
	end;
NbPt:=0;etat:=0;NbPtMax:=round(Nmax);pasParam:=1/(NbPtMax-1);
with OC[num] do begin dessinLimite:=(nuCdr<>0)and not OC[nuCdr].HS;
	numObjLim:=nuCdr;end;
with OC[numPilote] do begin
	if code=cm_PointMobileSurCercle then pasParam:=2*pi*pasParam;
	if genre=ge_scalaire then nuCRParam:=nuCR+3 else nuCRparam:=nuCR+3;end;
nuXdecrivant:=OC[numDecrivant].nuCR;nuYdecrivant:=nuXdecrivant+1;
nuZdecrivant:=nuXdecrivant+2;
paramPrecedent:=CR[nuCRparam];
constructionLieuEnCours:=true;
for k:=0 to NbPtMax-1 do begin param:=k*pasParam;construitPosition;end;
calculePosition(paramPrecedent,XP,YP,ZP,PHS);
constructionLieuEnCours:=false;
with OC[num] do begin HS:=(NbPt=0);if HS then NumCauseHS:=er_AucunPointSurCourbe;
		CR[nuCR+1]:=NbPt;end;
end;end;
{-----------------------------------------------------------------}
procedure construitLieuA2pilotes(fig:PfigureGeospace;num:byte);
var i:byte;	kX,kY:integer;
begin with fig^,PblocMaillages(blocMaillages)^,
	PmaillageLieuA2pilotes(objetMaillage[OC[num].nuCvx])^ do begin
with OC[num] do begin {récoltes préliminaires} pilotesInverses:=false;
	numPilote1:=AN1(num);numPilote2:=AN2(num);
	HS:=OC[numPilote1].HS or OC[numPilote2].HS;
	if HS then begin NumCauseHS:=er_piloteInvalide;exit;end;
	pasParam1:=valeurExpression(fig,num,1,1);{nombre de valeurs pilote 1}
  HS:=HS or(pasParam1<1)or(pasParam1>NbPtMaxParMaillage)or(abs(pasParam1-round(PasParam1))>1E-6);
	if HS then begin NumCauseHS:=er_ActDecoupageIncorrect;exit;end;
	NbValX:=round(pasParam1);
	pasParam1:=valeurExpression(fig,num,2,2);{nombre de valeurs pilote 2}
  HS:=HS or(pasParam1<1)or(pasParam1>NbPtMaxParMaillage)or(abs(pasParam1-round(PasParam1))>1E-6);
	if HS then begin NumCauseHS:=er_ActdecoupageIncorrect;exit;end;
  NbValY:=round(pasParam1);
  if numPilote1>numPilote2 then begin {échange de pilotes}
    numDecrivant:=numPilote1;numPilote1:=numPilote2;numPilote2:=numDecrivant;
    pilotesInverses:=true;
    NbVal:=NbValX;NbValX:=NbValY;NbValY:=NbVal;
  	end;
  HS:=(NbValX*NbValY>NbPtMaxParMaillage)or(NbValX*NbValY=1);
	if HS then begin NumCauseHS:=er_ActDecoupageIncorrect;exit;end;
	monoLigne:=(NbValX=1)or(NbValY=1);
  numDecrivant:=AN3(num);
  {recherche des intermédiaires entre les pilotes et le point décrivant le lieu}
  {1/ recherche des antécédents du point décrivant le lieu jusqu'au pilote 2}
  ensAnteDecrivant:=[numDecrivant];
  for i:=numDecrivant downto numPilote2+1 do if i in ensAnteDecrivant then begin
	ensembleAntecedents(fig,i,ensAnte);ensAnteDecrivant:=ensAnteDecrivant+ensAnte;end;
  HS:=not(numPilote2 in ensAnteDecrivant);
  if HS then begin NumCauseHS:=er_piloteIndependant;exit;end;
  {2/ recherche des descendants du pilote 2}
  ensDescPilote:=[numPilote2];
  for i:=numPilote2+1 to numDecrivant do begin ensembleAntecedents(fig,i,ensAnte);
	if ensDescPilote*ensAnte<>[] then include(ensDescPilote,i);end;
  {3/ recherche des intermédiaires entre le pilote 2 et le décrivant}
  ensInterPilote2:=ensDescPilote*ensAnteDecrivant;
  {4/ poursuite de la recherche des antécédents du décrivant jusqu'au pilote 1}
  for i:=numPilote2 downto numPilote1+1 do if i in ensAnteDecrivant then begin
	ensembleAntecedents(fig,i,ensAnte);ensAnteDecrivant:=ensAnteDecrivant+ensAnte;end;
  HS:=not(numPilote1 in ensAnteDecrivant);
  if HS then begin NumCauseHS:=er_piloteIndependant;exit;end;
  {5/ recherche des descendants du pilote 1}
  ensDescPilote:=[numPilote1];
  for i:=numPilote1+1 to numDecrivant do begin ensembleAntecedents(fig,i,ensAnte);
	if ensDescPilote*ensAnte<>[] then include(ensDescPilote,i);end;
  {6/ recherche des intermédiaires entre le pilote 1 et le décrivant}
  ensInterPilote1:=ensDescPilote*ensAnteDecrivant;
  {7/ recherche des objets à reconstruire dans les différentes boucles}
  ensInterPilote1:=ensInterPilote1-ensInterPilote2;{on disjoint les ensembles,
  ensInterPilote1 n'étant à reconstruire que dans la boucle extérieure, donc moins souvent}
  {8/ mise en liste pour la boucle extérieure et la boucle intérieure}
  NbLisExter:=0;
  for i:=numPilote1 to numDecrivant do if i in ensInterPilote1 then begin inc(NbLisExter);
	listeExterieure[NbLisExter]:=i;end;
  NbLisInter:=0;
  for i:=numPilote2 to numDecrivant do if i in ensInterPilote2 then begin inc(NbLisInter);
	listeInterieure[NbLisInter]:=i;end;
end;
  {calculs des pas pour les boucles}
if NbValX=1 then pasParam1:=1 else pasParam1:=1/(NbValX-1);
if NbValY=1 then pasParam2:=1 else pasParam2:=1/(NbValY-1);
with OC[numPilote1] do if code=cm_PointMobileSurCercle then pasParam1:=2*pi*pasParam1;
with OC[numPilote2] do if code=cm_PointMobileSurCercle then pasParam2:=2*pi*pasParam2;
  {recherche des numéros de réels pour les paramètres des pilotes}
nuCRparam1:=OC[numPilote1].nuCR+3;nuCRparam2:=OC[numPilote2].nuCR+3;
paramPrecedent1:=CR[nuCRparam1];paramPrecedent2:=CR[nuCRParam2];
  {recherche des numéros de réels pour les coordonnées du décrivant}
nuXdecrivant:=OC[numDecrivant].nuCR;nuYdecrivant:=nuXdecrivant+1;nuZdecrivant:=nuXdecrivant+2;
  {initialisations}
numAremplir:=1;
  {boucles de construction}
constructionLieuEnCours:=true;
for kX:=0 to NbValX-1 do begin {boucle extérieure}
  CR[nuCRparam1]:=kX*pasParam1;
  for i:=1 to NbLisExter do construitObjet(fig,listeExterieure[i]);
  for kY:=0 to NbValY-1 do begin {boucle intérieure}
    CR[nuCRparam2]:=kY*pasParam2;
    for i:=1 to NbLisInter do construitObjet(fig,listeInterieure[i]);
    HSnoeud[numAremplir]:=OC[numDecrivant].HS;
    if not OC[numDecrivant].HS then begin
      Xnoeud[numAremplir]:=CR[nuXdecrivant];Ynoeud[numAremplir]:=CR[nuYdecrivant];
    	Znoeud[numAremplir]:=CR[nuZdecrivant];end;
    inc(numAremplir);
    end;
  end;
  {remise en état}
CR[nuCRParam1]:=paramPrecedent1;
for i:=1 to NbLisExter do construitObjet(fig,listeExterieure[i]);
CR[nuCRParam2]:=paramPrecedent2;
for i:=1 to NbLisInter do construitObjet(fig,listeInterieure[i]);
constructionLieuEnCours:=false;
end;end;
{-----------------------------------------------------------------}
procedure ConstruitObjet(fig:PfigureGeospace;num:byte);
var i,noCR1,noEX1,noAN1,numAnte,numAnte2,numac:byte;X1,Y1,Z1,X2,Y2,Z2,t1:real;jj,nuPC2:word;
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
  procedure envoieObjetConvexe(numAnteDansFig,numPseudo:byte);
  var P1,P2:PobjetConvexe;
  begin with fig^,PblocConvexe(blocConvexe)^ do P1:=convexe[OC[numAnteDansFig].nuCvx];
  with PblocModeles(fig^.figuremere^.BlocModeles)^,modele[numac]^,figureDuModele^,
  	PblocConvexe(blocConvexe)^ do P2:=convexe[numCvxAnte[numPseudo]];
  copieConvexe(P1,P2);
  end;
  procedure recupereObjetConvexe;
  var P1,P2:PobjetConvexe;
  begin with fig^,PblocConvexe(blocConvexe)^ do P1:=convexe[OC[num].nuCvx];
  with PblocModeles(fig^.figuremere^.BlocModeles)^,modele[numac]^,figureDuModele^,
  	PblocConvexe(blocConvexe)^ do P2:=convexe[numCvxResultat];
    copieConvexe(P2,P1);
  end;
  procedure recupereObjetMaillage;
  var P1,P2:PobjetMaillage;
  begin with fig^,PblocMaillages(blocMaillages)^ do P1:=objetMaillage[OC[num].nuCvx];
  with PblocModeles(fig^.figuremere^.BlocModeles)^,modele[numac]^,figureDuModele^,
  	PblocMaillages(blocMaillages)^ do P2:=objetMaillage[numMaillageResultat];
    copieObjetMaillage(P2,P1);
  end;
  procedure RenvoieObjetFonction(var dest:PobjetFonction;nuFonctionDansModele:byte);
  begin with fig^,PblocModeles(figureMere^.blocModeles)^,modele[numac]^,figureDuModele^ do begin
  copieObjetFonction(PBlocFonction(blocFonctions)^.objetFonction[nuFonctionDansModele],dest);
  end;end;
	procedure envoieCR(numDep,numArr:word;nombre:byte);
	var i:byte;
	begin with fig^,PblocModeles(figureMere^.blocModeles)^,modele[numac]^,figureDuModele^ do
	for i:=1 to nombre do CR[numArr+i]:=fig^.CR[numDep+i];end;
procedure RenvoieCR(numDep,numArr:word;nombre:byte);
	var i:byte;
	begin with fig^,PblocModeles(figureMere^.blocModeles)^,modele[numac]^,figureDuModele^ do
	for i:=1 to nombre do fig^.CR[numArr+i]:=CR[numDep+i];end;
begin with fig^,OC[num] do begin try if numodele<>0 then
if numodele<>0 then with PblocModeles(figureMere^.blocModeles)^,modele[numodele]^ do begin
	calculeHS(fig,num);
  if HS then begin NumCauseHS:=er_antecedentInvalide;exit;end;
  {pour les courbes}
  figureDuModele^.coefReelsEntiers:=coefReelsEntiers;
  figureDuModele^.coordMin:=coordMin;
  figureDuModele^.coordMax:=coordMax;
  if code=cm_courbeLieu then pointsLieuNonLiesAlexterieur:=GD.pointsNonLies;
  {fin pour les courbes}
	noCR1:=noCRresultat;noAN1:=0;noEX1:=0;numac:=numodele;
	for i:=1 to NbPseudosAntecedents do case genreAntecedent[i] of
		ge_point:begin inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
			envoieCR(OC[numAnte].nuCR-1,numCR[i]-1,3);end;
		ge_droite,ge_demiDroite:begin inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
			envoieCR(OC[numAnte].nuCR-1,numCR[i]-1,9);
			inc(noAN1);vecteurU(numAnte,AN[nuAN+noAN1-1],X1,Y1,Z1,HS);
			if HS then exit;
			with figureDuModele^ do begin CR[numCR[i]+3]:=X1;CR[numCR[i]+4]:=Y1;CR[numCR[i]+5]:=Z1;end;
			end;
    ge_segment:begin inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
			inc(noAN1);extremitesN(numAnte,AN[nuAN+noAN1-1],X1,Y1,Z1,X2,Y2,Z2);
			with figureDuModele^ do begin CR[numCR[i]]:=X1;CR[numCR[i]+1]:=Y1;CR[numCR[i]+2]:=Z1;
      	CR[numCR[i]+3]:=X2;CR[numCR[i]+4]:=Y2;CR[numCR[i]+5]:=Z2;end;
			end;
    ge_plan:begin
    	inc(noAN1);numAnte:=AN[nuAN+noAN1-1];envoieCR(OC[numAnte].nuCR-1,numCR[i]-1,13);
    	equaplanN(AN[nuAN+noAN1-1],AN[nuAN+noAN1],AN[nuAN+noAN1+1],
    	X1,Y1,Z1,t1,HS);inc(noAN1,2);if HS then exit;
      with figureDuModele^ do begin CR[numCR[i]]:=X1;CR[numCR[i]+1]:=Y1;CR[numCR[i]+2]:=Z1;
      	CR[numCR[i]+3]:=t1;end;
      end;
		ge_cercle:begin inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
			envoieCR(OC[numAnte].nuCR-1,numCR[i]-1,10);envoieObjetConvexe(numAnte,i);end;
		ge_arc:begin inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
			envoieCR(OC[numAnte].nuCR-1,numCR[i]-1,11);end;
		ge_transformation:begin inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
			envoieCR(OC[numAnte].nuCR-1,numCR[i]-1,12);end;
		ge_repere:begin inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
			envoieCR(OC[numAnte].nuCR-1,numCR[i]-1,12);end;
    ge_uniteDeLongueur:begin inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
			envoieCR(OC[numAnte].nuCR-1,numCR[i]-1,1);end;
		ge_scalaire:begin inc(noEX1);inc(noCR1);valeurExpression(fig,num,noEX1,noCR1);
			if HS then exit;envoieCR(nuCR+noCR1-2,numCR[i]-1,1);end;
		ge_vecteur:begin inc(noEX1);inc(noCR1);valeurExpression(fig,num,noEX1,noCR1);
			if HS then exit;
			envoieCR(nuCR+noCR1-2,numCR[i]-1,3);inc(noCR1,2);end;
    ge_fonction,ge_suite,ge_fonctionA2variables,ge_fonctionA3variables:begin
    	inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
    	envoieObjetFonction(PblocFonction(blocFonctions)^.objetFonction[OC[numAnte].nuFonction],numCR[i]);end;
    ge_sphere:begin inc(noAN1);numAnte:=AN[nuAN+noAN1-1];
			envoieCR(OC[numAnte].nuCR-1,numCR[i]-1,4);envoieObjetConvexe(numAnte,i);end;
    ge_polygoneConvexe,ge_polyedreConvexe,ge_cone,ge_troncDeCone,ge_cylindre:begin
    	inc(noAN1);numAnte:=AN[nuAN+noAN1-1];envoieObjetConvexe(numAnte,i);end;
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
      {if not HS then }dupliqueFigurePourFonctionDefinieParPrototype(figureDuModele,foncFigure);
    	exit;end;
		HS:=figureDuModele^.OC[figureDuModele^.NbOC].HS;
		if HS then NumCauseHS:=figureDuModele^.OC[figureDuModele^.NbOC].NumCauseHS;
    if HS then exit;
    if genre in [ge_suite,ge_fonction,ge_fonctionA2variables,ge_fonctionA3variables] then begin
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
			for jj:=0 to noPC-1 do with blocPC^ do
				PC[nuPC+jj]:=figureDuModele^.blocPC^.PC[nuPC2+jj];end;
    if numCvxResultat<>0 then recupereObjetConvexe;
    if numMaillageResultat<>0 then recupereObjetMaillage;
    exit;end;
if code=cm_lieuA2pilotes then begin
  calculeHS(fig,num);if HS then begin NumCauseHS:=er_antecedentInvalide;exit;end;
  construitLieuA2pilotes(fig,num);
end else if code=cm_CourbeLieu then	begin
	calculeHS(fig,num);if HS then begin NumCauseHS:=er_antecedentInvalide;exit;end;
	construitLieu(fig,num);
end else construitNonLieu(fig,num);
except HS:=true;end;end;end;
{-----------------------------------------------------------------}
procedure ConstruitObjetsLiesAuZoom(fig:PfigureGeospace);
var i:byte;
begin with fig^ do for i:=premOC to NbOC do with OC[i] do if
	code in ensCmAreconstruireSiZoom then construitObjet(fig,i);end;
{-----------------------------------------------------------------}
procedure InitTableDesFigures;
 var i:byte;
	begin for i:=1 to 64 do TableDesFigures[i]:=NIL;end;
{-----------------------------------------------------------------}
begin dejaTeste:=true;pointsLieuNonLiesAlexterieur:=true;InitTableDesFigures;end.









