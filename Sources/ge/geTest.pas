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
unit GETest;{10/07/2000}
{28/06/2000 : correction pour les points libres dans polygones
in memoriam : exercice 23 de interesp !}
{30-09-99 suppression des messages d'erreur}
{A adapter pour GETest :pour rajouter une constante de choix, il faut intervenir:
	dans GIncH (nom et valeur de la constante)
	dans GPTest (rajouter la constante dans la
	procédure EffectueLeTest ; rajouter la constante dans la procédure
	DonneesNumeros),
 dans GPDeTest:créer la procédureQ ad hoc  et la mettre dans l'interface
 modif PS le 16-10 à cause des blocPC dans copieFigure
 FM le 30/11/96 pour séparer les ressources
	le 6/12/97 modifié le nom de la constante de choix pour droites orthogonales à droite : elle s'appelle
	maintenant Droites_OrthogonalesADroite et ajouté une constante de choix :
	Droites_PerpendiculairesAPlan
	le 19/3/98
	les paramètres de Resultat
ancien booléen objetsHS même signification qu'avant il y a des objets hS,
(peut-être tous ou quelques uns…) mais attention
testreussi n'est plus mis à false contrairement à ce qui se passait dans la version précédente.
nouveau booléen UnHS est mis à true dans les tests d'égalité
s'il y a au moins un HS mais qu'ils ne le sont pas tous
nouveau byte : PlaceDuHS  à chaque affectation des variables je stocke la
place du premier HS s'ils ne le sobt pas tous ; puis à la sortie du test,
 après toutes les affectations demandées, je cherche la donnée qui s'est
	 trouvée HS le plus souvent sans que l'ensemble des autres y soit en même
		 temps. c'est la place de cette donnée qui est indiquée par Place DuHS.
MLH ajouté ge_cone à la procédure egaliteStandard le 23/06/2000}

Interface

uses SysUtils,GCconst,gEconst,GEType,GEConstr,GPBascal,GEbascal,GEpremob,GEctrl,GEDesfig,
	baseProc,GECreobj,GEctExpr,baseType,GEnumero,GEClose,GEDeTest,GEAnim;


{-------------------------------------}
{var CopieDeLaFigure:PFigureGeospace;}
{*********************}
procedure NewParametres(var Parametres:PAgit);export;
procedure NewResultat(var Resultat:PBoolRes);export;
procedure NewATester(fig:pfigureGeospace;var ATester:PTest);export;
procedure NewATesterPlus(fig:pfigureGeospace;var ATesterPlus:PTestPlus);export;
procedure NewTest(fig:pfigureGeospace;var ATester:Ptest;var Parametres:Pagit;var Resultat:PboolRes);export;
procedure NewTestPlus(fig:pfigureGeospace;var ATesterplus:Ptestplus;var Parametres:Pagit;var Resultat:PboolRes);export;
procedure DisposeResultat(var Resultat:PBoolRes);export;
procedure DisposeATester(var ATester:PTest);export;
procedure DisposeATesterPlus(var ATesterPlus:PTestPlus);export;
procedure DisposeParametres(var Parametres:PAgit);export;
procedure DisposeTest(var ATester:Ptest;var Parametres:Pagit;var Resultat:PboolRes);export;
procedure DisposeTestPlus(var ATesterplus:Ptestplus;var Parametres:Pagit;var Resultat:PboolRes);export;
procedure TestVAL(ATester:PTest;var Resultat:PBoolRes);export;
procedure TestVALplus(ATesterPlus:PTestPlus;var Resultat:PBoolRes);export;
procedure TestVAR(ATester:PTest;Parametres:PAgit;
					var Resultat:PBoolRes);export;
procedure TestVARplus(ATesterPlus:PTestPlus;Parametres:PAgit;
					var Resultat:PBoolRes);export;
					{au plus 10 constantes de choix}
{Procedure Stocke(fig:PfigureGeospace;Liste:string;var Resultat:PBoolRes);export;}
function ESTVariableParAgitation(fig:PfigureGeospace;Nom:string;Parametres:PAgit):boolean;export;
function ESTVariableParAntecedents(fig:PfigureGeospace;Nom:string):boolean;export;
function egaliteStandard(fig:PfigureGeospace;donneesRecues:mot;
	genreRecu:byte;toleranceRecue:byte;parValeur:boolean):integer;
function PointSur(fig:PfigureGeospace;donneesRecues:mot;
	genreRecu:byte;toleranceRecue:byte;parValeur:boolean):integer;
function PositionRelative(fig:PfigureGeospace;donneesRecues:mot;
	typeposition:byte;toleranceRecue:byte;parValeur:boolean):integer;
function EstVariable(fig:PfigureGeospace;donneesRecues:mot;
	typeVar:byte):integer;
function OrdreNombres(fig:PfigureGeospace;donneesRecues:mot;constante:byte;parValeur:boolean):integer;  
                        {*********************}


implementation

{......................}
(*procedure detruitCopie;
begin if CopieDelaFigure<>nil then begin
	with copieDeLaFigure^ do if blocPC<>nil then dispose(blocPC);
dispose(CopieDelaFigure);
CopieDelaFigure:=nil;end;
end;
{......................}
procedure copieLaFigure(figu:PfigureGeospace);
begin if CopieDelaFigure<>nil then detruitCopie;
new(CopieDelaFigure);CopieDelaFigure^:=figu^;new(CopieDeLaFigure^.blocPC);
copieDeLaFigure^.blocPC^:=figu^.blocPC^;
end;
{......................}
procedure recupereCopie(figu:PfigureGeospace);
var adresse:PblocPC;
begin if CopieDelaFigure<>nil then begin adresse:=figu^.blocPC;
figu^:=CopieDelaFigure^;figu^.blocPC:=adresse;
figu^.blocPC^:=copieDeLaFigure^.blocPC^;detruitCopie;end;end;*)
{......................}
(*  Procedure Stok    Procedure Stocke   en réserve dans un PoubEsp.pas dans ancien de GeospacW  *)
{-----------------------------------------------------------}

{---------------------------------------------}
procedure EffectueLeTest(fig:PfigureGeospace;ConstanteDeChoix:byte;MesDonnees:TDonn;
					NombresATester:REELS3;NombreDeDonnees:byte;
					var TestReussi,ObjetsHS,UnHS:boolean;
					var PlaceDuHS:byte);
var Testreussi1,Testreussi2,Testreussi3,Jamais:boolean;
		Un:real;
		i:byte;
Begin
Case ConstanteDeChoix of

{points}
 Points_Confondus,JamaisPoints_Confondus:
		 begin

			if (ConstantedeChoix=Points_Confondus)then Jamais:=false else Jamais:=true;
			PointsConfondusQ(fig,MesDonnees,NombreDeDonnees,Jamais,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
		 end;

 Points_ConfondusAvec:
		 begin

			ListesPointsConfondusQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
		 end;


 Points_SurDroite,JamaisPoints_SurDroite:
			begin

			 if (ConstantedeChoix=Points_SurDroite)then Jamais:=false else Jamais:=true;
			 PointsSurDroiteQ(fig,MesDonnees,NombreDeDonnees,Jamais,TestReussi,ObjetsHS);
			end;

 Points_SurDemiDroite,JamaisPoints_SurDemiDroite:
			begin

			 if (ConstantedeChoix=Points_SurDemiDroite)then Jamais:=false else Jamais:=true;
			 PointsSurDemiDroiteQ(fig,MesDonnees,NombreDeDonnees,Jamais,TestReussi,ObjetsHS);
			end;

 Points_SurSegment,JamaisPoints_SurSegment:
			begin

			 if (ConstantedeChoix=Points_SurSegment)then Jamais:=false else Jamais:=true;
			 PointsSurSegmentQ(fig,MesDonnees,NombreDeDonnees,Jamais,TestReussi,ObjetsHS);
			end;

 Points_SurSphere:
		 begin
			PointsSurSphereQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
		 end;

 Points_SurCercle,JamaisPoints_SurCercle:
		 begin

			if (ConstantedeChoix=Points_SurCercle)then Jamais:=false else Jamais:=true;
			PointsSurCercleQ(fig,MesDonnees,NombreDeDonnees,Jamais,TestReussi,ObjetsHS);
		 end;

 Points_SurArc,JamaisPoints_SurArc:
			begin

			 if (ConstantedeChoix=Points_SurArc)then Jamais:=false else Jamais:=true;
			 PointsSurArcQ(fig,MesDonnees,NombreDeDonnees,Jamais,TestReussi,ObjetsHS);
			end;

 Points_Alignes,JamaisPoints_Alignes:
		 begin

			if (ConstantedeChoix=Points_Alignes)then Jamais:=false else Jamais:=true;
			PointsAlignesQ(fig,MesDonnees,NombreDeDonnees,Jamais,TestReussi,ObjetsHS);
		 end;

 Milieu_De,JamaisMilieu_De:
		 begin

			if (ConstantedeChoix=Milieu_De)then Jamais:=false else Jamais:=true;
			MilieuQ(fig,MesDonnees,NombreDeDonnees,Jamais,TestReussi,ObjetsHS);
		 end;

 Transformes_EnPar:
			begin
				TransformesQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
			end;

 Points_DansPlan,JamaisPoints_DansPlan:
		 begin

			if (ConstantedeChoix=Points_DansPlan)then Jamais:=false else Jamais:=true;
			PointsDansPlanQ(fig,MesDonnees,NombreDeDonnees,Jamais,TestReussi,ObjetsHS);
		 end;

{droites}
 Droites_Paralleles,JamaisDroites_Paralleles:
		 begin

			if (ConstantedeChoix=Droites_Paralleles)then Jamais:=false else Jamais:=true;
			DroitesParallelesQ(fig,MesDonnees,NombreDeDonnees,Jamais,TestReussi,ObjetsHS);
		 end;

 Droites_OrthogonalesADroite,JamaisDroites_OrthogonalesADroite:
		 begin

			if (ConstantedeChoix= Droites_OrthogonalesADroite)then Jamais:=false else Jamais:=true;
			DroitesPerpendiculairesQ(fig,MesDonnees,NombreDeDonnees,Jamais,TestReussi,ObjetsHS);
		 end;


 Droites_Confondues:
		begin
			DroitesConfonduesQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
		end;

 DemiDroites_Confondues:
		begin

			DemiDroitesConfonduesQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
		end;

 Segments_Confondus:
		begin
			SegmentsConfondusQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
		end;

  Droites_DansPlan:
  begin
	 DroitesDansPlanQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
  end;

  Droites_ParallelesAPlan:
  begin
   DroitesParallelesAPlanQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
  end;

  Droites_PerpendiculairesAPlan:
  begin
   DroitesPerpendiculairesAPlanQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
  end;

  Droites_Coplanaires:
  begin
   DroitesCoplanairesQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
  end;

  DeuxDroites_Secantes:
  begin
   DroitesCoplanairesQ(fig,MesDonnees,NombreDeDonnees,TestReussi1,ObjetsHS);
   jamais:=false;
   DroitesParallelesQ(fig,MesDonnees,NombreDeDonnees,Jamais,TestReussi2,ObjetsHS);
	 TestReussi:=(Testreussi1)and(Not Testreussi2);
  end;

  {plans}
  Plans_Confondus:
  begin
   PlansConfondusQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
  end;

  Plans_Paralleles:
  begin
   PlansParallelesQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
  end;

 {polygones}

  DeuxPolygonesConvexes_Egaux:
  begin
   DeuxPolygonesConvexesEgauxQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
		end;

  PolygoneConvexe_InclusDansPolygoneConvexe:
  begin
	 DeuxPolygonesConvexesInclusQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
		end;

   (*
{triangles}
	Triangle_Isocele:
		begin
			TRIIsoceleQ(fig,MesDonnees,NombreDeDonnees,TestReussi1,ObjetsHS);
			i:=MesDonnees[3];mesDonnees[3]:=mesDonnees[1];mesDonnees[1]:=i;
			TRIIsoceleQ(fig,MesDonnees,NombreDeDonnees,TestReussi2,ObjetsHS);
			i:=MesDonnees[3];mesDonnees[3]:=mesDonnees[2];mesDonnees[2]:=i;
			TRIIsoceleQ(fig,MesDonnees,NombreDeDonnees,TestReussi3,ObjetsHS);
			Testreussi:=Testreussi1 or Testreussi2 or Testreussi3;
		end;
	Triangle_IsoceleEn:
		begin
			TRIIsoceleQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
		end;

	Triangle_Rectangle:
		begin
			TRIRectangleQ(fig,MesDonnees,NombreDeDonnees,TestReussi1,ObjetsHS);
			i:=MesDonnees[3];mesDonnees[3]:=mesDonnees[1];mesDonnees[1]:=i;
			TRIRectangleQ(fig,MesDonnees,NombreDeDonnees,TestReussi2,ObjetsHS);
			i:=MesDonnees[3];mesDonnees[3]:=mesDonnees[2];mesDonnees[2]:=i;
			TRIRectangleQ(fig,MesDonnees,NombreDeDonnees,TestReussi3,ObjetsHS);
			Testreussi:=Testreussi1 or Testreussi2 or Testreussi3;
		end;
	Triangle_RectangleEn:
		begin
			TRIRectangleQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
		end;

	Triangle_Equilateral:
		begin
			TRIEquilateralQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
		end;
	Triangles_Egaux:
		begin
			TrianglesEgauxQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
		end;
	Triangles_Isometriques:
		begin
			trianglesIsometriquesQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
		end;

{quadrilatères}
	Carr_e:
		begin
			CarreQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
		end;

	Losang_e:
		begin
			LosangeQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
		end;

	Rectangl_e:
		begin
			RectangleQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
		end;

	Parallelogramm_e:
		begin
			ParallelogrammeQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
		end;
     *)
{cercles}
 Cercles_Confondus:
	begin
		CerclesConfondusQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
	end;

 Cercles_DansPlan:
 begin
		CerclesDansPlanQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
	end;

 Cercles_SurSphere:
 begin
		CerclesSurSphereQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
	end;

 Arcs_Confondus:
	begin
		ArcsConfondusQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
	end;
  (*
 Cercles_CentresEn :
	begin
	 CerclesCentresEnQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
	end;

 Cercles_TgtsInt:
	begin
	 CerclesTgtsIntQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
	end;

 Cercles_TgtsExt:
	begin
	 CerclesTgtsExtQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS);
	end;
       *)
{solides}
DeuxPolyedresConvexes_Egaux:
  begin
   DeuxPolyedresConvexesEgauxQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
		end;
Spheres_Confondues:
		begin
				SpheresConfonduesQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
			end;


TroncsDeCones_Confondus:
		begin
			 TroncsDeConesConfondusQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
			end;


{transformations}

	Transformations_Egales:
			begin
				TransformationsEgalesQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
			end;


{numérique}
 Egal_A:
	begin
		NombresEgauxQ(fig,MesDonnees,NombresATester,NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
	end;

 Inferieur_A:
	begin
		InferieurQ(fig,MesDonnees,NombresATester,NombreDeDonnees,TestReussi,ObjetsHS);
	end;
 Superieur_A:
	begin
		Un:=NombresATester[1];i:=Mesdonnees[1];
		NombresATester[1]:=NombresATester[2];MesDonnees[1]:=MesDonnees[2];
		NombresATester[2]:=Un;MesDonnees[2]:=i;
		inferieurQ(fig,MesDonnees,NombresATester,NombreDeDonnees,TestReussi,ObjetsHS);
	end;
 Double_Inegalite:
	begin

		DoubleInegaliteQ(fig,MesDonnees,NombresATester,NombreDeDonnees,TestReussi,ObjetsHS);
	end;

  {unités de longueur}
  UnitesDeLongueur_Egales:
 begin
		UnitesDeLongueurEgalesQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
	end;

 {Vecteurs}
 Vecteurs_Egaux:
 begin
		VecteursEgauxQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
	end;

  {fonctions et suites}
 Fonctions_EgalesSurEn:
	 begin
		 FonctionsEgalesQ(fig,MesDonnees,NombresATester,NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
	 end;
 Suites_EgalesSur:
	 begin
		 SuitesEgalesQ(fig,MesDonnees,NombresATester,NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
	 end;
{repères}
 	Reperes_Egaux:
			begin
				ReperesEgauxQ(fig,MesDonnees,NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
			end;

end;{of case}
End;

{---------------------------------------------}
procedure DonneesNumeros(figu:PfigureGeospace;Constante:byte;donne:shortString;
					var MesDonnees:TDonn;var NombresATester:REELS3;
					var NombreDeDonnees:byte;var ObjetsCohe:boolean);
Type PVarLoc=^TVarLoc;
	 TVarLoc=record
		n1,n2,n3,j,numero,NiveauControle,pv:byte;
		codeErreur:word;
		DonneesChaines:TNDChaines;
		Unedonnee:string;
		r:real;
		erreur:integer;
		end;
var VarLoc:PVarLoc;
		i:byte;
begin
New(VarLoc);
With VarLoc^ do begin
{isolation des données sous forme de chaines}
NiveauControle:=1;
i:=0;codeErreur:=0;NombreDedonnees:=0;
repeat UneDonnee:=IsoleDonnee(Donne);
inc(i);
if i<=ND then
begin
pv:=pos('vec',UneDonnee);
if pv<>0 then DonneesChaines[i]:=UneDonnee else
begin
pv:=pos('[',UneDonnee);if pv<>0 then delete(UneDonnee,pv,1);
pv:=pos(']',UneDonnee);if pv<>0 then delete(UneDonnee,pv,1);
pv:=pos('(',UneDonnee);if pv<>0 then delete(UneDonnee,pv,1);
pv:=pos(')',UneDonnee);if pv<>0 then delete(UneDonnee,pv,1);
DonneesChaines[i]:=UneDonnee;
end;
end else begin donne:='';i:=ND+1;end;
until donne='';
NombreDeDonnees:=i;
if nombrededonnees>ND then begin ObjetsCohe:=false;dispose(VarLoc);exit;end;
{vérification de la cohérence de ces données et construction du tableau
des numéros d'objets construits de données de ce type (2 numéros pour une droite selon l'usage}
for i:=1 to (DoubleND) do mesdonnees[i]:=EstUnNombre;
for i:=1 to 3 do begin NombresATester[i]:=PasVide;end;
i:=1;j:=1;
Case Constante of
{Point}
		 Points_SurDroite,
		 JamaisPoints_SurDroite:
		 begin
					repeat ControlePointExistant(figu,DonneesChaines[i],NiveauControle,numero,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;
					end else begin MesDonnees[i]:=numero;inc(i);end;
					until (i>NombreDedonnees-1);
					ControleDroitePossible(figu,DonneesChaines[NombreDeDonnees],NiveauControle,n1,n2,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else
					begin MesDonnees[NombreDeDonnees]:=n1;
					MesDonnees[NombreDeDonnees+1]:=n2;
					inc(NombreDeDonnees);
					 end;
			 end;
		 Points_SurDemiDroite,
		 JamaisPoints_SurDemiDroite:
		 begin
					repeat ControlePointExistant(figu,DonneesChaines[i],NiveauControle,numero,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;
					end else begin MesDonnees[i]:=numero;inc(i);end;
					until (i>NombreDedonnees-1);
					ControleDemiDroite(figu,DonneesChaines[NombreDeDonnees],NiveauControle,n1,n2,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);
     exit;end else
					begin MesDonnees[NombreDeDonnees]:=n1;
					MesDonnees[NombreDeDonnees+1]:=n2;
					inc(NombreDeDonnees);
					 end;
			 end;
		 Points_SurSegment,
		 JamaisPoints_SurSegment:
		 begin
					repeat ControlePointExistant(figu,DonneesChaines[i],NiveauControle,numero,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
		 dispose(VarLoc);exit;
					end else begin MesDonnees[i]:=numero;inc(i);end;
					until (i>NombreDedonnees-1);
					ControleDeuxPointsDifferents(figu,DonneesChaines[NombreDeDonnees],NiveauControle,n1,n2,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
{     info('Le segment '+DonneesChaines[i]+' est réduit à un point.','Test refusé');}
     dispose(VarLoc);exit;end else
					begin MesDonnees[NombreDeDonnees]:=n1;
					MesDonnees[NombreDeDonnees+1]:=n2;
					inc(NombreDeDonnees);
					 end;
			 end;
   Points_SurSphere:
		 begin
					repeat ControlePointExistant(figu,DonneesChaines[i],NiveauControle,numero,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;
					end else begin MesDonnees[i]:=numero;inc(i);end;
					until (i>NombreDedonnees-1);
					ControleObjetExistant(figu,ge_sphere,DonneesChaines[NombreDeDonnees],NiveauControle,numero,CodeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else
					MesDonnees[NombreDeDonnees]:=numero;
			 end;

		 Points_SurCercle,
		 JamaisPoints_SurCercle:
		 begin
					repeat ControlePointExistant(figu,DonneesChaines[i],NiveauControle,numero,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;
					end else begin MesDonnees[i]:=numero;inc(i);end;
					until (i>NombreDedonnees-1);
					ControleObjetExistant(figu,ge_cercle,DonneesChaines[NombreDeDonnees],NiveauControle,numero,CodeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else
					MesDonnees[NombreDeDonnees]:=numero;
			 end;
		 Points_SurArc,
		 JamaisPoints_SurArc:
		 begin
					repeat ControlePointExistant(figu,DonneesChaines[i],NiveauControle,numero,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;
					end else begin MesDonnees[i]:=numero;inc(i);end;
					until (i>NombreDedonnees-1);
					ControleObjetExistant(figu,ge_arc,DonneesChaines[NombreDeDonnees],NiveauControle,numero,CodeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else
					MesDonnees[NombreDeDonnees]:=numero;
			 end;
		 Points_Alignes,Points_Confondus,
		 Milieu_De,
		 JamaisPoints_Alignes,JamaisPoints_Confondus,
		 JamaisMilieu_De,Points_ConfondusAvec:
				begin
				if ((Constante=Points_ConfondusAvec)and((Round((NombreDeDonnees)/2))<>(NombreDeDonnees)/2)) then
					 begin
					 ObjetsCohe:=false;
      dispose(VarLoc);exit;
					end;
				if ((Constante=Milieu_De)and
			 (NombreDeDonnees<>3)) then begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end;
					repeat ControlePointExistant(figu,DonneesChaines[i],NiveauControle,numero,codeErreur);
					if  (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
		 dispose(VarLoc);exit;
					end else begin MesDonnees[i]:=numero;inc(i);end;
					until (i>NombreDedonnees);
			 end;
			Transformes_EnPar:
				 begin
					if ((Round((NombreDeDonnees-1)/2))<>(NombreDeDonnees-1)/2)or(NombreDeDonnees<=2) then
					 begin
					 ObjetsCohe:=false;
      dispose(VarLoc);exit;
					end;
					ControleObjetExistant(figu,ge_transformation,DonneesChaines[NombreDeDOnnees],NiveauControle,numero,CodeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide)then
          begin
						ObjetsCohe:=false;
      dispose(VarLoc);exit;
					end else
					begin
						MesDonnees[NombreDeDonnees]:=numero;
					end;
				repeat ControlePointExistant(figu,DonneesChaines[i],NiveauControle,numero,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
						begin
							ObjetsCohe:=false;
       dispose(VarLoc);exit;
						end else
						begin
							MesDonnees[i]:=numero;inc(i);
						end;
					until (i>NombreDedonnees-1);
				end;
  Points_DansPlan,
		 JamaisPoints_DansPlan:
		 begin
					repeat ControlePointExistant(figu,DonneesChaines[i],NiveauControle,numero,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;
					end else begin MesDonnees[i]:=numero;inc(i);end;
					until (i>NombreDedonnees-1);
					ControlePlanPossible(figu,DonneesChaines[NombreDeDonnees],NiveauControle,n1,n2,n3,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else
					begin MesDonnees[NombreDeDonnees]:=n1;
					MesDonnees[NombreDeDonnees+1]:=n2;
     inc(NombreDeDonnees);
     MesDonnees[NombreDeDonnees+1]:=n3;
					inc(NombreDeDonnees);
					 end;
			 end;
{Droite}
		 Droites_Paralleles,Droites_Confondues,
		 Droites_OrthogonalesADroite,JamaisDroites_Paralleles,
		 JamaisDroites_OrthogonalesADroite,DeuxDroites_Secantes,Droites_Coplanaires:
		 begin
			 repeat ControleDroitePossible(figu,DonneesChaines[i],NiveauControle,n1,n2,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide)then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else begin
					MesDonnees[j]:=n1;inc(j);
					MesDonnees[j]:=n2;inc(j);
					inc(i);
					end;
          until (i>(NombreDedonnees));
          nombreDeDonnees:=2*NombreDedonnees;
          if (NombreDeDonnees>4)and(constante=DeuxDroites_Secantes) then
          begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end
			 end;
		 DemiDroites_Confondues:begin
			 repeat ControleDemiDroite(figu,DonneesChaines[i],NiveauControle,n1,n2,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide)then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else begin
					MesDonnees[j]:=n1;inc(j);
					MesDonnees[j]:=n2;inc(j);
					inc(i);
					end;
					until (i>(NombreDedonnees));
          nombreDeDonnees:=2*NombreDedonnees;
			 end;
		 Segments_Confondus:begin
			 repeat ControleDeuxPointsDifferents(figu,DonneesChaines[i],NiveauControle,n1,n2,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide)then
					begin
					ObjetsCohe:=false;
{     info('Le segment '+donneeschaines[i]+' n''existe pas ou est réduit à un point','TestRefusé');}
     dispose(VarLoc);exit;end else begin
					MesDonnees[j]:=n1;inc(j);
					MesDonnees[j]:=n2;inc(j);

					inc(i);
					end;
          until (i>(NombreDedonnees));
          nombreDeDonnees:=2*NombreDedonnees;
			 end;
    Droites_DansPlan,
		 Droites_ParallelesAPlan,Droites_PerpendiculairesAPlan:
		 begin
					repeat ControleDroitePossible(figu,DonneesChaines[i],NiveauControle,n1,n2,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide)then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else begin
					MesDonnees[j]:=n1;inc(j);
					MesDonnees[j]:=n2;inc(j);
					inc(i);
					end;
     until (i>(NombreDedonnees)-1);
					ControlePlanPossible(figu,DonneesChaines[NombreDeDonnees],NiveauControle,n1,n2,n3,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else
					begin MesDonnees[2*NombreDeDonnees-1]:=n1;
					MesDonnees[2*NombreDeDonnees]:=n2;
     MesDonnees[2*NombreDeDonnees+1]:=n3;
     NombreDeDonnees:=2*(NombreDedonnees-1)+3
					 end;
			 end;
   {Plans}
		Plans_Paralleles,Plans_Confondus:
		 begin
			 repeat ControlePlanPossible(figu,DonneesChaines[i],NiveauControle,n1,n2,n3,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide)then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else begin
					MesDonnees[j]:=n1;inc(j);
					MesDonnees[j]:=n2;inc(j);
     MesDonnees[j]:=n3;inc(j);
					inc(i);
					end;
          until (i>(NombreDedonnees));
          nombreDeDonnees:=3*NombreDedonnees;
			 end;
{Cercle}
		 Cercles_Confondus:begin
			 repeat ControleObjetExistant(figu,ge_cercle,DonneesChaines[i],NiveauControle,numero,CodeErreur);
				if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide)then
          begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else begin
					MesDonnees[i]:=numero;inc(i);
					end;
       until (i>(NombreDedonnees));
			 end;
   Cercles_DansPlan:
   begin
					repeat ControleObjetExistant(figu,ge_cercle,DonneesChaines[i],NiveauControle,numero,CodeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide)then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else begin
					MesDonnees[i]:=numero;
					inc(i);
					end;
     until (i>(NombreDedonnees)-1);
					ControlePlanPossible(figu,DonneesChaines[NombreDeDonnees],NiveauControle,n1,n2,n3,codeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else
					begin MesDonnees[NombreDeDonnees]:=n1;
					MesDonnees[NombreDeDonnees+1]:=n2;
		 inc(NombreDeDonnees);
     MesDonnees[NombreDeDonnees+1]:=n3;
     inc(NombreDeDonnees);
					 end;
			 end;
   Cercles_SurSphere:
   begin
					repeat ControleObjetExistant(figu,ge_cercle,DonneesChaines[i],NiveauControle,numero,CodeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide)then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else begin
					MesDonnees[i]:=numero;
					inc(i);
					end;
     until (i>(NombreDedonnees)-1);
					ControleObjetExistant(figu,ge_sphere,DonneesChaines[i],NiveauControle,numero,CodeErreur);
					if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else
					begin MesDonnees[NombreDeDonnees]:=numero;
				 end;
			 end;

			Arcs_Confondus:begin
				 repeat ControleObjetExistant(figu,ge_arc,DonneesChaines[i],NiveauControle,numero,CodeErreur);
				 if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide)then
					begin
					ObjetsCohe:=false;
     info('Il n''y a pas d''arc '+DonneesChaines[i]+'.','Test impossible');
     dispose(VarLoc);exit;end else begin
					MesDonnees[i]:=numero;inc(i);
					end;
				 until (i>(NombreDedonnees));
				 end;
    (*
		 Cercles_CentresEn:begin
			 if (NombreDeDonnees<2) then begin ObjetsCohe:=false;dispose(VarLoc);exit;end;
				repeat ControleObjetExistant(figu,ge_cercle,DonneesChaines[i],NiveauControle,numero,CodeErreur);
				if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
          begin
					ObjetsCohe:=false;
     info('Il n''y a pas de cercle '+DonneesChaines[i]+'.','Test impossible');
		 dispose(VarLoc);exit;end else begin
          MesDonnees[i]:=numero;inc(i);
          end;
       until (i>(NombreDedonnees-1));
				ControlePointExistant(figu,DonneesChaines[NombreDeDonnees],NiveauControle,numero,codeErreur);
			 if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin ObjetsCohe:=false;
     info('Il n''y a pas de point '+DonneesChaines[i]+'.','Test impossible');
     dispose(VarLoc);exit;  end
          else MesDonnees[NombreDeDonnees]:=numero;
			 end;

		 Cercles_tgtsInt,Cercles_tgtsExt: begin
		 if (NombreDeDonnees<>2) then begin ObjetsCohe:=false;
   info('Il faut exactement deux cercles.','Test impossible');
   dispose(VarLoc);exit;end;
     for i:=1 to 2 do begin
				 ControleObjetExistant(figu,ge_cercle,DonneesChaines[i],NiveauControle,numero,CodeErreur);
				 if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
				 begin ObjetsCohe:=false;
     info('Il n''y a pas de cercle '+DonneesChaines[i]+'.','Test impossible');
     dispose(VarLoc);exit;end
         else MesDonnees[i]:=numero;
				 end;
		 end;
   *)
{Solides}
     deuxpolyedresconvexes_egaux:begin
    if (NombreDeDonnees<>2) then
					begin
						ObjetsCohe:=false;
      dispose(VarLoc);exit;
					end;
    repeat ControleObjetExistant(figu,ge_polyedreconvexe,DonneesChaines[i],NiveauControle,numero,CodeErreur);
				if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide)then
          begin
					ObjetsCohe:=false;
		 dispose(VarLoc);exit;end else begin
					MesDonnees[i]:=numero;inc(i);
          end;
       until (i>(NombreDedonnees));
   end;
		 Spheres_Confondues:begin
			 repeat ControleObjetExistant(figu,ge_sphere,DonneesChaines[i],NiveauControle,numero,CodeErreur);
				if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide)then
          begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else begin
					MesDonnees[i]:=numero;inc(i);
          end;
       until (i>(NombreDedonnees));
			 end;



TroncsDeCones_Confondus:begin
			 repeat ControleObjetExistant(figu,ge_troncDeCone,DonneesChaines[i],NiveauControle,numero,CodeErreur);
				if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide)then
          begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else begin
					MesDonnees[i]:=numero;inc(i);
          end;
       until (i>(NombreDedonnees));
			 end;


{Polygone}

  DeuxPolygonesConvexes_Egaux,PolygoneConvexe_InclusDansPolygoneConvexe:
   begin
    if (NombreDeDonnees<>2) then
					begin
						ObjetsCohe:=false;
      dispose(VarLoc);exit;
					end;
    repeat ControleObjetExistant(figu,ge_polygoneconvexe,DonneesChaines[i],NiveauControle,numero,CodeErreur);
				if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide)then
          begin
					ObjetsCohe:=false;
		 dispose(VarLoc);exit;end else begin
					MesDonnees[i]:=numero;inc(i);
          end;
       until (i>(NombreDedonnees));
   end;
  {vecteurs}
   Vecteurs_Egaux:
         begin
                if (NombreDeDonnees<>2) then begin ObjetsCohe:=false;
				dispose(VarLoc);exit;end;
				repeat ControleObjetExistant(figu,ge_vecteur,DonneesChaines[i],NiveauControle,numero,CodeErreur);
				if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide)then
					begin
					ObjetsCohe:=false;
		 dispose(VarLoc);exit;end else begin
					MesDonnees[i]:=numero;inc(i);
					end;
			 until (i>(NombreDedonnees));
			 end;
{unités de longueur}
UnitesDeLongueur_Egales:
         begin
                if (NombreDeDonnees<>2) then begin ObjetsCohe:=false;
				dispose(VarLoc);exit;end;
				repeat ControleObjetExistant(figu,ge_uniteDeLongueur,DonneesChaines[i],NiveauControle,numero,CodeErreur);
				if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide)then
					begin
					ObjetsCohe:=false;
		 dispose(VarLoc);exit;end else begin
					MesDonnees[i]:=numero;inc(i);
					end;
			 until (i>(NombreDedonnees));
			 end;
   (*
		Triangle_IsoceleEn,Triangle_RectangleEn,Triangle_Equilateral:
			begin
				if (NombreDeDonnees<>3) then
					begin
						ObjetsCohe:=false;
      info('Il faut exactement trois points.','Test impossible');
      dispose(VarLoc);exit;
					end;
				repeat ControlePointExistant(figu,DonneesChaines[i],NiveauControle,numero,codeErreur);
					if  (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
     info('Il n''y a pas de point '+DonneesChaines[i]+'.','Test impossible');
     dispose(VarLoc);exit;
					end else
					begin MesDonnees[i]:=numero;inc(i);
					end;
				until (i>NombreDedonnees);
			end;
		Triangles_Egaux,Triangles_Isometriques:
			begin
				if (NombreDeDonnees<>6) then
					begin
						ObjetsCohe:=false;
      info('Il faut exactement six points.','Test impossible');
      dispose(VarLoc);exit;
					end;
				repeat ControlePointExistant(figu,DonneesChaines[i],NiveauControle,numero,codeErreur);
					if  (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
     info('Il n''y a pas de point '+DonneesChaines[i]+'.','Test impossible');
     dispose(VarLoc);exit;
					end else
					begin MesDonnees[i]:=numero;inc(i);
					end;
				until (i>NombreDedonnees);
			end;
		 Parallelogramm_e,Losang_e,Rectangl_e,Carr_e:
				begin
				if (NombreDeDonnees<>4) then
					begin
						ObjetsCohe:=false;
      info('Il faut exactement quatre points.','Test impossible');
      dispose(VarLoc);exit;
					end;
				repeat ControlePointExistant(figu,DonneesChaines[i],NiveauControle,numero,codeErreur);
					if  (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
					begin
					ObjetsCohe:=false;
     info('Il n''y a pas de point '+DonneesChaines[i]+'.','Test impossible');
     dispose(VarLoc);exit;
					end else
					begin
						MesDonnees[i]:=numero;inc(i);
					end;
					until (i>NombreDedonnees);
				end;
    *)
{Transformation}
		 Transformations_Egales:
			begin
				repeat ControleObjetExistant(figu,ge_transformation,DonneesChaines[i],NiveauControle,numero,CodeErreur);
				if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide)then
          begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else begin
					MesDonnees[i]:=numero;inc(i);
					end;
       until (i>(NombreDedonnees));
			 end;
{Numérique}
		 Egal_A,Inferieur_A,Superieur_A,Double_Inegalite:
			begin
			if ((Constante=Egal_A)
			or(Constante=Inferieur_A)or (Constante=Superieur_A))and
      (NombreDeDonnees<>2) then begin
			ObjetsCohe:=false;
   dispose(VarLoc);exit;end;
			if ((Constante=Double_Inegalite)and(nombreDeDonnees<>3))then
			begin ObjetsCohe:=false;
   dispose(VarLoc);exit;end;
			repeat
           DonneesChaines[i]:=Retireblanc(DonneesChaines[i]);
           Val(DonneesChaines[i],r,erreur);
             if (erreur=0) then NombresATester[j]:=r else
             begin
						 controleObjetExistant(figu,ge_scalaire,DonneesChaines[i],NiveauControle,numero,codeErreur);
							if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
							begin ObjetsCohe:=false;
       dispose(VarLoc);exit;end else
              MesDonnees[i]:=numero;
             end;
						 inc(j);inc(i);
			until (i>(NombreDedonnees));
			end;
Fonctions_EgalesSurEn:
			begin
				if (NombreDeDonnees<>5) then begin ObjetsCohe:=false;
				dispose(VarLoc);exit;end;
				for i:=1 to 2 do
					begin
						ControleObjetExistant(figu,ge_fonction,DonneesChaines[i],NiveauControle,numero,CodeErreur);
						if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
						begin ObjetsCohe:=false;
      dispose(VarLoc);exit;end
						else MesDonnees[i]:=numero;
					end;
				i:=3;j:=3;
				repeat
					 DonneesChaines[i]:=Retireblanc(DonneesChaines[i]);
           Val(DonneesChaines[i],r,erreur);
						 if (erreur=0) then NombresATester[j-2]:=r else
						 begin
						 controleObjetExistant(figu,ge_scalaire,DonneesChaines[i],NiveauControle,numero,codeErreur);
							if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
							begin ObjetsCohe:=false;
       dispose(VarLoc);exit;end else
              MesDonnees[i]:=numero;
             end;
						 inc(j);inc(i);
			until (i>(NombreDedonnees));
			if ((NombresATester[3]<=0) or (NombresATester[3]>NombreDePointsDeFonction))and(MesDonnees[5]=EstUnNombre) then
				begin ObjetsCohe:=false;
    dispose(VarLoc);exit;end ;
			end;
Suites_EgalesSur:
			begin
				if (NombreDeDonnees<>4) then begin ObjetsCohe:=false;
				dispose(VarLoc);exit;end;
				for i:=1 to 2 do
					begin
						ControleObjetExistant(figu,ge_suite,DonneesChaines[i],NiveauControle,numero,CodeErreur);
						if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
						begin ObjetsCohe:=false;
      dispose(VarLoc);exit;end
						else MesDonnees[i]:=numero;
					end;
				i:=3;j:=3;
				repeat
					 DonneesChaines[i]:=Retireblanc(DonneesChaines[i]);
           Val(DonneesChaines[i],r,erreur);
						 if (erreur=0) then NombresATester[j-2]:=r else
						 begin
						 controleObjetExistant(figu,ge_scalaire,DonneesChaines[i],NiveauControle,numero,codeErreur);
							if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide) then
							begin ObjetsCohe:=false;
       dispose(VarLoc);exit;end else
              MesDonnees[i]:=numero;
             end;
						 inc(j);inc(i);
			until (i>(NombreDedonnees));

			end;

{Repères}
		 Reperes_Egaux:
			begin
				repeat ControleObjetExistant(figu,ge_repere,DonneesChaines[i],NiveauControle,numero,CodeErreur);
				if (codeErreur<>0)and (codeerreur<>er_AntecedentInvalide)then
          begin
					ObjetsCohe:=false;
     dispose(VarLoc);exit;end else begin
					MesDonnees[i]:=numero;inc(i);
					end;
       until (i>(NombreDedonnees));
			 end;
end;{of case}
end;{With VarLoc}
Dispose(VarLoc);
end;
{---------------------------------------------}
Procedure TestVAL(ATester:PTest;var Resultat:PBoolRes);
type PvarLoc=^TVarLoc;
	TvarLoc=record
		NombreDeDonnees:byte;
		MesDonnees:TDonn;
		NombresATester:REELS3;
		end;
var VarLoc:PvarLoc;
begin
New(VarLoc);
With VarLoc^ do begin
with resultat^ do begin
ObjetsCoherents:=true;TestReussi:=false;ObjetsHS:=false;UnHS:=false;placeduHS:=0;
With ATester^ do begin
{ecart:=tolerance;}affecteEcart(tolerance);
DonneesNumeros(fig,ConstantedeChoix,donnees,MesDonnees,NombresATester,NombreDeDonnees,ObjetsCoherents);

if  ObjetsCoherents then
EffectueLeTest(fig,ConstanteDeChoix,MesDonnees,NombresATester,
NombreDeDonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);

 {testReussi reste à false si au moins un test raté ou s'il y a des objets
 incohérent}
end;{with ATester}
end;{with resultat}
end;{with varLoc}
dispose(VarLoc);
end;
{---------------------------------------}
procedure TestVALplus(ATesterPlus:PTestPlus;var Resultat:PBoolRes);
type PvarLoc=^TVarLoc;
	TvarLoc=record
		NombreDeConstantes,NombreDeDonnees:byte;
		MesDonnees:TDonn;
		TNombresATester:TNDREELS3;
		TMesDonnees:TTabDonn;
		TNombreDeDonnees:TNDByte;
    NombresAtester:REELS3;
		TTestreussi:array[1..10] of boolean;
		UnTest:boolean;
		end;
var VarLoc:PvarLoc;
		i:byte;
begin
New(VarLoc);
With VarLoc^do begin
with resultat^ do begin
ObjetsCoherents:=true;TestReussi:=true;{vicieux car différent des autres procédures A modifier}
ObjetsHS:=false;UnHS:=false;placeduHS:=0;
With ATesterPlus^ do begin
{ecart:=tolerance;}affecteEcart(tolerance);
NombreDeConstantes:=TConstanteDeChoix[0];
For i:=1 to NombreDeConstantes do
 begin
  DonneesNumeros(fig,TConstanteDeChoix[i],TDonnees[i],MesDonnees,
	NombresATester,NombreDeDonnees,ObjetsCoherents);
	if not ObjetsCoherents then begin dispose(VarLoc);exit;end;
	TMesDonnees[i]:=MesDonnees;TNombresATester[i]:=NombresATester;
  TNombreDeDonnees[i]:=NombreDeDonnees;
 end;
For i:=1 to ND do begin
										TTestReussi[i]:=true;
                   end;
if (TconstanteDeChoix[0]=1) then
 begin
	EffectueLeTest(fig,TConstanteDeChoix[1],TMesDonnees[1],TNombresATester[1],TNombreDeDonnees[1],UnTest,ObjetsHS,UnHS,PlaceDuHS);
	if (not UnTest)and(not ObjetsHS) then TestReussi:=false;
 end else
 begin
	for i:=1 to TconstanteDeChoix[0] do
	 begin
		EffectueLeTest(fig,TConstanteDeChoix[i],TMesDonnees[i],TNombresATester[i],
		TNombreDeDonnees[i],UnTest,ObjetsHS,UnHS,PlaceDuHS);
		TTestreussi[i]:=UnTest;
	if (not UnTest)and(not ObjetsHS)and(ET)then
	 begin TestReussi:=false;dispose(VarLoc);exit;end;
	 end;
	{affectation de TestReussi dans le cas 'NOT ET' c'est-à-dire 'OU'}
	if (not ET) then
	begin TestReussi:=false;
   i:=1;
	 repeat
	 if TTestReussi[i] then begin i:=TConstanteDeChoix[0]+1;
		TestReussi:=true;end;
	 inc(i);until i>TconstanteDechoix[0];
	 end;
	end;
 end;
 end;{with resultat}
end;{with varLoc}
dispose(VarLoc);
end;
{---------------------------------------}
procedure EffectueLeTestSurLesVariables(fig:PfigureGeospace;
					TConst:TNDConstChoix;EtBool:boolean;Ampli:TNALong;NBAffect,Temps:byte;
					vitesse:real;
					var TMesDonnees:TTAbDonn;
					TNombresATester:TNDREELS3;PourAgiter:TNAChaines;
					TNombreDeDonnees:TNDByte;NombreDAAgiter:byte;Prox,AVoir:boolean;
					aleatoire,Rebond:TAlea;
					var Reussi,ObjetsHS,UnHS:boolean;
					var PlaceDuHS:byte);
Type PVarLoc=^TVarLoc;
	TVarLoc=record
		HS,HSdys:boolean;
  pente:pourPente;
		ObjetsAgites:ObjetsAAgiter;
		NombreDAgites,numero,decalage:byte;
  r,p,q,k,CompteurDeHS:byte;
		UnTest,AuMoinsDeuxieme:boolean;
		newVal,a,b:real;
  Tendance:TTendance;
		signe,c:shortInt;
		debut:boolean;
  Ens:byteSet;
		TTestreussi:array[1..10] of boolean;
	NbHSDonnee:	TNDConstChoix;{aucun rapport avec les constantes de choix
		mais le type convient pour stocker les places du HS afin de renvoyer la
  plus fréquente}
		CasContinu:TCasContinu;
		RebondRef:TAlea;
		end;
Var VarLoc:PVarLoc;
		i:byte;
    {---------------------------------------------}
    function placeplusfrequente(NbHSDonnee:	TNDConstChoix):byte;
    var i,j:byte;
    favorable:boolean;
    begin
     For j:= 1 to ND do
      begin
       i:=j+1;Placeplusfrequente:=j;favorable:=false;
       if i>ND then begin {infonubox(j,'casi>nd donc j vaut 10');}exit;end;
        repeat
         {if NbHSDonnee[j]<NbHSDonnee[i] then favorable:=false;}
         if NbHSDonnee[j]>=NbHSDonnee[i] then favorable:=true;
         i:=i+1;
        until (i>ND) or (not favorable);
        if favorable then begin {infonubox(j,'sortie par favorable');}Placeplusfrequente:=j;exit;end;
			end;
				end;
   {--------------------------------------------------------}
		procedure affecte;
  var i,j:byte;
  reel:real;
  wo:shortint;
		begin
		with VarLoc^do begin
  for i:=1 to NombreDAgites do begin
  for j:=1 to ObjetsAgites[i].nombreCR do
  begin
		numero:=ObjetsAgites[i].numeroOC;
  decalage:=ObjetsAgites[i].TableauCR[j];
  reel:=random;
	case ObjetsAgites[i].TailleAFF[j] of
 1:begin newval:=100*reel-50;end;  {réel entre -50 et 50}
 2:newval:=reel;{réel entre 0 et 1}
 3:newval:=2*pi*reel-pi;
 5:begin newval:=50*reel;end;{réel positif entre 0 et 50}
 4:begin  wo:=random(100);newval:=wo-50{;info(chaine(newval),'')};end;
 6:begin newval:=360*reel-180;end;  {réel entre -180 et 180}
 7:begin newval:=180*reel-90;end;  {réel entre -90 et 90}
	{entier entre -50 et 50}
 end;{of case}
    with fig^ do cr[OC[numero].NuCR+decalage]:=newVal;
  end;end;
		end;end;

		{----------------------------------------------------------}
begin
New(VarLoc);
With VarLoc^,fig^ do begin
reussi:=true;k:=0;Ens:=[];{randomize;}debut:=true;AuMoinsDeuxieme:=false;
ReBondRef:=Rebond;hs:=false;CompteurDeHS:=0;objetsHS:=false;UNHS:=false;HSDys:=false;
For i:=1 to 10 do NbHSDonnee[i]:=0;
{repérage des agités}
if not Prox then
begin
CasContinu.Continu:=false;
ConstruitLesAgites(fig,PourAgiter,NombreDAAgiter,Vitesse,ObjetsAgites,NombreDAgites,CasContinu,Temps);{randomize;}
ens:=[];
for i:=1 to NombreDAgites do Ens:=Ens+[objetsAgites[i].numeroOC];
end;
if (Prox)then
	begin
				 For i:=1 to NombreDAAgiter do
					begin
						signe:=random(2);
						if signe=0 then signe:=-1;
						tendance[i,1]:=signe;
					end;

				 For i:=1 to NombreDAAgiter do
				 begin
					signe:=random(2);
					if signe=0 then signe:=-1;
					tendance[i,2]:=signe;
     end;
     For i:=1 to NombreDAAgiter do
					begin
						signe:=random(2);
						if signe=0 then signe:=-1;
     repeat a:=random(10)until a<>0;
    {réfléchir à comment tirer une pente}

											repeat b:=random until b<>0;
											c:=random(2);
           if c=0 then a:=b;
			pente[i]:=signe*a;
				 END;
	end;
{analyse des agités, comment les faire bouger et combien de fois}

				 repeat
				 if  (not Prox)and(ens<>[])and (not debut)then
						begin{*}
				 k:=k+1;
				 affecte;
                 {les deux lignes qui suivent et leurs copines plus bas
                 concernent l'affectation aléatoire des points dans polygones
                 et doivent être psalmodiées de nombreuses fois en mémoire de
                 l'exercice 23 de interesp}
                 ensAffecteAleatoirement:=ens;
                 affectationaleatoireEnCours:=true;
      if AVoir then
				 reconstruitEtRedessineAvecDescendants(fig,ens)
				 else
				 begin
					completeAvecDescendants(fig,ens);
					for i:=PremOC to fig^.NbOC do if i in ens then construitObjet(fig,i);
				 end;
                 ensAffecteAleatoirement:=[];
                 affectationaleatoireEnCours:=false;
     end;{*}
				 if (Prox)and (not debut) then
						begin{**}
				 PrepareUneAgitation(fig,PourAgiter,NombreDAAgiter,Ampli,Ens,tendance,pente,aleatoire,Rebond,RebondRef);
				 k:=k+1;
                 {les deux lignes qui suivent et leurs copines plus bas
                 concernent l'affectation aléatoire des points dans polygones
                 tant pis pour l'affectation de proximité pour les points dans polygone
                 de toute façon cela n'a jamais servi dans l'espace}
				 affecte;ensAffecteAleatoirement:=ens;
                 affectationaleatoireEnCours:=true;
				 if AVoir then
				 reconstruitEtRedessineAvecDescendants(fig,ens)
				 else
				 begin
					completeAvecDescendants(fig,ens);
					for i:=PremOC to fig^.NbOC do if i in ens then construitObjet(fig,i);
				 end;
				 temporisation(Temps);
                 ensAffecteAleatoirement:=[];
                 affectationaleatoireEnCours:=false;
						end;{**}
				 debut:=false;
For i:=1 to ND do begin
										TTestReussi[i]:=true;
									 end;
if (Tconst[0]=1) then
 begin
	EffectueLeTest(fig,TConst[1],TMesDonnees[1],TNombresATester[1],
	TNombreDeDonnees[1],UnTest,ObjetsHS,UnHS,PlaceDuHS);

 if (placeduhs<>0) and (placeDuHs<>255) then
	 begin
		 HSdys:=true;{infonubox(2,'assymétrie des HS');}NbHSDonnee[PlaceDuHS]:=NbHSDonnee[PlaceduHS]+1;
		end;
	if objetsHS then begin HS:=true;CompteurDeHS:=CompteurDeHS+1;end;
	if (Not UnTest)or(PlaceDuHS=255) then
		begin
			Reussi:=false;ObjetsHS:=false;
				if HSDYS then PlaceDuHS:=Placeplusfrequente(NbHSDonnee);dispose(VarLoc);
			exit;
		end;
{if (CompteurDeHS/NbAffect>2/100) then
		begin
			Reussi:=false;ObjetsHS:=true;
			dispose(VarLoc);exit;
		end;}
 end else
 begin
	for i:=1 to Tconst[0] do
	 begin
		EffectueLeTest(fig,TConst[i],TMesDonnees[i],TNombresATester[i],TNombreDeDonnees[i],UnTest,ObjetsHS,UnHS,PlaceDuHS);
  if (placeduhs<>0)and(PlaceduHS<>255) then
	 begin
		 HSdys:=true;NbHSDonnee[PlaceDuHS]:=NbHSDonnee[PlaceduHS]+1;
		end;
		TTestReussi[i]:=UnTest;
		if objetsHS then begin hs:=true;CompteurDeHS:=CompteurDeHS+1;end;
	if ((not UnTest)and(ETBOOL))or (PLaceDuHS=255) then
	begin Reussi:=false;ObjetsHS:=false;
	if HSDYS then PlaceDuHS:=Placeplusfrequente(NbhsDonnee);dispose(VarLoc);
 exit;end;
{if (CompteurDeHS/NbAffect>2/100)then
	begin Reussi:=false;ObjetsHS:=true;
	dispose(VarLoc);exit;end; }
	 end;
  {affectation de TestReussi dans le cas 'NOT ET' c'est-à-dire 'OU'}
	if (not ETBool) then
	begin
	 i:=1;reussi:=false;
	 for i:=1 to TConst[0] do
		begin
			reussi:=reussi or TTestReussi[i];
		end;
	 if (not reussi) then
  begin reussi:=false;ObjetsHS:=false;
			if HSDYS then PlaceDuHS:=Placeplusfrequente(NbHSdonnee);dispose(VarLoc);exit;end;
  {if (CompteurDeHS/NbAffect>2/100) then
  begin reussi:=false;ObjetsHS:=true;
		dispose(VarLoc);exit;end;}
	end;
 end;
				until (k>=NBAffect);
ObjetsHS:=HS;UNHS:=HSdys;
	if HSDYS then PlaceDuHS:=Placeplusfrequente(NbHSDonnee);
end;{VarLoc}
dispose(VarLoc);
end;
{--------------------------------------------}
procedure TestVAR(ATester:PTest;Parametres:PAgit;var Resultat:PBoolRes);
Type PVarLoc=^TVarLoc;
	TVarLoc=record

		Agitees:shortString;
		liste:array250byte;
		codeErreur:word;
		NBcoef,NombreDeDonnees,NombreDeConstantes,NombreDAAgiter,NiveauControle,NbObj:byte;
		MesDonnees:TDonn;
		NombresATester:REELS3;
		TNombresATester:TNDREELS3;
		TMesDonnees:TTabDonn;
		TNombreDeDonnees:TNDByte;
		PourAgiter:TNAChaines;
		TConst:TNDConstChoix;
		end;
var VarLoc:PVarLoc;
		i:byte;

begin
New(VarLoc);
With VarLoc^ do begin
{CopieDelaFigure:=nil;}
With ATester^ do begin
With Parametres^ do begin
with Resultat^ do begin
{ecart:=tolerance;}affecteEcart(tolerance);
TestReussi:=false;ObjetsCoherents:=true;objetsHS:=False;UnHS:=false;placeduHS:=0;
if (not visible) then frigofigure(fig);
DonneesNumeros(fig,ConstanteDeChoix,Donnees,MesDonnees,NombresATester,NombreDeDonnees,
ObjetsCoherents);
if not ObjetsCoherents then begin dispose(VarLoc);exit;end;
Tconst[0]:=1;Tconst[1]:=ConstanteDeChoix;
TMesDonnees[1]:=MesDonnees;TNombresATester[1]:=NombresATester;
TNombreDeDonnees[1]:=NombreDeDonnees;
DonneesAgitees(fig,Agites,PourAgiter,NombreDAAgiter);
if NombreDAAgiter=ToutAgiter then
	begin
	CalculeNombreDaAgiter(fig,PasAgites,PourAgiter,NombreDAAgiter);
	For i:=2 to NombreDAAgiter do
		begin
			Alea[i]:=alea[1];Amplitude[i]:=Amplitude[1];Rebond[i]:=rebond[1];
		end;
	end;
if NombreDAAgiter<>0 then
begin
EffectueLeTestSurLesVariables(fig,TConst,true,Amplitude,
NBAffectation,IntervalleDeTemps,vitesse,TMesDonnees,
TNombresATester,PourAgiter,TNombreDedonnees,NombreDAAgiter,Proximite,
Visible,alea,Rebond,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
end
else
EffectueLeTest(fig,ConstanteDeChoix,MesDonnees,NombresATester,NombreDedonnees,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
if not TestReussi then
 begin{contreEX}
 if nombreDAAgiter<>0 then
	begin
	with PositionParticuliere do
		begin
	EnsNumeros:=[];PositionParticuliere.VientDeStocke:=false;
	Agitees:=PourAgiter[1];niveauControle:=1;
	for i:=2 to NombreDAAgiter do Agitees:=Agitees+' '+PourAgiter[i];
	CodeErreur:=0;
	ControleListeLibres(fig,Agitees,niveauControle,liste,Nbobj,CodeErreur);
	For i:=1 to Nbobj do EnsNumeros:=EnsNumeros+[Liste[i]];
	NbreNumeros:=Nbobj;
	litCoef(fig,EnsNumeros,LesCR,NbreCR);
		end;
	end;
 end;
if not Visible then begin recupereFrigolocal(fig);prepareDessin(fig);end;
end;
end;
end;
end;{VarLoc}
dispose(VarLoc);
end;
{--------------------------------------------}
procedure TestVARplus(ATesterPlus:PTestPlus;Parametres:PAgit;
					var Resultat:PBoolRes);
					Type PVarLoc=^TVarLoc;
	TVarLoc=record
		Agitees:shortString;
		liste:array250byte;
		codeErreur:word;
		NBcoef,NombreDeConstantes,nombreDAAgiter,NombreDeDonnees,NiveauControle,NbObj:byte;
		objetsMOBILES:BOOLEAN;
		MesDonnees:TDonn;
		TNombresATester:TNDREELS3;
		TMesDonnees:TTabDonn;
		TNombreDeDonnees:TNDByte;
		PourAgiter:TNAChaines;
		NombresAtester:REELS3;
		end;
var varLoc:PVarLoc;
		i:byte;
begin
New(VarLoc);
with VarLoc^ do begin
{CopieDelaFigure:=nil;}
With ATesterPlus^ do begin
With Parametres^ do begin

with Resultat^ do begin
{ecart:=tolerance;}affecteEcart(tolerance);
TestReussi:=false;ObjetsCoherents:=true;objetsHS:=False;UnHS:=false;PlaceDuHS:=0;
if (not visible) then frigofigure(fig);
NombreDeConstantes:=TConstanteDeChoix[0];
For i:=1 to NombreDeConstantes do
 begin
  DonneesNumeros(fig,TConstanteDeChoix[i],TDonnees[i],MesDonnees,
	NombresATester,NombreDeDonnees,ObjetsCoherents);
	if not ObjetsCoherents then begin dispose(VarLoc);exit;end;
	TMesDonnees[i]:=MesDonnees;TNombresATester[i]:=NombresATester;
  TNombreDeDonnees[i]:=NombreDeDonnees;
 end;
DonneesAgitees(fig,Agites,PourAgiter,NombreDAAgiter);
if NombreDAAgiter=ToutAgiter then
	begin
	CalculeNombreDaAgiter(fig,PasAgites,PourAgiter,NombreDAAgiter);
	For i:=2 to NombreDAAgiter do
		begin
			Alea[i]:=alea[1];Amplitude[i]:=Amplitude[1];
		end;
	end;
if NombreDAAgiter<>0 then
EffectueLeTestSurLesVariables(fig,TConstanteDeChoix,ET,Amplitude,
NBAffectation,IntervalleDeTemps,Vitesse,TMesDonnees,
TNombresATester,PourAgiter,TNombreDedonnees,NombreDAAgiter,Proximite,
Visible,alea,Rebond,TestReussi,ObjetsHS,UnHS,PlaceDuHS)
else
EffectueLeTestSurLesVariables(fig,TConstanteDeChoix,ET,Amplitude,
1{une seule affectation car pas de mobile},IntervalleDeTemps,Vitesse,TMesDonnees,
TNombresATester,PourAgiter,TNombreDedonnees,NombreDAAgiter,Proximite,
Visible,alea,Rebond,TestReussi,ObjetsHS,UnHS,PlaceDuHS);
if not TestReussi then
	begin{contreEX}
	if nombreDAAgiter<>0 then
	begin
	with PositionParticuliere do
	begin
	EnsNumeros:=[];PositionParticuliere.VientDeStocke:=false;
	Agitees:=PourAgiter[1];niveauControle:=1;
	for i:=2 to NombreDAAgiter do Agitees:=Agitees+' '+PourAgiter[i];
	CodeErreur:=0;
	ControleListeLibres(fig,Agitees,niveauControle,liste,Nbobj,CodeErreur);
	For i:=1 to NombreDAAgiter do EnsNumeros:=EnsNumeros+[Liste[i]];
	NbreNumeros:=Nbobj;
	litCoef(fig,EnsNumeros,LesCR,NbreCR);
	end;{positionParticuliere}
	end;
 end;
if not visible then begin recupereFrigoLocal(fig);preparedessin(fig);end;
end;end;end;end;{VarLoc}
dispose(VarLoc);
end;
{-------------------------------------------------------------------------}
function ESTVariableParAgitation(fig:PfigureGeospace;Nom:string;Parametres:Pagit):boolean;
type PVarLoc=^TvarLoc;
		TVarLoc=record
   CasContinu:TCasContinu;
   ens:byteSet;
   PourAgiter:TNAChaines;
   NombreDAAgiter,NombreDAgites:byte;
   ObjetsAgites:ObjetsAAgiter;
   NbaffectDeRef,numero:byte;
   vitesseref:real;
   MesCr1,MesCR2:Array40real;
			end;
var VarLoc:PvarLoc;
		compteur,i:byte;
   {--------------------------------------------------------}
		procedure affecte;
  var num,i,j,decalage:byte;
  reel,newval:real;
  wo:shortint;
		begin
		with VarLoc^do begin
  for i:=1 to NombreDAgites do begin
  for j:=1 to ObjetsAgites[i].nombreCR do
  begin
		num:=ObjetsAgites[i].numeroOC;
  decalage:=ObjetsAgites[i].TableauCR[j];
  reel:=random;
	case ObjetsAgites[i].TailleAFF[j] of
 1:begin newval:=100*reel-50;end;  {réel entre -50 et 50}
 2:newval:=reel;{réel entre 0 et 1}
 3:newval:=2*pi*reel-pi;
 5:begin newval:=50*reel;end;{réel positif entre 0 et 50}
 4:begin  wo:=random(100);newval:=wo-50{;info(chaine(newval),'')};end;{entier entre -50 et 50}
 6:begin newval:=360*reel-180;end;  {réel entre -180 et 180}
 7:begin newval:=180*reel-90;end;  {réel entre -90 et 90}
 end;{of case}
    with fig^ do cr[OC[num].NuCR+decalage]:=newVal;
  end;end;
		end;end;
  	{------------------------}
   procedure RecupereMesCR(var MesCr:array40real);
   var j,numCR:byte;
   begin
	 with varLoc^do begin
   with fig^do begin
   numCR:=1;
   for j:= 1 to OC[Numero].NoCr do
													begin
														MesCR[numCR]:=CR[OC[Numero].NuCR+j-1];
														inc(NumCR);
													end;
   end;end;end;
   {-------------------------}
   function KifKifMesCr:boolean;
   var j:byte;
   N1,N2:real;
   begin
   with varLoc^do begin
   with fig^ do begin
    KifKifMesCr:=true;
   	For j:=1 to OC[Numero].NoCr do
				begin
				 N1:=MesCR1[j];
				 N2:=MesCR2[j];
				 if not(abs(N1-N2)<1E-1) then
					begin KifKifMesCR:=false;exit;end;
		end;
			end;end;end;
   {--------------------------}
begin
	New(VarLoc);
	With VarLoc^do
		begin
  with fig^do begin
   EstVariableParAgitation:=false;
			{CopieDelaFigure:=nil;}frigoFigure(fig);
   Numero:=numOCselonNomAvecVec(nom);
   If numero=0 then begin dispose(VarLoc);exit;end;
   	With Parametres^do
				begin
     NbaffectDeRef:=NbAffectation;
     Vitesseref:=vitesse;
   		DonneesAgitees(fig,Agites,PourAgiter,NombreDAAgiter);
					if NombreDAAgiter=ToutAgiter then
					begin
					CalculeNombreDaAgiter(fig,PasAgites,PourAgiter,NombreDAAgiter);
					end;
				CasContinu.Continu:=false;vitesse:=0;
				ConstruitLesAgites(fig,PourAgiter,NombreDAAgiter,Vitesse,ObjetsAgites,NombreDAgites,CasContinu,IntervalleDeTemps);
		if NombreDAAgiter=0 then begin dispose(VarLoc);exit;end;
    ens:=[];
    for i:=1 to NombreDAgites do Ens:=Ens+[objetsAgites[i].numeroOC];
			 compteur:=0;RecupereMesCR(MescR1);
							 repeat
        affecte;
        completeAvecDescendants(fig,ens);
					   for i:=PremOC to fig^.NbOC do if i in ens then construitObjet(fig,i);
        recupereMesCR(MesCr2);
								inc(compteur);
								if (Not KifKifMesCR) then begin ESTVariableParAgitation:=true;
								recuperefrigoLocal(fig);preparedessin(fig);
								dispose(VarLoc);
								exit;end else MesCr1:=MesCr2;
							 until compteur>NbaffectDeRef;
							 recupereFrigoLocal(fig);preparedessin(fig);
        {remise en état de parametres}
       NbAffectation:=NbaffectDeRef;vitesse:=vitesseref;
					end;{Parametres}end;{fig}
		end;{VarLoc}dispose(VarLoc);
end;
{-------------------------------------------------------------------------}
function ESTVariableParAntecedents(fig:PfigureGeospace;Nom:string):boolean;
type PVarLoc=^TvarLoc;
		TVarLoc=record
			{Cherche:Pcherche;
			Objets:DesOS;}
			ListeNumeros,ListeAnte,ListeProvisoire:array40byte;
			NbdansLaListe,NbAnte,Somme:byte;
   codeErreur:word;
			end;
var VarLoc:PVarLoc;
		i,j:byte;
begin
	New(VarLoc);
	With VarLoc^do
		begin
		with fig^ do
			begin
			ESTVariableParAntecedents:=false;
			{initialisation}
		(*	For i:=1 to 40 do ListeNumeros[i]:=0;
			NewCherche(fig,cherche);Cherche^.noms:=nom;
			ChercheObj(Cherche);
			if Cherche^.NBOS=0 then
				begin
					disposeCherche(Cherche);dispose(VarLoc);
					exit;
				end else
				begin
					ListeNumeros[1]:=Cherche^.LesOs[1].NumOc;NbDansLaListe:=1;
				end;{fin initialisation}
    *)
    controleObjetExistantSansGenre(fig,nom,1,listeNumeros[1],codeerreur);
    if codeerreur=er_nomInconnu then
    begin
					dispose(VarLoc);
					exit;
				end else
				begin
				NbDansLaListe:=1;
				end;
		repeat
			somme:=0;
			For i:=1 to NbDansLaListe do
				begin{***}
					if OC[ListeNumeros[i]].code in EnsLibres then
						begin
							ESTVariableParAntecedents:=true;
						dispose(VarLoc);
							exit;
						end else
						begin
							ListeAntecedents(fig,ListeNumeros[i],NbAnte,ListeAnte);
						end;
					{précaution pour voir si 40 byte ne suffisent pas}
					if somme+NbAnte>39 then info('ça va planter ; un type à changer','Prévenir AMS');
					For j:=somme+1 to somme+NbAnte do
					ListeProvisoire[j]:=ListeAnte[j-somme];Somme:=Somme+NbAnte;
				end;{***}
				ListeNumeros:=ListeProvisoire;NbDansLaListe:=somme;
		until NbDansLaListe=0;
		end;
 end;{VarLoc}dispose(VarLoc);
end;

{-------------------------------------------------------------------------}
procedure NewParametres(var Parametres:PAgit);
begin
New(parametres);
with Parametres^do
	begin
		Agites:='';PasAgites:='';
		Visible:=false;Proximite:=false;
		Alea[1]:=true;Rebond[1]:=true;
		Amplitude[1]:=1;
		NbAffectation:=50;IntervalleDeTemps:=0;Vitesse:=0;{la vitesse ne peut
		être utilisée que s'il y a un seul agité qui n'est pas une variable numérique
		ni un point à coordonnées entières
		 et exclusivement dans AnimFigJQ ou dans AtteintPosition;
		si c'est un point sur cercle ce sera des radians par seconde;
		si la trajectoire est rectiligne (y compris cas des points libres)
		ce sera des points-écrans par seconde
		Penser à remettre la vitesse à 0 quand on ne veut pas s'en servir}
	end;
end;
{-------------------------------------------------------------------------}
procedure DisposeParametres(var Parametres:PAgit);
begin
	if Parametres<>nil then
	Dispose(Parametres);Parametres:=nil;
end;
{-------------------------------------------------------------------------}
procedure NewResultat(var Resultat:PBoolRes);
begin
New(Resultat);
With Resultat^ do
	begin
		TestReussi:=false;ObjetsCoherents:=true;ObjetsHS:=false;UnHS:=false;placeduHS:=0;
		with positionParticuliere do
			begin
				NbreNumeros:=0;NBreCR:=0;
				EnsNumeros:=[];PremierCoup:=true;VientDeStocke:=false;
			end;
	end;
end;
{-------------------------------------------------------------------------}
procedure DisposeResultat(var Resultat:PBoolRes);
begin
	if Resultat<>nil then
	Dispose(Resultat);Resultat:=nil;
end;
{-------------------------------------------------------------------------}
procedure NewATester(fig:pfigureGeospace;var ATester:PTest);
begin
New(ATester);

		ATester^.Tolerance:=0;ATester^.fig:=fig;

end;
{-------------------------------------------------------------------------}
procedure DisposeATester(var ATester:PTest);
begin
	if ATester<>nil then
	Dispose(ATester);ATester:=nil;
end;
{-------------------------------------------------------------------------}
procedure NewATesterPlus(fig:pfigureGeospace;var ATesterPlus:PTestPlus);
begin
New(ATesterPlus);

		ATesterplus^.Tolerance:=0;ATesterplus^.fig:=fig;

end;
{-------------------------------------------------------------------------}
procedure DisposeATesterPlus(var ATesterPlus:PTestPlus);
begin
	if ATesterPlus<>nil then
	Dispose(ATesterPlus);ATesterPlus:=nil;
end;
{-------------------------------------------------------------------}
procedure NewTest(fig:pfigureGeospace;var ATester:Ptest;var Parametres:Pagit;var Resultat:PboolRes);
begin
NewATester(fig,ATester);NewParametres(Parametres);NewResultat(Resultat);
end;
{-------------------------------------------------------------------}
procedure NewTestPlus(fig:pfigureGeospace;var ATesterPlus:PtestPlus;var Parametres:Pagit;var Resultat:PboolRes);
begin
NewATesterPlus(fig,ATesterPlus);NewParametres(Parametres);NewResultat(Resultat);
end;
{-------------------------------------------------------------------}
procedure DisposeTest(var ATester:Ptest;var Parametres:Pagit;var Resultat:PboolRes);
begin
DisposeATester(ATester);DisposeParametres(Parametres);DisposeResultat(Resultat);
end;
{-------------------------------------------------------------------}
procedure DisposeTestPlus(var ATesterPlus:PtestPlus;var Parametres:Pagit;var Resultat:PboolRes);
begin
DisposeATesterPlus(ATesterPlus);DisposeParametres(Parametres);DisposeResultat(Resultat);
end;
{____________________________________________________________________________}
function egaliteStandard(fig:PfigureGeospace;donneesRecues:mot;
	genreRecu:byte;toleranceRecue:byte;parValeur:boolean):integer;
    {renvoie 0 si Ok, 2 si HSdans un test par valeurs, 1 dans les autres cas}
var Atester:Ptest;Parametres:Pagit;Resultat:PboolRes;
NombreDePointsDeFonction:chaine10;
begin ATester:=nil;Parametres:=nil;Resultat:=nil;
NewTest(fig,ATester,Parametres,Resultat);
with Atester^ do begin
	donnees:=donneesRecues;
    tolerance:=toleranceRecue;
    NombreDePointsDeFonction:='100';{on teste sur 100 points équirépartis dans l'intervalle}
	case genreRecu of
	ge_point:constanteDeChoix:=points_Confondus;
	ge_cercle:constanteDeChoix:=cercles_Confondus;
	ge_droite:constanteDeChoix:=droites_Confondues;
	ge_demiDroite:constanteDeChoix:=demiDroites_Confondues;
	ge_segment:constanteDeChoix:=segments_Confondus;
	ge_arc:constanteDeChoix:=arcs_Confondus;
	ge_transformation:constanteDeChoix:=transformations_Egales;
	ge_repere:constanteDeChoix:=reperes_Egaux;
	ge_scalaire:constanteDeChoix:=Egal_A;
	ge_plan:constanteDeChoix:=Plans_Confondus;
	ge_sphere:constanteDeChoix:=Spheres_Confondues;
	ge_polygoneConvexe:constanteDeChoix:=deuxpolygonesconvexes_egaux;
	ge_troncDeCone:constanteDeChoix:=TroncsDeCones_Confondus;
	ge_cone:constanteDeChoix:=TroncsDeCones_Confondus;
  ge_cylindre:constanteDeChoix:=TroncsDeCones_Confondus;
  ge_polyedreConvexe:constanteDeChoix:=deuxpolyedresConvexes_Egaux;
  ge_vecteur:constanteDeChoix:=Vecteurs_Egaux;
  ge_uniteDeLongueur:constanteDeChoix:=UnitesDeLongueur_Egales;
  ge_fonction:begin
                 donnees:=donnees+';'+NombreDePointsDeFonction;
                 constanteDeChoix:=Fonctions_EgalesSurEn;
                end;
  ge_suite:constanteDeChoix:=Suites_EgalesSur;
   end;{of case}
	end;
if parValeur then TestVAL(ATester,Resultat) else TestVAR(ATester,Parametres,Resultat);
if Resultat^.TestReussi then egaliteStandard:=0 else
egaliteStandard:=1;
If ((Resultat^.placeDuHS=1) and Resultat^.UnHS) then
egaliteStandard:=2  else
If ((Resultat^.placeDuHS=2) and Resultat^.UnHS)then
egaliteStandard:=3;
If ((Resultat^.placeDuHS=255) and Resultat^.UnHS)then
egaliteStandard:=4;
DisposeTest(ATester,Parametres,Resultat);
end;
{__________________________________________________________________}
function PointSur(fig:PfigureGeospace;donneesRecues:mot;
	genreRecu:byte;toleranceRecue:byte;parValeur:boolean):integer;
    {renvoie 0 si Ok, 2 si HSdans un test par valeurs, 1 dans les autres cas}
var Atester:Ptest;Parametres:Pagit;Resultat:PboolRes;
    NombreDePointsDeFonction:chaine10;
begin ATester:=nil;Parametres:=nil;Resultat:=nil;
NewTest(fig,ATester,Parametres,Resultat);
with Atester^ do begin
	donnees:=donneesRecues;
	tolerance:=toleranceRecue;
	case genreRecu of
    ge_cercle:constanteDeChoix:=Points_SurCercle;
	ge_droite:constanteDeChoix:=Points_SurDroite;
	ge_demiDroite:constanteDeChoix:=Points_SurDemiDroite;
	ge_segment:constanteDeChoix:=Points_SurSegment;
	ge_arc:constanteDeChoix:=Points_SurArc;
    ge_plan:constanteDeChoix:=Points_DansPlan;
    ge_sphere:constanteDeChoix:=Points_SurSphere;
    end;{of case}
	end;
if parValeur then TestVAL(ATester,Resultat) else TestVAR(ATester,Parametres,Resultat);
If (parValeur and Resultat^.objetsHS) then PointSur:=2  else
if Resultat^.TestReussi then PointSur:=0 else
PointSur:=1;
DisposeTest(ATester,Parametres,Resultat);
end;
 {____________________________________________________________________________}

function PositionRelative(fig:PfigureGeospace;donneesRecues:mot;
	typeposition:byte;toleranceRecue:byte;parValeur:boolean):integer;
    {renvoie 0 si Ok, 2 si HSdans un test par valeurs, 1 dans les autres cas}
var Atester:Ptest;Parametres:Pagit;Resultat:PboolRes;
    NombreDePointsDeFonction:chaine10;
begin ATester:=nil;Parametres:=nil;Resultat:=nil;
NewTest(fig,ATester,Parametres,Resultat);
with Atester^ do begin
	donnees:=donneesRecues;
	tolerance:=toleranceRecue;
	constanteDeChoix:=typePosition;
	end;
if parValeur then TestVAL(ATester,Resultat) else TestVAR(ATester,Parametres,Resultat);
If (parValeur and Resultat^.objetsHS) then PositionRelative:=2  else
if Resultat^.TestReussi then PositionRelative:=0 else
PositionRelative:=1;
DisposeTest(ATester,Parametres,Resultat);
end;
{____________________________________________________________________________}

function OrdreNombres(fig:PfigureGeospace;donneesRecues:mot;constante:byte;parValeur:boolean):integer;
    {renvoie 0 si Ok, 2 si HSdans un test par valeurs, 1 dans les autres cas}
var Atester:Ptest;Parametres:Pagit;Resultat:PboolRes;
    
begin ATester:=nil;Parametres:=nil;Resultat:=nil;
NewTest(fig,ATester,Parametres,Resultat);
with Atester^ do begin
	donnees:=donneesRecues;
	tolerance:=0;
	constanteDeChoix:=constante;
	end;
if parValeur then TestVAL(ATester,Resultat) else TestVAR(ATester,Parametres,Resultat);
if Resultat^.TestReussi then OrdreNombres:=0 else
OrdreNombres:=1;
If ((Resultat^.placeDuHS=1) and Resultat^.UnHS) then
OrdreNombres:=2  else
If ((Resultat^.placeDuHS=2) and Resultat^.UnHS)then
OrdreNombres:=3;

DisposeTest(ATester,Parametres,Resultat);
end;
{____________________________________________________________________________}
function EstVariable(fig:PfigureGeospace;donneesRecues:mot;
	typeVar:byte):integer;
    {renvoie 0 si Ok, 2 si HS au départ, 1 dans les autres cas}
var Atester:Ptest;Parametres:Pagit;Resultat:PboolRes;

begin ATester:=nil;Parametres:=nil;Resultat:=nil;
NewTest(fig,ATester,Parametres,Resultat);
with Atester^ do begin
	donnees:=donneesRecues;
    If (TypeVar=1) and (ESTVariableParAgitation(fig,donneesRecues,Parametres)) then
     EsTVariable:=0 else
    If (TypeVar=2) and (ESTVariableParAntecedents(fig,donneesRecues)) then
     EsTVariable:=0 else EstVariable:=1;
	end;
DisposeTest(ATester,Parametres,Resultat);
end;
{-----------------------------------------------------------------}
begin
end.