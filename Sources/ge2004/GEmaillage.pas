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
{cette unit gère les objets maillages}
unit GEmaillage;
interface
uses windows,baseType,baseProc,GPbascal,GEbascal,GCconst,GEconst,GEtype,
	geEnsCm,GEnumero,GEfonction,GEcovex0;

const
	NbMaillagesMax=50;
  NbPtMaxParMaillage=10000;

type PobjetMaillage=^TobjetMaillage;{toujours transtypé sauf recherche du type}
  TobjetMaillage=object
  typeMaillage:byte;
  nbvalX,nbvalY:integer;
  pilotesInverses:boolean;
  monoLigne:boolean;nbVal:integer;{utilisé si monoligne}
  Xnoeud,Ynoeud,Znoeud:array[1..NbPtMaxParMaillage] of single;
  HSnoeud:array[1..NbPtMaxParMaillage] of boolean;
  end;

	PmaillageGrapheFonctionA2variables=^TmaillageGrapheFonctionA2variables;
	TmaillageGrapheFonctionA2variables=object(TobjetMaillage)
	objetFonc:PobjetFonction;{pointeur sur l'objet fonction à utiliser}
  X0,Y0,Z0,XV1,YV1,ZV1,XV2,YV2,ZV2,XV3,YV3,ZV3:real;{origine et vecteurs du repère}
  Xmin,Xmax,Ymin,Ymax:real;
  procedure calculePoints;
	end;

  PmaillageLieuA2pilotes=^TmaillageLieuA2pilotes;
	TmaillageLieuA2pilotes=object(TobjetMaillage)
	numPilote1,numPilote2,numDecrivant:byte;
  ensAnte,ensDescPilote,ensAnteDecrivant,ensInterPilote1,ensInterPilote2,
  ensInterPilotes:byteSet;
  listeExterieure,listeInterieure:array250byte;
  NbLisInter,NbLisExter:byte;
  nuCRparam1,nuCRparam2,nuXdecrivant,nuYdecrivant,nuZdecrivant:word;
  paramPrecedent1,paramPrecedent2,{pour remise en état après calcul du lieu}
  pasParam1,pasParam2:real;
  numAremplir:integer;
	end;

	PblocMaillages=^TblocMaillages;
	TblocMaillages=object
		objetMaillage:array[1..NbMaillagesMax] of PobjetMaillage;

		function numeroLibre:byte;{0 si aucun numéro n'est libre}
		function NombreDeNumerosLibres:byte;
		end;

procedure disposeBlocMaillages(var P:pointer);
procedure newBlocMaillages(var P:pointer);
procedure copieObjetMaillage(source,dest:PobjetMaillage);
procedure copieBlocMaillages(Psource,Pdest:pointer);
function ajouteObjetMaillage(fig:PfigureGeospace;code:byte):word;
procedure retireObjetMaillage(fig:PfigureGeospace;numMaillage:word);
procedure construiTmaillageGrapheFonctionA2variables(fig:PfigureGeospace;numObj:byte);

implementation

			{Méthodes de TmaillageGrapheFonctionA2variables}

procedure TmaillageGrapheFonctionA2variables.calculePoints;
  procedure affecteNoeud(nu:integer;X,Y,Z:real;HS:boolean);
  begin HSnoeud[nu]:=HS;if HS then exit;Xnoeud[nu]:=X0+XV1*X+XV2*Y+XV3*Z;
  Ynoeud[nu]:=Y0+YV1*X+YV2*Y+YV3*Z;Znoeud[nu]:=Z0+ZV1*X+ZV2*Y+ZV3*Z;end;
var i,j,k:integer;XX,YY,ZZ,pasX,pasY:real;HSlocal:boolean;
begin XX:=Xmin;YY:=Ymin;k:=1;
if NbValY=1 then begin pasX:=(Xmax-Xmin)/(NbValX-1);NbVal:=NbValX;
  for i:=1 to NbValX do begin HSlocal:=false;
  	calculImage(objetFonc,XX,YY,0,HSlocal,ZZ);
    affecteNoeud(k,XX,YY,ZZ,HSlocal);inc(k);XX:=XX+pasX;end;
	exit;end;
if NbValX=1 then begin pasY:=(Ymax-Ymin)/(NbValY-1);NbVal:=NbValY;
  for i:=1 to NbValY do begin HSlocal:=false;
  	calculImage(objetFonc,XX,YY,0,HSlocal,ZZ);
    affecteNoeud(k,XX,YY,ZZ,HSlocal);inc(k);YY:=YY+pasY;end;
	exit;end;
pasX:=(Xmax-Xmin)/(NbValX-1);pasY:=(Ymax-Ymin)/(NbValY-1);
for j:=1 to NbValX do begin YY:=Ymin;
  for i:=1 to NbValY do begin HSlocal:=false;
  	calculImage(objetFonc,XX,YY,0,HSlocal,ZZ);
    affecteNoeud(k,XX,YY,ZZ,HSlocal);inc(k);YY:=YY+pasY;end;
	XX:=XX+pasX;end;
end;
{-----------------------------------------------------------------}


						{méthodes de TblocMaillages}
function TblocMaillages.numeroLibre:byte;
var numMaillage:byte;
begin numMaillage:=0;
repeat inc(numMaillage) until
	(numMaillage>NbMaillagesMax)or(objetMaillage[numMaillage]=nil);
if numMaillage>NbMaillagesMax then numMaillage:=0;
numeroLibre:=numMaillage;end;
{-----------------------------------------------------------------}
function TblocMaillages.nombreDeNumerosLibres:byte;
var i,nbLibre:byte;
begin nbLibre:=0;
for i:=1 to NbMaillagesMax do if objetMaillage[i]=nil then inc(nbLibre);
nombreDeNumerosLibres:=nbLibre;end;
{-----------------------------------------------------------------}


procedure disposeObjetMaillage(var P:PobjetMaillage);
begin if P<>nil then case P^.typeMaillage of
  cm_grapheFonctionA2variables:dispose(PmaillageGrapheFonctionA2variables(P));
  cm_lieuA2pilotes:dispose(PmaillageLieuA2pilotes(P));
	end;
P:=nil;end;
{-----------------------------------------------------------------}
procedure disposeBlocMaillages(var P:pointer);
var i:byte;
begin if P=nil then exit;
with PblocMaillages(P)^ do for i:=1 to NbMaillagesMax do
	if objetMaillage[i]<>nil then disposeObjetMaillage(objetMaillage[i]);
dispose(PblocMaillages(P));P:=nil;end;
{-----------------------------------------------------------------}
procedure newBlocMaillages(var P:pointer);
var i:byte;
begin if P<>nil then disposeBlocMaillages(P);P:=New(PblocMaillages);
with PblocMaillages(P)^ do for i:=1 to NbMaillagesMax do objetMaillage[i]:=nil;end;
{-----------------------------------------------------------------}
procedure NewObjetMaillage(typeMaillage:byte;var P:PobjetMaillage);
begin if P<>nil then disposeObjetMaillage(P);
case typeMaillage of
  cm_GrapheFonctionA2variables:new(PmaillageGrapheFonctionA2variables(P));
  cm_lieuA2pilotes:new(PmaillageLieuA2pilotes(P));
	end;
P^.typeMaillage:=typeMaillage;P^.pilotesInverses:=false;
end;
{-----------------------------------------------------------------}
procedure copieObjetMaillage(source,dest:PobjetMaillage);
begin case source^.typeMaillage of
	cm_grapheFonctionA2variables:PmaillageGrapheFonctionA2variables(dest)^
  	:=PmaillageGrapheFonctionA2variables(source)^;
  cm_lieuA2pilotes:PmaillageLieuA2pilotes(dest)^
  	:=PmaillageLieuA2pilotes(source)^;
	end;
end;
{-----------------------------------------------------------------}
procedure copieBlocMaillages(Psource,Pdest:pointer);
var i:byte;
begin if Psource<>nil then with PblocMaillages(Psource)^ do
for i:=1 to NbMaillagesMax do begin
	if PblocMaillages(Pdest)^.objetMaillage[i]<>nil then
		disposeObjetMaillage( PblocMaillages(Pdest)^.objetMaillage[i]);
	if objetMaillage[i]<>nil then begin
		NewObjetMaillage(objetMaillage[i]^.typeMaillage,PblocMaillages(Pdest)^.objetMaillage[i]);
		copieObjetMaillage(objetMaillage[i],PblocMaillages(Pdest)^.objetMaillage[i]);end;
end;end;
{-----------------------------------------------------------------}
function ajouteObjetMaillage(fig:PfigureGeospace;code:byte):word;
var numMaillage:word;
begin with fig^,PblocMaillages(blocMaillages)^ do begin
numMaillage:=numeroLibre;result:=numMaillage;
if numMaillage=0 then exit;
NewObjetMaillage(code,objetMaillage[numMaillage]);
end;end;
{-----------------------------------------------------------------}
procedure retireObjetMaillage(fig:PfigureGeospace;numMaillage:word);
begin with fig^,PblocMaillages(blocMaillages)^ do
if numMaillage<>0 then disposeObjetMaillage(objetMaillage[numMaillage]);end;
{-----------------------------------------------------------------}
procedure construitMaillageGrapheFonctionA2variables(fig:PfigureGeospace;numObj:byte);
var nuCRloc:integer;
begin with fig^,OC[numObj],PblocMaillages(blocMaillages)^,
	PmaillageGrapheFonctionA2variables(objetMaillage[nuCvx])^ do begin
{repère en AN1 fonction en AN2} pilotesInverses:=false;
{en X : NbPt en CR1; bornes en CR3,CR4 ; en Y : NbPt en CR2; bornes en CR5,CR6}
{contrôle des bornes}
Xmin:=CR3(numObj);Xmax:=CR4(numObj);Ymin:=CR5(numObj);Ymax:=CR6(numObj);
HS:=abs(Xmax-Xmin)<1E-10;if HS then begin NumCauseHS:=er_BornesIncorrectes;exit;end;
HS:=abs(Ymax-Ymin)<1E-10;if HS then begin NumCauseHS:=er_BornesIncorrectes;exit;end;
{contrôle des nombres de valeurs}
X0:=CR1(numObj);
HS:=(X0<1)or(X0>NbPtMaxParMaillage)or(abs(X0-round(X0))>1E-6);
if HS then begin NumCauseHS:=er_ActDecoupageIncorrect;exit;end;
NbValX:=round(X0);
X0:=CR2(numObj);
HS:=(X0<1)or(X0>NbPtMaxParMaillage)or(abs(X0-round(X0))>1E-6);
if HS then begin NumCauseHS:=er_ActDecoupageIncorrect;exit;end;
NbValY:=round(X0);
HS:=(NbValX*NbValY>NbPtMaxParMaillage)or(NbValX*NbValY=1);
if HS then begin NumCauseHS:=er_ActDecoupageIncorrect;exit;end;
monoLigne:=(NbValX=1)or(NbValY=1);
{récupération des coordonnées du repère}
nuCRLoc:=OC[AN1(numObj)].nuCR;
X0:=CR[nuCRLoc];Y0:=CR[nuCRLoc+1];Z0:=CR[nuCRLoc+2];
XV1:=CR[nuCRLoc+3];YV1:=CR[nuCRLoc+4];ZV1:=CR[nuCRLoc+5];
XV2:=CR[nuCRLoc+6];YV2:=CR[nuCRLoc+7];ZV2:=CR[nuCRLoc+8];
XV3:=CR[nuCRLoc+9];YV3:=CR[nuCRLoc+10];ZV3:=CR[nuCRLoc+11];
{récupération de l'objet fonction}
objetFonc:=PblocFonction(blocFonctions)^.objetFonction[OC[AN2(numObj)].nuFonction];
{calcul des points}
calculePoints;
{HS:=true;{provisoire}
end;end;
{-----------------------------------------------------------------}
begin end.









