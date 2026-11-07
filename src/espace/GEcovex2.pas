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
{version delphi du 18-11-2001}
unit GEcovex2;
interface
uses windows,math,baseType,baseProc,GPbascal,GEbascal,GCconst,GEconst,GEtype,
	geEnsCm,GEnumero,gecovex0,geTronc;

procedure DisposeBlocConvexe(var P:pointer);
procedure NewBlocConvexe(var P:pointer);
procedure copieConvexe(source,dest:PobjetConvexe);
procedure copieBlocConvexe(Psource,Pdest:pointer);
function ajouteObjetConvexe(fig:PfigureGeospace;genre:byte):word;
{renvoie le numéro du convexe ajouté et 0 si plus de place disponible}
procedure retireObjetConvexe(fig:PfigureGeospace;numConvexe:word);
procedure calculePolyedreConvexe(fig:PfigureGeospace;numOC:byte);
procedure calculeCalotteConvexe(fig:PfigureGeospace;numOC:byte);
procedure calculePatronPolyedre(fig:PfigureGeospace;numOC:byte);
procedure prepareObjetsCachants(fig:PfigureGeospace);
function calculPointCache(fig:PfigureGeospace;P:Tpoint3D):boolean;
procedure calculSegmentCache(fig:PfigureGeospace;P1,P2:Tpoint3D;
	ligneEmiettee:PligneEmiettee);
procedure calculPolyedreCache(fig:PfigureGeospace;numOC:byte;P:PpolyedreAdessiner);
procedure calculpatronPolyedreCache(fig:PfigureGeospace;numOC:byte;P:PpolyedreAdessiner);
procedure calculDisqueCache(fig:PfigureGeospace;numOC:byte;P:PcourbeAdessiner);
procedure calculSphereHachureeCachee(fig:PfigureGeospace;numOC:byte;P:PsphereAdessiner);
procedure calculTroncDeConeCache(fig:PfigureGeospace;numOC:byte;P:PtroncDeConeAdessiner);
procedure calculCalotteHachureeCachee(fig:PfigureGeospace;numOC:byte;P:PcalotteAdessiner);
procedure calculPolyLigneCachee(fig:PfigureGeospace;
	PolyT:PpolyLigneTournable;PolyD:PpolyLigneAdessiner);
procedure calculSegmentLimite(fig:PfigureGeospace;numObjetLimitant:byte;
	var X1,Y1,Z1,X2,Y2,Z2:real;var segmentHS:boolean);
function calculPointLimite(fig:PfigureGeospace;numObjetLimitant:byte;
	X,Y,Z:real):boolean;
procedure calculeCercleConvexe(fig:PfigureGeospace;numOC:byte);
procedure calculeSphereConvexe(fig:PfigureGeospace;numOC:byte);
procedure calculeTroncDeCone(fig:PfigureGeospace;numOC:byte);
function aireSolide(fig:PfigureGeospace;numSolide:byte):real;
function volumeSolide(fig:PfigureGeospace;numSolide:byte):real;
function PointsAlignes(fig:PfigureGeospace;n1,n2,n3:byte):boolean;

implementation

uses GEprecon,GEctexpr;

function PointsAlignes(fig:PfigureGeospace;n1,n2,n3:byte):boolean;
var X1,Y1,Z1,X2,Y2,Z2:real;
begin fig^.vecteurN(n1,n2,X1,Y1,Z1);fig^.vecteurN(n1,n3,X2,Y2,Z2);
pointsAlignes:=colineaires3D(X1,Y1,Z1,X2,Y2,Z2);end;
{-----------------------------------------------------------------}
procedure NewBlocConvexe(var P:pointer);
var i:byte;
begin if P<>nil then disposeBlocConvexe(P);P:=New(PblocConvexe);
with PBlocConvexe(P)^ do for i:=1 to NbConvexesMax do convexe[i]:=nil;end;
{-----------------------------------------------------------------}
procedure disposeConvexe(var P:PobjetConvexe);
begin if P<>nil then case P^.typeConvexe of
	typCvx_polyedre:dispose(PpolyedreConvexe(P));
	typCvx_cercle:dispose(PcercleConvexe(P));
	typCvx_sphere:dispose(PsphereConvexe(P));
	typCvx_troncDeCone:dispose(PtroncDeConeConvexe(P));
	typCvx_patronPolyedre:dispose(PpatronPolyedreConvexe(P));
	typCvx_calotte:dispose(PcalotteConvexe(P));
	end;
P:=nil;end;
{-----------------------------------------------------------------}
procedure NewEtInitConvexe(typeCvx:byte;var P:PobjetConvexe);
begin if P<>nil then disposeConvexe(P);
case typeCvx of
	typCvx_polyedre:new(PpolyedreConvexe(P));
	typCvx_cercle:new(PcercleConvexe(P));
	typCvx_sphere:new(PsphereConvexe(P));
	typCvx_troncDeCone:new(PtroncDeConeConvexe(P));
	typCvx_patronPolyedre:new(PpatronPolyedreConvexe(P));
	typCvx_calotte:new(PcalotteConvexe(P));
	end;
P^.typeConvexe:=typeCvx;
end;
{-----------------------------------------------------------------}
procedure DisposeBlocConvexe(var P:pointer);
var i:byte;
begin if P=nil then exit;
with PblocConvexe(P)^ do for i:=1 to NbConvexesMax do
	if convexe[i]<>nil then disposeConvexe(convexe[i]);
dispose(PBlocConvexe(P));P:=nil;end;
{-----------------------------------------------------------------}
procedure copieConvexe(source,dest:PobjetConvexe);
begin case source^.typeConvexe of
	typCvx_polyedre:PpolyedreConvexe(dest)^:=PpolyedreConvexe(source)^;
	typCvx_cercle:PcercleConvexe(dest)^:=PcercleConvexe(source)^;
	typCvx_sphere:PsphereConvexe(dest)^:=PsphereConvexe(source)^;
	typCvx_troncDeCone:PtroncDeConeConvexe(dest)^:=PtroncDeConeConvexe(source)^;
	typCvx_patronPolyedre:PpatronPolyedreConvexe(dest)^:=PpatronPolyedreConvexe(source)^;
	typCvx_calotte:PcalotteConvexe(dest)^:=PcalotteConvexe(source)^;
	end;
end;
{-----------------------------------------------------------------}
procedure copieBlocConvexe(Psource,Pdest:pointer);
var i:byte;
begin if Psource<>nil then with PblocConvexe(Psource)^ do begin
for i:=1 to NbConvexesMax do if PblocConvexe(Pdest)^.convexe[i]<>nil then
	disposeConvexe( PblocConvexe(Pdest)^.convexe[i]);
 PblocConvexe(Pdest)^:= PblocConvexe(Psource)^;
for i:=1 to NbConvexesMax do begin PblocConvexe(Pdest)^.convexe[i]:=nil;
if convexe[i]<>nil then begin
	newEtInitConvexe(convexe[i]^.typeConvexe,PblocConvexe(Pdest)^.convexe[i]);
	copieConvexe(convexe[i],PblocConvexe(Pdest)^.convexe[i]);end;
end;end;end;
{-----------------------------------------------------------------}
function ajouteObjetConvexe(fig:PfigureGeospace;genre:byte):word;
var typeCvx:byte;numConvexe:word;
begin with fig^,PblocConvexe(blocConvexe)^ do begin
numConvexe:=numeroLibre;ajouteObjetConvexe:=numConvexe;
if numConvexe=0 then exit;
case genre of
	ge_polyedreConvexe,ge_polygoneConvexe:typeCvx:=typCvx_polyedre;
	ge_cercle:typeCvx:=typCvx_cercle;
	ge_sphere:typeCvx:=typCvx_sphere;
	ge_cylindre,ge_cone,ge_troncDeCone:typeCvx:=typCvx_troncDeCone;
	ge_patronPolyedre:typeCvx:=typCvx_patronPolyedre;
	ge_calottespherique:typeCvx:=typCvx_calotte;
        else typeCvx:=0;
	end;
NewEtInitConvexe(typeCvx,convexe[numConvexe]);
if typeCvx=typCvx_polyedre then
	PpolyedreConvexe(convexe[numConvexe])^.casPolygone:=genre=ge_polygoneConvexe;
end;end;
{-----------------------------------------------------------------}
procedure retireObjetConvexe(fig:PfigureGeospace;numConvexe:word);
begin with fig^,PblocConvexe(blocConvexe)^ do
if numConvexe<>0 then disposeConvexe(convexe[numConvexe]);end;
{-----------------------------------------------------------------}
procedure calculeSectionPlanPolyedre(fig:PfigureGeospace;numOC:byte);
var u,v,w,t,c1,c2:real;Section:PpolyedreConvexe;
	i:byte;ensSommetsSection:byteSet;
begin with fig^,OC[numOC],PblocConvexe(blocConvexe)^,
	PpolyedreConvexe(convexe[OC[AN1(numOC)].nuCvx])^ do begin
Section:=PpolyedreConvexe(convexe[nuCvx]);
equaPlanN(AN2(numOC),AN3(numOC),AN4(numOC),u,v,w,t,HS);
if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
section^.NbSommets:=0;
ensSommetsSection:=[];
for i:=1 to NbSommets do with sommet[i] do
	if abs(u*X+v*Y+w*Z+t)<1E-6 then begin include(ensSommetsSection,i);
	inc(section^.NbSommets);section^.sommet[section^.NbSommets]:=sommet[i];end;
for i:=1 to NbAretes do with arete[i] do if [P1,P2]*ensSommetsSection=[] then begin
	with sommet[P1] do c1:=u*X+v*Y+w*Z+t;with sommet[P2] do c2:=u*X+v*Y+w*Z+t;
	if c1*c2>0 then continue;
	HS:=section^.NbSommets=NbSommetsMaxPolyedre;
	if HS then begin NumCauseHS:=er_tropDeSommets;exit;end;
	inc(section^.NbSommets);c1:=abs(c1);c2:=abs(c2);
	with section^.sommet[section^.NbSommets] do begin
		X:=(c2*sommet[P1].X+c1*sommet[P2].X)/(c1+c2);
		Y:=(c2*sommet[P1].Y+c1*sommet[P2].Y)/(c1+c2);
		Z:=(c2*sommet[P1].Z+c1*sommet[P2].Z)/(c1+c2);
		end;
	end;
HS:=section^.NbSommets<3;
if HS then begin NumCauseHS:=er_planPolyedreNonSecants;exit;end;
end;end;
{-----------------------------------------------------------------}
procedure calculeInterPolyedreDemiEspace(fig:PfigureGeospace;numOC:byte);
var u,v,w,t,c1,c2:real;Section:PpolyedreConvexe;
	i:byte;ensSommetsSection,ensSommetsDedans,ensSommetsDehors:byteSet;
begin with fig^,OC[numOC],PblocConvexe(blocConvexe)^,
	PpolyedreConvexe(convexe[OC[AN5(numOC)].nuCvx])^ do begin
Section:=PpolyedreConvexe(convexe[nuCvx]);
equaPlanN(AN1(numOC),AN2(numOC),AN3(numOC),u,v,w,t,HS);
if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
i:=AN4(numOC);c1:=u*CR1(i)+v*CR2(i)+w*CR3(i)+t;
HS:=abs(c1)<1E-6;if HS then begin numCauseHS:=er_demiEspaceNonDefini;exit;end;
if c1>0 then begin u:=-u;v:=-v;w:=-w;t:=-t;end;
section^.NbSommets:=0;
ensSommetsSection:=[];ensSommetsDedans:=[];ensSommetsDehors:=[];
for i:=1 to NbSommets do with sommet[i] do begin c1:=u*X+v*Y+w*Z+t;
	if abs(c1)<1E-6 then begin include(ensSommetsSection,i);
		inc(section^.NbSommets);section^.sommet[section^.NbSommets]:=sommet[i];end
	else if c1<0 then begin include(ensSommetsDedans,i);
		inc(section^.NbSommets);section^.sommet[section^.NbSommets]:=sommet[i];end
	else include(ensSommetsdehors,i);
	end;
if ensSommetsDehors=[] then exit;
if enssommetsDedans=[] then begin HS:=true;
	numCauseHS:=er_polyedreDemiEspaceNonSecants;exit;end;
for i:=1 to NbAretes do with arete[i] do if ([P1,P2]*ensSommetsDedans<>[])
	and ([P1,P2]*ensSommetsDehors<>[]) then begin
	with sommet[P1] do c1:=u*X+v*Y+w*Z+t;with sommet[P2] do c2:=u*X+v*Y+w*Z+t;
	HS:=section^.NbSommets=NbSommetsMaxPolyedre;
	if HS then begin NumCauseHS:=er_tropDeSommets;exit;end;
	inc(section^.NbSommets);c1:=abs(c1);c2:=abs(c2);
	with section^.sommet[section^.NbSommets] do begin
		X:=(c2*sommet[P1].X+c1*sommet[P2].X)/(c1+c2);
		Y:=(c2*sommet[P1].Y+c1*sommet[P2].Y)/(c1+c2);
		Z:=(c2*sommet[P1].Z+c1*sommet[P2].Z)/(c1+c2);
		end;
	end;
HS:=section^.NbSommets<3;
if HS then numCauseHS:=er_polyedreDemiEspaceNonSecants;
end;end;
{-----------------------------------------------------------------}
procedure calculeInterPolyedres(fig:PfigureGeospace;numOC:byte);
var u,v,w,t,c1,c2:real;polyedre1,polyedre2,tampon,Section:PpolyedreConvexe;
	i,nuFace:byte;ensSommetsSection,ensSommetsDedans,ensSommetsDehors:byteSet;
begin with fig^,OC[numOC],PblocConvexe(blocConvexe)^ do begin
polyedre1:=PpolyedreConvexe(convexe[OC[AN1(numOC)].nuCvx]);
polyedre2:=PpolyedreConvexe(convexe[OC[AN2(numOC)].nuCvx]);
Section:=PpolyedreConvexe(convexe[nuCvx]);
if polyedre1^.NbFaces<polyedre2^.NbFaces then begin tampon:=polyedre1;
	polyedre1:=polyedre2;polyedre2:=tampon;end;
new(tampon);tampon^:=polyedre1^;
with tampon^ do begin
for nuFace:=1 to polyedre2^.NbFaces do begin
	with polyedre2^.face[nuFace] do begin u:=a;v:=b;w:=c;t:=d;end;
	section^.NbSommets:=0;
	ensSommetsSection:=[];ensSommetsDedans:=[];ensSommetsDehors:=[];
	for i:=1 to NbSommets do with sommet[i] do begin c1:=u*X+v*Y+w*Z+t;
		if abs(c1)<1E-6 then begin include(ensSommetsSection,i);
			inc(section^.NbSommets);section^.sommet[section^.NbSommets]:=sommet[i];end
		else if c1<0 then begin include(ensSommetsDedans,i);
			inc(section^.NbSommets);section^.sommet[section^.NbSommets]:=sommet[i];end
		else include(ensSommetsdehors,i);
		end;
	if ensSommetsDedans=[] then begin HS:=true;dispose(tampon);
		numCauseHS:=er_polyedresNonSecants;exit;end;
	if ensSommetsDehors=[] then continue;
	for i:=1 to NbAretes do with arete[i] do if ([P1,P2]*ensSommetsDedans<>[])
		and ([P1,P2]*ensSommetsDehors<>[]) then begin
		with sommet[P1] do c1:=u*X+v*Y+w*Z+t;with sommet[P2] do c2:=u*X+v*Y+w*Z+t;
		HS:=section^.NbSommets=NbSommetsMaxPolyedre;
		if HS then begin dispose(tampon);numCauseHS:=er_tropDeSommets;exit;end;
		inc(section^.NbSommets);c1:=abs(c1);c2:=abs(c2);
		with section^.sommet[section^.NbSommets] do begin
			X:=(c2*sommet[P1].X+c1*sommet[P2].X)/(c1+c2);
			Y:=(c2*sommet[P1].Y+c1*sommet[P2].Y)/(c1+c2);
			Z:=(c2*sommet[P1].Z+c1*sommet[P2].Z)/(c1+c2);
			end;
		end;
	HS:=section^.NbSommets<3;
	if HS then break;
	if nuFace<polyedre2^.NbFaces then section^.calculeFacesEtAretes(HS,numCauseHS);
	if HS then break;
	tampon^:=section^;
	end;{for nuFace=1 to }
end;{with tampon^}dispose(tampon);
end;end;
{-----------------------------------------------------------------}
procedure calculePolyedreImage(fig:PfigureGeospace;numOC:byte);
var xx,yy,zz:real;Image:PpolyedreConvexe;i,Nap:byte;
begin with fig^,OC[numOC],PblocConvexe(blocConvexe)^,
	PpolyedreConvexe(convexe[OC[AN1(numOC)].nuCvx])^ do begin
Image:=PpolyedreConvexe(convexe[nuCvx]);
image^.NbSommets:=NbSommets;Nap:=AN2(numOC);
for i:=1 to NbSommets do with sommet[i] do begin
	transformePoint(fig,Nap,X,Y,Z,xx,yy,zz);
	with image^.sommet[i] do begin X:=xx;Y:=yy;Z:=zz;end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure calculePyramideOuPrismeRegulier(fig:PfigureGeospace;numOC:byte);
var X0,Y0,Z0,X1,Y1,Z1,X2,Y2,Z2,XV,YV,ZV,param,co,si:real;n1,Ncot,i:byte;
begin with fig^,OC[numOC],PblocConvexe(blocConvexe)^,
	PpolyedreConvexe(convexe[OC[numOC].nuCvx])^ do begin n1:=AN1(numOC);
vecteurU(n1,AN2(numOC),XV,YV,ZV,HS);{vecteur directeur unitaire de l'axe}
if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
param:=CR2(numOC);{nombre de côtés de la base}
HS:=(param<3)or(param>NbCotesMax)or(param-round(param)>1E-6);
if HS then begin NumCauseHS:=er_ActNombreDeSommetsIncorrect;exit;end;
Ncot:=round(param);
X0:=CR1(n1);Y0:=CR2(n1);Z0:=CR3(n1);{point de l'axe}
n1:=AN3(numOC);{premier sommet de la base}
with sommet[2] do begin X:=CR1(n1);Y:=CR2(n1);Z:=CR3(n1);
	param:=XV*(X-X0)+YV*(Y-Y0)+ZV*(Z-Z0);{paramètre du centre de la base}
	X0:=X0+param*XV;Y0:=Y0+param*YV;Z0:=Z0+param*ZV;{coordonnées du centre}
	X1:=X-X0;Y1:=Y-Y0;Z1:=Z-Z0;end;{rayon-vecteur du centre au sommet connu}
HS:=norme3D(X1,Y1,Z1)<1E-6;
if HS then begin NumCauseHS:=er_pointSurAxe;exit;end;
{rayon-vecteur orthogonal au précédent dans le plan de base}
produitVectoriel(XV,YV,ZV,X1,Y1,Z1,X2,Y2,Z2);
param:=CR3(numOC);{vecteur-hauteur};XV:=XV*param;YV:=YV*param;ZV:=ZV*param;
{calcul des autres sommets de la base}
for i:=1 to Ncot-1 do with sommet[i+2] do begin
	param:=-i*2*pi/Ncot;{angle}co:=cos(param);si:=sin(param);
	X:=X0+X1*co+X2*si;Y:=Y0+Y1*co+Y2*si;Z:=Z0+Z1*co+Z2*si;end;
{calcul du ou des autres sommets}
if code=cm_pyramideReguliere then begin
	NbSommets:=NCot+1;
	with sommet[1] do begin X:=X0+XV;Y:=Y0+YV;Z:=Z0+ZV;end;
end else begin {code=cm_prismeRegulier}
	NbSommets:=2*Ncot;
	with sommet[1] do begin X:=sommet[2].X+XV;Y:=sommet[2].Y+YV;Z:=sommet[2].Z+ZV;end;
	for i:=3 to Ncot+1 do with sommet[2*Ncot+3-i{i+Ncot-1}] do begin
		X:=sommet[i].X+XV;Y:=sommet[i].Y+YV;Z:=sommet[i].Z+ZV;end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure calculePolygoneRegulier(fig:PfigureGeospace;numOC:byte);
var X0,Y0,Z0,X1,Y1,Z1,X2,Y2,Z2,XV,YV,ZV,param,co,si:real;n1,i:byte;
begin with fig^,OC[numOC],PblocConvexe(blocConvexe)^,
	PpolyedreConvexe(convexe[OC[numOC].nuCvx])^ do begin n1:=AN1(numOC);
vecteurU(n1,AN2(numOC),XV,YV,ZV,HS);{vecteur directeur unitaire de l'axe}
if HS then begin NumCauseHS:=er_DroiteInvalide;exit;end;
param:=CR1(numOC);{nombre de côtés de la base}
HS:=(param<3)or(param>NbCotesMax)or(param-round(param)>1E-6);
if HS then begin NumCauseHS:=er_ActNombreDeSommetsIncorrect;exit;end;
NbSommets:=round(param);
X0:=CR1(n1);Y0:=CR2(n1);Z0:=CR3(n1);{point de l'axe}
n1:=AN3(numOC);{premier sommet de la base}
with sommet[1] do begin X:=CR1(n1);Y:=CR2(n1);Z:=CR3(n1);
	param:=XV*(X-X0)+YV*(Y-Y0)+ZV*(Z-Z0);{paramètre du centre de la base}
	X0:=X0+param*XV;Y0:=Y0+param*YV;Z0:=Z0+param*ZV;{coordonnées du centre}
	X1:=X-X0;Y1:=Y-Y0;Z1:=Z-Z0;end;{rayon-vecteur du centre au sommet connu}
HS:=norme3D(X1,Y1,Z1)<1E-6;
if HS then begin NumCauseHS:=er_pointSurAxe;exit;end;
{rayon-vecteur orthogonal au précédent dans le plan de base}
produitVectoriel(XV,YV,ZV,X1,Y1,Z1,X2,Y2,Z2);
{calcul des autres sommets de la base}
for i:=1 to NbSommets-1 do with sommet[i+1] do begin
	param:=-i*2*pi/NbSommets;{angle}co:=cos(param);si:=sin(param);
	X:=X0+X1*co+X2*si;Y:=Y0+Y1*co+Y2*si;Z:=Z0+Z1*co+Z2*si;end;
end;end;
{-----------------------------------------------------------------}
procedure calculeEnveloppe(fig:PfigureGeospace;numOC:byte);
var i,j,numAnte:byte;ante:PpolyedreConvexe;
begin with fig^,OC[numOC],PblocConvexe(blocConvexe)^,
	PpolyedreConvexe(convexe[OC[numOC].nuCvx])^ do begin
NbSommets:=0;
for i:=1 to noAN do begin numAnte:=AN[nuAN+i-1];
	case OC[numAnte].genre of
		ge_point:begin inc(NbSommets);
			if NbSommets>NbSommetsMaxPolyedre then begin
				HS:=true;NumCauseHS:=er_tropDeSommets;exit;end;
			with sommet[NbSommets] do begin
				X:=CR1(numAnte);Y:=CR2(numAnte);Z:=CR3(numAnte);end;
			end;
		ge_polygoneConvexe,ge_polyedreConvexe:begin
			ante:=PpolyedreConvexe(convexe[OC[numAnte].nuCvx]);
			if NbSommets+ante^.NbSommets>NbSommetsMaxPolyedre then begin
				HS:=true;NumCauseHS:=er_tropDeSommets;exit;end;
			for j:=1 to ante^.NbSommets do begin inc(NbSommets);
				sommet[NbSommets]:=ante^.sommet[j];end;
			end;
		end;
end;
if NbSommets<3 then begin HS:=true;numCauseHS:=er_sommetsAlignes;exit;end;
end;end;
{-----------------------------------------------------------------}
procedure calculePolyedreConvexe(fig:PfigureGeospace;numOC:byte);
var i:byte;nuCRL:word;
begin with fig^,OC[numOC],PblocConvexe(blocConvexe)^,
	PpolyedreConvexe(convexe[nuCvx])^ do begin
polygoneModifieParAffectationAleatoire:=casPolygone and
	affectationAleatoireEnCours and not constructionLieuEnCours;
casAvecSommets:=false;
case code of
	cm_polygoneConvexeParSommets,cm_polyedreConvexe:begin NbSommets:=noAN;
		casAvecSommets:=true;
		for i:=1 to NbSommets do with sommet[i] do begin
			nuCRL:=OC[AN[nuAN+i-1]].nuCR;X:=CR[nuCRL];Y:=CR[nuCRL+1];Z:=CR[nuCRL+2];end;end;
	cm_sectionPlanPolyedre:begin calculeSectionPlanPolyedre(fig,numOC);
		if HS then exit;end;
	cm_polygoneRegulier:begin calculePolygoneRegulier(fig,numOC);if HS then exit;end;
	cm_InterPolyedreDemiEspace:begin calculeInterPolyedreDemiEspace(fig,numOC);
		if HS then exit;end;
	cm_InterPolyedres:begin calculeInterPolyedres(fig,numOC);
		if HS then exit;end;
	cm_polyedreImage,cm_polygoneImage:begin calculePolyedreImage(fig,numOC);
		if HS then exit;end;
	cm_prismeRegulier,cm_pyramideReguliere:begin calculePyramideOuPrismeRegulier(fig,numOC);
		if HS then exit;end;
	cm_polyedreEnveloppe,cm_polygoneEnveloppe:begin calculeEnveloppe(fig,numOC);
		if HS then exit;end;
	end;
{calcul de l'isobarycentre}
xG:=0;yG:=0;zG:=0;
for i:=1 to NbSommets do with sommet[i] do begin
		xG:=xG+X;yG:=yG+Y;zG:=zG+Z;end;
xG:=xG/NbSommets;yG:=yG/NbSommets;zG:=zG/NbSommets;
{calcul des faces et arêtes}
if genre=ge_polygoneConvexe then calculePolygone(HS,numCauseHS)
else calculeFacesEtAretes(HS,numCauseHS);
if HS and casAvecSommets then case numCauseHS of
	er_sommetSurArete:begin nomConteste:=nomOC(AN[nuAN+numSConteste-1]);
		nomConteste2:=nomOC(AN[nuAN+numSConteste2-1])+nomOC(AN[nuAN+numSConteste3-1]);end;
	er_sommetsConfondus:begin nomConteste:=nomOC(AN[nuAN+numSConteste-1]);
		nomConteste2:=nomOC(AN[nuAN+numSConteste2-1]);end;
	er_sommetInterieurPolyedre:begin nomConteste2:='';
		nomConteste:=nomOC(AN[nuAN+numSConteste-1]);
		for i:=1 to NbSommets do if ensSommetsReliesA[i]<>[] then
			nomConteste2:=nomConteste2+nomOC(AN[nuAN+i-1]);
		end;
	er_sommetInterieurFace,er_sommetInterieurPolygone:begin nomConteste2:='';
		nomConteste:=nomOC(AN[nuAN+numSConteste-1]);
		with face[numSconteste2] do for i:=1 to NbCotes do nomConteste2:=nomConteste2+
			nomOC(AN[nuAN+numSom[i]-1]);
		end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure calculeCercleConvexe(fig:PfigureGeospace;numOC:byte);
begin with fig^,OC[numOC],PblocConvexe(blocConvexe)^,
	PcercleConvexe(convexe[nuCvx])^ do begin
cer_XC:=CR1(numOC);cer_YC:=CR2(numOC);cer_ZC:=CR3(numOC);
cer_a:=CR4(numOC);cer_b:=CR5(numOC);cer_c:=CR6(numOC);
cer_d:=-(cer_a*cer_XC+cer_b*cer_YC+cer_c*cer_ZC);
rayon:=CR7(numOC);
cer_XP:=CR8(numOC);cer_YP:=CR9(numOC);cer_ZP:=CR10(numOC);
XCP:=cer_XP-cer_XC;YCP:=cer_YP-cer_YC;ZCP:=cer_ZP-cer_ZC;
produitVectoriel(cer_a,cer_b,cer_c,XCP,YCP,ZCP,XCQ,YCQ,ZCQ);
end;end;
{-----------------------------------------------------------------}
procedure calculeSphereConvexe(fig:PfigureGeospace;numOC:byte);
begin with fig^,OC[numOC],PblocConvexe(blocConvexe)^,
	PsphereConvexe(convexe[nuCvx])^ do begin
sph_XC:=CR1(numOC);sph_YC:=CR2(numOC);sph_ZC:=CR3(numOC);rayon:=CR4(numOC);end;end;
{-----------------------------------------------------------------}
procedure calculeCalotteConvexe(fig:PfigureGeospace;numOC:byte);
begin with fig^,OC[numOC],PblocConvexe(blocConvexe)^,
	PcalotteConvexe(convexe[nuCvx])^ do begin HS:=true;exit;{provisoire}
equaplanN(AN1(numOC),AN2(numOC),AN3(numOC),a,b,c,d,HS);
if HS then begin NumCauseHS:=er_PlanInvalide;exit;end;
with OC[AN4(numOC)] do m:=a*CR[nuCR]+b*CR[nuCR+1]+c*CR[nuCR+2]+d;
HS:=abs(m)<1E-6;if HS then begin numCauseHS:=er_demiEspaceNonDefini;exit;end;
if m>0 then begin a:=-a;b:=-b;c:=-c;d:=-d;end;
with OC[AN5(numOC)] do begin XS:=CR[nuCR];YS:=CR[nuCR+1];ZS:=CR[nuCR+2];
	rayonS:=CR[nuCR+3];end;
niveauCentre:=a*XS+b*YS+c*ZS+d;
if niveauCentre>=rayonS+1E-6 then begin HS:=true;
	numCauseHS:=er_intersectionVide;exit;end;
if abs(niveauCentre-rayonS)<1E-6 then begin HS:=true;
	numCauseHS:=er_intersectionReduiteAunPoint;exit;end;
rayonScarre:=sqr(rayonS);
casDemiSphere:=false;petiteCalotte:=false;
casSphere:=niveauCentre<-rayonS+1E-6;if casSphere then exit;
casDemiSphere:=abs(niveauCentre)<1E-6;
if casDemiSphere then begin XSC:=0;YSC:=0;ZSC:=0;rayonCcarre:=rayonScarre;
	rayonC:=rayonS;end
else begin
	petiteCalotte:=niveauCentre>0;
	XSC:=-a*niveauCentre/rayonS;YSC:=-b*niveauCentre/rayonS;ZSC:=-c*niveauCentre/rayonS;
	rayonCcarre:=rayonScarre-sqr(niveauCentre);
	rayonC:=sqr(rayonC);
	end;
XC:=XS+XSC;YC:=YS+YSC;ZC:=ZS+ZSC;
{recherche du repère orthogonal pour le dessin du cercle}
vecteurOrthogonalUnitaire(a,b,c,XCP,YCP,ZCP);
XCP:=XCP*rayonC;YCP:=YCP*rayonC;ZCP:=ZCP*rayonC;
produitVectoriel(a,b,c,XCP,YCP,ZCP,XCQ,YCQ,ZCQ);
end;end;
{-----------------------------------------------------------------}
procedure calculeTroncDeCone(fig:PfigureGeospace;numOC:byte);
begin with fig^,OC[numOC],PblocConvexe(blocConvexe)^,
	PtroncDeConeConvexe(convexe[nuCvx])^ do begin
case code of
	cm_troncDeCone:begin rayon1:=CR1(numOC);rayon2:=CR2(numOC);
		XC1:=CR1(AN1(numOC));YC1:=CR2(AN1(numOC));ZC1:=CR3(AN1(numOC));
		XC2:=CR1(AN2(numOC));YC2:=CR2(AN2(numOC));ZC2:=CR3(AN2(numOC));
		end;
	cm_cone:begin rayon1:=CR1(numOC);rayon2:=0;
		XC1:=CR1(AN2(numOC));YC1:=CR2(AN2(numOC));ZC1:=CR3(AN2(numOC));
		XC2:=CR1(AN1(numOC));YC2:=CR2(AN1(numOC));ZC2:=CR3(AN1(numOC));
		end;
	cm_cylindreAxeRayon:begin rayon1:=CR1(numOC);rayon2:=rayon1;
    ExtremitesN(AN1(numOC),AN2(numOC),XC1,YC1,ZC1,XC2,YC2,ZC2);
		end;
	end;
rayon1:=rayon1*uniteDeLongueur(numOC);
rayon2:=rayon2*uniteDeLongueur(numOC);
if rayon2>rayon1 then begin {la base 1 doit être la plus grande}
	ab:=rayon1;rayon1:=rayon2;rayon2:=ab;ab:=XC1;XC1:=XC2;XC2:=ab;
	ab:=YC1;YC1:=YC2;YC2:=ab;ab:=ZC1;ZC1:=ZC2;ZC2:=ab;end;
HS:=rayon1<1E-10;if HS then begin numCauseHS:=er_rayonPositifOuNul;exit;end;
casCone:=abs(rayon2)<1E-10;if casCone then rayon2:=0;
HS:=rayon2<0;if HS then begin numCauseHS:=er_rayonPositifOuNul;exit;end;
XC2C1:=XC1-XC2;YC2C1:=YC1-YC2;ZC2C1:=ZC1-ZC2;
hauteurTronc:=norme3D(XC2C1,YC2C1,ZC2C1);
HS:=hauteurTronc<1E-10;
HS:=hauteurTronc<1E-10;if HS then begin numCauseHs:=er_hauteurPositive;exit;end;
casCylindre:=rayon1-rayon2<1E-6;
if casCylindre then begin rayon2:=rayon1;hauteurCone:=hauteurTronc;
	hauteurCoupee:=0;XS:=XC2;YS:=YC2;ZS:=ZC2;end
else if casCone then begin XS:=XC2;YS:=YC2;ZS:=ZC2;
	hauteurCone:=hauteurTronc;hauteurCoupee:=0;end
else begin hauteurCoupee:=rayon2*HauteurTronc/(rayon1-rayon2);
	hauteurCone:=hauteurTronc+hauteurCoupee;
	XS:=XC1+(XC2-XC1)*hauteurCone/hauteurTronc;
	YS:=YC1+(YC2-YC1)*hauteurCone/hauteurTronc;
	ZS:=ZC1+(ZC2-ZC1)*hauteurCone/hauteurTronc;end;
rayon1Carre:=sqr(rayon1);rayon2Carre:=sqr(rayon2);
{vecteur unitaire normal à la base 1 vers l'extérieur}
ab:=XC2C1/HauteurTronc;bb:=YC2C1/HauteurTronc;cb:=ZC2C1/HauteurTronc;
db:=-(ab*XC1+bb*YC1+cb*ZC1);{équation du plan de la base 1}
vecteurOrthogonalUnitaire(ab,bb,cb,a3,b3,c3);d3:=-(a3*XC1+b3*YC1+c3*ZC1);
XR1C1:=a3*rayon1;YR1C1:=b3*rayon1;ZR1C1:=c3*rayon1;
XR1C2:=a3*rayon2;YR1C2:=b3*rayon2;ZR1C2:=c3*rayon2;
XP1C1:=XC1+XR1C1;YP1C1:=YC1+YR1C1;ZP1C1:=ZC1+ZR1C1;
XP1C2:=XC2+XR1C2;YP1C2:=YC2+YR1C2;ZP1C2:=ZC2+ZR1C2;
produitVectoriel(ab,bb,cb,a3,b3,c3,a4,b4,c4);d4:=-(a4*XC2+b4*YC2+c4*ZC2);
XR2C1:=a4*rayon1;YR2C1:=b4*rayon1;ZR2C1:=c4*rayon1;
XR2C2:=a4*rayon2;YR2C2:=b4*rayon2;ZR2C2:=c4*rayon2;
XP2C1:=XC1+XR2C1;YP2C1:=YC1+YR2C1;ZP2C1:=ZC1+ZR2C1;
XP2C2:=XC2+XR2C2;YP2C2:=YC2+YR2C2;ZP2C2:=ZC2+ZR2C2;
if not casCylindre then begin cosCone:=HauteurCone/sqrt(rayon1Carre+sqr(HauteurCone));
	cosCone2:=sqr(cosCone);end;
end;end;
{-----------------------------------------------------------------}
procedure calculePatronPolyedre(fig:PfigureGeospace;numOC:byte);
var P:PpolyedreConvexe;i,j,k:byte;
var ps:real;
begin with fig^,OC[numOC],PblocConvexe(blocConvexe)^,
	PpatronPolyedreConvexe(convexe[nuCvx])^ do begin
coefDouverture:=CR1(numOC);
Aplat:=coefDouverture=1;ferme:=coefDouverture=0;
P:=PpolyedreConvexe(convexe[OC[AN1(numOC)].nuCvx]);
NbFaces:=P^.NbFaces;
xG:=P^.xG;yG:=P^.yG;zG:=P^.zG;
for i:=1 to NbFaces do with face[i] do begin faceMere:=P^.face[i].faceDeRattachement;
	numerocharniere:=P^.face[i].numeroCoteRattachement;
	end;
if ferme then begin NbSommets:=P^.NbSommets;NbAretes:=P^.NbAretes;
	for i:=1 to NbFaces do with face[i] do begin
		a:=P^.face[i].a;b:=P^.face[i].b;c:=P^.face[i].c;d:=P^.face[i].d;
		NbCotes:=P^.face[i].NbCotes;
		for j:=1 to NbCotes+1 do numSom[j]:=P^.face[i].numSom[j];
		end;
	for i:=1 to NbSommets do sommet[i]:=P^.sommet[i];
	for i:=1 to NbAretes do arete[i]:=P^.arete[i];
	exit;end;
{calcul des angles de rotation de chaque face (sauf la face 1)}
for i:=2 to NbFaces do with face[i] do
	angRot:=arcCos(P^.face[i].a*P^.face[faceMere].a
		+P^.face[i].b*P^.face[faceMere].b
		+P^.face[i].c*P^.face[faceMere].c)*coefDouverture;
{calcul des coefficients de rotation indépendants}
for i:=2 to NbFaces do with face[i] do begin
	{CRbis[1],CRbis[2]: cosinus et sinus de la rotation}
	Crbis[1]:=cos(angRot);CRbis[2]:=sin(angRot);
	{CRbis[4],CRbis[5],CRbis[6]: point de l'axe de la rotation}
	with P^.sommet[P^.face[i].numSom[1]] do begin
		CRbis[4]:=X;CRbis[5]:=Y;CRbis[6]:=Z;end;
	{CRbis[7],CRbis[8],CRbis[9]: vecteur axial de la rotation}
	with P^.sommet[P^.face[i].numSom[2]] do begin
		CRbis[7]:=X-CRbis[4];CRbis[8]:=Y-CRbis[5];CRbis[9]:=Z-CRbis[6];end;
	unitarise3D(CRbis[7],CRbis[8],CRbis[9]);
	CRbis[3]:=1-CRbis[1];{1-cos(angRot)}
	ps:=-(CRbis[7]*CRbis[4]+CRbis[8]*CRbis[5]+CRbis[9]*CRbis[6])*CRbis[3];
	{CRbis[10],CRbis[11],CRbis[12]: vecteur normal pour le calcul des coefs}
	produitVectoriel(CRbis[4],CRbis[5],CRbis[6],CRbis[7],CRbis[8],CRbis[9],CRbis[10],CRbis[11],CRbis[12]);
	CRot[1]:=CRbis[3]*CRbis[4]+ps*CRbis[7]+CRbis[2]*CRbis[10];
	CRot[2]:=CRbis[3]*sqr(CRbis[7])+CRbis[1];
	CRot[3]:=CRbis[3]*CRbis[7]*CRbis[8]-CRbis[2]*CRbis[9];
	CRot[4]:=CRbis[3]*CRbis[7]*CRbis[9]+CRbis[2]*CRbis[8];

	CRot[5]:=CRbis[3]*CRbis[5]+ps*CRbis[8]+CRbis[2]*CRbis[11];
	CRot[6]:=CRbis[3]*CRbis[7]*CRbis[8]+CRbis[2]*CRbis[9];
	CRot[7]:=CRbis[3]*sqr(CRbis[8])+CRbis[1];
	CRot[8]:=CRbis[3]*CRbis[9]*CRbis[8]-CRbis[2]*CRbis[7];

	CRot[9]:=CRbis[3]*CRbis[6]+ps*CRbis[9]+CRbis[2]*CRbis[12];
	CRot[10]:=CRbis[3]*CRbis[9]*CRbis[7]-CRbis[2]*CRbis[8];
	CRot[11]:=CRbis[3]*CRbis[9]*CRbis[8]+CRbis[2]*CRbis[7];
	CRot[12]:=CRbis[3]*sqr(CRbis[9])+CRbis[1];
	end;
{calcul des coefficients de rotations composées}
for i:=2 to NbFaces do with face[i] do if faceMere<>1 then begin
	for j:=1 to 12 do CRbis[j]:=CRot[j];
	CRot[1]:=face[faceMere].CRot[1]+face[faceMere].CRot[2]*CRbis[1]
		+face[faceMere].CRot[3]*CRbis[5]+face[faceMere].CRot[4]*CRbis[9];
	CRot[2]:=face[faceMere].CRot[2]*CRbis[2]
		+face[faceMere].CRot[3]*CRbis[6]+face[faceMere].CRot[4]*CRbis[10];
	CRot[3]:=face[faceMere].CRot[2]*CRbis[3]
		+face[faceMere].CRot[3]*CRbis[7]+face[faceMere].CRot[4]*CRbis[11];
	CRot[4]:=face[faceMere].CRot[2]*CRbis[4]
		+face[faceMere].CRot[3]*CRbis[8]+face[faceMere].CRot[4]*CRbis[12];
	CRot[5]:=face[faceMere].CRot[5]+face[faceMere].CRot[6]*CRbis[1]
		+face[faceMere].CRot[7]*CRbis[5]+face[faceMere].CRot[8]*CRbis[9];
	CRot[6]:=face[faceMere].CRot[6]*CRbis[2]
		+face[faceMere].CRot[7]*CRbis[6]+face[faceMere].CRot[8]*CRbis[10];
	CRot[7]:=face[faceMere].CRot[6]*CRbis[3]
		+face[faceMere].CRot[7]*CRbis[7]+face[faceMere].CRot[8]*CRbis[11];
	CRot[8]:=face[faceMere].CRot[6]*CRbis[4]
		+face[faceMere].CRot[7]*CRbis[8]+face[faceMere].CRot[8]*CRbis[12];
	CRot[9]:=face[faceMere].CRot[9]+face[faceMere].CRot[10]*CRbis[1]
		+face[faceMere].CRot[11]*CRbis[5]+face[faceMere].CRot[12]*CRbis[9];
	CRot[10]:=face[faceMere].CRot[10]*CRbis[2]
		+face[faceMere].CRot[11]*CRbis[6]+face[faceMere].CRot[12]*CRbis[10];
	CRot[11]:=face[faceMere].CRot[10]*CRbis[3]
		+face[faceMere].CRot[11]*CRbis[7]+face[faceMere].CRot[12]*CRbis[11];
	CRot[12]:=face[faceMere].CRot[10]*CRbis[4]
		+face[faceMere].CRot[11]*CRbis[8]+face[faceMere].CRot[12]*CRbis[12];
	end;
{calculs des vecteurs normaux transformés par les rotations}
with face[1] do begin a:=P^.face[1].a;b:=P^.face[1].b;c:=P^.face[1].c;
	d:=P^.face[1].d;end;
for i:=2 to NbFaces do with face[i] do begin
	a:=P^.face[i].a*CRot[2]+P^.face[i].b*CRot[3]+P^.face[i].c*CRot[4];
	b:=P^.face[i].a*CRot[6]+P^.face[i].b*CRot[7]+P^.face[i].c*CRot[8];
	c:=P^.face[i].a*CRot[10]+P^.face[i].b*CRot[11]+P^.face[i].c*CRot[12];
	end;
{données globales, sommets et arêtes de la face 1}
with face[1] do begin NbCotes:=P^.face[1].NbCotes;
	{Récolte des sommets}
	NbSommets:=0;
	for j:=1 to NbCotes do begin inc(NbSommets);numSom[j]:=NbSommets;
	sommet[NbSommets]:=P^.sommet[P^.face[1].numSom[j]];end;
	numSom[NbCotes+1]:=numSom[1];
	{installation des arêtes}
	NbAretes:=0;
	for j:=1 to NbCotes do begin inc(NbAretes);
		with arete[NbAretes] do begin P1:=numSom[j];P2:=numSom[j+1];F1:=1;F2:=1;end;
		end;
	end;
{sommets et arêtes des autres faces}
for i:=2 to NbFaces do with face[i] do begin
	NbCotes:=P^.face[i].NbCotes;
	{enregistrement de la charnière}
	numSom[1]:=face[faceMere].numSom[numeroCharniere+1];
	numSom[2]:=face[faceMere].numSom[numeroCharniere];
	with sommet[numSom[1]] do d:=-a*X-b*Y-c*Z;
	k:=0;
	repeat inc(k) until (arete[k].P1=numSom[2])and(arete[k].P2=numSom[1]);
	with arete[k] do F2:=i;
	{calcul et création des nouveaux sommets et arêtes}
	for j:=2 to NbCotes-1 do begin
		if NbSommets=NbSommetsMaxPatron then begin HS:=true;
			numCauseHS:=er_patronTropDeSommets;exit;end;
		inc(NbSommets);
		{récupération du sommet sur le polyèdre}
		with P^.sommet[P^.face[i].numSom[j+1]] do begin
			CRbis[1]:=X;CRbis[2]:=Y;CRbis[3]:=Z;end;
		{calcul des coordonnées du nouveau sommet}
		with sommet[NbSommets] do begin
			X:=CRot[1]+CRbis[1]*CRot[2]+CRbis[2]*CRot[3]+CRbis[3]*CRot[4];
			Y:=CRot[5]+CRbis[1]*CRot[6]+CRbis[2]*CRot[7]+CRbis[3]*CRot[8];
			Z:=CRot[9]+CRbis[1]*CRot[10]+CRbis[2]*CRot[11]+CRbis[3]*CRot[12];end;
		numSom[j+1]:=NbSommets;
		{création de la nouvelle arête}
		inc(NbAretes);
		HS:=NbAretes>NbAretesMax;if HS then begin numCauseHS:=er_tropDaretes;exit;end;
		with arete[NbAretes] do begin P1:=numSom[j];P2:=numSom[j+1];F1:=i;F2:=i;end;
		end;
	{arête permettant de boucler la face}
	numSom[NbCotes+1]:=numSom[1];
	inc(NbAretes);
	HS:=NbAretes>NbAretesMax;if HS then begin numCauseHS:=er_tropDaretes;exit;end;
	with arete[NbAretes] do begin P1:=numSom[NbCotes];P2:=numSom[1];F1:=i;F2:=i;end;
	end;
end;end;
{-----------------------------------------------------------------}

{*************************************}
{**** calcul des parties cachées *****}
{*************************************}

procedure prepareObjetsCachants(fig:PfigureGeospace);
var i:byte;ensObjetsCachants:byteSet;
begin with fig^,PblocConvexe(blocConvexe)^,PdessinTournable(dessinTournable)^ do begin
NbObjetsCachants:=0;if fildeFer or vuePlanIsole then exit;
ensObjetsCachants:=[];
for i:=premOC to NbOC do with OC[i] do
	if (code in ensCmOpacifiables)and not HS and GD.Adessiner{and(ELT[i]<>nil)} and GD.opaque
	then include(ensObjetsCachants,i);
if historiqueEnCours then ensObjetsCachants:=ensObjetsCachants-
  [listeHistorique[posDansListeHistorique]+1..NbOC];
for i:=premOC to NbOC do if i in ensObjetsCachants then with OC[i] do
	if (nuCdr<>0)and not OC[nuCdr].HS then exclude(ensObjetsCachants,i);
for i:=premDessinable to NbOC do if i in ensObjetsCachants then with OC[i] do begin
	inc(NbObjetsCachants);numConvexeCachant[NbObjetsCachants]:=nuCvx;end;
for i:=1 to NbObjetsCachants do with convexe[numConvexeCachant[i]]^ do case
	typeConvexe of
	typCvx_polyedre:PpolyedreConvexe(convexe[numConvexeCachant[i]])^.
		prepareCalculPartiesCachees(fig);
	typCvx_cercle:PcercleConvexe(convexe[numConvexeCachant[i]])^.
		prepareCalculPartiesCachees(fig);
	typCvx_sphere:PsphereConvexe(convexe[numConvexeCachant[i]])^.
		prepareCalculPartiesCachees(fig);
	typCvx_troncDeCone:PtroncDeConeConvexe(convexe[numConvexeCachant[i]])^.
		prepareCalculPartiesCachees(fig);
	typCvx_patronPolyedre:PpatronPolyedreConvexe(convexe[numConvexeCachant[i]])^.
		prepareCalculPartiesCachees(fig);
	typCvx_calotte:PcalotteConvexe(convexe[numConvexeCachant[i]])^.
		prepareCalculPartiesCachees(fig);
	end;
end;end;
{-----------------------------------------------------------------}
function calculPointCache(fig:PfigureGeospace;P:Tpoint3D):boolean;
var i:byte;cache:boolean;
begin with fig^,PblocConvexe(blocConvexe)^,P do begin
calculPointCache:=true;
for i:=1 to NbObjetsCachants do with convexe[numConvexeCachant[i]]^ do begin
	case typeConvexe of
		typCvx_polyedre:cache:=PpolyedreConvexe(convexe[numConvexeCachant[i]])^.
			cachePoint(X,Y,Z);
		typCvx_cercle:cache:=PcercleConvexe(convexe[numConvexeCachant[i]])^.
			cachePoint(X,Y,Z);
		typCvx_sphere:cache:=PsphereConvexe(convexe[numConvexeCachant[i]])^.
			cachePoint(X,Y,Z);
		typCvx_troncDeCone:cache:=PtroncDeConeConvexe(convexe[numConvexeCachant[i]])^.
			cachePoint(X,Y,Z);
		typCvx_patronPolyedre:cache:=PpatronPolyedreConvexe(convexe[numConvexeCachant[i]])^.
			cachePoint(X,Y,Z);
		typCvx_calotte:cache:=PcalotteConvexe(convexe[numConvexeCachant[i]])^.
			cachePoint(X,Y,Z);
                else cache:=false;        
		end;
	if cache then exit;
	end;
calculPointCache:=false;end;end;
{-----------------------------------------------------------------}
procedure calculSegmentCache(fig:PfigureGeospace;P1,P2:Tpoint3D;
	ligneEmiettee:PligneEmiettee);
var i:byte;ligneAemietter:PligneAemietter;
begin with fig^,PblocConvexe(blocConvexe)^ do begin
new(ligneAemietter);
with ligneAemietter^ do begin
	initLigne(fig,P1,P2);
	for i:=1 to NbObjetsCachants do with convexe[numConvexeCachant[i]]^ do begin
		if HorsEcran or(debuCache and(NbBout=1)) then break;
		case typeConvexe of
			typCvx_polyedre:PpolyedreConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_cercle:PcercleConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_sphere:PsphereConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_troncDeCone:PtroncDeConeConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_patronPolyedre:PpatronPolyedreConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_calotte:PcalotteConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
		end;
		end;
	enregistre(fig,ligneEmiettee);
end;dispose(LigneAemietter);
end;end;
{-----------------------------------------------------------------}
procedure calculPolyedreCache(fig:PfigureGeospace;numOC:byte;P:PpolyedreAdessiner);
var i,j,k,luiMeme:byte;ligneAemietter:PligneAemietter;
begin with fig^,PblocConvexe(blocConvexe)^,OC[numOC],
	PpolyedreConvexe(convexe[nuCvx])^,
	PdessinTournable(dessinTournable)^,PpolyedreTournable(ELT[numOC])^,P^  do begin
luiMeme:=NbObjetsCachants;
while (luiMeme>0)and(numConvexeCachant[luiMeme]<>nuCvx) do dec(luiMeme);
new(ligneAemietter);
with ligneAemietter^ do begin
for j:=1 to NbAretes do if not areteDHS[j] then begin
	initLigne(fig,P1T[j],P2T[j]);
	if not vuePlanIsole and (luiMeme<>0)and not arete[j].autovisible then begin
		debuCache:=true;enregistre(fig,@areteEmiettee[j]);continue;end;
	for i:=1 to NbObjetsCachants do if (i<>luiMeme) then
		with convexe[numConvexeCachant[i]]^ do begin
		if HorsEcran or(debuCache and(NbBout=1)) then break;
		case typeConvexe of
			typCvx_polyedre:PpolyedreConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_cercle:PcercleConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_sphere:PsphereConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_troncDeCone:PtroncDeConeConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_calotte:PcalotteConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_patronPolyedre:PpatronPolyedreConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
		end;
		end;
	enregistre(fig,@areteEmiettee[j]);
	end;
if not filDeFer and GD.hachure then if casPolygone then begin {cas polygone}
	with faceHachureeT[1]^ do
	if (NbHT>0) and(not vuePlanIsole or FHTdansPlanIsole) then
		begin NbFHD:=1;
		new(faceHachureeD[1]);
		with faceHachureeD[1]^ do begin NbHD:=NbHT;
			for j:=1 to NbHD do begin
				initLigne(fig,H1T[j],H2T[j]);
				for i:=1 to NbObjetsCachants do if (i<>luiMeme) then
					with convexe[numConvexeCachant[i]]^ do begin
					if HorsEcran or(debuCache and(NbBout=1)) then break;
					case typeConvexe of
						typCvx_polyedre:PpolyedreConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
						typCvx_cercle:PcercleConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
						typCvx_sphere:PsphereConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
						typCvx_troncDeCone:PtroncDeConeConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
						typCvx_calotte:PcalotteConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
						typCvx_patronPolyedre:PpatronPolyedreConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
					end;

					end;
				enregistre(fig,@hachureEmiettee[j]);
				end;
			end;
		end;{end casPolygone est celui qui suit}
	end else begin for k:=1 to NbFaces do if face[k].cachante or vuePlanIsole then
		with faceHachureeT[k]^ do begin
		if (NbHT=0) or(vuePlanIsole and not FHTdansPlanIsole) then continue;
		inc(NbFHD);new(faceHachureeD[NbFHD]);
		with faceHachureeD[NbFHD]^ do begin NbHD:=NbHT;
			for j:=1 to NbHD do begin
				initLigne(fig,H1T[j],H2T[j]);
				for i:=1 to NbObjetsCachants do if (i<>luiMeme) then
					with convexe[numConvexeCachant[i]]^ do begin
					if HorsEcran or(debuCache and(NbBout=1)) then break;
					case typeConvexe of
						typCvx_polyedre:PpolyedreConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
						typCvx_cercle:PcercleConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
						typCvx_sphere:PsphereConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
						typCvx_troncDeCone:PtroncDeConeConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
						typCvx_calotte:PcalotteConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
						typCvx_patronPolyedre:PpatronPolyedreConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
					end;
					end;
				enregistre(fig,@hachureEmiettee[j]);
				end;
			end;
		end;
	end;
end;dispose(LigneAemietter);
end;end;
{-----------------------------------------------------------------}
procedure calculpatronPolyedreCache(fig:PfigureGeospace;numOC:byte;
	P:PpolyedreAdessiner);
var i,j,k,luiMeme:byte;ligneAemietter:PligneAemietter;
begin with fig^,PblocConvexe(blocConvexe)^,OC[numOC],
	PpatronPolyedreConvexe(convexe[nuCvx])^,
	PdessinTournable(dessinTournable)^,PPolyedreTournable(ELT[numOC])^,P^  do begin
luiMeme:=NbObjetsCachants;
while (luiMeme>0)and(numConvexeCachant[luiMeme]<>nuCvx) do dec(luiMeme);
new(ligneAemietter);
with ligneAemietter^ do begin
for j:=1 to NbAretes do if not areteDHS[j] then begin
	initLigne(fig,P1T[j],P2T[j]);
	if (luiMeme<>0)and ferme and not arete[j].autovisible then begin
		debuCache:=true;enregistre(fig,@areteEmiettee[j]);continue;end;
	for i:=1 to NbObjetsCachants do if (not ferme and not Aplat) or(i<>luiMeme) then
		with convexe[numConvexeCachant[i]]^ do begin
		if HorsEcran or(debuCache and(NbBout=1)) then break;
		if (i=luiMeme) and arete[j].autoVisible then continue;
		case typeConvexe of
			typCvx_polyedre:PpolyedreConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_cercle:PcercleConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_sphere:PsphereConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_troncDeCone:PtroncDeConeConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_calotte:PcalotteConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
			typCvx_patronPolyedre:PpatronPolyedreConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
		end;
		end;
	enregistre(fig,@areteEmiettee[j]);
	end;
if not filDeFer and GD.hachure then begin
	for k:=1 to NbFaces do if not(ferme and not face[k].Alendroit) or vuePlanIsole
	then with faceHachureeT[k]^ do begin
		if (NbHT=0)or(vuePlanIsole and not FHTdansPlanIsole) then continue;
		inc(NbFHD);new(faceHachureeD[NbFHD]);
		with faceHachureeD[NbFHD]^ do begin NbHD:=NbHT;
			for j:=1 to NbHD do begin
				initLigne(fig,H1T[j],H2T[j]);
				for i:=1 to NbObjetsCachants do if (not ferme and not Aplat) or(i<>luiMeme) then
					with convexe[numConvexeCachant[i]]^ do begin
					if HorsEcran or(debuCache and(NbBout=1)) then break;
					if (i=luiMeme) and face[k].Alendroit then continue;
					case typeConvexe of
						typCvx_polyedre:PpolyedreConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
						typCvx_cercle:PcercleConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
						typCvx_sphere:PsphereConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
						typCvx_troncDeCone:PtroncDeConeConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
						typCvx_calotte:PcalotteConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
						typCvx_patronPolyedre:PpatronPolyedreConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
					end;
					end;
				enregistre(fig,@hachureEmiettee[j]);
				end;
			end;
		end;
	end;
end;dispose(LigneAemietter);
end;end;
{-----------------------------------------------------------------}
procedure calculDisqueCache(fig:PfigureGeospace;numOC:byte;P:PcourbeAdessiner);
var i,j,luiMeme:byte;ligneAemietter:PligneAemietter;
begin with fig^,PblocConvexe(blocConvexe)^,OC[numOC],
	PcercleConvexe(convexe[nuCvx])^,
	PdessinTournable(dessinTournable)^,PcourbeTournable(ELT[numOC])^,P^  do begin
if filDeFer or(disqueHachureT=nil) then exit;
luiMeme:=NbObjetsCachants;
while (luiMeme>0)and(numConvexeCachant[luiMeme]<>nuCvx) do dec(luiMeme);
new(ligneAemietter);
with ligneAemietter^ do begin
new(disqueHachureD);
 with disqueHachureT^,disqueHachureD^ do begin NbHD:=NbHT;
	for j:=1 to NbHD do begin
		initLigne(fig,H1T[j],H2T[j]);
		for i:=1 to NbObjetsCachants do if (i<>luiMeme) then
			with convexe[numConvexeCachant[i]]^ do begin
			if HorsEcran or(debuCache and(NbBout=1)) then break;
			case typeConvexe of
				typCvx_polyedre:PpolyedreConvexe(convexe[numConvexeCachant[i]])^.
					cacheSegment(ligneAEmietter);
				typCvx_cercle:PcercleConvexe(convexe[numConvexeCachant[i]])^.
					cacheSegment(ligneAEmietter);
				typCvx_sphere:PsphereConvexe(convexe[numConvexeCachant[i]])^.
					cacheSegment(ligneAEmietter);
				typCvx_troncDeCone:PtroncDeConeConvexe(convexe[numConvexeCachant[i]])^.
					cacheSegment(ligneAEmietter);
				typCvx_calotte:PcalotteConvexe(convexe[numConvexeCachant[i]])^.
							cacheSegment(ligneAEmietter);
				typCvx_patronPolyedre:PpatronPolyedreConvexe(convexe[numConvexeCachant[i]])^.
					cacheSegment(ligneAEmietter);
				end;
			end;
		enregistre(fig,@hachureEmiettee[j]);
		end;
	end;
end;dispose(LigneAemietter);
end;end;
{-----------------------------------------------------------------}
procedure calculSphereHachureeCachee(fig:PfigureGeospace;numOC:byte;P:PsphereAdessiner);
var numH:integer;i,k,luiMeme:byte;PtCache:boolean;
	precedentInvalide:boolean;
begin with fig^,PblocConvexe(blocConvexe)^,OC[numOC],
	PsphereConvexe(convexe[nuCvx])^,
	PdessinTournable(dessinTournable)^,PsphereTournable(ELT[numOC])^,P^  do begin
luiMeme:=NbObjetsCachants;
while (luiMeme>0)and(numConvexeCachant[luiMeme]<>nuCvx) do dec(luiMeme);
new(sphereHachureeD);
with sphereHachureeT^,sphereHachureeD^ do begin
NbPtD:=0;
for numH:=-demiNbH to demiNbH do with hachureCirculaire[numH] do begin
	precedentInvalide:=true;
	for k:=1 to NbPtHCT do with PtHCT[k],Pt do if sph_u*X+sph_v*Y+sph_w*Z+sph_t>-1 then begin
		inc(NbPtD);ptCache:=false;
		for i:=1 to NbObjetsCachants do if (i<>luiMeme) then
			with convexe[numConvexeCachant[i]]^ do begin
			case typeConvexe of
				typCvx_polyedre:ptCache:=PpolyedreConvexe(convexe[numConvexeCachant[i]])^.
					cachePoint(x,y,z);
				typCvx_cercle:ptCache:=PcercleConvexe(convexe[numConvexeCachant[i]])^.
					cachePoint(x,y,z);
				typCvx_sphere:ptCache:=PsphereConvexe(convexe[numConvexeCachant[i]])^.
					cachePoint(x,y,z);
				typCvx_troncDeCone:ptCache:=PtroncDeConeConvexe(convexe[numConvexeCachant[i]])^.
					cachePoint(x,y,z);
				typCvx_calotte:ptCache:=PcalotteConvexe(convexe[numConvexeCachant[i]])^.
					cachePoint(x,y,z);
				typCvx_patronPolyedre:ptCache:=PpatronPolyedreConvexe(convexe[numConvexeCachant[i]])^.
					cachePoint(x,y,z);
				end;
			if ptCache then break;
			end;
		with pcd[NbPtD] do begin
			setPC(Xecra(pt),Yecra(pt),debutT or ptCache or precedentInvalide);
			setCache(ptCache);end;
		precedentInvalide:=ptCache;
		end else precedentInvalide:=true;
		end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure calculCalotteHachureeCachee(fig:PfigureGeospace;numOC:byte;P:PcalotteAdessiner);
var numH:integer;i,k,luiMeme:byte;PtCache:boolean;
	precedentInvalide:boolean;
begin with fig^,PblocConvexe(blocConvexe)^,OC[numOC],
	PcalotteConvexe(convexe[nuCvx])^,
	PdessinTournable(dessinTournable)^,PcalotteTournable(ELT[numOC])^,P^  do begin
luiMeme:=NbObjetsCachants;
while (luiMeme>0)and(numConvexeCachant[luiMeme]<>nuCvx) do dec(luiMeme);
new(calotteHachureeD);
with calotteHachureeT^,calotteHachureeD^ do begin
NbPtD:=0;
for numH:=-demiNbH to demiNbH do with hachureCirculaire[numH] do begin
	precedentInvalide:=true;
	for k:=1 to NbPtHCT do with PtHCT[k],Pt do if a*X+b*Y+c*Z+d>-1 then begin
		inc(NbPtD);ptCache:=false;
		for i:=1 to NbObjetsCachants do if (i<>luiMeme) then
			with convexe[numConvexeCachant[i]]^ do begin
			case typeConvexe of
				typCvx_polyedre:ptCache:=PpolyedreConvexe(convexe[numConvexeCachant[i]])^.
					cachePoint(x,y,z);
				typCvx_cercle:ptCache:=PcercleConvexe(convexe[numConvexeCachant[i]])^.
					cachePoint(x,y,z);
				typCvx_sphere:ptCache:=PsphereConvexe(convexe[numConvexeCachant[i]])^.
					cachePoint(x,y,z);
				typCvx_troncDeCone:ptCache:=PtroncDeConeConvexe(convexe[numConvexeCachant[i]])^.
					cachePoint(x,y,z);
				typCvx_calotte:ptCache:=PcalotteConvexe(convexe[numConvexeCachant[i]])^.
					cachePoint(x,y,z);
				typCvx_patronPolyedre:ptCache:=PpatronPolyedreConvexe(convexe[numConvexeCachant[i]])^.
					cachePoint(x,y,z);
				end;
			if ptCache then break;
			end;
		with pcd[NbPtD] do begin
			setPC(Xecra(pt),Yecra(pt),debutT or ptCache or precedentInvalide);
			setCache(ptCache);end;
		precedentInvalide:=ptCache;
		end else precedentInvalide:=true;
		end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure calculTroncDeConeCache(fig:PfigureGeospace;numOC:byte;P:PtroncDeConeAdessiner);
var i,j,k,j3,luiMeme:byte;ligneAemietter:PligneAemietter;ii:word;
	cach,cachPrecedent,precedentInvalide:boolean;
	function calculPointCacheLocal(x,y,z:real):boolean;
	var i:byte;ptCache:boolean;
	begin with fig^,PblocConvexe(blocConvexe)^ do begin
	for i:=1 to NbObjetsCachants do if (i<>luiMeme) then
			with convexe[numConvexeCachant[i]]^ do begin
			case typeConvexe of
				typCvx_polyedre:ptCache:=PpolyedreConvexe(convexe[numConvexeCachant[i]])^.
					cachePoint(x,y,z);
				typCvx_cercle:ptCache:=PcercleConvexe(convexe[numConvexeCachant[i]])^.
					cachePoint(x,y,z);
				typCvx_sphere:ptCache:=PsphereConvexe(convexe[numConvexeCachant[i]])^.
					cachePoint(x,y,z);
				typCvx_troncDeCone:ptCache:=PtroncDeConeConvexe(convexe[numConvexeCachant[i]])^.
					cachePoint(x,y,z);
				typCvx_calotte:ptCache:=PcalotteConvexe(convexe[numConvexeCachant[i]])^.
					cachePoint(x,y,z);
				typCvx_patronPolyedre:ptCache:=PpatronPolyedreConvexe(convexe[numConvexeCachant[i]])^.
					cachePoint(x,y,z);
                                else ptCache:=false;        
				end;
			if ptCache then begin calculPointCacheLocal:=true;exit;end;
			end;
	calculPointCacheLocal:=false;
	end;end;
begin with fig^,PblocConvexe(blocConvexe)^,OC[numOC],
	PtroncDeConeConvexe(convexe[nuCvx])^,
	PdessinTournable(dessinTournable)^,PtroncDeconeTournable(ELT[numOC])^,P^  do begin
luiMeme:=NbObjetsCachants;
while (luiMeme>0)and(numConvexeCachant[luiMeme]<>nuCvx) do dec(luiMeme);
new(ligneAemietter);
with ligneAemietter^ do begin
{génératrices}
for j:=1 to 2 do if not GHS[j] then begin
	initLigne(fig,P1T[j],P2T[j]);
	for i:=1 to NbObjetsCachants do if (i<>luiMeme) then
		with convexe[numConvexeCachant[i]]^ do begin
		if HorsEcran or(debuCache and(NbBout=1)) then break;
		case typeConvexe of
			typCvx_polyedre:PpolyedreConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_cercle:PcercleConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_sphere:PsphereConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_troncDeCone:PtroncDeConeConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_calotte:PcalotteConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_patronPolyedre:PpatronPolyedreConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
		end;
		end;
	enregistre(fig,@bordEmiette[j]);
	end;
{base 1}
	if not vuePlanIsole or base1DansPlanIsole then
	if filDeFer or base1Visible or not GD.opaque or vuePlanIsole then begin
		cachPrecedent:=true;NbPt1:=NbPtT1;
		for ii:=1 to NbPtT1 do with PtT1[ii],pcd1[ii],Pt do begin
			cach:=not filDeFer and not vuePlanIsole and calculPointCacheLocal(x,y,z);
			setPC(Xecra(pt),Yecra(pt),debutT or cach or cachPrecedent);
			setCache(cach);cachPrecedent:=cach;end;
		end else begin cachPrecedent:=true;NbPt1:=NbPtT1;
			for ii:=1 to NbPtT1 do with PtT1[ii],pcd1[ii],pt do begin
				cach:=(not sommetDansContourBase and(uP2*x+vP2*y+wP2*z+tP2<-1))
					or calculPointCacheLocal(x,y,z);
				setPC(Xecra(pt),Yecra(pt),debutT or cach or cachPrecedent);
				setCache(cach);cachPrecedent:=cach;end;
			end;
{base 2}
	if not casCone and (not vuePlanIsole or base2DansPlanIsole) then
	if filDeFer or not base1Visible or not GD.opaque or vuePlanIsole then begin
		cachPrecedent:=true;NbPt2:=NbPtT2;
		for ii:=1 to NbPtT2 do with PtT2[ii],pcd2[ii],Pt do begin
			cach:=not filDeFer and not vuePlanIsole and calculPointCacheLocal(x,y,z);
			setPC(Xecra(pt),Yecra(pt),debutT or cach or cachPrecedent);
			setCache(cach);cachPrecedent:=cach;end;
		end else begin cachPrecedent:=true;NbPt2:=NbPtT2;
			for ii:=1 to NbPtT2 do with PtT2[ii],pcd2[ii],pt do begin
				cach:=sommetDansContourBase or(uP2*x+vP2*y+wP2*z+tP2<-1)
					or calculPointCacheLocal(x,y,z);
				setPC(Xecra(pt),Yecra(pt),debutT or cach or cachPrecedent);
				setCache(cach);cachPrecedent:=cach;end;
			end;
{hachures}
if not filDeFer and(troncDeConeHachureT<>nil) then with troncDeConeHachureT^ do
	for k:=1 to 3 do begin
	if (k=1)and(basesSurLaTranche or not base1Visible)and not vuePlanIsole
		then continue;
	if (k=2)and(casCone or basesSurLaTranche or base1Visible)and not vuePlanIsole
		then continue;
	if (k=3)and base1Visible and sommetDansContourBase then continue;
	if vuePlanIsole and
		(((k=1)and not base1DansPlanIsole)or(k=3)or((k=2)and not base2DansPlanIsole))
		then continue;
	if faceT[k].NbHT=0 then continue;
	new(faceD[k]);
 with faceT[k],faceD[k]^ do begin
	if k=3 then NbHD:=0 else NbHD:=NbHT;
	for j:=1 to NbHT do begin
		if (k=3) then with H1T[j] do
			if not sommetDansContourBase and(uP2*x+vP2*y+wP2*z+tP2<1)
			then continue;
		initLigne(fig,H1T[j],H2T[j]);
		for i:=1 to NbObjetsCachants do if (i<>luiMeme) then
			with convexe[numConvexeCachant[i]]^ do begin
			if HorsEcran or(debuCache and(NbBout=1)) then break;
			case typeConvexe of
				typCvx_polyedre:PpolyedreConvexe(convexe[numConvexeCachant[i]])^.
					cacheSegment(ligneAEmietter);
				typCvx_cercle:PcercleConvexe(convexe[numConvexeCachant[i]])^.
					cacheSegment(ligneAEmietter);
				typCvx_sphere:PsphereConvexe(convexe[numConvexeCachant[i]])^.
					cacheSegment(ligneAEmietter);
				typCvx_troncDeCone:PtroncDeConeConvexe(convexe[numConvexeCachant[i]])^.
					cacheSegment(ligneAEmietter);
				typCvx_calotte:PcalotteConvexe(convexe[numConvexeCachant[i]])^.
					cacheSegment(ligneAEmietter);
				typCvx_patronPolyedre:PpatronPolyedreConvexe(convexe[numConvexeCachant[i]])^.
					cacheSegment(ligneAEmietter);
				end;
			end;
		if k=3 then begin inc(NbHD);j3:=NbHD;end else j3:=j;
		enregistre(fig,@hachureEmiettee[j3]);
		end;
	end;
end;
end;dispose(LigneAemietter);
end;end;
{-----------------------------------------------------------------}
procedure calculPolyLigneCachee(fig:PfigureGeospace;
	PolyT:PpolyLigneTournable;PolyD:PpolyLigneAdessiner);
var i,j:byte;ligneAemietter:PligneAemietter;
begin with fig^,PblocConvexe(blocConvexe)^,polyT^,polyD^  do begin
new(ligneAemietter);
with ligneAemietter^ do begin
for j:=1 to NbLg do if not ligneDHS[j] then begin
	initLigne(fig,L1T[j],L2T[j]);
	for i:=1 to NbObjetsCachants do with convexe[numConvexeCachant[i]]^ do begin
		if HorsEcran or(debuCache and(NbBout=1)) then break;
		case typeConvexe of
			typCvx_polyedre:PpolyedreConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_cercle:PcercleConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_sphere:PsphereConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_troncDeCone:PtroncDeConeConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_calotte:PcalotteConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
			typCvx_patronPolyedre:PpatronPolyedreConvexe(convexe[numConvexeCachant[i]])^.
				cacheSegment(ligneAEmietter);
		end;
		end;
	enregistre(fig,@ligneDEmiettee[j]);
	end;
end;dispose(LigneAemietter);
end;end;
{-----------------------------------------------------------------}
function calculPointLimite(fig:PfigureGeospace;numObjetLimitant:byte;
	X,Y,Z:real):boolean;
begin with fig^,PblocConvexe(blocConvexe)^,OC[numObjetLimitant],
	PObjetConvexe(convexe[nuCvx])^ do case typeConvexe of
	typCvx_Polyedre:with PpolyedreConvexe(convexe[nuCvx])^ do
		result:=pointDedansOuDessus(X,Y,Z);
	typCvx_cercle:with PcercleConvexe(convexe[nuCvx])^ do
		result:=pointDedansOuDessus(X,Y,Z);
	typCvx_sphere:with PsphereConvexe(convexe[nuCvx])^ do
		result:=pointDedansOuDessus(X,Y,Z);
	typCvx_calotte:with PcalotteConvexe(convexe[nuCvx])^ do
		result:=pointDedansOuDessus(X,Y,Z);
	typCvx_troncDeCone:with PtroncDeConeConvexe(convexe[nuCvx])^ do
		result:=pointDedansOuDessus(X,Y,Z);
        else calculPointLimite:=true;        
	end;
end;
{-----------------------------------------------------------------}
procedure calculSegmentLimite(fig:PfigureGeospace;numObjetLimitant:byte;
	var X1,Y1,Z1,X2,Y2,Z2:real;var segmentHS:boolean);
begin with fig^,PblocConvexe(blocConvexe)^,OC[numObjetLimitant],
	PObjetConvexe(convexe[nuCvx])^ do case typeConvexe of
	typCvx_Polyedre:with PpolyedreConvexe(convexe[nuCvx])^ do
		limiteSegment(fig,X1,Y1,Z1,X2,Y2,Z2,segmentHS);
	typCvx_cercle:with PcercleConvexe(convexe[nuCvx])^ do
		limiteSegment(fig,X1,Y1,Z1,X2,Y2,Z2,segmentHS);
	typCvx_sphere:with PsphereConvexe(convexe[nuCvx])^ do
		limiteSegment(fig,X1,Y1,Z1,X2,Y2,Z2,segmentHS);
	typCvx_calotte:with PcalotteConvexe(convexe[nuCvx])^ do
		limiteSegment(fig,X1,Y1,Z1,X2,Y2,Z2,segmentHS);
	typCvx_troncDeCone:with PtroncDeConeConvexe(convexe[nuCvx])^ do
		limiteSegment(fig,X1,Y1,Z1,X2,Y2,Z2,segmentHS);
	end;
end;
{-----------------------------------------------------------------}
function aireSolide(fig:PfigureGeospace;numSolide:byte):real;
begin with fig^,PblocConvexe(blocConvexe)^,OC[numSolide],
	PObjetConvexe(convexe[nuCvx])^ do case typeConvexe of
	typCvx_Polyedre:with PpolyedreConvexe(convexe[nuCvx])^ do aireSolide:=aire;
	typCvx_sphere:with PsphereConvexe(convexe[nuCvx])^ do aireSolide:=aire;
	typCvx_cercle:with PcercleConvexe(convexe[nuCvx])^ do aireSolide:=aire;
	typCvx_troncDeCone:with PtroncDeConeConvexe(convexe[nuCvx])^ do aireSolide:=aire;
	typCvx_calotte:with PcalotteConvexe(convexe[nuCvx])^ do aireSolide:=aire;
	typCvx_PatronPolyedre:with PPolyedreConvexe(convexe[OC[AN1(numSolide)].nuCvx])^ do aireSolide:=aire;
        else aireSolide:=0;
	end;end;
{-----------------------------------------------------------------}
function volumeSolide(fig:PfigureGeospace;numSolide:byte):real;
begin with fig^,PblocConvexe(blocConvexe)^,OC[numSolide],
	PObjetConvexe(convexe[nuCvx])^ do case typeConvexe of
	typCvx_Polyedre:with PpolyedreConvexe(convexe[nuCvx])^ do volumeSolide:=volume;
	typCvx_sphere:with PsphereConvexe(convexe[nuCvx])^ do volumeSolide:=volume;
	typCvx_calotte:with PcalotteConvexe(convexe[nuCvx])^ do volumeSolide:=volume;
	typCvx_troncDeCone:with PtroncDeConeConvexe(convexe[nuCvx])^ do volumeSolide:=volume;
        else volumeSolide:=0;
	end;end;
{-----------------------------------------------------------------}
begin end.









