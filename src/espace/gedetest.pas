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
unit GEDeTest;{24/10/2001}
{10/7/2000 : modification de la procédure deux polygones inclus pour
la désymétriser}
{A adapter :pour rajouter une constante de choix, il faut intervenir:
	dans GIncH (nom et valeur de la constante) et
	dans GPTest (rajouter la constante dans la
	procédure EffectueLeTest ; rajouter la constante dans la procédure
	DonneesNumeros),
 dans GPDeTest:créer la procédureQ ad hoc  et la mettre dans l'interface}
 {Les HS douteux : chercher "cas douteux" ; ce sont :
	quand il ne reste qu'un objet:jamais confondus (pts , droites),jamais parallèles,jamais perpendiculaires
	quand un sommet est HS : triangles isométriques, triangles égaux}
 {les hs dans les recherches d'égalités : logiquement si l'un est HS, il faudrait exiger
	que tous le soient ; ce n'est pas le choix qui a été fait après discussion au cnam ;
 on néglige les objets HS et on continue le test avec ce qui reste
 FM le 30/11/96 pour séparer les ressources
	Modification de Tolerance dans certains cas le 18/3/97 : voir le .DOC
	AMS le 24/10/97 : modification de la gestion des HS pour les tests d'égalités :
	 s'ils n'ont pas tous la même valeur de HS le test est raté
		le 6/12/97 modifié le nom de la constante de choix pour droites orthogonales à droite : elle s'appelle
	maintenant Droites_OrthogonalesADroite et ajouté une constante de choix :
	Droites_PerpendiculairesAPlan
	le 14/3/98 : on oublie tout  ce qu'on a fait le 24/10/97 et on recommence :
	 HS ne sera mis à true dans les tests d'égalité
  que lorsque l'un est HS et pas l'autre ; de plus on continue alors le test
  qui est réussi si tous les tests pour les non HS sont réussis ;
		si les deux sont hS en même temps, on considère le test réussi
  et on laisse HS à false.}


Interface

uses math,SysUtils,GEType,GEConstr,GPbascal,GEBascal,GEpremob,GEctrl,GEDesfig,baseProc,GECreobj,
		 GEctExpr,gEconst,baseType,GEnumero,GEClose,GEAnim{,GPExist},
     GECovex0,GEcovex2,GETronc,GeFonction,GEprecon;

const NombreDePointsDeFonction=500;
			EstUnNombre=255;{pour distinguer les données numériques expressions des autres}
			PasVide=255;{pour initialiser les NombresATester ; je crois que cela ne sert à rien}

Type {PourStock=array[1..6,1..NA]of real;}
		 TBooleen=array[1..doubleND] of boolean;{pour repérer les données hs dans les tests d'égalités}
		 TTableauDeHS=array[1..NBPCMax] of boolean;{pour les comparaisons de graphes}

var Ecart:real;{pour les tests approximatifs}


procedure AffecteEcart(i:byte);

procedure PointsSurDroiteQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
procedure PointsSurDemiDroiteQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
procedure PointsSurSegmentQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
procedure PointsSurSphereQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
						var TestReussi,ObjetsHS:boolean);
procedure PointsSurCercleQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
procedure PointsSurArcQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
procedure PointsAlignesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
procedure PointsConfondusQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure ListesPointsConfondusQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure MilieuQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
procedure TransformesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure PointsDansPlanQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);

procedure DroitesParallelesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
procedure DroitesPerpendiculairesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
procedure DroitesConfonduesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure DemiDroitesConfonduesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure SegmentsConfondusQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure DroitesDansPlanQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure DroitesParallelesAPlanQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure DroitesPerpendiculairesAPlanQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure DroitesCoplanairesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);

procedure PlansConfondusQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure PlansParallelesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);

procedure DeuxPolygonesConvexesEgauxQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure DeuxPolygonesConvexesInclusQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
    {
procedure TRIIsoceleQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
				 var TestReussi,ObjetsHS:boolean);
procedure TRIRectangleQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure TRIEquilateralQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure TrianglesIsometriquesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure TrianglesEgauxQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);

procedure ParallelogrammeQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure LosangeQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure RectangleQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure CarreQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
                     }
procedure CerclesConfondusQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure CerclesDansPlanQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure CerclesSurSphereQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure ArcsConfondusQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
          
{procedure CerclesCentresEnQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure CerclesTgtsIntQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure CerclesTgtsExtQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
     }

procedure SpheresConfonduesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure TroncsDeConesConfondusQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure DeuxPolyedresConvexesEgauxQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);

procedure TransformationsEgalesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);

procedure NombresEgauxQ(fig:PfigureGeospace;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure InferieurQ(fig:PfigureGeospace;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure DoubleInegaliteQ(fig:PfigureGeospace;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
procedure FonctionsEgalesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure SuitesEgalesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure ReperesEgauxQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure VecteursEgauxQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
          var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
procedure UnitesDeLongueurEgalesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
          var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
implementation

procedure AffecteEcart(i:byte);
begin ecart:=i;end;
{Service------------------------------------}
{-----------------------------------------------------------------}
function presqueMemeDirection(X1,Y1,X2,Y2:real):boolean;{vecteurs unitaires}
begin presqueMemeDirection:=X1*X2+Y1*Y2>0.95;end;

 (*procedure construitGraphe,procedure traiteFonction,function GraphesEgaux
	en réserve dans PoubEsp*)
{-------------------------------------------------}
function ImagesEgales(fig:PfigureGeospace;MesDonnees:TDonn;NombresATester:REElS3;err:real):boolean;
type PVarLoc=^TVarLoc;
	TVarLoc=record
		HS1,HS2:boolean;
		bool:boolean;
    pa,c1,XL,YL1,YL2,Xmin,Xmax:real;
    NbPt,NbPtMax:integer;
	end;
var VarLoc:PVarLoc;
		i:word;
begin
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
	             calculeImageFonction(fig,MesDonnees[1],XL,0,0,Hs1,YL1);
               calculeImageFonction(fig,MesDonnees[2],XL,0,0,Hs2,YL2);
					     if (Hs1 and Hs2) then begin bool:=true;end else
					     begin
					     if( not HS1) and (not HS2) then begin
					     bool:=(Abs(YL1-YL2)<err);end
					     else begin bool:=false;end;
					     end;
					     ImagesEgales:=bool;
					     if  not bool then begin Dispose(VarLoc);exit;end;
          end;
  
		end;{VarLoc}
	Dispose(VarLoc);
end;
{-------------------------------------------------}
function TermesEgaux(fig:PfigureGeospace;MesDonnees:TDonn;NombresATester:REElS3;err:real):boolean;
type PVarLoc=^TVarLoc;
	TVarLoc=record
		HS1,HS2:boolean;
		bool:boolean;
    YL1,YL2:real;
    Xmin,Xmax,XL,c1,patotal:integer;
	end;
var VarLoc:PVarLoc;
		i:word;
begin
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
	             calculeImageFonction(fig,MesDonnees[1],XL,0,0,Hs1,YL1);
               calculeImageFonction(fig,MesDonnees[2],XL,0,0,Hs2,YL2);
					     if (Hs1 and Hs2) then begin bool:=true;end else
					     begin
					     if( not HS1) and (not HS2) then begin
					     bool:=(Abs(YL1-YL2)<err);end
					     else begin bool:=false;end;
					     end;
					     TermesEgaux:=bool;
					     if  not bool then begin Dispose(VarLoc);exit;end;
          end;
  
		end;{VarLoc}
	Dispose(VarLoc);
end;
{-------------------------------------------------}
function colineairesAPP(fig:PfigureGeospace;X1,Y1,Z1,X2,Y2,Z2:real):boolean;
begin with fig^ do
	begin
 colineairesAPP:=(abs(X1*Y2-X2*Y1)<Ecart*0.01)and(abs(X1*Z2-X2*Z1)<Ecart*0.01)
	and(abs(Y1*Z2-Y2*Z1)<Ecart*0.01)
	end;
end;
{-----------------------------------------------------------------}
function colineairesETmemesens(X1,Y1,Z1,X2,Y2,Z2:real):boolean;{pour des vecteurs non nuls}
begin
	colineairesETmemesens:=false;
	if colineaires3D(X1,Y1,Z1,X2,Y2,Z2) then
		begin
			if ((abs(X1)<1E-4)and(Y1*Y2>0))or((abs(X1)>=1E-4)and(X1*X2>0))then
			colineairesETmemesens:=true;
		end;
end;
{-------------------------------------------------}
function colineairesETmemesensAPP(fig:PfigureGeospace;X1,Y1,Z1,X2,Y2,Z2:real):boolean;
begin with fig^ do
	 begin
		colineairesETmemesensAPP:=false;
		if colineairesAPP(fig,X1,Y1,Z1,X2,Y2,Z2) then
		begin
			if ((abs(X1)<Ecart*0.01)and(Y1*Y2>0))or((abs(X1)>=Ecart*0.01)and(X1*X2>0))then
			colineairesETmemesensAPP:=true;
		end;
end;
end;
{-------------------------------------------------}
function ProdScalNulDT(fig:PfigureGeospace;X1,Y1,Z1,X2,Y2,Z2:real):boolean;
var err:real;
begin
if ecart=0 then err:=1E-4 else err:=Ecart*0.01;
ProdScalNulDT:=abs(X1*X2+Y2*Y1+Z1*Z2)<err;
end;
{-----------------------------------------------------------------}
function PointsConfondusDT(fig:PfigureGeospace;n1,n2:byte):boolean;
var err:real;
begin with fig^do
	begin
  if ecart=0 then err:=1E-4 else err:=Ecart/CoefReelsPixels;
		pointsConfondusDT:=normeN(n1,n2)<Err;
  {info(chaine(CoefReelsPixels),'UXECR?');}
	end;
end;
{------------------------------------------------------------}
function pointSurDroiteDT(fig:PfigureGeospace;n1,n2,n3:byte):boolean;
{n1 est un point ; n2 est une droite OU n2 n3 sont deux points}
var XV,YV,ZV,err:real;nonValable:boolean;
begin with fig^ do begin
if OC[n1].HS or OC[n2].HS or OC[n3].HS then begin pointSurDroiteDT:=false;exit;end;
VecteurU(n2,n3,XV,YV,ZV,NonValable);
if ecart=0 then err:=1E-4 else err:=Ecart/CoefReelsPixels;
pointSurDroiteDT:=not nonValable and
	(distPtDrPV3D(CR1(n1)-CR1(n2),CR2(n1)-CR2(n2),CR3(n1)-CR3(n2),XV,YV,ZV)<err);end;end;
{pour les tests approximatifs sur valeurs}
{-----------------------------------------------------------------}
function pointSurDemiDroite(fig:PfigureGeospace;n1,n2,n3:byte):boolean;
{n1 est un point ; n2 est une demi-droite OU n2 n3 sont deux points}
var XV1,YV1,ZV1,XV2,YV2,ZV2:real;nonValable1,NonValable2:boolean;
begin with fig^ do begin
if OC[n1].HS or OC[n2].HS or OC[n3].HS then begin pointSurDemiDroite:=false;exit;end;
VecteurU(n2,n3,XV1,YV1,ZV1,NonValable1);VecteurU(n2,n1,XV2,YV2,ZV2,NonValable2);
if Ecart=0 then pointSurDemiDroite:=(NonValable2)OR(not nonValable1 and
	(distPtDrPV3D(CR1(n1)-CR1(n2),CR2(n1)-CR2(n2),CR3(n1)-CR3(n2),XV1,YV1,ZV1)<1E-6)and
	colineairesETmemesens(XV1,YV1,ZV1,XV2,YV2,ZV2))else
	 pointSurDemiDroite:=(NonValable2)OR(not nonValable1 and
	(distPtDrPV3D(CR1(n1)-CR1(n2),CR2(n1)-CR2(n2),CR3(n1)-CR3(n2),XV1,YV1,ZV1)<Ecart/CoefReelsPixels)and
	colineairesETmemesensAPP(fig,XV1,YV1,ZV1,XV2,YV2,ZV2));
end;end;
{-----------------------------------------------------------------}
function pointSurSegment(fig:PfigureGeospace;n1,n2,n3:byte):boolean;
{n1 est un point ; n2 n3 sont deux points}
var XV1,YV1,ZV1,XV2,YV2,ZV2,XV3,YV3,ZV3:real;nonValable1,NonValable2,NonValable3:boolean;
begin with fig^ do begin
if OC[n1].HS or OC[n2].HS or OC[n3].HS then begin pointSurSegment:=false;exit;end;
VecteurU(n2,n3,XV1,YV1,ZV1,NonValable1);VecteurU(n2,n1,XV2,YV2,ZV2,NonValable2);
VecteurU(n1,n3,XV3,YV3,ZV3,NonValable3);
if Ecart=0 then pointSurSegment:=(NonValable3)OR(NonValable2)OR(not nonValable1 and
	(distPtDrPV3D(CR1(n1)-CR1(n2),CR2(n1)-CR2(n2),CR3(n1)-CR3(n2),XV1,YV1,ZV1)<1E-6)and
	colineairesETmemesens(XV3,YV3,ZV3,XV2,YV2,ZV2))else
	 pointSurSegment:=(NonValable3)OR(NonValable2)OR(not nonValable1 and
	(distPtDrPV3D(CR1(n1)-CR1(n2),CR2(n1)-CR2(n2),CR3(n1)-CR3(n2),XV1,YV1,ZV1)<Ecart/CoefReelsPixels)and
	colineairesETmemesensAPP(fig,XV3,YV3,ZV3,XV2,YV2,ZV2));
end;end;
{---------------------------------------------------------------}
procedure ImagePparT(fig:PfigureGeospace;nP,nT:byte;var X,Y,Z:real);
begin with fig^ do begin
	X:=CR2(nT)*CR1(nP)+CR3(nT)*CR2(nP)+CR4(nT)*CR3(nP)+CR1(nT);
	Y:=CR6(nT)*CR1(nP)+CR7(nT)*CR2(nP)+CR8(nT)*CR3(nP)+CR5(nT);
 Z:=CR10(nT)*CR1(nP)+CR11(nT)*CR2(nP)+CR12(nT)*CR3(nP)+CR9(nT);
end;end;
{-------------------------------------------}
function TroisCoefEgaux(A1,A2,A3,C1,C2,C3:real;err:real):boolean;
var bool1,bool2,bool3:boolean;
begin
 bool1:=(abs(A1-C1)<err);
 bool2:=(abs(A2-C2)<err);
 bool3:=(abs(A3-C3)<err);
 TroisCoefEgaux:=(bool1)and bool2 and bool3;
end;
{-------------------------------------------}
function QuatreCoefEgaux(A1,A2,A3,A4,C1,C2,C3,C4:real;err:real):boolean;
var bool1,bool2,bool3,bool4:boolean;
begin
 bool1:=(abs(A1-C1)<err);
 bool2:=(abs(A2-C2)<err);
 bool3:=(abs(A3-C3)<err);
 bool4:=(abs(A4-C4)<err);
 QuatreCoefEgaux:=bool1 and bool2 and bool3 and bool4;
end;
{-------------------------------------------}
function SeptCoefEgaux(A1,A2,A3,A4,A5,A6,A7,C1,C2,C3,C4,C5,C6,C7:real;err:real):boolean;
var bool1,bool2,bool3,bool4,bool5,bool6,bool7:boolean;
begin
 bool1:=(abs(A1-C1)<err);
 bool2:=(abs(A2-C2)<err);
 bool3:=(abs(A3-C3)<err);
 bool4:=(abs(A4-C4)<err);
 bool5:=(abs(A5-C5)<err);
 bool6:=(abs(A6-C6)<err);
 bool7:=(abs(A7-C7)<err);
 SeptCoefEgaux:=bool1 and bool2 and bool3 and bool4
	and bool5 and bool6 and bool7;
end;
 {-------------------------------------------}
function HuitCoefEgaux(A1,A2,A3,A4,A5,A6,A7,A8,C1,C2,C3,C4,C5,C6,C7,C8:real;err:real):boolean;
var bool1,bool2,bool3,bool4,bool5,bool6,bool7,bool8:boolean;
begin
 bool1:=(abs(A1-C1)<err);
 bool2:=(abs(A2-C2)<err);
 bool3:=(abs(A3-C3)<err);
 bool4:=(abs(A4-C4)<err);
 bool5:=(abs(A5-C5)<err);
 bool6:=(abs(A6-C6)<err);
 bool7:=(abs(A7-C7)<err);
 bool8:=(abs(A8-C8)<err);
 HuitCoefEgaux:=bool1 and bool2 and bool3 and bool4
	and bool5 and bool6 and bool7 and bool8;
end;

{-------------------------------------------}
function CREgaux(fig:PfigureGeospace;num1,num2:byte;NombreDeCR:byte;err:real):boolean;
var
    A,C:array[1..12] of real;
    bool:array[1..12] of boolean;
    i:byte;
begin
 with fig^ do
	begin
  For i:=1 to 12 do bool[i]:=true;
  For i:=1 to NombreDeCR do
  begin
   A[i]:=CR[OC[num1].nucr+i-1];
   C[i]:=CR[OC[num2].nucr+i-1];
   bool[i]:=(abs(A[i]-C[i])<err);
  end;
	 CRegaux:=bool[1] and bool[2] and bool[3] and bool[4] and bool[5] and bool[6] and
		bool[7] and bool[8] and bool[9] and bool[10] and bool[11] and bool[12];
 end;
end;
{-----------------------------------------------------------------}
function pointDansPlanEqDT(u,v,w,t,x,y,z:real):boolean;
var err:real;
begin
if ecart=0 then err:=1E-6 else err:=Ecart*0.01;
 pointDansPlanEqDT:=abs(u*x+v*y+w*z+t)<err;
end;
{-----------------------------------------------------------------}
{---------------------------------------}
{Les HS}
{-----------------------------------------------------------------}
procedure LesHs1Don(MesHs:TBooleen;NombreObjets:byte;
											var PremierPasHS,DernierPasHS,placeDuPremierHS:byte;var tous,aucun:boolean);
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
procedure LesHS2Don(fig:PfigureGeospace;MesDonnees:TDonn;NombreObjets:byte;var MesHS:TBooleen;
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
						VecteurU(MesDonnees[i],MesDonnees[i+1],X1,Y1,Z1,nul);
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
procedure LesHS3Don(fig:PfigureGeospace;MesDonnees:TDonn;NombreObjets:byte;var MesHS:TBooleen;
											var PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;var tous,aucun:boolean);
var Hs,nul:boolean;
				i,j,k:byte;
    X1,Y1,Z1:real;
begin
with fig^do begin
Tous:=false;Aucun:=true;PremierPasHS:=1;PlaceDuPremierHS:=0;
nul:=false;DernierPasHS:=Round(NombreObjets/3);
		For i:=1 to ND do MesHs[i]:=false;
		i:=1;
		 repeat
			j:=round(1+(i-1)/3);
			if OC[MesDonnees[i]].HS then
				begin
					MesHS[j]:=true;
				end  else
				if MesDonnees[i+1]<>0 then
				 begin{**}
					if OC[MesDonnees[i+1]].HS then
					 begin mesHS[j]:=true;end
      else begin
     if OC[MesDonnees[i+2]].HS then
					 begin mesHS[j]:=true;end
					 else begin
      	if pointsAlignes(fig,MesDonnees[i],MesDonnees[i+1],MesDonnees[i+2])
						then mesHS[j]:=true;end;
      end;
				 end;{**}
				 i:=i+3;
		 until (i> NombreObjets-2);
		 Hs:=true;k:=0;
		For j:=1 to round(NombreObjets/3) do begin
  if MesHS[j] and (k=0) then begin PlaceDuPremierHS:=j;k:=1;end;
		if not MesHS[j] then begin hs:=false;DernierPasHS:=j;end;
  end;
  For j:=round(NombreObjets/3) downTo 1 do if not MesHS[j] then PremierPasHS:=j;
		If (Hs)  {elles sont toutes HS }then
			begin
			Tous:=true;Aucun:=false;
				exit;
			end else {ils ne sont pas tous HS}
			begin
				hs:=false;
				For j:=1 to round(NombreObjets/3) do if MesHS[j] then begin hs:=true;end;
			end;
  if Hs then Aucun:=false;
end;
end;
{-----------------------------------------------------------------}
{Pour GPTest}
{-----------------------------------------------------------------}
{les points}
{---------------------------------------------------------------}
procedure PointsSurDroiteQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var n1,n2,i:byte;
		XV,YV,ZV:real;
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
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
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
  VecteurU(n1,n2,XV,YV,ZV,HS);
  if (HS)or(OC[mesDonnees[i-1]].HS) or((MesDonnees[i]<>0)and(OC[MesDonnees[i]].HS))
  then
  begin
				Testreussi:=true;ObjetsHS:=true;exit;
			end;
{affectation de testReussi}
i:=PremierPasHS;
repeat
if (Not Meshs[i]) then testReussi:=PointSurDroiteDT(fig,MesDonnees[i],n1,n2);
inc(i);
until(i>DernierpasHS) or (Not testReussi);
if jamais then testReussi:=not testReussi;
end;end;
{-----------------------------------------------------------------}
procedure PointsSurDemiDroiteQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var n1,n2,i:byte;
		XV,YV,ZV:real;
  MesHs:TBooleen;
		Hs:boolean;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[mesDonnees[i]].HS;
{contrôle des points HS}
NombreObjets:=NombreDeDonnees-2;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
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
  VecteurU(n1,n2,XV,YV,ZV,HS);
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
procedure PointsSurSegmentQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var n1,n2,i:byte;
		XV,YV,ZV:real;
  MesHs:TBooleen;
		Hs:boolean;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des points HS}
NombreObjets:=NombreDeDonnees-2;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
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
  VecteurU(n1,n2,XV,YV,ZV,HS);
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
procedure PointsSurSphereQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
						var TestReussi,ObjetsHS:boolean);
var i,n1,n2:byte;
		err,R:real;
		bool,HS:boolean;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des points HS}
NombreObjets:=NombreDeDonnees-1;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
if tous then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  ObjetsHS:=true;Testreussi:=true;{en attendant la suite}
 end;
  {repérage de la sphère HS}
  i:=nombreDeDonnees;
  if (MesHS[i])
  then
  begin
				Testreussi:=true;ObjetsHS:=true;exit;
			end;
{affectation de testReussi}
	 i:=PremierPashS;n1:=MesDonnees[NombreDeDonnees];
	 R:=CR4(n1);
	while i<=NombreDeDonnees-1 do
		begin
   if Not MesHS[i] then
   BEGIN
			n2:=MesDonnees[i];
			If (Ecart<>0) then err:=Ecart/(CoefReelsPixels) else err:=1E-4;
			bool:=(abs(normeN(n1,n2)-R)<err);
					if bool then
					begin
						TestReussi:=true;inc(i);
					end
					else
					begin
						TestReussi:=false;exit;
					end;
   END else inc(i);
		end;{while}
end;{fig}
end;
{---------------------------------------}
procedure PointsSurCercleQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var i,n1,n2:byte; {A corriger}
		err,R,C1,C2,C4,C5,C6,C3,D1,D2,D3,X,Y,Z:real;
		bool,HS:boolean;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des points HS}
NombreObjets:=NombreDeDonnees-1;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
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
  C1:=CR1(n1);C2:=CR2(n1);C3:=CR3(n1); {le centre O du cercle}
		C4:=CR4(n1);C5:=CR5(n1);C6:=CR6(n1); {un vecteur unitaire normal}
	 R:=CR7(n1);
	while i<=NombreDeDonnees-1 do
		begin
   if Not MesHS[i] then
   BEGIN
			n2:=MesDonnees[i];
   D1:=cr1(n2);D2:=Cr2(n2);D3:=CR3(n2);  {les coordonnées du point M que l'on teste}
			X:=D1-C1;Y:=D2-C2;Z:=D3-C3;  { le vecteur OM}
			If (Ecart<>0) then err:=Ecart/(CoefReelsPixels) else err:=1E-4;
			bool:=(abs(normeN(n1,n2)-R)<err)and (prodscalNulDT(fig,X,Y,Z,C4,C5,C6));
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
procedure PointsSurArcQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var i,n1,n2:byte;
		err,C1,C2,C4,C5,C6,C7,C3,C8,C9,C10,C11,D1,D2,D3,X,Y,Z,N:real;
  X1,Y1,Z1:real;
		bool,HS:boolean;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
  {-----------------------------------}
  function AngleCorrect:boolean;
  var u,v,w,teta:real;
  begin
			unitarise3D(X1,Y1,Z1);unitarise3D(X,Y,Z);
			produitVectoriel(C4,C5,C6,X1,Y1,Z1,u,v,w);
			teta:=arcCos(produitScalaire3D(X1,Y1,Z1,X,Y,Z));
			if produitScalaire3D(u,v,w,X,Y,Z)<0 then teta:=(2*pi-teta);
   if ((C11<=teta)and(teta<=0))or((C11>=teta)and(teta>=0)) then angleCorrect:=true
			else angleCorrect:=false;
  end;
  {------------------------------------}
begin with fig^ do begin
ObjetsHS:=false;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des points HS}
NombreObjets:=NombreDeDonnees-1;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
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
	 C1:=CR1(n1);C2:=CR2(n1);C3:=CR3(n1); {le centre O de l'arc}
		C4:=CR4(n1);C5:=CR5(n1);C6:=CR6(n1); {un vecteur unitaire normal}
		C7:=CR7(n1);   {le rayon}
  C8:=CR8(n1);C9:=CR9(n1);C10:=CR10(n1);{l'origine A}
  C11:=CR11(n1);{l'angle}
	while i<=NombreDeDonnees-1 do
		begin
  if Not MesHS[i] then
  BEGIN
			n2:=MesDonnees[i];D1:=cr1(n2);D2:=Cr2(n2);D3:=CR3(n2);  {les coordonnées du point M que l'on teste}
			X:=D1-C1;Y:=D2-C2;Z:=D3-C3;  { le vecteur OM}
   X1:=C8-C1;Y1:=C9-C2;Z1:=C10-C3;{ le vecteur OA}
			If (Ecart<>0) then err:=Ecart/(CoefReelsPixels)else err:=1E-4;
    bool:=(abs(normeN(n1,n2)-C7)<err)and (prodscalNulDT(fig,X,Y,Z,C4,C5,C6))and
    angleCorrect;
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
procedure PointsAlignesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var n1,n2,i:byte;
		MesHs:TBooleen;
		Hs:boolean;
		XV,YV,ZV,err:real;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des points HS}
NombreObjets:=NombreDeDonnees;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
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
VecteurU(n1,n2,XV,YV,ZV,HS);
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
if (not MESHS[i]) then testReussi:=PointSurDroiteDT(fig,MesDonnees[i],n1,n2);
inc(i);
until (i>DernierpasHS-1) or (Not testReussi);
if jamais then testReussi:=not testReussi;
END;
end;{**}end;end;
{----------------------------------------------}
procedure PointsConfondusQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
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
	 Testreussi:=true;objetsHS:=true;exit;
	end;
if (not Aucun) then
 begin
  ObjetsHS:=true;Testreussi:=true;UnHS:=true;PlaceDuHS:=PlaceDuPremierHS;
	{exit;}{modifié le 24/10/97}
 end;
				{affectation de testReussi}
				if DernierPashS=1 then     {alléger cette procédure quand j'aurai le temps : dernierpasHS ne sert plus à rien}
				begin
				if (not jamais) then begin Testreussi:=true;exit;end

				else begin Testreussi:=true;{false bof! le true est important  cause du nouveau UnHS}
	   exit;end;
				end else
					begin
						n1:=MesDonnees[DernierpasHS];i:=PremierPasHS;
							repeat
								if not MesHS[i] then
								begin
								n2:=MesDonnees[i];
								testReussi:=PointsConfondusDT(fig,n1,n2);end
								else TestReussi:=true;
								inc(i);
							until(i>=DernierpasHS) or (Not testReussi);
							if jamais then
							begin testReussi:=not testReussi;end;
					end;
	end;
  
end;
{----------------------------------------------}
procedure ListesPointsConfondusQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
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
	demiNd:=Round(NombreDeDonnees/2);TestReussi:=true;ObjetsHS:=false;UnHS:=false;PlaceDUHS:=0;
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
procedure MilieuQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var n1,n2,i:byte;
		xm,ym,zm,X,Y,Z,err:real;
begin with fig^ do
begin {contrôle des HS}
ObjetsHS:=false;
For i:=1 to NombreDeDonnees do if OC[MesDonnees[i]].HS then
begin  ObjetsHS:=true;TestReussi:=true;exit;end;
{affectation de testReussi}
n1:=MesDonnees[2];n2:=MesDonnees[3];Milieu(fig,n1,n2,xm,ym,zm);
X:=CR1(MesDonnees[1])-xm;Y:=cr2(MesDonnees[1])-ym;Z:=cr3(MesDonnees[1])-zm;
If (Ecart<>0) then err:=Ecart/CoefReelsPixels else err:=1E-6;
TestReussi:=(Norme3D(X,Y,Z)<err);
If jamais then TestReussi:= not TestReussi;
end;end;
{---------------------------------------}
procedure TransformesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var i,n:byte;
		err,X,Y,Z:real;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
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
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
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
		If (Ecart<>0) then err:=Ecart/CoefReelsPixels else err:=1E-4;
		while i<=n do
		 begin
   if (not MESHS[i])and (not mesHS[i+n])then
    begin
			imagePparT(fig,MesDonnees[i],MesDonnees[NombreDeDonnees],X,Y,Z);
			TestReussi:=(abs(norme3D(X-CR1(MesDonnees[n+i]),Y-CR2(mesDonnees[n+i]),Z-CR3(mesDonnees[n+i])))<err);
			if Testreussi then inc(i) else exit;
    end else inc(i);
		 end;
	end;{with fig^}
end;
{-------------------------------------------}
procedure PointsDansPlanQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					                     Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var n1,n2,n3,i:byte;
		u,v,w,t:real;
  hs,hs1,hs2,hs3:boolean;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des points HS}
NombreObjets:=NombreDeDonnees-3;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
if tous then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  ObjetsHS:=true;Testreussi:=true;{en attendant la suite}
 end;
{repérage du plan HS}
  i:=nombreDeDonnees;
  n1:=MesDonnees[i-2];n2:=MesDonnees[i-1];n3:=MesDonnees[i];HS:=false;
  hs1:=false;hs2:=false;hs3:=false;
  hs1:=OC[n1].hs;hs2:=(n2<>0)and(OC[n2].HS);hs3:=(n2<>0)and(n3<>0)and(OC[n3].HS);
  equaplanN(n1,n2,n3,u,v,w,t,HS); {vient de GEType}
  if (HS)or(hs1)or(hs2)or(Hs3)
  then
  begin
				Testreussi:=true;ObjetsHS:=true;exit;
			end;
{affectation de testReussi}
i:=PremierPasHS;
repeat
if (Not Meshs[i]) then
testReussi:=PointDansPlanEqDT(u,v,w,t,CR1(MesDonnees[i]),
CR2(MesDonnees[i]),CR3(MesDonnees[i])) else TestReussi:=true;
inc(i);
until(i>DernierpasHS) or (Not testReussi);
if jamais then testReussi:=not testReussi;
end;end;
{---------------------------------------}
{les droites}
{---------------------------------------------------------------}
procedure DroitesParallelesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var i,n1,n2:byte;
    nul:boolean;
    X1,Y1,Z1,X2,Y2,Z2:real;
    PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
  MesHs:Tbooleen;
begin with fig^ do
begin{contrôle des HS}nul:=false;
 NombreObjets:=NombreDeDonnees;ObjetsHS:=false;
 LesHS2Don(fig,MesDonnees,NombreObjets,MesHS,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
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
				else begin Testreussi:=true{false bof!info('Une seule droite','Cas douteux')};exit;end;
				end else
				begin
     i:=Dernierpashs;
     n1:=MesDonnees[2*i-1];n2:=MesDonnees[2*i];
     VecteurU(n1,n2,X2,Y2,Z2,nul);
					i:=PremierPasHS;
      repeat
      if (Not MesHS[i]) then
       begin
	      VecteurU(MesDonnees[2*i-1],MesDonnees[2*i],X1,Y1,Z1,nul);
	      if (Ecart=0) then testReussi:=Colineaires3D(X1,Y1,Z1,X2,Y2,Z2)else
	      testReussi:=ColineairesAPP(fig,X1,Y1,Z1,X2,Y2,Z2);
       end else Testreussi:=true;
	       i:=i+1;
      until (i>=DernierpasHS) or (Not testReussi);
      if jamais then testReussi:=not testReussi;
    end;
end;end;
{---------------------------------------}
procedure DroitesPerpendiculairesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					Jamais:boolean;var TestReussi,ObjetsHS:boolean);
var i,n1,n2:byte;
		nul:boolean;
		X1,Y1,Z1,X2,Y2,Z2:real;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
  MesHs:Tbooleen;
begin with fig^ do
begin{contrôle des HS}nul:=false;
 NombreObjets:=NombreDeDonnees;ObjetsHS:=false;
 LesHS2Don(fig,MesDonnees,NombreObjets,MesHS,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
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
				else begin Testreussi:=true{false bof!info('La droite de référence est HS.','Cas douteux')};exit;end;
				end else
				begin
     i:=Dernierpashs;
     n1:=MesDonnees[2*i-1];n2:=MesDonnees[2*i];
     VecteurU(n1,n2,X2,Y2,Z2,nul);
					i:=PremierPasHS;
      repeat
      if (Not MesHS[i]) then
       begin
	      VecteurU(MesDonnees[2*i-1],MesDonnees[2*i],X1,Y1,Z1,nul);
	     testReussi:=ProdScalNulDT(fig,X1,Y1,Z1,X2,Y2,Z2);
       end else Testreussi:=true;
	       i:=i+1;
      until (i>=DernierpasHS) or (Not testReussi);
      if jamais then testReussi:=not testReussi;
    end;
end;end;
{---------------------------------------}
procedure DroitesConfonduesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i,n1,n2,j:byte;
		nul:boolean;
		X1,Y1,Z1,X2,Y2,Z2:real;
		MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do
	begin{contrôle des HS}
 nul:=false;
 NombreObjets:=NombreDeDonnees;ObjetsHS:=false;UnHS:=false;PlaceDUHS:=0;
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

				VecteurU(n1,n2,X2,Y2,Z2,nul);
				j:=PremierPasHS;
				repeat
					if  Not MesHS[j] then
					begin
					VecteurU(MesDonnees[2*j-1],MesDonnees[2*j],X1,Y1,Z1,nul);
					If (ecart=0) then
					testReussi:=(Colineaires3D(X1,Y1,Z1,X2,Y2,Z2) and PointSurDroiteDT(fig,MesDonnees[2*j-1],n1,n2))
						else
					testReussi:=(ColineairesAPP(fig,X1,Y1,Z1,X2,Y2,Z2)and PointSurDroiteDT(fig,MesDonnees[2*j-1],n1,n2));
					end else testReussi:=true;
						j:=j+1;
				until (j>=DernierPasHs)or (Not TestReussi);
	end;
end;
{------------------------------------------------------------}
procedure DemiDroitesConfonduesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i,n1,n2,j:byte;
		nul:boolean;
		X1,Y1,Z1,X2,Y2,Z2:real;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
  MesHs:Tbooleen;
begin with fig^ do
	begin{contrôle des HS}nul:=false;
 NombreObjets:=NombreDeDonnees;ObjetsHS:=false;UnHS:=false;PLaceDuHS:=0;
 LesHS2Don(fig,MesDonnees,NombreObjets,MesHS,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
		If (Tous)  {elles sont toutes HS}then
			begin
				Testreussi:=false;ObjetsHS:=true;exit;
				exit;
			end else {ils ne sont pas tous HS}
   if (not aucun) then
			begin
    Testreussi:=false;ObjetsHS:=true;
				UnHS:=true;PlaceDuHS:=PlaceDUPremierHS;{exit;}
			end;
{affectation de testReussi si pas de HS}
i:=DernierPasHS;
n1:=MesDonnees[2*i-1];n2:=MesDonnees[2*i];
VecteurU(n1,n2,X2,Y2,Z2,nul);
i:=PremierPasHs;
repeat
if (not MESHS[i]) then
begin
	 VecteurU(MesDonnees[2*i-1],MesDonnees[2*i],X1,Y1,Z1,nul);
	 If (Ecart=0) then
	 testReussi:=ColineairesETmemesens(X1,Y1,Z1,X2,Y2,Z2) and PointsConfondusDT(fig,MesDonnees[2*i-1],n1)
   else
	 testReussi:=ColineairesETmemesensAPP(fig,X1,Y1,Z1,X2,Y2,Z2) and PointsConfondusDT(fig,MesDonnees[2*i-1],n1);
end else Testreussi:=true;
	 i:=i+1;
until (i>=DernierpashS)or (Not TestReussi);

	end;
end;
{------------------------------------------------------------}
procedure SegmentsConfondusQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i,n1,n2,j,k:byte;
		nul:boolean;
		X1,Y1,Z1,X2,Y2,Z2:real;
MesHs:TBooleen;
		Tous,Aucun:boolean;
  DernierpasHS,PremierPasHS,PlaceDuPremierHS:byte;
begin with fig^ do
	begin{contrôle des HS}
{infonubox(NombreDeDonnees,'');infonubox(n2,'n2'); }
 ObjetsHS:=false;UnHS:=false;PlaceDuHS:=0;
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
    end;
  For j:=round(NombreDeDonnees/2) downTo 1 do if not MesHS[j] then PremierPasHS:=j;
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
	 testReussi:=segmentsConfondus(fig,n1,n2,MesDonnees[2*i-1],MesDonnees[2*i],Ecart/CoefReelsPixels);
  end;

end else Testreussi:=true;
	 i:=i+1;
until (i>=DernierpashS)or (Not TestReussi);
	end;
end;
{------------------------------------------}
procedure DroitesDansPlanQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var i,n1,n2,n3,j:byte;
		nul,hs,hs1,hs2,hs3:boolean;
		X1,Y1,Z1,X2,Y2,Z2,u,v,w,t:real;
		MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do
	begin{contrôle des HS}
 nul:=false;
 NombreObjets:=NombreDeDonnees-3;ObjetsHS:=false;
 LesHS2Don(fig,MesDonnees,NombreObjets,MesHS,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
		If (Tous)  {elles sont toutes HS}then
			begin
				Testreussi:=true;ObjetsHS:=true;
				exit;
			end else {ils ne sont pas tous HS}
   if (not aucun) then
			begin
    Testreussi:=true;ObjetsHS:=true;
			end;
			{affectation de testReussi si pas tous hs}
			{repérage du plan HS}
  i:=nombreDeDonnees;
  n1:=MesDonnees[i-2];n2:=MesDonnees[i-1];n3:=MesDonnees[i];HS:=false;
  hs1:=false;hs2:=false;hs3:=false;
  hs1:=OC[n1].hs;hs2:=(n2<>0)and(OC[n2].HS);hs3:=(n2<>0)and(n3<>0)and(OC[n3].HS);
  equaplanN(n1,n2,n3,u,v,w,t,HS);
  if (HS)or(hs1)or(hs2)or(Hs3)
  then
  begin
				Testreussi:=true;ObjetsHS:=true;exit;
			end;
{affectation de testReussi}
i:=PremierPasHS;
repeat
if (Not Meshs[i]) then
begin
VecteurU(MesDonnees[i],MesDonnees[i+1],X1,Y1,Z1,nul);
testReussi:=PointDansPlanEqDT(u,v,w,t,CR1(MesDonnees[i]),
CR2(MesDonnees[i]),CR3(MesDonnees[i]))and
prodscalnulDT(fig,u,v,w,X1,Y1,Z1);
inc(i); end;
until(i>DernierpasHS) or (Not testReussi);

end;end;
{------------------------------------------}
procedure DroitesParallelesAPlanQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var i,n1,n2,n3,j:byte;
		nul,hs,hs1,hs2,hs3:boolean;
		X1,Y1,Z1,X2,Y2,Z2,u,v,w,t:real;
		MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do
	begin{contrôle des HS}
 nul:=false;
 NombreObjets:=NombreDeDonnees-3;ObjetsHS:=false;
 LesHS2Don(fig,MesDonnees,NombreObjets,MesHS,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
		If (Tous)  {elles sont toutes HS}then
			begin
				Testreussi:=true;ObjetsHS:=true;
				exit;
			end else {ils ne sont pas tous HS}
   if (not aucun) then
			begin
    Testreussi:=true;ObjetsHS:=true;
			end;
			{affectation de testReussi si pas tous hs}
			{repérage du plan HS}
  i:=nombreDeDonnees;
  n1:=MesDonnees[i-2];n2:=MesDonnees[i-1];n3:=MesDonnees[i];HS:=false;
  hs1:=false;hs2:=false;hs3:=false;
  hs1:=OC[n1].hs;hs2:=(n2<>0)and(OC[n2].HS);hs3:=(n2<>0)and(n3<>0)and(OC[n3].HS);
  equaplanN(n1,n2,n3,u,v,w,t,HS);
  if (HS)or(hs1)or(hs2)or(Hs3)
  then
  begin
				Testreussi:=true;ObjetsHS:=true;exit;
			end;
{affectation de testReussi}
i:=PremierPasHS;
repeat
if (Not Meshs[i]) then
begin
VecteurU(MesDonnees[i],MesDonnees[i+1],X1,Y1,Z1,nul);
testReussi:=prodscalnulDT(fig,u,v,w,X1,Y1,Z1);
inc(i); end;
until(i>DernierpasHS) or (Not testReussi);

end;end;
{------------------------------------------}
procedure DroitesPerpendiculairesAPlanQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var i,n1,n2,n3,j:byte;
		nul,hs,hs1,hs2,hs3:boolean;
		X1,Y1,Z1,X2,Y2,Z2,u,v,w,t:real;
		MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do
	begin{contrôle des HS}
 nul:=false;
 NombreObjets:=NombreDeDonnees-3;ObjetsHS:=false;
 LesHS2Don(fig,MesDonnees,NombreObjets,MesHS,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
		If (Tous)  {elles sont toutes HS}then
			begin
				Testreussi:=true;ObjetsHS:=true;
				exit;
			end else {ils ne sont pas tous HS}
   if (not aucun) then
			begin
    Testreussi:=true;ObjetsHS:=true;
			end;
			{affectation de testReussi si pas tous hs}
			{repérage du plan HS}
  i:=nombreDeDonnees;
  n1:=MesDonnees[i-2];n2:=MesDonnees[i-1];n3:=MesDonnees[i];HS:=false;
  hs1:=false;hs2:=false;hs3:=false;
  hs1:=OC[n1].hs;hs2:=(n2<>0)and(OC[n2].HS);hs3:=(n2<>0)and(n3<>0)and(OC[n3].HS);
  equaplanN(n1,n2,n3,u,v,w,t,HS);
  if (HS)or(hs1)or(hs2)or(Hs3)
  then
  begin
				Testreussi:=true;ObjetsHS:=true;exit;
			end;
{affectation de testReussi}
i:=PremierPasHS;
repeat
if (Not Meshs[i]) then
begin
VecteurU(MesDonnees[i],MesDonnees[i+1],X1,Y1,Z1,nul);
if (Ecart=0) then testReussi:=Colineaires3D(X1,Y1,Z1,u,v,w)else
	      testReussi:=ColineairesAPP(fig,X1,Y1,Z1,u,v,w);
       end else Testreussi:=true;
	       i:=i+1;
      until (i>=DernierpasHS) or (Not testReussi);

end;end;
{------------------------------------------}
procedure DroitesCoplanairesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var i,n1,n2,n3:byte;
    nul:boolean;
    X1,Y1,Z1,X2,Y2,Z2,X0,Y0,Z0,err,u,v,w:real;
    PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
  MesHs:Tbooleen;
begin with fig^ do
begin{contrôle des HS}nul:=false;
 NombreObjets:=NombreDeDonnees;ObjetsHS:=false;
 LesHS2Don(fig,MesDonnees,NombreObjets,MesHS,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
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
		Testreussi:=true;exit;
				end else
    begin
     i:=Dernierpashs;
     n1:=MesDonnees[2*i-1];n2:=MesDonnees[2*i];
     VecteurU(n1,n2,X2,Y2,Z2,nul);
					i:=PremierPasHS;
      repeat
      if (Not MesHS[i]) then
       begin
       n3:=MesDonnees[2*i-1];
	      VecteurU(MesDonnees[2*i-1],MesDonnees[2*i],X1,Y1,Z1,nul);
	      VecteurN(n1,n3,X0,Y0,Z0);ProduitVectoriel(X1,Y1,Z1,X2,Y2,Z2,u,v,w);
       if ecart=0 then err:=1E-8 else err:=ecart*0.01;
	      testReussi:=abs(produitscalaire3D(x0,Y0,Z0,u,v,w))<err;
       end else Testreussi:=true;
       i:=i+1;
      until (i>=DernierpasHS) or (Not testReussi);
    end;
end;end;
{-------------}
{les plans}
{------------------------------------------}
procedure PlansConfondusQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i,n1,n2,n3,n4,n5,n6,j:byte;
				a,b,c,d,aRef,bRef,cRef,dRef,err:real;
		nul:boolean;
		MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHs:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do
	begin{contrôle des HS}
 nul:=false;
 NombreObjets:=NombreDeDonnees;ObjetsHS:=false;UnHS:=false;PlaceDuHS:=0;
 LesHS3Don(fig,MesDonnees,NombreObjets,MesHS,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
		If (Tous) {tous HS sauf peut-être un}then
			begin
				Testreussi:=true;ObjetsHS:=true;
				exit;
			end else {ils ne sont pas tous HS}
   if (not aucun) then
			begin
    Testreussi:=true;ObjetsHS:=true;
    UnHS:=true;PlaceDuHS:=PlaceDUPremierHS;{exit;}
			end;
			{affectation de testReussi si pas tous hs}
			j:=DernierPasHS;
			n1:=MesDonnees[3*j-2];n2:=MesDonnees[3*j-1];n3:=MesDonnees[3*j];
				EquaplanN(n1,n2,n3,aRef,bRef,cRef,dRef,nul);
				j:=PremierPasHS;
				repeat
					if  Not MesHS[j] then
					begin
					n4:=MesDonnees[3*j-2];n5:=MesDonnees[3*j-1];n6:=MesDonnees[3*j];
				EquaplanN(n4,n5,n6,a,b,c,d,nul);
					If (ecart=0) then  err:=1E-4 else err:=Ecart*0.01;
					testReussi:=(QuatreCoefEgaux(aRef,bRef,cRef,dRef,a,b,c,d,err))
					or(QuatreCoefEgaux(aRef,bRef,cRef,dRef,-a,-b,-c,-d,err));
     end;
						j:=j+1;
				until (j>=DernierPasHs)or (Not TestReussi);
	end;
end;
{------------------------------------------------------}
procedure PlansParallelesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var i,n1,n2,n3,n4,n5,n6,j:byte;
				a,b,c,d,aRef,bRef,cRef,dRef,err:real;
		nul:boolean;
		MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do
	begin{contrôle des HS}
 nul:=false;
 NombreObjets:=NombreDeDonnees;ObjetsHS:=false;
 LesHS3Don(fig,MesDonnees,NombreObjets,MesHS,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
		If (Tous) or (DernierPasHS=1) {tous HS sauf peut-être un}then
			begin
				Testreussi:=true;ObjetsHS:=true;
				exit;
			end else {ils ne sont pas tous HS}
   if (not aucun) then
			begin
    Testreussi:=true;ObjetsHS:=true;
			end;
			{affectation de testReussi si pas tous hs}
			j:=DernierPasHS;
			n1:=MesDonnees[3*j-2];n2:=MesDonnees[3*j-1];n3:=MesDonnees[3*j];
				EquaplanN(n1,n2,n3,aRef,bRef,cRef,dRef,nul);
				j:=PremierPasHS;
				repeat
					if  Not MesHS[j] then
					begin
					n4:=MesDonnees[3*j-2];n5:=MesDonnees[3*j-1];n6:=MesDonnees[3*j];
				EquaplanN(n4,n5,n6,a,b,c,d,nul);
					If (ecart=0) then  err:=1E-4 else err:=Ecart*0.01;
					testReussi:=(QuatreCoefEgaux(aRef,bRef,cRef,dRef,a,b,c,dRef,err))
					or(QuatreCoefEgaux(aRef,bRef,cRef,dRef,-a,-b,-c,dRef,err));
     end;
						j:=j+1;
				until (j>=DernierPasHs)or (Not TestReussi);
	end;
end;
{--------------------------------------}
{Les polygones}
{-----------------------------------------}
procedure DeuxPolygonesConvexesEgauxQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
type PVarLoc=^TvarLoc;
		TVarLoc=record
   poly1,poly2:PPolyedreConvexe;
   n1,n2,NbSom,Numerotrouve:byte;
   a2,b2,c2,d2,a1,b1,c1,d1,err:real;
   hs1,hs2,memesens,suite:boolean;
			end;
var VarLoc:PVarLoc;
		i:byte;
  j:byte;
  {---------------------------------}
  function SommetsEgaux(s1,s2:byte):boolean;
  begin
   With Varloc^do
   	begin
   a1:=Poly1^.Sommet[Poly1^.face[1].NumSom[s1]].X;
			b1:=Poly1^.Sommet[Poly1^.face[1].NumSom[s1]].Y;
		 c1:=Poly1^.Sommet[Poly1^.face[1].NumSom[s1]].Z;
   a2:=Poly2^.Sommet[Poly2^.face[1].NumSom[s2]].X;
			b2:=Poly2^.Sommet[Poly2^.face[1].NumSom[s2]].Y;
		 c2:=Poly2^.Sommet[Poly2^.face[1].NumSom[s2]].Z;
   SommetsEgaux:=(abs(a1-a2)<err) and (abs(b1-b2)<err) and (abs(c1-c2)<err);
    end;{varloc}
  end;
  {-----------------------------------}
begin
	New(VarLoc);
	With VarLoc^do
		begin
  ObjetsHS:=false;PlaceduHS:=0;UnHS:=false;
  n1:=MesDonnees[1];n2:=MesDonnees[2];
		 with fig^ do
		  begin
     with OC[n1],PblocConvexe(blocConvexe)^ do
      begin
					  poly1:=PpolyedreConvexe(convexe[nuCvx]);hs1:=HS;
      end;
     with OC[n2],PblocConvexe(blocConvexe)^ do
      begin
 					 poly2:=PpolyedreConvexe(convexe[nuCvx]);hs2:=HS;
      end;
     {traitement des hS}
     if (HS1 and HS2) then begin testreussi:=true;ObjetsHS:=true;
					dispose(VarLoc);exit;end;
     if (HS1 or HS2) then begin testreussi:=true;ObjetsHS:=true;UnHS:=true;
     if HS1 then placeDuhS:=1 else PlaceDUHS:=2;
					dispose(VarLoc);exit;end;
     {le test}
      {nombre de sommets}
     if poly1^.NbSommets<>poly2^.NbSommets then
      begin
       Testreussi:=false;
							dispose(VarLoc);exit;
      end;
      {définition de l'erreur acceptée pour tous les tests qui suivent}
    if ecart=0 then err:=1E-4 else err:=Ecart/CoefReelsPixels;
      {les plans des polygones}
     NbSom:=poly1^.NBSommets;
     a1:=Poly1^.face[1].a;b1:=Poly1^.face[1].b;
     c1:=Poly1^.face[1].c;d1:=Poly1^.face[1].d;
     a2:=Poly2^.face[1].a;b2:=Poly2^.face[1].b;
     c2:=Poly2^.face[1].c;d2:=Poly2^.face[1].d;
     suite:=false;
if (QuatreCoefEgaux(a1,b1,c1,d1,a2,b2,c2,d2,err))
					or (QuatreCoefEgaux(a1,b1,c1,d1,-a2,-b2,-c2,-d2,err))then
						suite:=true;
					if not suite then
					 begin
       Testreussi:=false;
							dispose(VarLoc);exit;
						end;
      {les sommets}
      TestReussi:=true;
     For j:=1 to NbSom do
      begin
     NumeroTrouve:=0;i:=1;
     repeat
       if SommetsEgaux(j,i) then NumeroTrouve:=i;
       inc(i);
     until (Numerotrouve<>0)or(i>NbSom);
     if (Numerotrouve=0) then
					 begin
       Testreussi:=false;
							dispose(VarLoc);exit;
						end;
     end;

	   end; {fig}
 end;{VarLoc}
	dispose(VarLoc);
  
end;
{-----------------------------------------}
procedure DeuxPolygonesConvexesInclusQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
type PVarLoc=^TvarLoc;
		TVarLoc=record
   poly1,poly2,poly:PPolyedreConvexe;
   n1,n2,NbSom1,NbSom2,Numerotrouve:byte;
   a2,b2,c2,d2,a1,b1,c1,d1,err:real;
   hs1,hs2,memesens,suite:boolean;
			end;
var VarLoc:PVarLoc;
		i:byte;
  j:byte;
  {---------------------------------}
  function SommetsEgaux(s1,s2:byte):boolean;
  begin
   With Varloc^do
   	begin
   a1:=Poly1^.Sommet[Poly1^.face[1].NumSom[s1]].X;
			b1:=Poly1^.Sommet[Poly1^.face[1].NumSom[s1]].Y;
		 c1:=Poly1^.Sommet[Poly1^.face[1].NumSom[s1]].Z;
   a2:=Poly2^.Sommet[Poly2^.face[1].NumSom[s2]].X;
			b2:=Poly2^.Sommet[Poly2^.face[1].NumSom[s2]].Y;
		 c2:=Poly2^.Sommet[Poly2^.face[1].NumSom[s2]].Z;
   SommetsEgaux:=(abs(a1-a2)<err) and (abs(b1-b2)<err) and (abs(c1-c2)<err);
    end;{varloc}
  end;
  {-----------------------------------}
begin
	New(VarLoc);
	With VarLoc^do
		begin
  ObjetsHS:=false;
  n1:=MesDonnees[1];n2:=MesDonnees[2];
		 with fig^ do
		  begin
     with OC[n1],PblocConvexe(blocConvexe)^ do
      begin
           poly1:=PpolyedreConvexe(convexe[nuCvx]);hs1:=HS;
      end;
     with OC[n2],PblocConvexe(blocConvexe)^ do
      begin
           poly2:=PpolyedreConvexe(convexe[nuCvx]);hs2:=HS;
      end;
     {traitement des hS}
     if (HS1 and HS2) then begin testreussi:=true;ObjetsHS:=true;
        dispose(VarLoc);exit;end;
     if (HS1 or HS2) then begin testreussi:=true;ObjetsHS:=true;
        dispose(VarLoc);exit;end;
     {le test}
      {nombre de sommets}
     if poly1^.NbSommets>poly2^.NbSommets then
      begin
        {ancienne procédure}
       (*poly:=poly1;poly1:=poly2;poly2:=poly;{on met en deuxième celui qui a le plus de sommets}*)
        {nouvelle procédure}
        Testreussi:=false;dispose(VarLoc);exit;
      end;
     NBSom1:=poly1^.NbSommets;NBSom2:=poly2^.NbSommets;
      {définition de l'erreur acceptée pour tous les tests qui suivent}
    if ecart=0 then err:=1E-4 else err:=Ecart/CoefReelsPixels;
      {les plans des polygones}

     a1:=Poly1^.face[1].a;b1:=Poly1^.face[1].b;
     c1:=Poly1^.face[1].c;d1:=Poly1^.face[1].d;
     a2:=Poly2^.face[1].a;b2:=Poly2^.face[1].b;
     c2:=Poly2^.face[1].c;d2:=Poly2^.face[1].d;
     suite:=false;
     if (QuatreCoefEgaux(a1,b1,c1,d1,a2,b2,c2,d2,err))
					or (QuatreCoefEgaux(a1,b1,c1,d1,-a2,-b2,-c2,-d2,err))then
						suite:=true;
					if not suite then
					 begin
       Testreussi:=false;
							dispose(VarLoc);exit;
						end;
      {les sommets}
      TestReussi:=true;
     For j:=1 to NbSom1 do
      begin
     NumeroTrouve:=0;i:=1;
     repeat
       if SommetsEgaux(j,i) then NumeroTrouve:=i;
       inc(i);
     until (Numerotrouve<>0)or(i>NbSom2);
     if (Numerotrouve=0) then
					 begin
       Testreussi:=false;
							dispose(VarLoc);exit;
						end;
     end;

	   end; {fig}
 end;{VarLoc}
	dispose(VarLoc);
end;
{---------------------------------------}
{les triangles et les quadrilatères en réserve dans PoubEsp}

{---------------------------------------}
{les cercles}
{---------------------------------------------------------------}

procedure CerclesConfondusQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i,n1,n2:byte;
		err,C1,D1,C2,D2,C3,D3:real;
		C4,D4,C5,D5,C6,D6,C7,D7:real;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,placeDuPremierHS:byte;
  Tous,Aucun,bool1,bool2:boolean;
  NombreObjets:byte;
begin
	with fig^ do
	begin
 ObjetsHS:=false;UnHS:=false;PlaceDuhS:=0;
 For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des cercles HS}
NombreObjets:=NombreDeDonnees;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
if (tous){or (DernierpashS=1)} then
 begin
	 Testreussi:=true;ObjetsHS:=true; {info('1','tous hs');}
		exit;
	end else
if (not aucun) then
			begin
    Testreussi:=true;ObjetsHS:=true;
    UnHS:=true;PlaceDuHS:=PlaceDUPremierHS;
				{infonubox(placeDuHS,'placeduHS dans gEdEtest');}{exit;}
			end;
{affectation de testReussi}
if nombreDeDonnees<=1 then testReussi:=true else
		begin
	 {le premier cercle sert de référence}n1:=MesDonnees[premierPasHS];
	 C1:=CR1(n1);C2:=CR2(n1);C3:=CR3(n1);C4:=CR4(n1);C5:=CR5(n1);C6:=CR6(n1);
		C7:=CR7(n1);
  i:=PremierPasHS+1;
	while i<=DernierPasHS do begin
 if (not MEsHS[i]) then
 begin
	n2:=MesDonnees[i];D1:=CR1(n2);D2:=CR2(n2);D3:=CR3(n2);D4:=CR4(n2);
	D5:=CR5(n2);D6:=CR6(n2);
	D7:=CR7(n2);
 If (Ecart<>0) then err:=Ecart*0.01 else err:=1E-4;
 bool1:=QuatreCoefEgaux(C4,C5,C6,C7,D4,D5,D6,D7,err);
	{je teste ici les vecteurs normaux égaux ou opposés et les rayons égaux}
 bool2:=QuatreCoefEgaux(C4,C5,C6,C7,-D4,-D5,-D6,D7,err);
 bool1:=bool1 or bool2;
 bool2:=TroisCoefEgaux(C1,C2,C3,D1,D2,D3,err);{test pour les centres}
 TestReussi:=bool2 and bool1;
 if not testreussi then exit else inc(i);
 end else begin testreussi:=true;inc(i);end;
	end;{while}
		end;{nombreDedonnees supérieur à 1}
	end;{fig}
end;
{------------------------------------------------------------}
procedure CerclesDansPlanQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var n1,n2,n3,i:byte;
		u,v,w,t,err:real;
  hs,hs1,hs2,hs3:boolean;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun,bool1,bool2:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des cercles HS}
NombreObjets:=NombreDeDonnees-3;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
if tous then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  ObjetsHS:=true;Testreussi:=true;{en attendant la suite}
 end;
{repérage du plan HS}
  i:=nombreDeDonnees;
  n1:=MesDonnees[i-2];n2:=MesDonnees[i-1];n3:=MesDonnees[i];HS:=false;
  hs1:=false;hs2:=false;hs3:=false;
  hs1:=OC[n1].hs;hs2:=(n2<>0)and(OC[n2].HS);hs3:=(n2<>0)and(n3<>0)and(OC[n3].HS);
  equaplanN(n1,n2,n3,u,v,w,t,HS);
  if (HS)or(hs1)or(hs2)or(Hs3)
  then
  begin
				Testreussi:=true;ObjetsHS:=true;exit;
			end;
{affectation de testReussi}
i:=PremierPasHS;
repeat
if (Not Meshs[i]) then
begin
if ecart<>0 then err:=Ecart*0.01 else err:=1E-4;
bool1:=TroisCoefEgaux(u,v,w,CR4(MesDonnees[i]),
CR5(MesDonnees[i]),CR6(MesDonnees[i]),err);
bool2:=TroisCoefEgaux(-u,-v,-w,CR4(MesDonnees[i]),
CR5(MesDonnees[i]),CR6(MesDonnees[i]),err);
bool2:=bool1 or bool2;
bool1:=PointDansPlanEqDT(u,v,w,t,CR1(MesDonnees[i]),
CR2(MesDonnees[i]),CR3(MesDonnees[i]));
testReussi:=bool1 and bool2;
end else Testreussi:=true;
inc(i);
until(i>DernierpasHS) or (Not testReussi);
end;end;
{------------------------------------------------------------}
procedure CerclesSurSphereQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS:boolean);
var n1,n2,n3,i:byte;
		u,v,w,t,err:real;
  No,A1,A2,A3,B1,B2,B3,C1,D1,C2,D2,C3,D3:real;
		C4,D4,C5,D5,C6,D6,C7,D7:real;
  hs:boolean;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun,bool1,bool2:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des cercles HS}
NombreObjets:=NombreDeDonnees-1;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
{infonubox(premierpasHS,'premier pas hs');
infonubox(DernierpasHS,'dernier pas hs');}
if tous then
 begin
	 Testreussi:=true;ObjetsHS:=true;{info('1','')};exit;
	end else
if (not Aucun) then
 begin
  ObjetsHS:=true;Testreussi:=true;{info('2','')}{en attendant la suite}
 end;
{repérage de la sphère HS}
  i:=nombreDeDonnees;
  n1:=MesDonnees[i];
  HS:=OC[n1].hs;
  if (HS)
  then
  begin
				Testreussi:=true;ObjetsHS:=true;{infonubox(3,'');}exit;
			end;
{affectation de testReussi}
i:=PremierPasHS;A1:=CR1(n1);B1:=CR2(n1);C1:=CR3(n1);D1:=CR4(n1){rayon};
repeat
if (Not Meshs[i]) then
begin
if ecart<>0 then err:=Ecart*0.01 else err:=1E-4;
n2:=MesDonnees[i];
A2:=CR1(n2);B2:=CR2(n2);C2:=CR3(n2);D2:=CR7(n2){rayon};
u:=CR4(n2);v:=cr5(n2);w:=cr6(n2);{vecteur unitaire normal au plan du cercle}
NO:=norme3D(A2-A1,B2-B1,C2-C1);
if ecart=0 then bool1:=Colineaires3D(u,v,w,A2-A1,B2-B1,C2-C1) else
bool1:=ColineairesAPP(fig,u,v,w,A2-A1,B2-B1,C2-C1);
bool2:=Abs(sqr(NO)+sqr(D2)-sqr(D1))<err;
Testreussi:=bool1 and bool2;
end else Testreussi:=true;
inc(i);
until(i>DernierpasHS) or (Not testReussi);
end;end;
{------------------------------------------------------------}
{les arcs}{ le reste des cercles en réserve dans PoubEsp}
procedure ArcsConfondusQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i:byte;
		err:real;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;

begin with fig^ do begin
{infonubox(2,'');}
ObjetsHS:=false;UnHS:=false;PlaceDuHS:=0;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des transfo HS}
NombreObjets:=NombreDeDonnees;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
if (tous) then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not aucun) then
			begin
    Testreussi:=true;ObjetsHS:=true;
    UnHS:=true;PlaceDuHS:=PlaceDUPremierHS;{exit;}
			end;
				{affectation de testReussi}
					if nombreDeDonnees<=1 then testReussi:=true else
			begin
			{le premier non HS sert de référence}i:=PremierPasHS+1;
				If (Ecart<>0) then err:=Ecart*0.01 else err:=1E-4;
    {info(chaine(CoefReelsPixels),'');}
				while i<=DernierPasHS do 	begin
    if (not mesHS[i]) then begin
    {infonubox(3,'');}
						TestReussi:=CRegaux(fig,MesDonnees[PremierPasHS],MesDonnees[i],11,err);
						if Testreussi then inc(i) else exit;
					end else begin Testreussi:=true;inc(i);end;
     end;{while}
			end;{nombrededonnees sup à 1}
	end;{fig}
end;
{---------------------------------------}
{les solides}
{-----------------------------------------}
procedure DeuxPolyedresConvexesEgauxQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
type PVarLoc=^TvarLoc;
		TVarLoc=record
   poly1,poly2:PPolyedreConvexe;
   n1,n2,NbSom,Numerotrouve:byte;
   a2,b2,c2,d2,a1,b1,c1,d1,err:real;
   hs1,hs2,memesens,suite:boolean;
			end;
var VarLoc:PVarLoc;
		i:byte;
    j:byte;
  {---------------------------------}
  function SommetsEgaux(s1,s2:byte):boolean;
  begin
   With Varloc^do begin
  
      a1:=Poly1^.Sommet[s1].X;
			b1:=Poly1^.Sommet[s1].Y;
		  c1:=Poly1^.Sommet[s1].Z;
      a2:=Poly2^.Sommet[s2].X;
			b2:=Poly2^.Sommet[s2].Y;
		  c2:=Poly2^.Sommet[s2].Z;
   SommetsEgaux:=(abs(a1-a2)<err) and (abs(b1-b2)<err) and (abs(c1-c2)<err);
    end;{varloc}
  end;
  {-----------------------------------}
begin
	New(VarLoc);
	With VarLoc^do begin

  ObjetsHS:=false;PlaceduHS:=0;UnHS:=false;
  n1:=MesDonnees[1];n2:=MesDonnees[2];
		 with fig^ do begin
     with OC[n1],PblocConvexe(blocConvexe)^ do
      begin
					  poly1:=PpolyedreConvexe(convexe[nuCvx]);hs1:=HS;
      end;
     with OC[n2],PblocConvexe(blocConvexe)^ do
      begin
 					 poly2:=PpolyedreConvexe(convexe[nuCvx]);hs2:=HS;
      end;
     {traitement des hS}
     if (HS1 and HS2) then begin testreussi:=true;ObjetsHS:=true;
					dispose(VarLoc);exit;end;
     if (HS1 or HS2) then begin testreussi:=true;ObjetsHS:=true;UnHS:=true;
     if HS1 then placeDuhS:=1 else PlaceDUHS:=2;
					dispose(VarLoc);exit;end;
     {le test}
      {nombre de sommets}
     if poly1^.NbSommets<>poly2^.NbSommets then
      begin
       Testreussi:=false;
							dispose(VarLoc);exit;
      end;
      {définition de l'erreur acceptée pour tous les tests qui suivent}
    if ecart=0 then err:=1E-4 else err:=Ecart/CoefReelsPixels;
    NbSom:=poly1^.NBSommets;
      {nombre de faces}

     If poly1^.Nbfaces<>poly2^.NbFaces then
      begin
       Testreussi:=false;
							dispose(VarLoc);exit;
      end;
      {les sommets}
      TestReussi:=true;
     
     For j:=1 to NbSom do begin
     NumeroTrouve:=0;i:=1;
     repeat
       if SommetsEgaux(j,i) then NumeroTrouve:=i;
       inc(i);
     until (Numerotrouve<>0)or(i>NbSom);
     if (Numerotrouve=0) then
					 begin
       Testreussi:=false;
							dispose(VarLoc);exit;
						end;
     end;

	   end; {fig}
 end;{VarLoc}
	dispose(VarLoc);
  
end;
{---------------------------------------}
procedure SpheresConfonduesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i,n1,n2:byte;
		err,C1,D1,C2,D2,C3,D3:real;
		C4,D4:real;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDupremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin
	with fig^ do
	begin
 ObjetsHS:=false;UnHS:=false;PlaceDuHS:=0;
 For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des sphères HS}
NombreObjets:=NombreDeDonnees;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
if (tous) then
 begin
	 Testreussi:=true;ObjetsHS:=true;
		exit;
	end else
if (not aucun) then
			begin
    Testreussi:=true;ObjetsHS:=true;
    UnHS:=true;PlaceDuHS:=PlaceDUPremierHS;{exit;}
			end;
{affectation de testReussi}
if nombreDeDonnees<=1 then testReussi:=true else
		begin
	 {la premiere sphère sert de référence}n1:=MesDonnees[premierPasHS];
	 C1:=CR1(n1);C2:=CR2(n1);C3:=CR3(n1);C4:=CR4(n1);
  i:=PremierPasHS+1;
	while i<=DernierPasHS do begin
 if (not MEsHS[i]) then
 begin
	n2:=MesDonnees[i];D1:=CR1(n2);D2:=CR2(n2);D3:=CR3(n2);D4:=CR4(n2);
 If (Ecart<>0) then err:=Ecart*0.01 else err:=1E-4;
 TestReussi:=QuatreCoefEgaux(C1,C2,C3,C4,D1,D2,D3,D4,err);
 if not testreussi then exit else inc(i);
 end else begin testreussi:=true;inc(i);end;
	end;{while}
		end;{nombreDedonnees supérieur à 1}
	end;{fig}
end;
{---------------------------------------}
procedure TroncsDeConesConfondusQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
type PvarLoc=^TvarLoc;
      Tvarloc=record
  tronc1,tronc2:PTroncDeConeConvexe;
  n1,n2:byte;
  err,C1,D1,C2,D2:real;
		C4,D4,C3,D3,C5,D5,C6,D6,C7,D7,C8,D8:real;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun,bool1,bool2:boolean;
  NombreObjets:byte;
   end;
var VarLoc:PvarLoc;
      i:byte;

begin
New(VarLoc);
With VarLoc^do
begin
 with fig^ do begin
ObjetsHS:=false;UnHS:=false;PlaceDuHS:=0;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des transfo HS}
NombreObjets:=NombreDeDonnees;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
if (tous) then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not Aucun) then
 begin
  ObjetsHS:=true;Testreussi:=true;PlaceDUHS:=PlaceDUPremierHS;
		UnHS:=true;{exit;}
 end;
				{affectation de testReussi}
					if nombreDeDonnees<=1 then testReussi:=true else
			begin
			{le premier non HS sert de référence}i:=PremierPasHS+1;
    n1:=MesDonnees[premierPasHS];
  with OC[n1],PblocConvexe(blocConvexe)^ do
		  begin
     tronc1:=PtroncDeConeConvexe(convexe[OC[n1].nuCvx]);
	    C1:=tronc1^.XC1;C2:=tronc1^.YC1;C3:=tronc1^.ZC1;C4:=tronc1^.XC2;C5:=tronc1^.YC2;C6:=tronc1^.ZC2;
		   C7:=tronc1^.rayon1;C8:=tronc1^.rayon2;
    end;
				If (Ecart<>0) then err:=Ecart*0.01 else err:=1E-4;
				while i<=DernierPasHS do 	begin
    if (not mesHS[i]) then begin
    	n2:=MesDonnees[i];
     with OC[n2],PblocConvexe(blocConvexe)^ do
		  begin
     tronc2:=PtroncDeConeConvexe(convexe[OC[n2].nuCvx]);
	    D1:=tronc2^.XC1;D2:=tronc2^.YC1;D3:=tronc2^.ZC1;D4:=tronc2^.XC2;D5:=tronc2^.YC2;D6:=tronc2^.ZC2;
		   D7:=tronc2^.rayon1;D8:=tronc2^.rayon2;
    end;
				bool1:=HuitCoefEgaux(C1,C2,C3,C4,C5,C6,C7,C8,D1,D2,D3,D4,D5,D6,D7,D8,err);
 			bool2:=HuitCoefEgaux(C1,C2,C3,C4,C5,C6,C7,C8,D4,D5,D6,D1,D2,D3,D8,D7,err);
			 	TestReussi:=bool2 or bool1;
						if Testreussi then inc(i) else exit;
					end else begin Testreussi:=true;inc(i);end;
     end;{while}
			end;{nombrededonnees sup à 1}
	end;{fig}
end;{varLoc}
dispose(Varloc);
end;
{---------------------------------------}
{les transformations}
{---------------------------------------------------------------}
procedure TransformationsEgalesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i:byte;
		err:real;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;UnHS:=false;PlaceDuHS:=0;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des transfo HS}
NombreObjets:=NombreDeDonnees;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
if (tous) then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not aucun) then
			begin
    Testreussi:=true;ObjetsHS:=true;
    UnHS:=true;PlaceDuHS:=PlaceDUPremierHS;{exit;}
			end;
				{affectation de testReussi}
					if nombreDeDonnees<=1 then testReussi:=true else
			begin
			{lA premiére transfo non HS sert de référence}i:=PremierPasHS+1;
				If (Ecart<>0) then err:=Ecart*0.01 else err:=1E-4;
    {info(chaine(CoefReelsPixels),'');}
				while i<=DernierPasHS do 	begin
    if (not mesHS[i]) then begin
						TestReussi:=CRegaux(fig,MesDonnees[PremierPasHS],MesDonnees[i],12,err);
						if Testreussi then inc(i) else exit;
					end else begin Testreussi:=true;inc(i);end;
     end;{while}
			end;{nombrededonnees sup à 1}
	end;{fig}
end;
{les vecteurs}
{---------------------------------------------------------------}
procedure VecteursEgauxQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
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
						TestReussi:=CRegaux(fig,MesDonnees[PremierPasHS],MesDonnees[i],3,err);
						if Testreussi then inc(i) else exit;
					end else begin Testreussi:=true;inc(i);end;
     end;{while}
			end;{nombrededonnees sup à 1}
	end;{fig}
end;
{les unités de longueur}
{---------------------------------------------------------------}
procedure UnitesDeLongueurEgalesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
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
						TestReussi:=CRegaux(fig,MesDonnees[PremierPasHS],MesDonnees[i],1,err);
						if Testreussi then inc(i) else exit;
					end else begin Testreussi:=true;inc(i);end;
     end;{while}
			end;{nombrededonnees sup à 1}
	end;{fig}
end;
{---------------------------------------}
{les nombres}
{---------------------------------------------------------------}
procedure NombresEgauxQ(fig:PfigureGeospace;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var i:integer;err:real;
		Hs1,Hs2:boolean;
begin {contrôle des HS}
Hs1:=false;hs2:=false;ObjetsHS:=false;UnHS:=false;PlaceDuHS:=0;
	with fig^ do
		begin
			if (MesDonnees[1]<>EstUnNombre) then if OC[mesDonnees[1]].HS then Hs1:=true else
			NombresATester[1]:=cr1(mesDonnees[1]);
			if (MesDonnees[2]<>EstUnNombre)then if OC[mesDonnees[2]].HS then Hs2:=true else
			NombresATester[2]:=cr1(mesDonnees[2]);
		end;
If Hs1 and Hs2 then begin objetsHS:=true;Testreussi:=true;exit;end else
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
procedure InferieurQ(fig:PfigureGeospace;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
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
procedure DoubleInegaliteQ(fig:PfigureGeospace;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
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
{-----------------------------------------------}
{les fonctions d'une variable et les suites}
{---------------------------------------------------------------}
procedure FonctionsEgalesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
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
procedure SuitesEgalesQ(fig:PfigureGeospace;MesDonnees:TDonn;NombresATester:REELS3;NombreDeDonnees:byte;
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
procedure ReperesEgauxQ(fig:PfigureGeospace;MesDonnees:TDonn;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;var PlaceDuHS:byte);
var n1,n2,i:byte;
  err:real;
  MesHs:TBooleen;
  PremierPasHS,DernierPasHS,PlaceDuPremierHS:byte;
  Tous,Aucun:boolean;
  NombreObjets:byte;
begin with fig^ do begin
ObjetsHS:=false;UnHS:=false;PlaceDuHs:=0;
For i:=1 to DoubleND do MesHs[i]:=false;
For i:=1 to NombreDeDonnees do MesHs[i]:=OC[MesDonnees[i]].HS;
{contrôle des transfo HS}
NombreObjets:=NombreDeDonnees;
LesHs1Don(MesHS,NombreObjets,PremierPasHS,DernierPasHS,PlaceDuPremierHS,Tous,Aucun);
if (tous) then
 begin
	 Testreussi:=true;ObjetsHS:=true;exit;
	end else
if (not aucun) then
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
						TestReussi:=CRegaux(fig,MesDonnees[PremierPasHS],MesDonnees[i],12,err);
						if Testreussi then inc(i) else exit;
					end else begin Testreussi:=true;inc(i);end;
     end;{while}
			end;{nombrededonnees sup à 1}
	end;{fig}
end;
{____________________________________________________________________________}
begin
end.