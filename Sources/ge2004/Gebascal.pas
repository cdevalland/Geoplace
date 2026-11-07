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
{version delphi du 27-02-2001}
unit GEBasCal;
interface
uses windows,math,baseType,baseProc,GPbascal;

procedure CoordonneesV3DR3D(X1,Y1,Z1,X2,Y2,Z2,X3,Y3,Z3,Xa,Ya,Za:real;
	var Xn,Yn,Zn:real;var valable:boolean);
procedure tourneCS(cosi,sinu:real;var X,Y:real);
function norme3D(X,Y,Z:real):real;
procedure unitarise3D(var X,Y,Z:real);
function unitariseSiPossible3D(var X,Y,Z:real):boolean;
function colineaires3D(X1,Y1,Z1,X2,Y2,Z2:real):boolean;
function distPtDrPV3D(XPP,YPP,ZPP,XV,YV,ZV:real):real;
{XV,YV,ZV vecteur unitaire sur la droite,
	XPP,YPP,ZPP vecteur reliant un point de la droite au point}
procedure tourneMatrice(xn,yn,zn,ang:real;var xI,yI,zI,xJ,yJ,zJ,xK,yK,zK:real);
{xn,yn,zn:vecteur unitaire normal, ang: angle de la rotation en radian}
procedure matriceDapresAngles(angV,angH,angF:real;var xI,yI,zI,xJ,yJ,zJ,xK,yK,zK:real);
procedure AnglesDapresMatrice(xI,yI,zI,xJ,yJ,zJ,xK,yK,zK:real;var angV,angH,angF:real);
procedure TourneAngles(xn,yn,zn,ang:real;var angV,angH,angF:real);
function determinant(X1,Y1,Z1,X2,Y2,Z2,X3,Y3,Z3:real):real;
procedure produitVectoriel(X1,Y1,Z1,X2,Y2,Z2:real;var X,Y,Z:real);
function produitScalaire3D(X1,Y1,Z1,X2,Y2,Z2:real):real;
procedure vecteurOrthogonalUnitaire(u,v,w:real;var x,y,z:real);
procedure baseOrthonormeeDePlan(u,v,w:real;var X1,Y1,Z1,X2,Y2,Z2:real);
procedure pointDePlan(u,v,w,t:real;var X,Y,Z:real);
procedure repereOrthonormeDePlan(u,v,w,t:real;var X0,Y0,Z0,X1,Y1,Z1,X2,Y2,Z2:real);
function egaleVecteurLongueur3D(X,Y,Z,R:real):boolean;
function pointDansPlanEq(u,v,w,t,x,y,z:real):boolean;
procedure inter3plans(a1,b1,c1,d1,a2,b2,c2,d2,a3,b3,c3,d3:real;var X,Y,Z:real);
function plansConfondus(a,b,c,d,a1,b1,c1,d1:real):boolean;
{-----------------------------------------------------------------}
implementation

function determinant(X1,Y1,Z1,X2,Y2,Z2,X3,Y3,Z3:real):real;
begin determinant:=X1*Y2*Z3+Y1*Z2*X3+Z1*X2*Y3-X3*Y2*Z1-Y3*Z2*X1-X2*Y1*Z3;end;
{-----------------------------------------------------------------}
procedure produitVectoriel(X1,Y1,Z1,X2,Y2,Z2:real;var X,Y,Z:real);
begin X:=Y1*Z2-Y2*Z1;Y:=Z1*X2-Z2*X1;Z:=X1*Y2-X2*Y1;end;
{-----------------------------------------------------------------}
function produitScalaire3D(X1,Y1,Z1,X2,Y2,Z2:real):real;
begin produitScalaire3D:=X1*X2+Y1*Y2+Z1*Z2;end;
{-----------------------------------------------------------------}
procedure CoordonneesV3DR3D(X1,Y1,Z1,X2,Y2,Z2,X3,Y3,Z3,Xa,Ya,Za:real;
	var Xn,Yn,Zn:real;var valable:boolean);
var den:real;
begin den:=determinant(X1,Y1,Z1,X2,Y2,Z2,X3,Y3,Z3);
valable:=abs(den)>1E-10;if not valable then exit;
Xn:=determinant(Xa,Ya,Za,X2,Y2,Z2,X3,Y3,Z3)/den;
Yn:=determinant(X1,Y1,Z1,Xa,Ya,Za,X3,Y3,Z3)/den;
Zn:=determinant(X1,Y1,Z1,X2,Y2,Z2,Xa,Ya,Za)/den;end;
{-----------------------------------------------------------------}
procedure tourneCS(cosi,sinu:real;var X,Y:real);
var stock:real;
begin stock:=cosi*X-sinu*Y;Y:=sinu*X+cosi*Y;X:=stock;end;
{-----------------------------------------------------------------}
function norme3D(X,Y,Z:real):real;
begin norme3D:=sqrt(X*X+Y*Y+Z*Z);end;
{-----------------------------------------------------------------}
procedure unitarise3D(var X,Y,Z:real);
var no:real;
begin no:=norme3D(X,Y,Z);X:=X/no;Y:=Y/no;Z:=Z/no;end;
{-----------------------------------------------------------------}
function unitariseSiPossible3D(var X,Y,Z:real):boolean;
var no:real;
begin no:=norme3D(X,Y,Z);
if no<1E-10 then unitariseSiPossible3D:=false else begin X:=X/no;Y:=Y/no;Z:=Z/no;
	unitariseSiPossible3D:=true;end;end;
{-----------------------------------------------------------------}
function colineaires3D(X1,Y1,Z1,X2,Y2,Z2:real):boolean;
begin colineaires3D:=(abs(X1*Y2-X2*Y1)<1E-8)and(abs(X1*Z2-X2*Z1)<1E-8)
	and(abs(Y1*Z2-Y2*Z1)<1E-8);end;
{-----------------------------------------------------------------}
function distPtDrPV3D(XPP,YPP,ZPP,XV,YV,ZV:real):real;
begin distPtDrPV3D:=
	sqrt(abs(sqr(XPP)+sqr(YPP)+sqr(ZPP)-sqr(XPP*XV+YPP*YV+ZPP*ZV)));end;
{-----------------------------------------------------------------}
procedure tourneMatrice(xn,yn,zn,ang:real;var xI,yI,zI,xJ,yJ,zJ,xK,yK,zK:real);
var co,si,X1,Y1,Z1,ps:real;
	procedure tourne(var X,Y,Z:real);
	begin X1:=Yn*Z-Zn*Y;Y1:=X*Zn-Z*Xn;Z1:=Xn*Y-Yn*X;
	ps:=(X*xn+Y*yn+Z*zn)*(1-co);
	X:=X*co+X1*si+Xn*ps;Y:=Y*co+Y1*si+Yn*ps;Z:=Z*co+Z1*si+zn*ps;end;
begin co:=cos(ang);si:=sin(ang);
tourne(xI,yI,zI);tourne(xJ,yJ,zJ);tourne(xK,yK,zK);end;
{-----------------------------------------------------------------}
procedure matriceDapresAngles(angV,angH,angF:real;var xI,yI,zI,xJ,yJ,zJ,xK,yK,zK:real);
begin xI:=1;yI:=0;zI:=0;xJ:=0;yJ:=1;zJ:=0;xK:=0;yK:=0;zK:=1;
tourneMatrice(0,0,1,angV,xI,yI,zI,xJ,yJ,zJ,xK,yK,zK);
tourneMatrice(0,1,0,angH,xI,yI,zI,xJ,yJ,zJ,xK,yK,zK);
tourneMatrice(1,0,0,angF,xI,yI,zI,xJ,yJ,zJ,xK,yK,zK);end;
{-----------------------------------------------------------------}
procedure AnglesDapresMatrice(xI,yI,zI,xJ,yJ,zJ,xK,yK,zK:real;var angV,angH,angF:real);
begin if (yK=0)and(zK=0) then angF:=0
	else begin angF:=arcCos(zK/norme(yK,zK));
	if yK>0 then angF:=-angF;
	tourneMatrice(1,0,0,-angF,xI,yI,zI,xJ,yJ,zJ,xK,yK,zK);end;
angH:=arcCos(zK);if xK<0 then angH:=-angH;
tourneMatrice(0,1,0,-angH,xI,yI,zI,xJ,yJ,zJ,xK,yK,zK);
angV:=arcCos(xI);if yI<0 then angV:=-angV;end;
{-----------------------------------------------------------------}
procedure TourneAngles(xn,yn,zn,ang:real;var angV,angH,angF:real);
var xI,yI,zI,xJ,yJ,zJ,xK,yK,zK:real;
begin matriceDapresAngles(angV,angH,angF,xI,yI,zI,xJ,yJ,zJ,xK,yK,zK);
tourneMatrice(xn,yn,zn,ang,xI,yI,zI,xJ,yJ,zJ,xK,yK,zK);
AnglesDapresMatrice(xI,yI,zI,xJ,yJ,zJ,xK,yK,zK,angV,angH,angF);
end;
{-----------------------------------------------------------------}
procedure vecteurOrthogonalUnitaire(u,v,w:real;var x,y,z:real);
begin if abs(u)<abs(v) then begin
	if abs(u)<abs(w) then produitVectoriel(1,0,0,u,v,w,x,y,z)
	else produitVectoriel(0,0,1,u,v,w,x,y,z);
end else if abs(v)<abs(w) then produitVectoriel(0,1,0,u,v,w,x,y,z)
else produitVectoriel(0,0,1,u,v,w,x,y,z);
unitarise3D(x,y,z);end;
{-----------------------------------------------------------------}
procedure baseOrthonormeeDePlan(u,v,w:real;var X1,Y1,Z1,X2,Y2,Z2:real);
begin vecteurOrthogonalUnitaire(u,v,w,X1,Y1,Z1);
produitVectoriel(u,v,w,X1,Y1,Z1,X2,Y2,Z2);end;
{-----------------------------------------------------------------}
procedure pointDePlan(u,v,w,t:real;var X,Y,Z:real);
begin  if abs(u)>abs(v) then begin
	if abs(u)>abs(w) then begin X:=-t/u;Y:=0;Z:=0;end
	else begin X:=0;Y:=0;Z:=-t/w;end;
end else if abs(v)>abs(w) then begin X:=0;Y:=-t/v;Z:=0;end
else begin X:=0;Y:=0;Z:=-t/w;end;end;
{-----------------------------------------------------------------}
procedure repereOrthonormeDePlan(u,v,w,t:real;var X0,Y0,Z0,X1,Y1,Z1,X2,Y2,Z2:real);
begin pointDePlan(u,v,w,t,X0,Y0,Z0);baseOrthonormeeDePlan(u,v,w,X1,Y1,Z1,X2,Y2,Z2);end;
{-----------------------------------------------------------------}
function egaleVecteurLongueur3D(X,Y,Z,R:real):boolean;
begin egaleVecteurLongueur3D:=abs(norme3D(X,Y,Z)/R-1)<1E-6;end;
{-----------------------------------------------------------------}
function pointDansPlanEq(u,v,w,t,x,y,z:real):boolean;
begin pointDansPlanEq:=abs(u*x+v*y+w*z+t)<1E-6;end;
{-----------------------------------------------------------------}
procedure inter3plans(a1,b1,c1,d1,a2,b2,c2,d2,a3,b3,c3,d3:real;var X,Y,Z:real);
var den:real; {forme aX+bY+cZ=d}
begin den:=determinant(a1,b1,c1,a2,b2,c2,a3,b3,c3);
X:=determinant(d1,b1,c1,d2,b2,c2,d3,b3,c3)/den;
Y:=determinant(a1,d1,c1,a2,d2,c2,a3,d3,c3)/den;
Z:=determinant(a1,b1,d1,a2,b2,d2,a3,b3,d3)/den;end;
{-----------------------------------------------------------------}
function plansConfondus(a,b,c,d,a1,b1,c1,d1:real):boolean;
begin plansConfondus:=
((abs(a-a1)<1E-6)and(abs(b-b1)<1E-6)and(abs(c-c1)<1E-6)and(abs(d-d1)<1E-6))
or((abs(a+a1)<1E-6)and(abs(b+b1)<1E-6)and(abs(c+c1)<1E-6)and(abs(d+d1)<1E-6));end;
{-----------------------------------------------------------------}
begin ESC:=false;end.









