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
unit GPDeTest;{06-04-2004}

{le 6/1/00 : rajout de  polygones égaux}
{pour rajouter une constante de choix, il faut intervenir:
	dans GIncH (nom et valeur de la constante) et
	dans GPTest (rajouter la constante dans la
	procédure EffectueLeTest ; rajouter la constante dans la procédure
	DonneesNumeros; s'il y a lieu rajouter la constante dans la procédure
    EgalitéStandard qui est à la fin),
 dans GPDeTest:créer la procédureQ ad hoc  et la mettre dans l'interface}

 {Les HS douteux : chercher "cas douteux" ; ce sont :
	quand il ne reste qu'un objet:jamais confondus (pts , droites),jamais parallèles,jamais perpendiculaires
	quand un sommet est HS : triangles isométriques, triangles égaux}
 {les hs dans les recherches d'égalités : logiquement si l'un est HS, il faudrait exiger
	que tous le soient ; ce n'est pas le choix qui a été fait après discussion au cnam ;
 on néglige les objets HS et on continue le test avec ce qui reste
 FM le 30/11/96 pour séparer les ressources
	Modification de Tolerance dans certains cas le 18/3/97 : voir le .DOC
	24/10/97 : modifications de la gestion des HS dans les cas d'égalités :
	s'ils n'ont pas tous la même valeur de HS, le test est raté
AV le 31/12 pour CerclesSecantsQ
AMS le 24/05/2000 pour les tests d'égalité avec UnHS et PLaceDuHS
PS le 22-05-2000 pour construitGraphe}


Interface

uses math,GPType,GPConstr,GPbascal,GPpremob,GPctrl,GPDesfig,baseProc,GpCreobj,
		 GPctExpr,gcconst,gpconst,baseType,GPnumero,GPClose,GPAnim,GPExist,GPFonction;

Type {PourStock=array[1..6,1..NA]of real;}
		 TBooleen=array[1..doubleND] of boolean;{pour repérer les données hs dans les tests d'égalités}
		 TTableauDeHS=array[1..NBPCMax] of boolean;{pour les comparaisons de graphes}

var Ecart:real;{pour les tests approximatifs}

const NombreDePointsDeFonction=500;
			EstUnNombre=255;{pour distinguer les données numériques expressions des autres}
			PasVide=255;{pour initialiser les NombresATester ; je crois que cela ne sert à rien}

procedure AffecteEcart(i:byte);
procedure PointsSurDroiteQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
procedure PointsSurDemiDroiteQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
procedure PointsSurSegmentQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
procedure PointsSurCercleQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
procedure PointsSurArcQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
procedure PointsAlignesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
procedure PointsConfondusQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure ListesPointsConfondusQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure MilieuQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
procedure TransformesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);

procedure DroitesParallelesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
procedure DroitesPerpendiculairesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
procedure DroitesConfonduesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure DemiDroitesConfonduesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure SegmentsConfondusQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);

procedure TRIIsoceleQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
				 var TestReussi,ObjetsHS:boolean);
procedure TRIRectangleQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure TRIEquilateralQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure TrianglesIsometriquesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure TrianglesEgauxQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);

procedure ParallelogrammeQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure LosangeQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure RectangleQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure CarreQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure PolygonesEgauxQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure RectanglesEgauxQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
          var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure DemiPlansEgauxQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
          var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure CerclesConfondusQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure ArcsConfondusQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure CerclesCentresEnQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure CerclesTgtsIntQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure CerclesTgtsExtQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure CerclesSecantsQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure TransformationsEgalesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);

procedure NombresEgauxQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure InferieurQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure DoubleInegaliteQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);

procedure VecteursEgauxQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
          var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure UnitesDeLongueurEgalesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
          var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);

procedure FonctionsEgalesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure SuitesEgalesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);

procedure ReperesEgauxQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);

implementation

procedure AffecteEcart(i:byte);
begin ecart:=i;end;
{Service------------------------------------}
{-----------------------------------------------------------------}
function presqueMemeDirection(X1,Y1,X2,Y2:real):boolean;{vecteurs unitaires}
begin presqueMemeDirection:=X1*X2+Y1*Y2>0.95;end;

(*{Service------------------------------------}
{-----------------------------------------------------------------}
procedure construitGraphe(fig:PfigureGeoplan;numFonc,numRep:byte;NombresATester:REELS3;
	var Graphe:TTableauDePointsDeCourbe;var LesHS:TTableauDeHS);
var pa,c1,c2,c3,c4,c5,c6,XL,YL,Xmin,Xmax:real;	NbPt,NbPtMax:integer;HSlocal:boolean;
begin with fig^ do begin
NbPtMax:=round(NombresATester[3]);Xmin:=NombresATester[1];Xmax:=NombresATester[2];
if Xmax<Xmin then begin c1:=Xmin;Xmin:=Xmax;Xmax:=c1;end;
pa:=(Xmax-Xmin)/(NbPtMax-1);
c1:=XorigEcr+CR1(numRep)*uXecr;c2:=YorigEcr-CR2(numRep)*uXecr;{origine}
c3:=CR3(numRep)*uXecr;c4:=-CR4(numRep)*uXecr;{vecteur 1 en coordonnees écran}
c5:=CR5(numRep)*uXecr;c6:=-CR6(numRep)*uXecr;{vecteur 2 en coordonnees écran}
for NbPt:=1 to NbPtMax do begin XL:=Xmin+pa*(NbPt-1);HSLocal:=false;
	calculeImageFonction(fig,numFonc,XL,0,0,HSlocal,YL);
	if not HSlocal then with graphe[NbPt] do begin
  	Xec:=roundSecurite(c1+c3*XL+c5*YL);Yec:=roundSecurite(c2+c4*XL+c6*YL);end;
  LeshS[NbPt]:=HSlocal;end;
end;end;
{-----------------------------------------------------------------}

{-------------------------------------------------}
function GraphesEgaux(fig:PfigureGeoplan;MesDonnees:TDonn;NombresATester:REElS3;err:real):boolean;
type PVarLoc=^TVarLoc;
	TVarLoc=record
		LesHS1,LesHS2:TTableauDeHS;
		bool:boolean;
	end;
	PVarLoc1=^TVarLoc1;
	TVarLoc1=record Graphe1:TTableauDePointsDeCourbe;end;
	PVarLoc2=^TVarLoc2;
	TVarLoc2=record Graphe2:TTableauDePointsDeCourbe;end;

var VarLoc:PVarLoc;varLoc1:PvarLoc1;varLoc2:PvarLoc2;
		i,j:word;
begin
	New(VarLoc);New(VarLoc1);New(VarLoc2);
	With VarLoc^,varLoc1^,varLoc2^ do
		begin
			For i:=1 to NbPCMax do
				begin
					LesHs1[i]:=false;LesHs2[i]:=false;
				end;
			ConstruitGraphe(fig,MesDonnees[1],4,NombresATester,Graphe1,LesHs1);
			ConstruitGraphe(fig,MesDonnees[2],4,NombresATester,Graphe2,LesHs2);
			i:=1;
			repeat
					if (LesHs1[i] and LesHs2[i]) then begin bool:=true;end else
					begin
					if( not lesHS1[i]) and (not LesHS2[i]) then begin
					bool:=((Abs(Graphe1[i].Xec-graphe2[i].Xec)<err)
					and(Abs(Graphe1[i].Yec-graphe2[i].Yec)<err));end
					else begin bool:=false;end;
					end;
					GraphesEgaux:=bool;
					if bool then inc(i)
					else begin Dispose(VarLoc);exit;end;
			until (i>NombresATester[3]);
		end;{VarLoc,varLoc1,varLoc2}
	Dispose(VarLoc);dispose(varLoc1);Dispose(VarLoc2);
end; *)
{-------------------------------------------------}
function ImagesEgales(fig:PfigureGeoplan;MesDonnees:TDonn;NombresATester:REElS3;err:real):boolean;
type PVarLoc=^TVarLoc;
	TVarLoc=record
		HS1,HS2:boolean;
		bool:boolean;
    pa,c1,XL,YL1,YL2,Xmin,Xmax:real;
    YL12,YL22:real;{pour la partie imaginaire du résultat, sera nulle si nécessaire}
    NbPt,NbPtMax:integer;
	end;
var VarLoc:PVarLoc;
		i:word;
begin result:=false;
	New(VarLoc);
	With VarLoc^ do
		begin
      NbPtMax:=round(NombresATester[3]);Xmin:=NombresATester[1];Xmax:=NombresATester[2];
      if Xmax<Xmin then begin c1:=Xmin;Xmin:=Xmax;Xmax:=c1;end;
      pa:=(Xmax-Xmin)/(NbPtMax-1);
      for i:=1 to NbPtMax do
          begin
               XL:=Xmin+pa*(i-1);
               Hs1:=false;Hs2:=false;
	             calculeImageFonction(fig,MesDonnees[1],XL,0,0,Hs1,YL1,YL12);
               calculeImageFonction(fig,MesDonnees[2],XL,0,0,Hs2,YL2,YL22);
					     if (Hs1 and Hs2) then begin bool:=true;end else
					     begin
					     if( not HS1) and (not HS2) then begin
					     bool:=(Abs(YL1-YL2)<err)and(Abs(YL12-YL22)<err);end
					     else begin bool:=false;end;
					     end;
					     ImagesEgales:=bool;
					     if  not bool then begin Dispose(VarLoc);exit;end;
          end;
  
		end;{VarLoc}
	Dispose(VarLoc);
end;
{-------------------------------------------------}
function TermesEgaux(fig:PfigureGeoplan;MesDonnees:TDonn;NombresATester:REElS3;err:real):boolean;
type PVarLoc=^TVarLoc;
	TVarLoc=record
		HS1,HS2:boolean;
		bool:boolean;
    YL1,YL2,YL12,YL22:real;
    Xmin,Xmax,XL,c1,patotal:integer;
	end;
var VarLoc:PVarLoc;
		i:word;
begin result:=false;
	New(VarLoc);
	With VarLoc^ do
		begin
      Xmin:=Round(NombresATester[1]);Xmax:=Round(NombresATester[2]);
      if Xmax<Xmin then begin c1:=Xmin;Xmin:=Xmax;Xmax:=c1;end;
      patotal:=XMax-Xmin+1;
      for i:=1 to patotal do
          begin
               XL:=Xmin+(i-1);
               Hs1:=false;Hs2:=false;
	             calculeImageFonction(fig,MesDonnees[1],XL,0,0,Hs1,YL1,YL12);
               calculeImageFonction(fig,MesDonnees[2],XL,0,0,Hs2,YL2,YL22);
					     if (Hs1 and Hs2) then begin bool:=true;end else
					     begin
					     if( not HS1) and (not HS2) then begin
					     bool:=(Abs(YL1-YL2)<err)and(Abs(YL1-YL2)<err);end
					     else begin bool:=false;end;
					     end;
					     TermesEgaux:=bool;
					     if  not bool then begin Dispose(VarLoc);exit;end;
          end;
  
		end;{VarLoc}
	Dispose(VarLoc);
end;
{------------------------------------------------}
function colineairesAPP(fig:PfigureGeoplan;X1,Y1,X2,Y2:real):boolean;
begin with fig^ do
	begin
colineairesAPP:=abs(X1*Y2-X2*Y1)<Ecart*0.01;
	end;
end;
{-----------------------------------------------------------------}
function colineairesETmemesens(X1,Y1,X2,Y2:real):boolean;{pour des vecteurs non nuls}
begin
	colineairesETmemesens:=false;
	if colineaires(X1,Y1,X2,Y2) then  {correction le 1/5/97 d'une erreur bizarre colineaires(X1,X2,Y1,Y2)}
		begin
			if ((abs(X1)<1E-4)and(Y1*Y2>0))or((abs(X1)>=1E-4)and(X1*X2>0))then
			colineairesETmemesens:=true;
		end;
end;
{-------------------------------------------------}
function colineairesETmemesensAPP(fig:PfigureGeoplan;X1,Y1,X2,Y2:real):boolean;
begin with fig^ do
	 begin
		colineairesETmemesensAPP:=false;
		if colineairesAPP(fig,X1,Y1,X2,Y2) then {même erreur corrigée le 1/5/97}
		begin
			if ((abs(X1)<Ecart*0.01)and(Y1*Y2>0))or((abs(X1)>=Ecart*0.01)and(X1*X2>0))then
			colineairesETmemesensAPP:=true;
		end;
end;
end;
{-------------------------------------------------}
function ProdScalNul(X1,Y1,X2,Y2:real):boolean;
begin ProdScalNul:=abs(X1*X2+Y2*Y1)<1E-4;end;
{-------------------------------------------------}
function ProdScalNulAPP(fig:PfigureGeoplan;X1,Y1,X2,Y2:real):boolean;
begin with fig^do
	begin
ProdScalNulAPP:=abs(X1*X2+Y2*Y1)<Ecart*0.01;
	end;
end;
{-----------------------------------------------------------------}
function PointsConfondusAPP(fig:PfigureGeoplan;n1,n2:byte):boolean;
begin with fig^do
	begin
		pointsConfondusAPP:=normeN(n1,n2)<Ecart/uXEcr;
	end;
end;
{------------------------------------------------------------}
function pointSurDroiteAPP(fig:PfigureGeoplan;n1,n2,n3:byte):boolean;
{n1 est un point ; n2 est une droite OU n2 n3 sont deux points}
var XV,YV:real;nonValable:boolean;
begin with fig^ do begin
if OC[n1].HS or OC[n2].HS or OC[n3].HS then begin pointSurDroiteAPP:=false;exit;end;
VecteurU(n2,n3,XV,YV,NonValable);
pointSurDroiteAPP:=not nonValable and
	(distPtDrPV(CR1(n1),CR2(n1),CR1(n2),CR2(n2),XV,YV)<Ecart/UXEcr);end;end;
{pour les tests approximatifs sur valeurs}
{-----------------------------------------------------------------}
function pointSurDemiDroite(fig:PfigureGeoplan;n1,n2,n3:byte):boolean;
{n1 est un point ; n2 est une demi-droite OU n2 n3 sont deux points}
var XV1,YV1,XV2,YV2:real;nonValable1,NonValable2:boolean;
begin with fig^ do begin
if OC[n1].HS or OC[n2].HS or OC[n3].HS then begin pointSurDemiDroite:=false;exit;end;
VecteurU(n2,n3,XV1,YV1,NonValable1);VecteurU(n2,n1,XV2,YV2,NonValable2);
if Ecart=0 then pointSurDemiDroite:=(NonValable2)OR(not nonValable1 and
	(distPtDrPV(CR1(n1),CR2(n1),CR1(n2),CR2(n2),XV1,YV1)<1E-6)and
	colineairesETmemesens(XV1,YV1,XV2,YV2))else
	 pointSurDemiDroite:=(NonValable2)OR(not nonValable1 and
	(distPtDrPV(CR1(n1),CR2(n1),CR1(n2),CR2(n2),XV1,YV1)<Ecart/UXEcr)and
	colineairesETmemesensAPP(fig,XV1,YV1,XV2,YV2));
end;end;
{-----------------------------------------------------------------}
function pointSurSegment(fig:PfigureGeoplan;n1,n2,n3:byte):boolean;
{n1 est un point ; n2 n3 sont deux points}
var XV1,YV1,XV2,YV2,XV3,YV3:real;nonValable1,NonValable2,NonValable3:boolean;
begin with fig^ do begin
if OC[n1].HS or OC[n2].HS or OC[n3].HS then begin pointSurSegment:=false;exit;end;
VecteurU(n2,n3,XV1,YV1,NonValable1);VecteurU(n2,n1,XV2,YV2,NonValable2);
VecteurU(n1,n3,XV3,YV3,NonValable3);
if Ecart=0 then pointSurSegment:=(NonValable3)OR(NonValable2)OR(not nonValable1 and
	(distPtDrPV(CR1(n1),CR2(n1),CR1(n2),CR2(n2),XV1,YV1)<1E-6)and
	colineairesETmemesens(XV3,YV3,XV2,YV2))else
	 pointSurSegment:=(NonValable3)OR(NonValable2)OR(not nonValable1 and
	(distPtDrPV(CR1(n1),CR2(n1),CR1(n2),CR2(n2),XV1,YV1)<Ecart/UXEcr)and
	colineairesETmemesensAPP(fig,XV3,YV3,XV2,YV2));
end;end;
{---------------------------------------------------------------}
procedure ImagePparT(fig:PfigureGeoplan;nP,nT:byte;var X,Y:real);
begin with fig^ do begin
	X:=CR1(nT)*CR1(nP)+CR2(nT)*CR2(nP)+CR3(nT);
	Y:=CR4(nT)*CR1(nP)+CR5(nT)*CR2(nP)+CR6(nT);
end;end;
{-------------------------------------------}
function UnCREgaux(fig:PfigureGeoplan;num1,num2:byte;err:real):boolean;
var C1,A1:real;
				bool1:boolean;
begin
 with fig^ do
	begin
 A1:=CR1(num1);
 C1:=CR1(num2);
 {if abs(A1)<1E-4 then }bool1:=(abs(A1-C1)<err);
	{else bool1:=(abs(A1-C1)/abs(A1)<err);}
 UnCRegaux:=bool1;
 end;
end;
{-------------------------------------------}
function DeuxCREgaux(fig:PfigureGeoplan;num1,num2:byte;err:real):boolean;
var C1,C2,A1,A2:real;
				bool1,bool2:boolean;
begin
 with fig^ do
	begin
 A1:=CR1(num1);A2:=CR2(num1);

 C1:=CR1(num2);C2:=CR2(num2);
 {infonubox(A1,'A1');
 infonubox(C1,'C1');}
 {if abs(A1)<1E-4 then }bool1:=(abs(A1-C1)<err);
	{else bool1:=(abs(A1-C1)/abs(A1)<err);}
 {if abs(A2)<1E-4 then} bool2:=(abs(A2-C2)<err);
	{else bool2:=(abs(A2-C2)/abs(A2)<err);}
 DeuxCRegaux:=bool1 and bool2;
 end;
end;
{-------------------------------------------}
function QuatreCREgaux(fig:PfigureGeoplan;num1,num2:byte;err:real):boolean;
var C1,C2,C3,C4,A1,A2,A3,A4:real;
				bool1,bool2,bool3,bool4:boolean;
begin
 with fig^ do
	begin
 A1:=CR1(num1);A2:=CR2(num1);A3:=CR3(num1);
	A4:=CR4(num1);
 C1:=CR1(num2);C2:=CR2(num2);C3:=CR3(num2);
	C4:=CR4(num2);
 {if abs(A1)<1E-4 then }bool1:=(abs(A1-C1)<err);
	{else bool1:=(abs(A1-C1)/abs(A1)<err);}
 {if abs(A2)<1E-4 then} bool2:=(abs(A2-C2)<err);
	{else bool2:=(abs(A2-C2)/abs(A2)<err);}
 {if abs(A3)<1E-4 then} bool3:=(abs(A3-C3)<err);
{	else bool3:=(abs(A3-C3)/abs(A3)<err);}
{ if abs(A4)<1E-4 then} bool4:=(abs(A4-C4)<err);

	 QuatreCRegaux:=bool1 and bool2 and bool3 and bool4;
 end;
end;
{refaire une procédure unique pour toutes celles là quand j'aurais le temps}
{-------------------------------------------}
function SixCREgaux(fig:PfigureGeoplan;num1,num2:byte;err:real):boolean;
var C1,C2,C3,C4,C5,C6,A1,A2,A3,A4,A5,A6:real;
				bool1,bool2,bool3,bool4,bool5,bool6:boolean;
begin
 with fig^ do
	begin
  A1:=CR1(num1);A2:=CR2(num1);A3:=CR3(num1);
	A4:=CR4(num1);A5:=CR5(num1);A6:=CR6(num1);
 C1:=CR1(num2);C2:=CR2(num2);C3:=CR3(num2);
	C4:=CR4(num2);C5:=CR5(num2);C6:=CR6(num2);
 {if abs(A1)<1E-4 then }bool1:=(abs(A1-C1)<err);
	{else bool1:=(abs(A1-C1)/abs(A1)<err);}
 {if abs(A2)<1E-4 then} bool2:=(abs(A2-C2)<err);
	{else bool2:=(abs(A2-C2)/abs(A2)<err);}
 {if abs(A3)<1E-4 then} bool3:=(abs(A3-C3)<err);
{	else bool3:=(abs(A3-C3)/abs(A3)<err);}
{ if abs(A4)<1E-4 then} bool4:=(abs(A4-C4)<err);
{	else bool4:=(abs(A4-C4)/abs(A4)<err);}
{ if abs(A5)<1E-4 then} bool5:=(abs(A5-C5)<err);
{	else bool5:=(abs(A5-C5)/abs(A5)<err);}
{ if abs(A6)<1E-4 then} bool6:=(abs(A6-C6)<err);
{	else bool6:=(abs(A6-C6)/abs(A6)<err);}
	 SixCRegaux:=bool1 and bool2 and bool3 and bool4 and bool5 and bool6;
 end;
end;
{---------------------------------------}
{Les HS}
{-----------------------------------------------------------------}
procedure LesHs1Don(MesHs:TBooleen;NombreObjets:byte;var PremierPasHS,DernierPasHS,placeDuPremierHS:byte;var tous,aucun:boolean);
var hs:boolean;
    i,j:byte;
Begin
 Tous:=false;Aucun:=true;PremierPasHS:=1;DernierPasHS:=NombreObjets;placeDuPremierHS:=0;
		Hs:=true;j:=0;
		For i:=1 to NombreObjets do
  begin
  if MesHS[i] and (j=0) then
   begin
    PlaceDuPremierHS:=i;j:=1;
   end;
		if not MesHS[i] then
		 begin
			 hs:=false;DernierpasHS:=i;
			end;
  end;
  For i:=NombreObjets downto 1 do if not MesHS[i] then PremierpasHS:=i;
		If Hs {ils sont tous HS }then
			begin
			Tous:=true;Aucun:=false;exit;
			end else {ils ne sont pas tous HS}
			begin
				hs:=false;
				For i:=1 to NombreObjets do if MesHS[i] then begin hs:=true;end;
			end;
		if Hs {il y a des Hs et des pas Hs }then Aucun:=false;
End;
{-----------------------------------------------------------------}
procedure LesHS2Don(fig:PfigureGeoplan;MesDonnees:TDonn;NombreObjets:byte;var MesHS:TBooleen;
var PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;var tous,aucun:boolean);
var Hs,nul:boolean;
				i,j,k:byte;
    X1,Y1,Z1:real;
begin
with fig^do begin
Tous:=false;Aucun:=true;PremierPasHS:=1;PlaceDuPremierHS:=0;
nul:=false;DernierPasHS:=Round(NombreObjets/2);
		For i:=1 to ND do MesHs[i]:=false;
		i:=1;
		 repeat
			j:=round(1+(i-1)/2);
			if OC[MesDonnees[i]].HS then
				begin
					MesHS[j]:=true;
				end  else
				if MesDonnees[i+1]<>0 then
				 begin
					if OC[MesDonnees[i+1]].HS then
					 begin mesHS[j]:=true;end
					 else begin
						VecteurU(MesDonnees[i],MesDonnees[i+1],X1,Y1,nul);
						if nul then mesHS[j]:=true;end;
				 end;
				 i:=i+2;
		 until (i> NombreObjets-1);
		 Hs:=true;k:=0;
		For j:=1 to round(NombreObjets/2) do begin
  if MesHS[j] and (k=0) then begin PlaceDuPremierHS:=j;k:=1;end;
		if not MesHS[j] then begin hs:=false;DernierPasHS:=j;end;
  end;
  For j:=round(NombreObjets/2) downTo 1 do if not MesHS[j] then PremierPasHS:=j;
		If (Hs)  {elles sont toutes HS }then
			begin
			Tous:=true;Aucun:=false;
				exit;
			end else {ils ne sont pas tous HS}
			begin
				hs:=false;
				For j:=1 to round(NombreObjets/2) do if MesHS[j] then begin hs:=true;end;
			end;
  if Hs then Aucun:=false;
end;
end;
{-----------------------------------------------------------------}
{Pour GPTest}
{-----------------------------------------------------------------}
{les points}
{---------------------------------------------------------------}
procedure PointsSurDroiteQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var n1,n2,i:byte;
		XV,YV:real;
  hs:boolean;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des points HS}
NombreObjets:=NombreDeDonnees-2;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,placeDuPremierHS,Tous,Aucun);
if tous then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  ObjetsHS:=true;Testreussi:=true;{en attendant la suite}
 end;
{repérage de la droite HS}
  i:=nombreDeDonnees;
  n1:=MesDonnees[i-1];n2:=MesDonnees[i];HS:=false;
  VecteurU(n1,n2,XV,YV,HS);
  if (HS)or(OC[mesDonnees[i-1]].HS) or((MesDonnees[i]<>0)and(OC[MesDonnees[i]].HS))
  then
  begin
				Testreussi:=true;ObjetsHS:=true;exit;
			end;
{affectation de testReussi}
i:=PremierPasHS;
repeat
if (Ecart=0)and(Not Meshs[i]) then testReussi:=PointSurDroite(fig,MesDonnees[i],n1,n2);
if (Ecart<>0)and(Not Meshs[i]) then testReussi:=PointSurDroiteAPP(fig,MesDonnees[i],n1,n2);
inc(i);
until(i>DernierpasHS) or (Not testReussi);
if jamais then testReussi:=not testReussi;
end;end;
{-----------------------------------------------------------------}
procedure PointsSurDemiDroiteQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var n1,n2,i:byte;
		XV,YV:real;
  MesHs:TBooleen;
		Hs:boolean;
  PremierPasHS,DernierPasHS,placeDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[mesDonnees[i]].HS;
{contrôle des points HS}
NombreObjets:=NombreDeDonnees-2;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,placeDuPremierHS,Tous,Aucun);
if tous then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  ObjetsHS:=true;Testreussi:=true;{en attendant la suite}
 end;
  {repérage de la droite HS}
  i:=nombreDeDonnees;
  n1:=MesDonnees[i-1];n2:=MesDonnees[i];HS:=false;
  VecteurU(n1,n2,XV,YV,HS);
  if (HS)or(OC[mesDonnees[i-1]].HS) or((MesDonnees[i]<>0)and(OC[MesDonnees[i]].HS))
  then
  begin
				Testreussi:=true;ObjetsHS:=true;exit;
			end;
{affectation de testReussi}
i:=PremierPasHS;
repeat
if(Not Meshs[i]) then Testreussi:=PointSurDemiDroite(fig,MesDonnees[i],n1,n2);
inc(i);
until(i>DernierpasHS) or (Not testReussi);
if jamais then testReussi:=not testReussi;
end;end;
{-----------------------------------------------------------------}
procedure PointsSurSegmentQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var n1,n2,i:byte;
		XV,YV:real;
  MesHs:TBooleen;
		Hs:boolean;
  PremierPasHS,DernierPasHS,placeDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des points HS}
NombreObjets:=NombreDeDonnees-2;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,placeDuPremierHS,Tous,Aucun);
if tous then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  ObjetsHS:=true;Testreussi:=true;{en attendant la suite}
 end;
  {repérage de la droite HS}
  i:=nombreDeDonnees;
  n1:=MesDonnees[i-1];n2:=MesDonnees[i];HS:=false;
  VecteurU(n1,n2,XV,YV,HS);
  if (OC[mesDonnees[i-1]].HS) or((MesDonnees[i]<>0)and(OC[MesDonnees[i]].HS))
  then
  begin
				Testreussi:=true;ObjetsHS:=true;exit;
			end;

{affectation de testReussi}
i:=PremierPashS;
repeat
if(Not Meshs[i]) then Testreussi:=PointSurSegment(fig,MesDonnees[i],n1,n2);
inc(i);
until(i>DernierPasHS) or (Not testReussi);
if jamais then testReussi:=not testReussi;
end;end;
{---------------------------------------}
procedure PointsSurCercleQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var i,n1,n2:byte;
		err,C3:real;
		bool,HS:boolean;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,placeDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des points HS}
NombreObjets:=NombreDeDonnees-1;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,placeDuPremierHS,Tous,Aucun);
if tous then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  ObjetsHS:=true;Testreussi:=true;{en attendant la suite}
 end;
  {repérage du cercle HS}
  i:=nombreDeDonnees;
  if (MesHS[i])
  then
  begin
				Testreussi:=true;ObjetsHS:=true;exit;
			end;
{affectation de testReussi}
	 i:=PremierPashS;n1:=MesDonnees[NombreDeDonnees];
	 C3:=CR3(n1);
	while i<=NombreDeDonnees-1 do
		begin
   if Not MesHS[i] then
   BEGIN
			n2:=MesDonnees[i];
			If (Ecart<>0) then err:=Ecart/(UXEcr) else err:=1E-4;
			bool:=(abs(normeN(n1,n2)-C3)<err);
			if not jamais then
				begin
					if bool then
					begin
						TestReussi:=true;inc(i);
					end
					else
					begin
						TestReussi:=false;exit;
					end;
				end;{not jamais}
			if jamais then
				begin
					if bool then
					begin
						TestReussi:=false;inc(i);
					end
					else
					begin
						TestReussi:=true;exit;
					end;
				end;{jamais}
   END else inc(i);
		end;{while}
end;{fig}
end;
{---------------------------------------}
procedure PointsSurArcQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var i,n1,n2:byte;
		err,C1,C2,C4,C5,C3,D1,D2,X,Y,N,angle:real;
		bool,HS:boolean;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,placeDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
  {----------------------------------------------}
  function AngleCorrect:boolean;
  var ouverturearc,ouverturepoint:real;
  begin
   ouverturearc:=C5-C4;if ouverturearc<0 then ouverturearc:=360+ouverturearc;
   ouverturepoint:=angle-C4;if ouverturepoint<0 then ouverturepoint:=360+ouverturePoint;
   if (abs(ouverturepoint)<1E-4)or(abs(ouverturepoint-ouverturearc)<1E-4)or
   ((0<=ouverturepoint)and(ouverturepoint<=ouverturearc))
			then angleCorrect:=true
			else angleCorrect:=false;
  end;
{----------------------------------------------------}
begin with fig^ do begin
ObjetsHS:=false;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des points HS}
NombreObjets:=NombreDeDonnees-1;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,placeDuPremierHS,Tous,Aucun);
if tous then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  ObjetsHS:=true;Testreussi:=true;{en attendant la suite}
 end;
  {repérage de l'arc HS}
  i:=nombreDeDonnees;
  if (MesHS[i])
  then
  begin
				Testreussi:=true;ObjetsHS:=true;exit;
			end;
{affectation de testReussi}
	 i:=PremierPasHS;n1:=MesDonnees[NombreDeDonnees];
	 C1:=CR1(n1);C2:=CR2(n1);
	 C3:=CR3(n1);C4:=CR4(n1);C5:=CR5(n1);
	while i<=NombreDeDonnees-1 do
		begin
  if Not MesHS[i] then
  BEGIN
			n2:=MesDonnees[i];D1:=cr1(n2);D2:=Cr2(n2);
			X:=D1-C1;Y:=D2-C2;N:=hypot(X,Y);angle:=AnglePourArc(X/N,Y/N);
   {infonubox(angle,'');infonubox(C4,'');infonubox(C5,'');}
			If (Ecart<>0) then err:=Ecart/UXEcr else err:=1E-4;
			bool:=(abs(normeN(n1,n2)-C3)<err)and anglecorrect;
			if not jamais then
				begin
					if bool then
					begin
						TestReussi:=true;inc(i);
					end
					else
					begin
						TestReussi:=false;exit;
					end;
				end;{not jamais}
			if jamais then
				begin
					if bool then
					begin
						TestReussi:=false;inc(i);
					end
					else
					begin
						TestReussi:=true;exit;
					end;
				end; {jamais}
    END{not MesHS(i]}else inc(i);
		end;      {while}
end;   {fig}
end;
{---------------------------------------}
procedure PointsAlignesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var n1,n2,i:byte;
		MesHs:TBooleen;
		Hs:boolean;
		XV,YV,err:real;
  PremierPasHS,DernierPasHS,placeDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des points HS}
NombreObjets:=NombreDeDonnees;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,placeDuPremierHS,Tous,Aucun);
if (tous)then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  ObjetsHS:=true;Testreussi:=true;{en attendant la suite}
 end;
{affectation de testReussi}
if (DernierpashS-PremierPasHS<2)then
	begin if not jamais then testReussi:=true else Testreussi:=false;
 exit;
	end else
	begin{**}
repeat
n1:=MesDonnees[PremierPasHS];n2:=MesDonnees[DernierPasHS];
VecteurU(n1,n2,XV,YV,HS);
if HS then begin inc(PremierPasHS);
while MesHS[PremierPAsHS] do inc(PremierpashS);end;
until (not HS) or (DernierpashS-PremierPasHS<3);
if (DernierpashS-PremierPasHS<2)then
	begin if not jamais then testReussi:=true else Testreussi:=false;
	exit;
	end else
	BEGIN
i:=PremierpasHS+1;
repeat
if (Ecart=0)and(not MESHS[i]) then testReussi:=PointSurDroite(fig,MesDonnees[i],n1,n2);
if (Ecart<>0)and(not MESHS[i]) then testReussi:=PointSurDroiteAPP(fig,MesDonnees[i],n1,n2);
inc(i);
until (i>DernierpasHS-1) or (Not testReussi);
if jamais then testReussi:=not testReussi;
END;
end;{**}end;end;
{----------------------------------------------}
procedure PointsConfondusQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var n1,n2,i:byte;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;UnHS:=false;PlaceDuHS:=0;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des points HS}
NombreObjets:=NombreDeDonnees;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
if tous then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end;
if (not Aucun) then
 begin
  ObjetsHS:=true;Testreussi:=true;UnHS:=true;PlaceDuHS:=PlaceDuPremierHS;
	{exit;}{modifié le 18/05/2000}
 end;
				{affectation de testReussi}
				if DernierPashS=1 then
				begin
				if (not jamais) then begin Testreussi:=true;exit;end
				else begin Testreussi:=true;exit;end;
				end else
					begin
						n1:=MesDonnees[DernierpasHS];i:=PremierPasHS;
							repeat
								if not MesHS[i] then
								begin
								n2:=MesDonnees[i];
								if (Ecart=0) then testReussi:=PointsConfondus(fig,n1,n2)else
								testReussi:=PointsConfondusAPP(fig,n1,n2);
								end else TestReussi:=true;
								inc(i);
							until(i>=DernierpasHS) or (Not testReussi);
							if jamais then
							begin testReussi:=not testReussi;end;
					end;
	end;
end;
{----------------------------------------------}
procedure ListesPointsConfondusQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
Type PVarLoc=^TVarLoc;
TVarLoc=Record
		DemiND:byte;
		MesDonneesProvisoires:TDonn;
  hs:boolean;
		end;
var VarLoc:PVarLoc;
		i:byte;
begin
	New(VarLoc);
	With VarLoc^do
		begin
	demiNd:=Round(NombreDeDonnees/2);TestReussi:=true;ObjetsHS:=false;
    UnHS:=false;PlaceDuHS:=0;
	For i:=1 to DemiND do
		begin
			MesDonneesProvisoires[1]:=MesDonnees[i];
			MesDonneesProvisoires[2]:=MesDonnees[i+DemiNd];
			PointsConfondusQ(fig,MesDonneesProvisoires,2,False,TestReussi,HS,UnHS,PlaceDuHS);
   if HS then ObjetsHS:=true;
			if not TestReussi then begin dispose(VarLoc);exit;end;
		end;
		end;{VarLoc}
	Dispose(VarLoc);
end;
{------------------------------------------------------------}
procedure MilieuQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var n1,n2,i:byte;
		xm,ym,X,Y,err:real;
begin with fig^ do
begin {contrôle des HS}
ObjetsHS:=false;
For i:=1 to NombreDeDonnees do if OC[MesDonnees[i]].HS then
begin  ObjetsHS:=true;TestReussi:=true;exit;end;
{affectation de testReussi}
n1:=MesDonnees[2];n2:=MesDonnees[3];Milieu(fig,n1,n2,xm,ym);
X:=CR1(MesDonnees[1])-xm;Y:=cr2(MesDonnees[1])-ym;
If (Ecart<>0) then err:=Ecart/UXEcr else err:=1E-6;
TestReussi:=(hypot(X,Y)<err);
If jamais then TestReussi:= not TestReussi;
end;end;
{---------------------------------------}
procedure TransformesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var i,n:byte;
		err,X,Y:real;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,placeDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin
with fig^ do
	begin {contrôle des HS}
		ObjetsHS:=false;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des points HS}
NombreObjets:=NombreDeDonnees-1;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,placeDuPremierHS,Tous,Aucun);
if tous then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  ObjetsHS:=true;Testreussi:=true;{en attendant la suite}
 end;
 {contrôle de transformation HS}
 if MesHs[NombreDeDonnees] then
  begin
   ObjetsHS:=true;Testreussi:=true;exit;
  end;
{affectation de testReussi}
		i:=1;n:=round((NombreDeDonnees-1)/2);
		If (Ecart<>0) then err:=Ecart/UXEcr else err:=1E-4;
		while i<=n do
		 begin
   if (not MESHS[i])and (not mesHS[i+n])then
    begin
			imagePparT(fig,MesDonnees[i],MesDonnees[NombreDeDonnees],X,Y);
			TestReussi:=(abs(hypot(X-CR1(MesDonnees[n+i]),Y-CR2(mesDonnees[n+i])))<err);
			if Testreussi then inc(i) else exit;
    end else inc(i);
		 end;
	end;{with fig^}
end;
{---------------------------------------}
{les droites}
{---------------------------------------------------------------}
procedure DroitesParallelesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var i,n1,n2:byte;
    nul:boolean;
    X1,Y1,X2,Y2:real;
    PremierPasHS,DernierPasHS,placeDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
  MesHs:Tbooleen;
begin with fig^ do
begin{contrôle des HS}nul:=false;
 NombreObjets:=NombreDeDonnees;ObjetsHS:=false;
 LesHS2Don(fig,MesDonnees,NombreObjets,MesHS,PremierPasHS,DernierPasHS,placeDuPremierHS,Tous,Aucun);
		If (Tous) {elles sont toutes HS }then
			begin
				Testreussi:=true;ObjetsHS:=true;
				exit;
			end else {ils ne sont pas tous HS}
   if (not aucun) then
			begin
    Testreussi:=true;ObjetsHS:=true;
			end;
{affectation de testReussi}
if DernierPashS=1 then
				begin
				if (not jamais) then begin Testreussi:=true;exit;end
				else begin Testreussi:=true;exit;end;
				end else
				begin
     i:=Dernierpashs;
     n1:=MesDonnees[2*i-1];n2:=MesDonnees[2*i];
     VecteurU(n1,n2,X2,Y2,nul);
					i:=PremierPasHS;
      repeat
      if (Not MesHS[i]) then
       begin
	      VecteurU(MesDonnees[2*i-1],MesDonnees[2*i],X1,Y1,nul);
	      if (Ecart=0) then testReussi:=Colineaires(X1,Y1,X2,Y2)else
	      testReussi:=ColineairesAPP(fig,X1,Y1,X2,Y2);
       end else Testreussi:=true;
	       i:=i+1;
      until (i>=DernierpasHS) or (Not testReussi);
      if jamais then testReussi:=not testReussi;
    end;
end;end;
{---------------------------------------}
procedure DroitesPerpendiculairesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var i,n1,n2:byte;
		nul:boolean;
		X1,Y1,X2,Y2:real;
  PremierPasHS,DernierPasHS,placeDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
  MesHs:Tbooleen;
begin with fig^ do
begin{contrôle des HS}nul:=false;
 NombreObjets:=NombreDeDonnees;ObjetsHS:=false;
 LesHS2Don(fig,MesDonnees,NombreObjets,MesHS,PremierPasHS,DernierPasHS,placeDuPremierHS,Tous,Aucun);
		If (Tous)  {elles sont toutes hS}then
			begin
				Testreussi:=true;ObjetsHS:=true;
				exit;
			end else {ils ne sont pas tous HS}
   if (not aucun) then
			begin
    Testreussi:=true;ObjetsHS:=true;
			end;
   {affectation de testReussi}
if (DernierPashS<>Round(NombreObjets/2)) then
				begin
				if (not jamais) then begin Testreussi:=true;exit;end
				else begin Testreussi:=true;exit;end;
				end else
				begin
     i:=Dernierpashs;
     n1:=MesDonnees[2*i-1];n2:=MesDonnees[2*i];
     VecteurU(n1,n2,X2,Y2,nul);
					i:=PremierPasHS;
      repeat
      if (Not MesHS[i]) then
       begin
	      VecteurU(MesDonnees[2*i-1],MesDonnees[2*i],X1,Y1,nul);
	      if (Ecart=0) then testReussi:=ProdScalNul(X1,Y1,X2,Y2)else
	 						testReussi:=ProdScalNulAPP(fig,X1,Y1,X2,Y2);
       end else Testreussi:=true;
	       i:=i+1;
      until (i>=DernierpasHS) or (Not testReussi);
      if jamais then testReussi:=not testReussi;
    end;
end;end;
{---------------------------------------}
procedure DroitesConfonduesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i,n1,n2,j:byte;
		nul:boolean;
		X1,Y1,X2,Y2:real;
		MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do
	begin{contrôle des HS}
 nul:=false;
 NombreObjets:=NombreDeDonnees;ObjetsHS:=false;
 UnHS:=false;PlaceDuHS:=0;
 LesHS2Don(fig,MesDonnees,NombreObjets,MesHS,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
		If (Tous) {elles sont toutes HS}then
			begin
				Testreussi:=true;ObjetsHS:=true;
				exit;
			end else {ils ne sont pas tous HS}
   if (not aucun) then
			begin
    Testreussi:=true;ObjetsHS:=true;
				UnHS:=true;PlaceDuHS:=PlaceDuPremierHS;{exit;}
			end;
			{affectation de testReussi si pas tous hs}
			j:=DernierPasHS;
			n1:=MesDonnees[2*j-1];n2:=MesDonnees[2*j];
				VecteurU(n1,n2,X2,Y2,nul);
				j:=PremierPasHS;
				repeat
					if  Not MesHS[j] then
					begin
					VecteurU(MesDonnees[2*j-1],MesDonnees[2*j],X1,Y1,nul);
					If (ecart=0) then
					testReussi:=(Colineaires(X1,Y1,X2,Y2) and PointSurDroite(fig,MesDonnees[2*j-1],n1,n2))
						else
					testReussi:=(ColineairesAPP(fig,X1,Y1,X2,Y2)and PointSurDroiteAPP(fig,MesDonnees[2*j-1],n1,n2));
					end else testReussi:=true;
						j:=j+1;
				until (j>=DernierPasHs)or (Not TestReussi);
	end;
end;
{------------------------------------------------------------}
procedure DemiDroitesConfonduesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i,n1,n2,j:byte;
		nul:boolean;
		X1,Y1,X2,Y2:real;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
  MesHs:Tbooleen;
begin with fig^ do
	begin{contrôle des HS}nul:=false;
 NombreObjets:=NombreDeDonnees;ObjetsHS:=false;
 UnHS:=false;PlaceDuHS:=0;
 LesHS2Don(fig,MesDonnees,NombreObjets,MesHS,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
		If (Tous) {elles sont toutes HS }then
			begin
				Testreussi:=true;ObjetsHS:=true;
				exit;
			end else {ils ne sont pas tous HS}
   if (not aucun) then
			begin
    Testreussi:=true;ObjetsHS:=true;
				UnHS:=true;PlaceDuHS:=PlaceDuPremierHS;{exit;}
			end;
{affectation de testReussi si pas de HS}
i:=DernierPasHS;
n1:=MesDonnees[2*i-1];n2:=MesDonnees[2*i];
VecteurU(n1,n2,X2,Y2,nul);
i:=PremierPasHs;
repeat
if (not MESHS[i]) then
begin
	 VecteurU(MesDonnees[2*i-1],MesDonnees[2*i],X1,Y1,nul);
	 If (Ecart=0) then
	 testReussi:=ColineairesETmemesens(X1,Y1,X2,Y2) and PointsConfondus(fig,MesDonnees[2*i-1],n1)
   else
	 testReussi:=ColineairesETmemesensAPP(fig,X1,Y1,X2,Y2) and PointsConfondusAPP(fig,MesDonnees[2*i-1],n1);
end else Testreussi:=true;
	 i:=i+1;
until (i>=DernierpashS)or (Not TestReussi);

	end;
end;
{------------------------------------------------------------}
procedure SegmentsConfondusQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i,n1,n2,j,k:byte;
		nul:boolean;
		X1,Y1,X2,Y2:real;
MesHs:TBooleen;
		Tous,Aucun:boolean;
  DernierpasHS,PremierPasHS,PlaceDuPremierHS:byte;
begin with fig^ do 
	begin{contrôle des HS}
 ObjetsHS:=false; dernierPasHS:=0;premierPasHS:=0;PlaceDUPremierHS:=0;
 UnHS:=false;PlaceDuHS:=0;
	nul:=false;
		For i:=1 to ND do MesHs[i]:=false;
		i:=1;
		repeat
			j:=round(1+(i-1)/2);
			if OC[MesDonnees[i]].HS then
				begin
					MesHS[j]:=true;
				end  else
					if OC[MesDonnees[i+1]].HS then
						begin
							mesHS[j]:=true;
					 end;
				 i:=i+2;
		 until (i> NombreDeDonnees-1);
    Tous:=true;k:=0;
		For j:=1 to round(NombreDeDonnees/2) do begin
        if MesHS[i] and (k=0) then begin PlaceDuPremierHS:=j;k:=1;end;
		if not MesHS[j] then begin Tous:=false;DernierPasHS:=j;end;
    end;  For j:=round(NombreDeDonnees/2) downTo 1 do if not MesHS[j] then PremierPasHS:=j;
		 Aucun:=true;
		For i:=1 to round(NombreDeDonnees/2) do if MesHS[i] then begin aucun:=false;end;
		If Tous {ils sont tous HS}then
			begin
				Testreussi:=true;ObjetshS:=true;
				exit;
			end else {ils ne sont pas tous HS}
   if (not Aucun) then begin ObjetsHS:=true;testreussi:=true;
			UnHS:=true;PlaceDuHS:=PlaceDUPremierHS;{exit;}end;
{affectation de testReussi si pas de hs}
i:=DernierpasHS;
n1:=MesDonnees[2*i-1];n2:=MesDonnees[2*i];i:=PremierpasHS;
repeat
if (not MESHS[i]) then
begin
	 If (Ecart=0) then
  begin
   testReussi:=segmentsConfondus(fig,n1,n2,MesDonnees[2*i-1],MesDonnees[2*i],1E-6);
  end
	 else
  begin
	 testReussi:=segmentsConfondus(fig,n1,n2,MesDonnees[2*i-1],MesDonnees[2*i],ecart/uXecr);
  end;
end else Testreussi:=true;
	 i:=i+1;
until (i>=DernierpashS)or (Not TestReussi);
	end;
end;
{---------------------------------------}
{les triangles}
{---------------------------------------------------------------}
procedure TRIIsoceleQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
				 var TestReussi,ObjetsHS:boolean);
var i:byte;
		err,X,Y,X1,Y1:real;
begin
with fig^ do
	begin {contrôle des HS}
 ObjetsHS:=false;
		For i:=1 to NombreDeDonnees do if OC[MesDonnees[i]].HS then
		begin ObjetsHS:=true;TestReussi:=true;exit;end;
{affectation de testReussi}
				if (ecart<>0) then err:=(Ecart/UXecr) else err:=1E-4;
				X:=CR1(MesDonnees[1])-CR1(MesDonnees[3]);
				Y:=CR2(MesDonnees[1])-CR2(MesDonnees[3]);
				X1:=CR1(MesDonnees[2])-CR1(MesDonnees[3]);
				Y1:=CR2(MesDonnees[2])-CR2(MesDonnees[3]);
				TestReussi:=(abs((hypot(X,Y)-hypot(X1,Y1)))<err) ;
	end;{with fig^}
end;
{---------------------------------------}
procedure TRIRectangleQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var i:byte;
		err,X2,Y2,X1,Y1:real;
begin
with fig^ do
	begin {contrôle des HS}
 ObjetsHS:=false;
		For i:=1 to NombreDeDonnees do if OC[MesDonnees[i]].HS then
		begin ObjetsHS:=true;TestReussi:=true;exit;end;
{affectation de testReussi}
				X1:=CR1(MesDonnees[1])-CR1(MesDonnees[3]);
				Y1:=CR2(MesDonnees[1])-CR2(MesDonnees[3]);
				X2:=CR1(MesDonnees[2])-CR1(MesDonnees[3]);
				Y2:=CR2(MesDonnees[2])-CR2(MesDonnees[3]);
				If (Ecart<>0) then Testreussi:=ProdScalNulAPP(fig,X1,Y1,X2,Y2) else Testreussi:=ProdScalNul(X1,Y1,X2,Y2);
	end;{with fig^}
end;
{---------------------------------------}
procedure TRIEquilateralQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var i:byte;
		err,X,Y,X1,Y1:real;
begin
with fig^ do
	begin {contrôle des HS}
 ObjetsHS:=false;
		For i:=1 to NombreDeDonnees do if OC[MesDonnees[i]].HS then
		begin ObjetsHS:=true;TestReussi:=true;exit;end;
{affectation de testReussi}
				i:=1;
				while i<=2 do
				begin
				If (Ecart<>0) then err:=Ecart/UXEcr else err:=1E-4;
				X:=CR1(MesDonnees[i])-CR1(MesDonnees[i+1]);
				Y:=CR2(MesDonnees[i])-CR2(MesDonnees[i+1]);
				X1:=CR1(MesDonnees[i+1])-CR1(MesDonnees[-2*i+5]);
				Y1:=CR2(MesDonnees[i+1])-CR2(MesDonnees[-2*i+5]);
				TestReussi:=(abs(hypot(X,Y)-hypot(X1,Y1))<err);
				if Testreussi then inc(i) else exit;
				end;
	end;{with fig^}
end;
{----------------------------------------------}
procedure TrianglesIsometriquesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
Type PVarLoc=^TVarLoc;
TVarLoc=Record
		MesDonneesProvisoires:TDonn;
		end;
var VarLoc:PVarLoc;
		i:byte;
		{----------------------------------------------}
					procedure LongueursCotesTrianDansLordreConfondues(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
									var TestReussi,ObjetsHS:boolean);
Type PVarLoc=^TVarLoc;
TVarLoc=Record
		 N1,N2,err:real;
		end;
var VarLoc:PVarLoc;
		j:byte;
begin
	New(VarLoc);
	With VarLoc^do
		begin
		with fig^do
			begin
	TestReussi:=true;
	For j:=1 to 2 do begin
			N1:=NormeN(MesDonnees[j],MesDonnees[j+1]);
	  N2:=NormeN(MesDonnees[j+3],MesDonnees[j+4]);
			If (Ecart<>0) then err:=Ecart/UXEcr else err:=1E-4;
			TestReussi:=abs(N1-N2)<err;
			if not TestReussi then begin dispose(VarLoc);exit;end;
	end;
{le troisième}
N1:=NormeN(MesDonnees[1],MesDonnees[3]);
N2:=NormeN(MesDonnees[4],MesDonnees[6]);
TestReussi:=abs(N1-N2)<err;
	end;{fig}
		end;{VarLoc}
	Dispose(VarLoc);
end;
		{--------------------------------------}
		Procedure AffecteProvisoire(i:byte;var MesDonneesProvisoires:TDonn);
		begin
			case i of
			1:begin
				MesDonneesProvisoires[4]:=MesDonnees[4];
				MesDonneesProvisoires[5]:=MesDonnees[5];
				MesDonneesProvisoires[6]:=MesDonnees[6];
			end;
			2:begin
				MesDonneesProvisoires[4]:=MesDonnees[6];
				MesDonneesProvisoires[5]:=MesDonnees[4];
				MesDonneesProvisoires[6]:=MesDonnees[5];
			end;
			3:begin
				MesDonneesProvisoires[4]:=MesDonnees[5];
				MesDonneesProvisoires[5]:=MesDonnees[6];
				MesDonneesProvisoires[6]:=MesDonnees[4];
			end;
			4:begin
				MesDonneesProvisoires[4]:=MesDonnees[5];
				MesDonneesProvisoires[5]:=MesDonnees[4];
				MesDonneesProvisoires[6]:=MesDonnees[6];
			end;
			5:begin
				MesDonneesProvisoires[4]:=MesDonnees[6];
				MesDonneesProvisoires[5]:=MesDonnees[5];
				MesDonneesProvisoires[6]:=MesDonnees[4];
			end;
			6:begin
				MesDonneesProvisoires[4]:=MesDonnees[4];
				MesDonneesProvisoires[5]:=MesDonnees[6];
				MesDonneesProvisoires[6]:=MesDonnees[5];
			end;
			end;{of case}
		end;
		{-----------------------------------------}
begin
	New(VarLoc);
	With VarLoc^,fig^do
		begin
  ObjetsHS:=false;
  For i:=1 to NombreDeDonnees do if OC[MesDonnees[i]].HS then
		begin ObjetsHS:=true;TestReussi:=true;exit;end;
  {cas douteux : en cas de Hs pour un sommet, on sort sans autre vérification
  est-ce acceptable ?}
	TestReussi:=false;
	For i:=1 to 6 do
		begin
			MesDonneesProvisoires[1]:=MesDonnees[1];
			MesDonneesProvisoires[2]:=MesDonnees[2];
			MesDonneesProvisoires[3]:=MesDonnees[3];
			AffecteProvisoire(i,MesDonneesProvisoires);
			LongueursCotesTrianDansLordreConfondues(fig,MesDonneesProvisoires,6,TestReussi,ObjetsHS);
			if TestReussi then begin dispose(VarLoc);exit;end;
		end;
		end;{VarLoc}
	Dispose(VarLoc);
end;
{----------------------------------------------}
procedure TrianglesEgauxQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
Type PVarLoc=^TVarLoc;
TVarLoc=Record
		MesDonneesProvisoires:TDonn;
		end;
var VarLoc:PVarLoc;
		i:byte;
		{--------------------------------------}
		Procedure AffecteProvisoire(i:byte;var MesDonneesProvisoires:TDonn);
		begin
			case i of
			1:begin
				MesDonneesProvisoires[4]:=MesDonnees[4];
				MesDonneesProvisoires[5]:=MesDonnees[5];
				MesDonneesProvisoires[6]:=MesDonnees[6];
			end;
			2:begin
				MesDonneesProvisoires[4]:=MesDonnees[6];
				MesDonneesProvisoires[5]:=MesDonnees[4];
				MesDonneesProvisoires[6]:=MesDonnees[5];
			end;
			3:begin
				MesDonneesProvisoires[4]:=MesDonnees[5];
				MesDonneesProvisoires[5]:=MesDonnees[6];
				MesDonneesProvisoires[6]:=MesDonnees[4];
			end;
			4:begin
				MesDonneesProvisoires[4]:=MesDonnees[5];
				MesDonneesProvisoires[5]:=MesDonnees[4];
				MesDonneesProvisoires[6]:=MesDonnees[6];
			end;
			5:begin
				MesDonneesProvisoires[4]:=MesDonnees[6];
				MesDonneesProvisoires[5]:=MesDonnees[5];
				MesDonneesProvisoires[6]:=MesDonnees[4];
			end;
			6:begin
				MesDonneesProvisoires[4]:=MesDonnees[4];
				MesDonneesProvisoires[5]:=MesDonnees[6];
				MesDonneesProvisoires[6]:=MesDonnees[5];
			end;
			end;{of case}
		end;
		{-----------------------------------------}
begin
	New(VarLoc);
	With VarLoc^,fig^do
		begin
  ObjetsHS:=false;
  UnHS:=false;PlaceDuHS:=0;
  For i:=1 to NombreDeDonnees do if OC[MesDonnees[i]].HS then
		begin ObjetsHS:=true;TestReussi:=true;exit;end;
  {cas douteux : en cas de Hs pour un sommet, on sort sans autre vérification
  est-ce acceptable ?}
	TestReussi:=false;
	For i:=1 to 6 do
		begin
			MesDonneesProvisoires[1]:=MesDonnees[1];
			MesDonneesProvisoires[2]:=MesDonnees[2];
			MesDonneesProvisoires[3]:=MesDonnees[3];
			AffecteProvisoire(i,MesDonneesProvisoires);
			ListesPointsConfondusQ(fig,MesDonneesProvisoires,6,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
			if TestReussi then begin dispose(VarLoc);exit;end;
		end;
		end;{VarLoc}
	Dispose(VarLoc);
end;
{---------------------------------------}
{les quadrilatères}
{---------------------------------------------------------------}
procedure ParallelogrammeQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var i:byte;
		err,X,Y,X1,Y1:real;
begin
with fig^ do
	begin {contrôle des HS}
 ObjetsHS:=false;
		For i:=1 to NombreDeDonnees do if OC[MesDonnees[i]].HS then
		begin ObjetsHS:=true;TestReussi:=true;exit;end;
{affectation de testReussi}
				If (Ecart<>0) then err:=Ecart/UXEcr else err:=1E-4;
				milieu(fig,MesDonnees[1],MesDonnees[3],X,Y);
				milieu(fig,MesDonnees[2],MesDonnees[4],X1,Y1);
				TestReussi:=(hypot(X-X1,Y-Y1)<err);
	end;{with fig^}
end;
{---------------------------------------}
procedure LosangeQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var i:byte;
		err,X,Y,X1,Y1,X2,Y2,X3,Y3:real;
begin
with fig^ do
	begin {contrôle des HS}
 ObjetsHS:=false;
		For i:=1 to NombreDeDonnees do if OC[MesDonnees[i]].HS then
		begin ObjetsHS:=true;TestReussi:=true;exit;end;
{affectation de testReussi}
				If (Ecart<>0) then err:=Ecart/UXEcr else err:=1E-4;
				milieu(fig,MesDonnees[1],MesDonnees[3],X,Y);
				milieu(fig,MesDonnees[2],MesDonnees[4],X1,Y1);
				X2:=CR1(MesDonnees[1])-CR1(MesDonnees[2]);
				Y2:=CR2(MesDonnees[1])-CR2(MesDonnees[2]);
				X3:=CR1(MesDonnees[2])-CR1(MesDonnees[3]);
				Y3:=CR2(MesDonnees[2])-CR2(MesDonnees[3]);
				TestReussi:=(hypot(X-X1,Y-Y1)<err)and(abs((hypot(X2,Y2)-hypot(X3,Y3)))<err);
	end;{with fig^}
end;
{---------------------------------------}
procedure RectangleQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var i:byte;
		err,X,Y,X1,Y1,X2,Y2,X3,Y3:real;
begin
with fig^ do
	begin {contrôle des HS}
 ObjetsHS:=false;
		For i:=1 to NombreDeDonnees do if OC[MesDonnees[i]].HS then
		begin ObjetsHS:=true;TestReussi:=true;exit;end;
{affectation de testReussi}
				If (Ecart<>0) then err:=Ecart/UXEcr else err:=1E-4;
				milieu(fig,MesDonnees[1],MesDonnees[3],X,Y);
				milieu(fig,MesDonnees[2],MesDonnees[4],X1,Y1);
				X2:=CR1(MesDonnees[1])-CR1(MesDonnees[2]);
				Y2:=CR2(MesDonnees[1])-CR2(MesDonnees[2]);
				X3:=CR1(MesDonnees[2])-CR1(MesDonnees[3]);
				Y3:=CR2(MesDonnees[2])-CR2(MesDonnees[3]);
				If (Ecart<>0) then Testreussi:=ProdScalNulAPP(fig,X3,Y3,X2,Y2) else Testreussi:=ProdScalNul(X3,Y3,X2,Y2);
				if TestReussi then TestReussi:=(hypot(X-X1,Y-Y1)<err);
	end;{with fig^}
end;
{---------------------------------------}
procedure CarreQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var i:byte;
		err,X,Y,X1,Y1,X2,Y2,X3,Y3:real;
begin
with fig^ do
	begin {contrôle des HS}
 ObjetsHS:=false;
		For i:=1 to NombreDeDonnees do if OC[MesDonnees[i]].HS then
		begin ObjetsHS:=true;TestReussi:=true;exit;end;
{affectation de testReussi}
				If (Ecart<>0) then err:=Ecart/UXEcr else err:=1E-4;
				milieu(fig,MesDonnees[1],MesDonnees[3],X,Y);
				milieu(fig,MesDonnees[2],MesDonnees[4],X1,Y1);
				X2:=CR1(MesDonnees[1])-CR1(MesDonnees[2]);
				Y2:=CR2(MesDonnees[1])-CR2(MesDonnees[2]);
				X3:=CR1(MesDonnees[2])-CR1(MesDonnees[3]);
				Y3:=CR2(MesDonnees[2])-CR2(MesDonnees[3]);
				If (Ecart<>0) then Testreussi:=ProdScalNulAPP(fig,X3,Y3,X2,Y2) else Testreussi:=ProdScalNul(X3,Y3,X2,Y2);
				if TestReussi then
					TestReussi:=(hypot(X-X1,Y-Y1)<err)and(abs((hypot(X2,Y2)-hypot(X3,Y3)))<err);
	end;{with fig^}
end;
{----------------------------------------------}
procedure PolygonesEgauxQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
Type PVarLoc=^TVarLoc;
TVarLoc=Record
        Poly2Bis:TtableauDePointsDeCourbe;
		SensDirect,SensIndirect,UnSommet:boolean;
        x1,y1,x2,y2,err:integer;
        n1,n2,NombSom1,NombSom2,premier:byte;
        PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
  MesHs:Tbooleen;
		end;
var VarLoc:PVarLoc;
		i,j:byte;
		{--------------------------------------}
		function Compare(x1,y1,x2,y2:integer):boolean;
        var err:real;
        begin
         if ecart=0 then err:=1E-2 else err:=ecart;
         if (abs(x1-x2)<=err) and (abs(y1-y2)<=err) then compare:=true else
         compare := false;
		end;
		{-----------------------------------------}
begin
	New(VarLoc);
	With VarLoc^,fig^do
		begin
  ObjetsHS:=false;
  UnHS:=false;PlaceDuHS:=0;
  {For i:=1 to NombreDeDonnees do if OC[MesDonnees[i]].HS then
		begin ObjetsHS:=true;TestReussi:=true;exit;end;}
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des points HS}
NombreObjets:=NombreDeDonnees;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
if tous then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end;
if (not Aucun) then
 begin
  ObjetsHS:=true;Testreussi:=true;UnHS:=true;PlaceDuHS:=PlaceDuPremierHS;
	exit;{modifié le 18/05/2000}
 end;
     TestReussi:=false;
     n1:=MesDonnees[1];n2:=MesDonnees[2];
     If OC[n1].code = cm_PolygoneParSommets then NombSom1:=OC[n1].NoAN
     else NombSom1:=trunc(CR1(n1));
     If OC[n2].code = cm_PolygoneParSommets then NombSom2:=OC[n2].NoAN
     else NombSom2:=trunc(CR1(n2));
     If NombSom1<>NombSom2 then begin dispose(VarLoc);exit;end;
     {on compare le premier sommet du premier avec chacun des sommets du second}
     UnSommet:=false;j:=NombSom1;
     With BlocPC^ do begin
      with OC[n1],PC[NuPC] do begin x1:=xec;y1:=yec;end;
      For i := 1 to NombSom1 do begin
       if  Not UnSommet then
        begin
       with OC[n2],PC[NuPC+i-1] do begin x2:=xec;y2:=yec;end;
       if Compare(x1,y1,x2,y2) then begin UnSommet:=true;premier:=i;end;
        end;{Not UnSommet}
        end;
     If Not UnSommet then begin dispose(VarLoc);exit;end;

      {il reste à vérifier les sommets suivants}
      {pour cela on commence par dédoubler le deuxième polygone}
      For i :=1 to NombSom1 do begin
      with OC[n2],PC[NuPC+i-1] do begin
        Poly2Bis[i].xec:=xec;Poly2Bis[i].yec:=yec;
      end;
      end;
      For i := 1 to NombSom1 do begin
      with OC[n2],PC[NuPC+i-1] do begin
        Poly2Bis[i+NombSom1].xec:=xec;Poly2Bis[i+NombSom1].yec:=yec;
       end;
       end;
       SensDirect:=true;
       For i :=2 to NombSom1 do begin
       if SensDirect then begin
        with OC[n1],PC[NuPC+i-1] do begin x1:=xec;y1:=yec;end;
       x2:=Poly2Bis[Premier+i-1].xec;y2:=Poly2Bis[Premier+i-1].yec;
        If not Compare(x1,y1,x2,y2) then begin Sensdirect:=false;end;
       end;
       end;
       If SensDirect then testReussi:=true else
       begin
       SensIndirect:=true;
       For i :=2 to NombSom1 do begin
       if SensIndirect then begin
        with OC[n1],PC[NuPC+i-1] do begin x1:=xec;y1:=yec;end;
        x2:=Poly2Bis[NombSom1+Premier-i+1].xec;y2:=Poly2Bis[NombSom1+Premier-i+1].yec;
        If not Compare(x1,y1,x2,y2) then begin SensIndirect:=false;end;
       end;
       end;
       If SensIndirect then TestReussi:=true;
       end;
       End;{BlocPC}
end;{VarLoc}Dispose(VarLoc);
end;
{---------------------------------------------------------------}
procedure RectanglesEgauxQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i:byte;
		err:real;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
UnHS:=false;PlaceDuHS:=0;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des vecteurs HS}
NombreObjets:=NombreDeDonnees;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,placeDuPremierHS,Tous,Aucun);
if (tous) then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  Testreussi:=true;ObjetsHS:=true;
    UnHS:=true;PlaceDuHS:=PlaceDUPremierHS;{exit;}
 end;
				{affectation de testReussi}
					if nombreDeDonnees<=1 then testReussi:=true else
			begin
			{le premier vecteur non HS sert de référence}i:=PremierPasHS+1;
				If (Ecart<>0) then err:=Ecart*0.01 else err:=1E-4;
				while i<=DernierPasHS do 	begin
    if (not mesHS[i]) then begin
						TestReussi:=QuatreCRegaux(fig,MesDonnees[PremierPasHS],MesDonnees[i],err);
						if Testreussi then inc(i) else exit;
					end else begin Testreussi:=true;inc(i);end;
     end;{while}
			end;{nombrededonnees sup à 1}
	end;{fig}
end;
{---------------------------------------------------------------}
procedure DemiPlansEgauxQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i:byte;
		err:real;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
UnHS:=false;PlaceDuHS:=0;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des vecteurs HS}
NombreObjets:=NombreDeDonnees;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,placeDuPremierHS,Tous,Aucun);
if (tous){or (dernierPasHS=1)} then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  Testreussi:=true;ObjetsHS:=true;
    UnHS:=true;PlaceDuHS:=PlaceDUPremierHS;{exit;}
 end;
				{affectation de testReussi}
					if nombreDeDonnees<=1 then testReussi:=true else
			begin
			{le premier vecteur non HS sert de référence}i:=PremierPasHS+1;
				If (Ecart<>0) then err:=Ecart*0.01 else err:=1E-4;
				while i<=DernierPasHS do 	begin
    if (not mesHS[i]) then begin
						TestReussi:=QuatreCRegaux(fig,MesDonnees[PremierPasHS],MesDonnees[i],err);
						if Testreussi then inc(i) else exit;
					end else begin Testreussi:=true;inc(i);end;
     end;{while}
			end;{nombrededonnees sup à 1}
	end;{fig}
end;
{---------------------------------------}
{les cercles}
{---------------------------------------------------------------}
procedure CerclesConfondusQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i,n1,n2:byte;
		err,C1,D1,C2,D2,C3,D3:real;
		bool1,Bool2,Bool3:boolean;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin
	with fig^ do
	begin
 ObjetsHS:=false;
 UnHS:=false;PlaceDuHS:=0;
 For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des cercles HS}
NombreObjets:=NombreDeDonnees;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,placeDuPremierHS,Tous,Aucun);
if (tous){or (DernierpashS=1)} then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  Testreussi:=true;ObjetsHS:=true;
    UnHS:=true;PlaceDuHS:=PlaceDUPremierHS;{exit}
 end;
{affectation de testReussi}
if nombreDeDonnees<=1 then testReussi:=true else
		begin
	 {le premier cercle sert de référence}n1:=MesDonnees[premierPasHS];
	 C1:=CR1(n1);C2:=CR2(n1);C3:=CR3(n1);
  i:=PremierPasHS+1;
	while i<=DernierPasHS do begin
 if (not MEsHS[i]) then
 begin
	n2:=MesDonnees[i];D1:=CR1(n2);D2:=CR2(n2);D3:=CR3(n2);
 If (Ecart<>0) then err:=Ecart/UXEcr else err:=1E-4;
	bool1:=(abs(C1-D1)<err);
	bool2:=(abs(C2-D2)<err);
	bool3:=(abs(C3-D3)<err);
 	if bool1 and bool2 and bool3 then
 		begin TestReussi:=true;inc(i);end
 		else begin TestReussi:=false;exit;end;
 end else begin testreussi:=true;inc(i);end;
	end;{while}
		end;{nombreDedonnees supérieur à 1}
	end;{fig}
end;
{------------------------------------------------------------}
procedure ArcsConfondusQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i,n1,n2:byte;
		err,C1,D1,C2,D2,C3,D3,C4,D4,C5,D5:real;
		bool1,Bool2,Bool3,Bool4,Bool5:boolean;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin
	with fig^ do
	begin
 ObjetsHS:=false;
 UnHS:=false;PlaceDuHS:=0;
 For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des arcs HS}
NombreObjets:=NombreDeDonnees;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,placeDuPremierHS,Tous,Aucun);
if (tous){or (DernierpashS=1)} then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  Testreussi:=true;ObjetsHS:=true;
    UnHS:=true;PlaceDuHS:=PlaceDUPremierHS;{exit;}
 end;
{affectation de testReussi}
if nombreDeDonnees<=1 then testReussi:=true else
		begin
	 {le premier arc sert de référence}n1:=MesDonnees[premierPasHS];
	 C1:=CR1(n1);C2:=CR2(n1);C3:=CR3(n1);C4:=CR4(n1);C5:=CR5(n1);
  i:=PremierPasHS+1;
	while i<=DernierPasHS do begin
 if (not MEsHS[i]) then
 begin
	n2:=MesDonnees[i];D1:=CR1(n2);D2:=CR2(n2);D3:=CR3(n2);D4:=CR4(n2);D5:=CR5(n2);
 If (Ecart<>0) then err:=Ecart/UXEcr else err:=1E-4;
 bool1:=(abs(C1-D1)<err);
 bool2:=(abs(C2-D2)<err);
 bool3:=(abs(C3-D3)<err);
 bool4:=(abs(C4-D4)<err);
 bool5:=(abs(C5-D5)<err);
 if bool1 and bool2 and bool3 and bool4 and bool5 then
 begin TestReussi:=true;inc(i);end
 else begin TestReussi:=false;exit;end;
 end else begin testreussi:=true;inc(i);end;
	end;{while}
		end;{nombreDedonnees supérieur à 1}
	end;{fig}
end;
{---------------------------------------}
procedure CerclesCentresEnQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var i,n1,n2:byte;
		err,C1,D1,C2,D2:real;
		bool1,Bool2:boolean;
   hs:boolean;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,placeDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des cercles HS}
NombreObjets:=NombreDeDonnees-1;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,placeDuPremierHS,Tous,Aucun);
if tous then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  ObjetsHS:=true;Testreussi:=true;{en attendant la suite}
 end;
{repérage du centre HS}
if MesHS[NombreDeDonnees]
  then begin
				Testreussi:=true;ObjetsHS:=true;exit;
			end;
{affectation de testReussi}
i:=PremierPasHS;n1:=MesDonnees[NombreDeDonnees]; {n1:le centre demandé}
	 C1:=CR1(n1);C2:=CR2(n1);
  while i<=DernierpasHS do begin
  if (not mesHS[i]) then
  begin
  n2:=MesDonnees[i];D1:=CR1(n2);D2:=CR2(n2);
 If (Ecart<>0) then err:=Ecart/UXEcr else err:=1E-4;
 bool1:=(abs(C1-D1)<err);
 bool2:=(abs(C2-D2)<err);
 if bool1 and bool2 then
 begin TestReussi:=true;inc(i);end
 else begin TestReussi:=false;exit;end;
 end else begin TestReussi:=true;inc(i);end;
  end;{while}
    end;{fig}
end;
{---------------------------------------}
procedure CerclesTgtsIntQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var n1,n2:byte;
		err,C1,D1,C2,D2,C3,D3:real;
begin
with fig^ do
begin {contrôle des HS}
ObjetsHS:=false;
if OC[MesDonnees[1]].HS or OC[MesDonnees[2]].HS then begin  ObjetsHS:=true;TestReussi:=true;exit;end;
{affectation de testReussi}
if nombreDeDonnees<>2 then testReussi:=False else
    begin
	 n1:=MesDonnees[1];n2:=MesDonnees[2];
	 C1:=CR1(n1);C2:=CR2(n1);C3:=CR3(n1);
   D1:=CR1(n2);D2:=CR2(n2);D3:=CR3(n2);
	 If (Ecart<>0) then err:=Ecart/UXEcr else err:=1E-4;
	 TestReussi:=abs(hypot(C1-D1,C2-D2)-abs(C3-D3))<err;
		end;
end;{with}
end;
{---------------------------------------}
procedure CerclesTgtsExtQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var n1,n2:byte;
    err,C1,D1,C2,D2,C3,D3:real;
begin
with fig^ do
begin {contrôle des HS}
ObjetsHS:=false;
if OC[MesDonnees[1]].HS or OC[MesDonnees[2]].HS then begin ObjetsHS:=true;TestReussi:=true;exit;end;
{affectation de testReussi}
if nombreDeDonnees<>2 then testReussi:=False else
    begin
   n1:=MesDonnees[1];n2:=MesDonnees[2];
   C1:=CR1(n1);C2:=CR2(n1);C3:=CR3(n1);
	 D1:=CR1(n2);D2:=CR2(n2);D3:=CR3(n2);
	 If (Ecart<>0) then err:=Ecart/UXEcr else err:=1E-4;
	 TestReussi:=abs(hypot(C1-D1,C2-D2)-abs(C3+D3))<err;
		end;
end;
end;
{---------------------------------------}
procedure CerclesSecantsQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var n1,n2:byte;
    err,C1,D1,C2,D2,C3,D3:real;
begin
with fig^ do
begin {contrôle des HS}
ObjetsHS:=false;
if OC[MesDonnees[1]].HS or OC[MesDonnees[2]].HS then
	begin ObjetsHS:=true;TestReussi:=true;exit;end;
{affectation de testReussi}
if nombreDeDonnees<>2 then testReussi:=False else
    begin
   n1:=MesDonnees[1];n2:=MesDonnees[2];
   C1:=CR1(n1);C2:=CR2(n1);C3:=CR3(n1);
   D1:=CR1(n2);D2:=CR2(n2);D3:=CR3(n2);
	 {If (Ecart<>0) then err:=Ecart/UXEcr else err:=1E-4;
	 TestReussi:=((norme(C1-D1,C2-D2)<(C3+D3)+ err) and (abs(C3-D3)<norme(C1-D1,C2-D2)+ err));}
	{AV : je ne suis pas sure que l'on puisse donner ici un sens à err}
   TestReussi:=((hypot(C1-D1,C2-D2)<(C3+D3)) and (abs(C3-D3)<hypot(C1-D1,C2-D2)));
   end;
end;
end;
{---------------------------------------}
{les transformations}
{---------------------------------------------------------------}
procedure TransformationsEgalesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i:byte;
		err:real;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
UnHS:=false;PlaceDuHS:=0;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des transfo HS}
NombreObjets:=NombreDeDonnees;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,placeDuPremierHS,Tous,Aucun);
if (tous){or (dernierPasHS=1)} then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  Testreussi:=true;ObjetsHS:=true;
    UnHS:=true;PlaceDuHS:=PlaceDUPremierHS;{exit;}
 end;
				{affectation de testReussi}
					if nombreDeDonnees<=1 then testReussi:=true else
			begin
			{lA premiére transfo non HS sert de référence}i:=PremierPasHS+1;
				If (Ecart<>0) then err:=Ecart*0.01 else err:=1E-4;
				while i<=DernierPasHS do 	begin
    if (not mesHS[i]) then begin
						TestReussi:=SixCRegaux(fig,MesDonnees[PremierPasHS],MesDonnees[i],err);
						if Testreussi then inc(i) else exit;
					end else begin Testreussi:=true;inc(i);end;
     end;{while}
			end;{nombrededonnees sup à 1}
	end;{fig}
end;
{les vecteurs}
{---------------------------------------------------------------}
procedure VecteursEgauxQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i:byte;
		err:real;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin

ObjetsHS:=false;
UnHS:=false;PlaceDuHS:=0;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des vecteurs HS}
NombreObjets:=NombreDeDonnees;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,placeDuPremierHS,Tous,Aucun);
if (tous){or (dernierPasHS=1)} then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  Testreussi:=true;ObjetsHS:=true;
    UnHS:=true;PlaceDuHS:=PlaceDUPremierHS;{exit;}
 end;
				{affectation de testReussi}
					if nombreDeDonnees<=1 then testReussi:=true else
			begin
			{le premier vecteur non HS sert de référence}i:=PremierPasHS+1;
				If (Ecart<>0) then err:=Ecart*0.01 else err:=1E-4;
				while i<=DernierPasHS do 	begin
    if (not mesHS[i]) then begin
						TestReussi:=DeuxCRegaux(fig,MesDonnees[PremierPasHS],MesDonnees[i],err);
						if Testreussi then inc(i) else exit;
					end else begin Testreussi:=true;inc(i);end;
     end;{while}
			end;{nombrededonnees sup à 1}
	end;{fig}
end;
{les unités de longueur}
{---------------------------------------------------------------}
procedure UnitesDeLongueurEgalesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i:byte;
		err:real;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
UnHS:=false;PlaceDuHS:=0;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des HS}
NombreObjets:=NombreDeDonnees;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,placeDuPremierHS,Tous,Aucun);
if (tous){or (dernierPasHS=1)} then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  Testreussi:=true;ObjetsHS:=true;
    UnHS:=true;PlaceDuHS:=PlaceDUPremierHS;{exit;}
 end;
				{affectation de testReussi}
					if nombreDeDonnees<=1 then testReussi:=true else
			begin
			{le premier non HS sert de référence}i:=PremierPasHS+1;
				If (Ecart<>0) then err:=Ecart*0.01 else err:=1E-4;
				while i<=DernierPasHS do 	begin
    if (not mesHS[i]) then begin
						TestReussi:=UnCRegaux(fig,MesDonnees[PremierPasHS],MesDonnees[i],err);
						if Testreussi then inc(i) else exit;
					end else begin Testreussi:=true;inc(i);end;
     end;{while}
			end;{nombrededonnees sup à 1}
	end;{fig}
end;
{---------------------------------------}
{les nombres}
{---------------------------------------------------------------}
procedure NombresEgauxQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i:integer;err:real;
		Hs1,Hs2:boolean;
begin {contrôle des HS}
Hs1:=false;hs2:=false;ObjetsHS:=false;
UnHS:=false;PlaceDuHS:=0;
	with fig^ do
		begin
			if (MesDonnees[1]<>EstUnNombre) then if OC[mesDonnees[1]].HS then Hs1:=true else
			NombresATester[1]:=cr1(mesDonnees[1]);
			if (MesDonnees[2]<>EstUnNombre)then if OC[mesDonnees[2]].HS then Hs2:=true else
			NombresATester[2]:=cr1(mesDonnees[2]);
		end;
If Hs1 and Hs2 then begin objetsHS:=true;Testreussi:=true;exit;end else
{if (hs1 and not hs2)or(hs2 and not hs1)then begin Testreussi:=false;exit;end
 else}
 if (hs1 and not hs2)then
 begin objetsHS:=true;Testreussi:=true;PlaceDuHS:=1;UnHS:=true;exit;
	end else
if(hs2 and not hs1)then begin objetsHS:=true;Testreussi:=true;PlaceDuHS:=2;UnHS:=true;exit;end
 else
begin
{affectation de Testreussi si pas de hS}
If (Ecart<>0) then err:=0.01*ecart else err:=1E-4;
TestReussi:=abs(NombresATester[1]-NombresATester[2])<err ;
end;
end;
{----------------------------------------------}
procedure InferieurQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var i:integer;err:real;
begin {contrôle des HS}
ObjetsHS:=false;
For i:=1 to 2 do if (MesDonnees[i]<>EstUnNombre) then
begin with fig^ do begin if OC[mesDonnees[i]].HS then
begin  ObjetsHS:=true;TestReussi:=true;exit;end else NombresATester[i]:=cr1(mesDonnees[i]);end;
end;
{affectation de Testreussi}
if (NombresATester[1]<=NombresATester[2]) then TestReussi:=true else TestReussi:=false;
end;
{-----------------------------------------------}
procedure DoubleInegaliteQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var i:integer;err:real;
    MesHS:Tbooleen;
begin
with fig^ do begin
{calcul des HS}
ObjetsHS:=false;
for i:=1 to 3 do MesHS[i]:=false;
For i:=1 to 3 do if (MesDonnees[i]<>EstUnNombre) then
begin
if OC[mesDonnees[i]].HS then
begin ObjetsHS:=true;MesHS[i]:=true;end else NombresATester[i]:=cr1(mesDonnees[i]);
end;
{affectation de Testreussi}
if( Meshs[1] and MesHS[2])or(MesHS[1] and MesHS[3])or(MesHS[2] and MesHS[3])
then begin testreussi:=true;exit;end
else
if (MesHS[1]) then begin Testreussi:=(NombresATester[2]<=NombresATester[3]);end
else
if (MesHS[2]) then begin Testreussi:=(NombresATester[1]<=NombresATester[3]);end
else
if (MesHS[3]) then begin Testreussi:=(NombresATester[1]<=NombresATester[2]);end
else
begin
Testreussi:=(NombresATester[1]<=NombresATester[2])and
(NombresATester[2]<=NombresATester[3]);
end;
end;{fig}
end;
{-----------------------------------------------}
{les fonctions d'une variable et les suites}
{---------------------------------------------------------------}
procedure FonctionsEgalesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i:byte;
		err:real;
		Hs1,Hs2,Hs3:boolean;
begin
Hs1:=false;hs2:=false;hs3:=false;ObjetsHS:=false;
UnHS:=false;PlaceDuHS:=0;
	with fig^ do
		begin
			{contrôle des HS}
			if (MesDonnees[3]<>EstUnNombre)then if OC[mesDonnees[3]].HS then Hs1:=true else
			NombresATester[1]:=cr1(mesDonnees[3]);
			if (MesDonnees[4]<>EstUnNombre)then if OC[mesDonnees[4]].HS then Hs2:=true else
			NombresATester[2]:=cr1(mesDonnees[4]);
			if (MesDonnees[5]<>EstUnNombre)then if OC[mesDonnees[5]].HS then Hs3:=true else
			NombresATester[3]:=cr1(mesDonnees[5]);
			If Hs1 or Hs2 or Hs3 or (NombresATester[3]<0) or (NombresATester[3]>NombreDePointsDeFonction)
			 then
				begin
					objetsHS:=true;{Testreussi:=true;}UnHs:=true;PlaceDuHS:=255;exit;
                    {ici on sort avec place du HS à 255 ce qui signifie que le HS
                            se trouve dans l'intervalle donné ou dans le nombre de points à tester}
				end;
					HS1:=OC[mesDonnees[1]].HS;hs2:=OC[mesDonnees[2]].HS;
					If Hs1 and Hs2 {les deux hs}then
						begin
							ObjetsHS:=true;Testreussi:=true;exit;

						end;
				(*if (hs1 and not hs2)or(hs2 and not hs1){l'une est hs et pas l'autre}then
					begin
						ObjetsHS:=true;Testreussi:=false;exit;
					end;*)
if (hs1 and not hs2)then
 begin objetsHS:=true;Testreussi:=true;PlaceDuHS:=1;UnHS:=true;exit;
	end else
if(hs2 and not hs1)then
begin objetsHS:=true;Testreussi:=true;PlaceDuHS:=2;
UnHS:=true;exit;
end;

{affectation de testReussi si pas de hs}
    If (Ecart<>0) then err:=Ecart*0.01 else err:=1E-4;
		TestReussi:=ImagesEgales(fig,MesDonnees,NombresATester,err);

	end;{with fig^}
end;
{-------------------------------------------------------------------------------------}
procedure SuitesEgalesQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i:byte;
		err,a1,a2:real;
		Hs1,Hs2:boolean;
begin
Hs1:=false;hs2:=false;ObjetsHS:=false;
UnHS:=false;PlaceDuHS:=0;
{info('','j''arrive dans suitesegales');}
	with fig^ do
		begin
			{contrôle des HS}
			if (MesDonnees[3]<>EstUnNombre)then if OC[mesDonnees[3]].HS then Hs1:=true else
			NombresATester[1]:=cr1(mesDonnees[3]);
			if (MesDonnees[4]<>EstUnNombre)then if OC[mesDonnees[4]].HS then Hs2:=true else
			NombresATester[2]:=cr1(mesDonnees[4]);
      a1:=abs(NombresATester[1]-round(NombresATester[1]));


      a2:=abs(NombresATester[2]-round(NombresATester[2]));
      {infonubox(a2,'a2');}
			If Hs1 or Hs2 or (NombresATester[1]<0) or (NombresATester[2]<0) or(a1>1E-1) or(a2>1E-1)
			 then
				begin
					objetsHS:=true;{Testreussi:=true;}UnHs:=true;PlaceDuHS:=255;exit;
                    {ici on sort avec place du HS à 255 ce qui signifie que le HS
                    se trouve dans l'intervalle donné ou dans le nombre de points à tester
                    ou que l'une des bornes n'est pas un entier naturel}
				end;
					HS1:=OC[mesDonnees[1]].HS;hs2:=OC[mesDonnees[2]].HS;
					If Hs1 and Hs2 {les deux hs}then
						begin
							ObjetsHS:=true;Testreussi:=true;exit;

						end;
				(*if (hs1 and not hs2)or(hs2 and not hs1){l'une est hs et pas l'autre}then
					begin
						ObjetsHS:=true;Testreussi:=false;exit;
					end;*)
if (hs1 and not hs2)then
 begin objetsHS:=true;Testreussi:=true;PlaceDuHS:=1;UnHS:=true;exit;
	end else
if(hs2 and not hs1)then
begin objetsHS:=true;Testreussi:=true;PlaceDuHS:=2;
UnHS:=true;exit;
end;

{affectation de testReussi si pas de hs}
    If (Ecart<>0) then err:=Ecart*0.01 else err:=1E-4;
		TestReussi:=TermesEgaux(fig,MesDonnees,NombresATester,err);

	end;{with fig^}
end;
{----------------------------------------------}
{les repères}
{---------------------------------------------------------------}
procedure ReperesEgauxQ(fig:PfigureGeoplan;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var n1,n2,i:byte;
  err:real;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
UnHS:=false;PlaceDuHS:=0;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des transfo HS}
NombreObjets:=NombreDeDonnees;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,placeDuPremierHS,Tous,Aucun);
if (tous){or (dernierPasHS=1)} then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  Testreussi:=true;ObjetsHS:=true;
    UnHS:=true;PlaceDuHS:=PlaceDUPremierHS;{exit;}
 end;
				{affectation de testReussi}
					if nombreDeDonnees<=1 then testReussi:=true else
			begin
			{le premier repere non HS sert de référence}i:=PremierPasHS+1;
				If (Ecart<>0) then err:=Ecart*0.01 else err:=1E-4;
				while i<=DernierPasHS do 	begin
    if (not mesHS[i]) then begin
						TestReussi:=SixCRegaux(fig,MesDonnees[PremierPasHS],MesDonnees[i],err);
						if Testreussi then inc(i) else exit;
					end else begin Testreussi:=true;inc(i);end;
     end;{while}
			end;{nombrededonnees sup à 1}
	end;{fig}
end;
{____________________________________________________________________________}
begin
end.

