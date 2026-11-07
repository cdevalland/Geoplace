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
unit GElibre;
interface
uses windows,baseType,baseProc,GPbascal,GEbascal,GCconst,GEconst,GEtype,
	geEnsCm,GEnumero,GEcovex0;

const
	NbLibresMax=100;

type PobjetLibre=^TobjetLibre;{toujours transtypé sauf recherche du type}
	TobjetLibre=object
		typeLibre:byte;
		end;

	PLibreDansPolygone=^TlibreDansPolygone;
	TlibreDansPolygone=object typeLibre:byte;
	NbSomPoly:byte;
	Uplan,Vplan,Wplan,Tplan:real;{équation du plan}
	X0,Y0,Z0:real;{origine du repère}
	X1,Y1,Z1:real;{premier vecteur de base}
	X2,Y2,Z2:real;{deuxieme vecteur de base}
	a1,b1,c1,d1,a2,b2,c2,d2:real;{coefficients de passage (X,Y,Z)/Roxy
		donne XX,YY /repère du polygone: XX:=a1X+b1Y+c1Z+d; YY:=a2X+b2Y+c2Z+d}
	nivP,nivG:real;
	Xpt,Ypt,Zpt:real;{coordonnées dans Rxyz}
	par1,par2:real;{coordonnées dans le repère lié au polygone}
	{les champs qui suivent concernent l'affectation aléatoire}
	pretPourConstructionAleatoire:boolean;
	numeroDernierTriangle:byte;{numérotés à partir de 2}
	numeroTriangleChoisi:byte;{utilise localement par constructionAleatoire}
	random1,random2:real;{utilises localement par constructionAleatoire}
	niveauTriangle,Xsommet,Ysommet:array[2..NbSommetsMax-1] of real;
	{coordonnées des sommets du polygone dans le repère constitué par les sommets
	1 (coordonnées 0,0) 2 (coordonnées 1,0) et dernier (coordonnees(0,1)
	Tous les triangles ont pour sommet le sommet 1 + 2 autres sommets consécutifs
	Si on a par exemple 3 triangles de surfaces 40%, 25%, 35% (pentagone), on aura:
	niveauTriangle[2]:=0.4 (sommets 2 et 3)
	niveauTriangle[3]:=0.65 (sommets 3 et 4)
	niveauTriangle[4]:=1 (sommets 4 et 5)}
	airePartielle,X1l,Y1l,Z1l,X2l,Y2l,Z2l:real;{utilises localement
	par prepareConstructionAleatoire}
	end;

	PblocLibre=^TblocLibre;
	TBlocLibre=object
		objetLibre:array[1..NbLibresMax] of PobjetLibre;

		function numeroLibre:byte;{0 si aucun}
		function NombreDeNumerosLibres:byte;
		end;

procedure DisposeBlocLibre(var P:pointer);
procedure NewBlocLibre(var P:pointer);
procedure copieBlocLibre(Psource,Pdest:pointer);
function ajouteObjetLibre(fig:PfigureGeospace;code:byte):word;
procedure retireObjetLibre(fig:PfigureGeospace;numLibre:word);
procedure ramenePointDansPolygone(fig:PfigureGeospace;numObj:byte;var XP,YP,ZP:real);
procedure calculeParametres(fig:PfigureGeospace;Nlibre:byte;XP,YP,ZP:real;var param1,param2:real);
procedure construitLibreDansPolygone(fig:PfigureGeospace;numObj:byte);

implementation

			{Méthodes de TLibreDansPolygone}


{-----------------------------------------------------------------}


						{méthodes de TblocLibre}
function TblocLibre.numeroLibre:byte;
var numLibre:byte;
begin numLibre:=0;
repeat inc(numLibre) until
	(numLibre>NbLibresMax)or(objetLibre[numLibre]=nil);
if numLibre>NbLibresMax then numLibre:=0;
numeroLibre:=numLibre;end;
{-----------------------------------------------------------------}
function TblocLibre.nombreDeNumerosLibres:byte;
var i,nbLibre:byte;
begin nbLibre:=0;
for i:=1 to NbLibresMax do if objetLibre[i]=nil then inc(nbLibre);
nombreDeNumerosLibres:=nbLibre;end;
{-----------------------------------------------------------------}


procedure disposeLibre(var P:PobjetLibre);
begin if P<>nil then case P^.typeLibre of
	cm_pointLibreDansPolygone:dispose(PlibreDansPolygone(P));
	end;
P:=nil;end;
{-----------------------------------------------------------------}
procedure DisposeBlocLibre(var P:pointer);
var i:byte;
begin if P=nil then exit;
with PblocLibre(P)^ do for i:=1 to NbLibresMax do
	if objetLibre[i]<>nil then disposeLibre(objetLibre[i]);
dispose(PBlocLibre(P));P:=nil;end;
{-----------------------------------------------------------------}
procedure NewBlocLibre(var P:pointer);
var i:byte;
begin if P<>nil then disposeBlocLibre(P);P:=New(PblocLibre);
with PBlocLibre(P)^ do for i:=1 to NbLibresMax do objetLibre[i]:=nil;end;
{-----------------------------------------------------------------}
procedure NewLibre(typeLibre:byte;var P:PobjetLibre);
begin if P<>nil then disposeLibre(P);
case typeLibre of
	cm_pointLibreDansPolygone:begin new(PlibreDansPolygone(P));
		PlibreDansPolygone(P)^.pretPourConstructionAleatoire:=false;end;
	end;
P^.typeLibre:=typeLibre;
end;
{-----------------------------------------------------------------}

procedure copieLibre(source,dest:PobjetLibre);
begin case source^.typeLibre of
	cm_pointLibreDansPolygone:PlibreDansPolygone(dest)^:=PlibreDansPolygone(source)^;
	end;
end;
{-----------------------------------------------------------------}
procedure copieBlocLibre(Psource,Pdest:pointer);
var i:byte;
begin if Psource<>nil then with PblocLibre(Psource)^ do
for i:=1 to NbLibresMax do begin
if PblocLibre(Pdest)^.objetLibre[i]<>nil then
	disposeLibre( PblocLibre(Pdest)^.objetLibre[i]);
if objetLibre[i]<>nil then begin
	newLibre(objetLibre[i]^.typeLibre,PblocLibre(Pdest)^.objetLibre[i]);
	copieLibre(objetLibre[i],PblocLibre(Pdest)^.objetLibre[i]);end;
end;end;
{-----------------------------------------------------------------}
function ajouteObjetLibre(fig:PfigureGeospace;code:byte):word;
var numLibre:word;
begin with fig^,PblocLibre(blocLibre)^ do begin
numLibre:=numeroLibre;ajouteObjetLibre:=numLibre;
if numLibre=0 then exit;
NewLibre(code,objetLibre[numLibre]);
end;end;
{-----------------------------------------------------------------}
procedure retireObjetLibre(fig:PfigureGeospace;numLibre:word);
begin with fig^,PblocLibre(blocLibre)^ do
if numLibre<>0 then disposeLibre(objetLibre[numLibre]);end;
{-----------------------------------------------------------------}
procedure ramenePointDansPolygone(fig:PfigureGeospace;numObj:byte;var XP,YP,ZP:real);
var i:byte;
begin with fig^,OC[numObj],PblocLibre(blocLibre)^,
	PlibreDansPolygone(objetLibre[nuCvx])^,PblocConvexe(blocConvexe)^,
	PpolyedreConvexe(convexe[OC[AN1(numObj)].nuCvx])^ do begin
for i:=1 to NbSomPoly do with face[i+2] do begin nivP:=a*XP+b*YP+c*ZP+d;
	if nivP<1E-6 then continue;	nivG:=-(a*XG+b*YG+c*ZG+d);
	XP:=(nivP*XG+nivG*XP)/(nivG+nivP);YP:=(nivP*YG+nivG*YP)/(nivG+nivP);
	ZP:=(nivP*ZG+nivG*ZP)/(nivG+nivP);end;
end;end;
{-----------------------------------------------------------------}
procedure calculeParametres(fig:PfigureGeospace;Nlibre:byte;XP,YP,ZP:real;var param1,param2:real);
begin with fig^,OC[Nlibre],PblocLibre(blocLibre)^,
	PlibreDansPolygone(objetLibre[nuCvx])^ do begin
ramenePointDansPolygone(fig,Nlibre,XP,YP,ZP);
param1:=a1*XP+b1*YP+c1*ZP+d1;param2:=a2*XP+b2*YP+c2*ZP+d2;
end;end;
{-----------------------------------------------------------------}
procedure metAjourSelonParametres(fig:PfigureGeospace;numObj:byte);
begin with fig^,OC[numObj],PblocLibre(blocLibre)^,
	PlibreDansPolygone(objetLibre[nuCvx])^ do begin
par1:=CR4(numObj);par2:=CR5(numObj);
Xpt:=X0+par1*X1+par2*X2;Ypt:=Y0+par1*Y1+par2*Y2;Zpt:=Z0+par1*Z1+par2*Z2;
ramenePointDansPolygone(fig,numObj,Xpt,Ypt,Zpt);
par1:=a1*XPt+b1*YPt+c1*ZPt+d1;par2:=a2*XPt+b2*YPt+c2*ZPt+d2;
CR[nuCR]:=XPt;CR[nuCR+1]:=Ypt;CR[nuCR+2]:=Zpt;CR[nuCR+3]:=par1;CR[nuCR+4]:=par2;
end;end;
{-----------------------------------------------------------------}
{function TpolyedreConvexe.aireDeFace(numFace:byte):real;
var i:byte;var X0,Y0,Z0,X1,Y1,Z1,X2,Y2,Z2,total:real;
begin with face[numFace] do begin total:=0;
with sommet[numSom[1]] do begin X0:=X;Y0:=Y;Z0:=Z;end;
with sommet[numSom[2]] do begin X2:=X-X0;Y2:=Y-Y0;Z2:=Z-Z0;end;
for i:=2 to NbCotes-1 do begin end;
aireDeFace:=total/2;end;end;
{-----------------------------------------------------------------}
procedure prepareConstructionAleatoire(fig:PfigureGeospace;numObj:byte);
var i:byte;
begin with fig^,OC[numObj],PblocLibre(blocLibre)^,
	PlibreDansPolygone(objetLibre[nuCvx])^,PblocConvexe(blocConvexe)^,
	PpolyedreConvexe(convexe[OC[AN1(numObj)].nuCvx])^,face[1] do begin
if polygoneModifieParAffectationAleatoire then begin
	NbSomPoly:=NbCotes;
	{équation du plan du polygone}
	Uplan:=a;Vplan:=b;Wplan:=c;Tplan:=d;
	{repère du polygone}
	with sommet[numSom[1]] do begin X0:=X;Y0:=Y;Z0:=Z;end;
	with sommet[numSom[2]] do begin X1:=X-X0;Y1:=Y-Y0;Z1:=Z-Z0;end;
	with sommet[numSom[NbCotes]] do begin X2:=X-X0;Y2:=Y-Y0;Z2:=Z-Z0;end;
	{coefficients de changement de repère}
	if (abs(Wplan)>abs(Uplan))and(abs(Wplan)>abs(Vplan)) then begin {plutôt // oxy}
		d2:=X1*Y2-Y1*X2;a1:=Y2/d2;b1:=-X2/d2;c1:=0;d1:=(X2*Y0-X0*Y2)/d2;
		a2:=-Y1/d2;b2:=X1/d2;c2:=0;d2:=(Y1*X0-Y0*X1)/d2;
		end else if abs(Vplan)>abs(Uplan) then begin {plutôt // à xoz}
		d2:=X1*Z2-X2*Z1;a1:=Z2/d2;b1:=0;c1:=-X2/d2;d1:=(X2*Z0-X0*Z2)/d2;
		a2:=-Z1/d2;b2:=0;c2:=X1/d2;d2:=(Z1*X0-Z0*X1)/d2;
		end else begin {plutôt // à yoz}
		d2:=Y1*Z2-Z1*Y2;a1:=0;b1:=Z2/d2;c1:=-Y2/d2;d1:=(Y2*Z0-Y0*Z2)/d2;
		a2:=0;b2:=-Z1/d2;c2:=Y1/d2;d2:=(Z1*Y0-Z0*Y1)/d2;
		end;
	end;
numeroDernierTriangle:=NbCotes-1;
{coordonnées des sommets autres que 1 dans le repère lié au polygone}
Xsommet[2]:=1;Ysommet[2]:=0;Xsommet[NbCotes]:=0;Ysommet[NbCotes]:=1;
for i:=3 to numeroDernierTriangle do with sommet[numSom[i]] do begin
	Xsommet[i]:=a1*X+b1*Y+c1*Z+d1;Ysommet[i]:=a2*X+b2*Y+c2*Z+d2;end;
{calculs des niveaux des triangles}
airePartielle:=0;
with sommet[numSom[2]] do begin X2l:=X-X0;Y2l:=Y-Y0;Z2l:=Z-Z0;end;
for i:=2 to numeroDernierTriangle do begin X1l:=X2l;Y1l:=Y2l;Z1l:=Z2l;
	with sommet[numSom[i+1]] do begin X2l:=X-X0;Y2l:=Y-Y0;Z2l:=Z-Z0;end;
	produitVectoriel(X1l,Y1l,Z1l,X2l,Y2l,Z2l,X1l,Y1l,Z1l);
	airePartielle:=airePartielle+norme3D(X1l,Y1l,Z1l);
	niveauTriangle[i]:=airePartielle;
	end;
for i:=2 to numeroDernierTriangle do
	niveauTriangle[i]:=niveauTriangle[i]/airePartielle;
pretPourConstructionAleatoire:=true;end;end;
{-----------------------------------------------------------------}
procedure constructionAleatoire(fig:PfigureGeospace;numObj:byte);
begin with fig^,OC[numObj],PblocLibre(blocLibre)^,
	PlibreDansPolygone(objetLibre[nuCvx])^ do begin
if not pretPourConstructionAleatoire then prepareConstructionAleatoire(fig,numObj);
{choix du triangle}
numeroTriangleChoisi:=2;
random1:=random;
while (numeroTriangleChoisi<numeroDernierTriangle)
	and(random1>niveauTriangle[numeroTriangleChoisi]) do inc(numeroTriangleChoisi);
{choix du point dans le triangle choisi}
random1:=random;random2:=random;
if random1+random2>1 then begin random1:=1-random1;random2:=1-random2;end;
par1:=random1*Xsommet[numeroTriangleChoisi]+random2*Xsommet[numeroTriangleChoisi+1];
par2:=random1*Ysommet[numeroTriangleChoisi]+random2*Ysommet[numeroTriangleChoisi+1];
Xpt:=X0+par1*X1+par2*X2;Ypt:=Y0+par1*Y1+par2*Y2;Zpt:=Z0+par1*Z1+par2*Z2;
CR[nuCR]:=XPt;CR[nuCR+1]:=Ypt;CR[nuCR+2]:=Zpt;CR[nuCR+3]:=par1;CR[nuCR+4]:=par2;
end;end;
{-----------------------------------------------------------------}
procedure construitLibreDansPolygone(fig:PfigureGeospace;numObj:byte);
begin with fig^,OC[numObj],PblocLibre(blocLibre)^,
	PlibreDansPolygone(objetLibre[nuCvx])^,PblocConvexe(blocConvexe)^,
	PpolyedreConvexe(convexe[OC[AN1(numObj)].nuCvx])^,face[1] do begin
if polygoneModifieParAffectationAleatoire then pretPourConstructionAleatoire:=false;
if affectationAleatoireEnCours and not constructionLieuEnCours
	and(numObj in ensAffecteAleatoirement) then begin
	constructionAleatoire(fig,numObj);exit;end;
if not constructionLieuEnCours then pretPourConstructionAleatoire:=false;
NbSomPoly:=NbCotes;
{équation du plan du polygone}
Uplan:=a;Vplan:=b;Wplan:=c;Tplan:=d;
{repère du polygone}
with sommet[numSom[1]] do begin X0:=X;Y0:=Y;Z0:=Z;end;
with sommet[numSom[2]] do begin X1:=X-X0;Y1:=Y-Y0;Z1:=Z-Z0;end;
with sommet[numSom[NbCotes]] do begin X2:=X-X0;Y2:=Y-Y0;Z2:=Z-Z0;end;
{coefficients de changement de repère}
if (abs(Wplan)>abs(Uplan))and(abs(Wplan)>abs(Vplan)) then begin {plutôt // oxy}
	d2:=X1*Y2-Y1*X2;a1:=Y2/d2;b1:=-X2/d2;c1:=0;d1:=(X2*Y0-X0*Y2)/d2;
	a2:=-Y1/d2;b2:=X1/d2;c2:=0;d2:=(Y1*X0-Y0*X1)/d2;
end else if abs(Vplan)>abs(Uplan) then begin {plutôt // à xoz}
	d2:=X1*Z2-X2*Z1;a1:=Z2/d2;b1:=0;c1:=-X2/d2;d1:=(X2*Z0-X0*Z2)/d2;
	a2:=-Z1/d2;b2:=0;c2:=X1/d2;d2:=(Z1*X0-Z0*X1)/d2;
end else begin {plutôt // à yoz}
	d2:=Y1*Z2-Z1*Y2;a1:=0;b1:=Z2/d2;c1:=-Y2/d2;d1:=(Y2*Z0-Y0*Z2)/d2;
	a2:=0;b2:=-Z1/d2;c2:=Y1/d2;d2:=(Z1*Y0-Z0*Y1)/d2;
end;
metAjourSelonParametres(fig,numObj);
end;end;
{-----------------------------------------------------------------}
begin end.









