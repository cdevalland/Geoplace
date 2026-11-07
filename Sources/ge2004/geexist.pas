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
{Version delphi du 26-03-2001
AV-modifié le 7/2/96
mis à jour le 11/6/96
corrige le 16-10-96 à cause des blocPC
FM le 30/11/96 pour séparer les ressources
27/4/97 MD adaptation de gpExist.pas à l'espace}
{PS le 16 pour affichageEquationPlan remplacant cm_F9equationDroite}
{PS le 29-09-97 pour suppression de copie de la figure:
	utiliser désormais les procédures de GPcreObj:
	procedure detruitFrigo;
	procedure frigoFigure(fig:PfigureGeospace);
	procedure recupereFrigoLocal(fig:PfigureGeospace);}
{AV-1/2/98 : cm_cone,cm_cylindreAxeRayon,cm_troncDeCone
Attention : divers cm sont présents dans la unit sans que toutes les procédures correspondantes
aient été écrites (je prends en charge cette unit aujourd'hui seulement). J'ai déjà corrigé quelques errreurs
mais il en reste.
Me prévenir en cas de pb !}
unit GEExist;

Interface

uses
SysUtils,GCconst,geconst,GEType,GEConstr,GEbascal,GEpremob,GEdesfig,GEctrl,baseProc,
GECreobj,GEctExpr,baseType,GEnumero,GEAnim,GEExeTex;

				{*********************}

procedure NewCherche(figu:PfigureGeospace;var Cherche:PCherche);export;
procedure DisposeCherche(var Cherche:PCherche);export;
procedure ChercheObj(var Cherche:PCherche);export;
{ Recherche par expressions antécédentes non traitée pour :
cm_DemiPlanInequation
cm_DroiteEquation
*********************************************************************
	Recherche par antécédents et expressions antécédentes non traitée pour
cm_Barycentre : pour le faire, supprimer les permutations envisagées sur les objets antécédents,
et utiliser la procédure ObjetEquivalentAvecAnteEtEx
cm_PolygoneParSommets}

{procedure detruitCopie;
procedure copieLaFigure(figu:PfigureGeospace);
procedure recupereCopie(figu:PfigureGeospace);


{************************************************************************* }
Implementation

var MiniControle:boolean;

{EnsCodes contient uniquement les codes qui sont effectivement traités
dans GPExist.
Il ne faut pas le compléter sans compléter les différentes procédures de la unit.}
const codeInutile=255;
EnsCodes=[{points libres}
cm_PointLibre,cm_PointACoordonneesEntieres,
{cm_PointDansCadre,}cm_PointMobileSurSegment,cm_PointMobileSurDemiDroite,
cm_PointMobileSurDroite,cm_PointMobileSurCercle,cm_PointMobileSurArc,cm_PointaAbscisseEntiere,
{points repérés}
cm_PointRepereDansPlan,cm_PointRepereSurDroite,cm_PointRepereSurDemiDroite,
{cm_PointRepereSurCercle,}
{intersections}
cm_InterDroites,cm_InterDC2pts,cm_InterDC1pt,cm_InterCC2pts,cm_InterCC1pt,
{milieu, centres, barycentres}
cm_Milieu,cm_CentreDeGravite,cm_CentreCercleInscrit,
cm_CentreCercleCirconscrit,cm_Orthocentre,cm_CentreCerclePredefini,
cm_Barycentre,
{points transformés}
cm_ParTranslation,cm_ParTranslationPointImage,cm_ParSymetrieAxiale,cm_ParSymetrieCentrale,
cm_ParHomImage,cm_ParHomRapport,{cm_ParProjection,cm_ParRotAngleNum,}
{cm_ParRotAngle3pt,cm_ParSimilitudeCentreAngleRapport,cm_ParSimilitudeCentrePointImage,}
cm_ParPredefinie,
{segment, demi-droite, droite}
cm_Segments,cm_DemiDroites,cm_Droites2pts,cm_Droites2pts,cm_DroiteNommeeDeuxPoints,cm_Parallele,
{cm_Perpendiculaire,cm_Mediatrice,}
cm_Bissectrice,cm_DroiteImage,{cm_DroitePtCoef,cm_DroiteEquation,}
cm_DroiteAvecRepere,
{cercles, arcs}
{cm_CerCentreRayon,cm_CerCentrePoint,}cm_CerCirconscrit,cm_CerInscrit,
{cm_CerCentreTangente,}
{cm_CerDiametre,cm_CerImage,cm_DemiCercle,cm_ArcDefiniParCercle,cm_ArcDefiniParCentre,}
{rectangles, polygones, courbes}
cm_CourbeLieu,{cm_CourbeGraphe,}cm_courbeParametree ,
{cm_polaire,cm_grapheExpression,}
{cm_GrapheSuite,cm_PolygoneParSommets,cm_PolygoneRegulier,cm_RectDiagonale,cm_RectNumerique,}
{transformations}
cm_Translation,cm_translationPointImage,cm_SymetrieAxiale,cm_SymetrieCentrale,
cm_RotAngleNum,{cm_RotAngle3pt,}cm_HomothetieDefinieParRapport,
cm_HomothetieDefinieParImage,
cm_Composee,
{cm_SimilitudeCentreAngleRapport,cm_SimilitudeCentrePointImage,}
{scalaires}
cm_VariableEntiere,cm_VariableReelle,cm_VariableReelleLibre,cm_VariableEntierelibre,
{cm_CalLongueurSegment,}cm_CalRayonCercle,cm_CalAireTriangle,
{cm_CalCoefficientDirecteur,}
cm_CalDistancePointDroite,{cm_CalProduitScalaire,}cm_CalAbscissePointSurDroite,
cm_CalAngleGeometrique,{cm_CalAngleVecteurs,cm_CalAbscissePointDansPlan,
cm_CalOrdonneePointDansPlan,}cm_CalAbscisseVecteur,cm_CalOrdonneeVecteur,
cm_CalculAlgebrique,
{cadres, repères, vecteurs, unités, fonctions}
{cm_Cadre,}cm_Repere,
cm_CalculVectoriel,cm_VecteurRepere,cm_UniteDeLongueur,cm_FonctionNumerique,
{suites}
cm_suiteNonRecurrente,cm_suiteRecurrenteDordre1,cm_suiteRecurrenteDordre2 ,
{Demi-plans}
{cm_DemiPlanDroitePoint ,cm_DemiPlanInequation}
{rajout MD}
cm_PointRepereEspace,{AV-correction le 3/2/98}
cm_sectionPlanPolyedre,
cm_ParSymetriePlane,
cm_ParProjectionOrthogonaleSurPlan,
cm_droitePerpendiculaireAdroite,
cm_PlanMediateur,
cm_DroiteVecteurDirecteur,
cm_ParProjectionOrthogonaleSurDroite,
cm_CerPlanCentreRayon,
cm_CerPlanCentrePoint,
cm_pointMobileDansPlan,
cm_polyedreImage,
cm_CerAxePoint,
cm_ArcAxeOrigineExtremite,
cm_PolygoneConvexeParSommets,
cm_PlanEquation,
cm_planParallele,
cm_planPerpendiculaire,
cm_RotAxePointImage,
cm_InterDroitePlan,
cm_DroitePerpendiculaireAplan,
cm_CalDistancePointPlan,
cm_CalAireConvexe,
cm_CalVolumeSolide,
cm_CalAbscissePointEspace,
cm_CalOrdonneePointEspace,
cm_planRepere,
cm_sphereCentreRayon,
cm_interPlanSphere,
cm_interPolyedreDemiEspace,
cm_patronPolyedre,
cm_InterPolyedres,
cm_polyedreConvexe,
cm_droiteInterPlans,
cm_calCotePointEspace,
cm_calCoteVecteur,
cm_symetriePlane,
cm_cylindreAxeRayon,cm_cone,cm_troncDeCone
];
 {Aucun test prévu pour les autres codes}
{--------------------------------------------------------}

EnsGenres=[ge_point,ge_cercle,ge_arc,ge_courbe,{ge_polygone,}ge_segment,ge_demidroite,
	ge_droite,{ge_cadre,ge_rectangle,}ge_repere,ge_vecteur,ge_uniteDeLongueur,
	ge_scalaire,ge_fonction,ge_transformation,ge_ligneBrisee,ge_affichage,
	{ge_demiPlan,}
	ge_suite,
  {rajout MD}ge_polyedreConvexe,ge_polygoneConvexe,ge_condition,ge_sphere,ge_plan,
	ge_commande,ge_cylindre,ge_cone,ge_troncDeCone,ge_patronPolyedre];

{--------------------------------------------------------}
{AV-ajout du 18/12}
procedure NewCherche(figu:PfigureGeospace;var Cherche:PCherche);
begin
New(Cherche);
with Cherche^ do
	begin
	ControleMinimal:={True;}False;fig:=figu;codes:=[];Genre:=GenreInutile;Noms:='';
	Ante:='';Exp:='';
	end;
end ;
{--------------------------------------------------------}
procedure DisposeCherche(var Cherche:PCherche);
begin
	 if Cherche<>nil then dispose(Cherche);Cherche:=nil;
end;

{--------------------------------------------------------}
{......................}
{procedure detruitCopie;
begin if CopieDelaFigure<>nil then begin
	with copieDeLaFigure^ do if blocPC<>nil then dispose(blocPC);
dispose(CopieDelaFigure);
CopieDelaFigure:=nil;end;
end;
{......................}
{procedure copieLaFigure(figu:PfigureGeospace);
begin if CopieDelaFigure<>nil then detruitCopie;
new(CopieDelaFigure);CopieDelaFigure^:=figu^;new(CopieDeLaFigure^.blocPC);
copieDeLaFigure^.blocPC^:=figu^.blocPC^;
end;
{......................}
{procedure recupereCopie(figu:PfigureGeospace);
var adresse:PblocPC;
begin if CopieDelaFigure<>nil then begin adresse:=figu^.blocPC;
figu^:=CopieDelaFigure^;figu^.blocPC:=adresse;
figu^.blocPC^:=copieDeLaFigure^.blocPC^;detruitCopie;end;end;
{......................}
								{-----------------------------------}

procedure CreeUnOSDeNumOC(fig:PfigureGeospace;NumOC:byte;var UnOS: OS);
var i:byte;
begin with fig^ do
     begin
	  UnOS.NumOC:=NumOC;UnOS.Nom:=NomOCAvecVecEtCrochets(NumOC);
	  UnOS.Genre:=OC[numOC].Genre;
	  UnOS.Code:=OC[numOC].Code; UnOS.HS:=OC[numOC].HS;
     end;
end;
					  {-----------------------------------}

procedure CreeLesOSSelonEnsNumOC(fig:PfigureGeospace;EnsNumOC:byteSet;var
	LesOS:DesOS;var NbOS:byte);
var i:byte;     {remplit le tableau LesOS avec les OS de numOC appartenant à EnsNumOC}
 UnOS:OS;
Begin
NbOS:=0;
For i:=1 to fig^.NbOC do If (i in EnsNumOC) and (NbOS<NbOSmax) then
			begin NbOS:=NbOS+1; CreeUnOSDeNumOC(fig,i,UnOS);
LesOS[NbOS]:=UnOS; end;
end;
					{-----------------------------------}



function nomObjetValableSiGenreConnu(genre:byte;nom:chaine10):boolean;
  {contrôle que le nom fourni est compatible avec le genre fourni}
  var Point:chaine10;

		function NomAvec2PtsValable:boolean;
		{contrôle les noms de droites 2pts, demi-droites et segments}
		begin
			If ((Nom[1]='(') and (Nom[length(Nom)]=')'))
				or ((Nom[1]='[') and (Nom[length(Nom)] in [')',']'])) then
				begin delete(Nom,1,1);delete(Nom,length(Nom),1);end
			else begin NomAvec2PtsValable:=false;exit;end;
			Point:=isolPt(Nom);
			NomAvec2PtsValable:=(nomObjetValable(ge_point,Point)
					and nomObjetValable(ge_point,nom));
		end;

		function NomVecteurAvecVecValable:boolean;
		{Selon les endroits actuellement , les vecteurs s'appellent vect(*) ou * !!!!!}
		begin
			If not ((Nom[1]='V') and (Nom[2]='e')and (Nom[3]='c') and
(Nom[4]='(')and
				(Nom[length(Nom)]=')'))
				then begin NomVecteurAvecVecValable:=False;exit;end;
			delete(Nom,1,4);delete(Nom,length(Nom),1);
			{on écrit le nom sans Vec( )pour pouvoir utiliser la procédure
NomObjetValable}
			NomVecteurAvecVecValable:=nomObjetValable(genre,nom);
		end;

begin
	case Genre of
		{1} ge_droite :
			if nomObjetValable(genre,nom)then
nomObjetValableSiGenreConnu:=true
				else
nomObjetValableSiGenreConnu:=NomAvec2PtsValable;
		{2} ge_segment,ge_demidroite
:nomObjetValableSiGenreConnu:=NomAvec2PtsValable;
		{3}
ge_vecteur:nomObjetValableSiGenreConnu:=NomVecteurAvecVecValable
	else nomObjetValableSiGenreConnu:=nomObjetValable(genre,nom);
	end{case};
end;
					{-----------------------------------}

function nomObjetValableQ(genre:byte;nom:chaine10):boolean;
  {contrôle que le nom fourni est compatible avec le genre fourni et effectue un contrôle
	minimal si le genre n'est pas connu :
  le contrôle lorsque le genre n'est pas connu DOIT ETRE MIS A JOUR au fur et à mesure
  que de nouveaux noms sont acceptés dans GeoplanW OU DOIT ETRE SUPPRIME}
begin
if (genre<>GenreInutile)then
nomObjetValableQ:=nomObjetValableSiGenreConnu(genre,nom)
else begin nomObjetValableQ:=(nomObjetValableSiGenreConnu(ge_cercle,nom)
	or nomObjetValableSiGenreConnu(ge_point,nom)
	or nomObjetValableSiGenreConnu(ge_segment,nom)
	or nomObjetValableSiGenreConnu(ge_fonction,nom)
	or nomObjetValableSiGenreConnu(ge_Vecteur,nom));
	end;
end;

					{-----------------------------------}

procedure EnsNumOCSelonCodeGenre(fig:PfigureGeospace;cod:byte;var Genr:byte;var
EnsG:byteSet);
{Retourne l'ensemble des numéros des objets construits de genre et/ou de
code donné.On sélectionne des objets de code quelconque en prenant le code à CodeInutile,
et/ou de genre quelconque en le prenant à GenreInutile.}
var i:byte;
begin
EnsG:=[];
with fig^ do
begin
  if (cod=CodeInutile) then begin
		if (genr=GenreInutile)then EnsG:=[1..NbOC]
	  else  For i:=1 to NbOC do if OC[i].genre=Genr then
     begin  EnsG:=EnsG+[i];end;end
   Else begin
        For i:=1 to NbOC do
		  if (OC[i].code=cod)then EnsG:=EnsG+[i];
        end;
end;end;

                {-----------------------------------}

procedure
EnsNumOCSelonCodeGenreNom(fig:PfigureGeospace;cod:byte;Genr:byte;Nom:chaine10;
			 controleNomCoherentPourGenreConnu:boolean;var
Ens:byteSet;var NumErreur:byte);
{Retourne l'ensemble des numéros des objets construits de code, genre et/ou Nom donnés.
 Si l'on ne veut pas spécifier
		 le code : le prendre à CodeInutile
		 le genre: le prendre à GenreInutile
       le Nom : le prendre à ''
NumErreur contrôle que le nom est  "valable" en fonction du genre de l'objet
 cherché, sauf dans le cas où ni le genre, ni le code n'est spécifié ou si
 controleNomCoherentPourGenreConnu est à False -utile plus loin si une liste de codes
 correspondant à des genres distincts est donnée}
var i,Gen:byte;
begin with fig^ do begin
Ens:=[];NumErreur:=0;{AV-correction du 3/2/98}
if Nom<>''then
	begin
	i:=numOCselonNomAvecVec(Nom);
{correction au 7/2/97-AV}
	If (i<>0) then
		begin
		if ((OC[i].code=cod)or ((cod=codeInutile ) and (Genr in [genreSelonCode(OC[i].code),GenreInutile])))
		then Ens:=[i];
		end
{fin de la correction au 7/2/97-AV}
	else If MiniControle=False then
{aucun objet trouvé : on vérifie que le programmeur n'a proposé un nom qui ne convient
pas pour le code qu'il indique}
			begin
			If controleNomCoherentPourGenreConnu=false then Gen:=GenreInutile
				else begin
				if (cod=CodeInutile) then Gen:=Genr else Gen:=genreSelonCode(cod);
				end;
			if not nomObjetValableQ(gen,nom) then NumErreur:=3;
			end;
	exit;
	end;
EnsNumOCSelonCodeGenre(fig,cod,genr,Ens);{ici Nom='' ; recherche sans le nom}
end; end;

					  {-----------------------------------}
procedure EnsNumOCSelonCodeGenreListeNoms(fig:PfigureGeospace;cod:byte;Genr:byte;
			 Noms:string;controleNomCoherentPourGenreConnu:boolean;var
Ens:byteSet;
			 var NumErreur:byte);
var Nom:chaine10;
    EnsP:Byteset;
begin
Ens:=[];NumErreur:=0;{AV-correction du 3/2/98}
If (Noms ='') {cas où on ne mentionne pas le nom dans les données}then
  begin
EnsNumOCSelonCodeGenreNom(fig,cod,Genr,'',controleNomCoherentPourGenreConnu,
	Ens,NumErreur);end
Else repeat
{boucle sélectionnant les NumOC convenant d'après les noms examinés successivement à
partir de la liste}
	 begin  Nom:=IsoleDonnee(Noms);
	EnsNumOCSelonCodeGenreNom(fig,cod,Genr,Nom,controleNomCoherentPourGenreConnu,
		EnsP,NumErreur);
	If (NumErreur<>0) then exit;
	Ens:=Ens+EnsP;end;
  until Noms ='';
end;
							{----------------------------------}


procedure
EnsNumOCSelonListeCodesGenreListeNoms(fig:PfigureGeospace;codes:byteset;Genr:byte;
			 Noms:string;var Ens:byteSet;var NumErreur:byte);


var i:byte;
	 EnsP:Byteset;
	 controleNomCoherentPourGenreConnu:boolean;

	 function CoherenceVerifiee:boolean;
	 var Genre1:byte;
			j:byte;
{S'il y a plusieurs codes le byteSet codes, Genre1 aura le genre du premier et permettra
d'affecter controleNomCoherentPourGenreConnu, à true uniquement si tous les codes
correspondent au même genre}
	 begin
		CoherenceVerifiee:=False;NumErreur:=0;{AV-correction du 3/2/98}
		if not (Genr in EnsGenres+[GenreInutile])then
			begin NumErreur:=1; exit;end;{Genre n''existant pas}
		If (MiniControle=true)then controleNomCoherentPourGenreConnu:=False
			else controleNomCoherentPourGenreConnu:=True;
		if ((codes=[]) and (Genr=GenreInutile)) then
				begin
				controleNomCoherentPourGenreConnu:=False;
				CoherenceVerifiee:=True;
				exit;
				end;
		Genre1:=Genr;
		For j:=1 to 254 do
			if j in codes then
			begin
			If not (j in EnsCodes) then begin NumErreur:=8;exit;end;
			If ((Genr <>GenreInutile)  and(Genr<>genreSelonCode(j))) then
				begin NumErreur:=9;exit;end;		  {Genre et code
incompatibles}
			If not MiniControle then
				begin
				If Genre1=GenreInutile then Genre1:=genreSelonCode(j)
					else if Genre1<>genreSelonCode(j)then
controleNomCoherentPourGenreConnu:=False;
				end;
			end;
	 CoherenceVerifiee:=true;
	 end;

begin
Ens:=[];NumErreur:=0;{AV-correction du 3/2/98}
if not CoherenceVerifiee then exit;
If (codes =[]) {cas où on ne mentionne pas de code dans les données}then
  begin
	EnsNumOCSelonCodeGenreListeNoms(fig,codeInutile,Genr,Noms,controleNomCoherentPourGenreConnu,
		Ens,NumErreur);
	end
  Else
  For i:=1 to 254 do
	if i in codes then
		begin
		EnsNumOCSelonCodeGenreListeNoms(fig,i,Genr,Noms,
		controleNomCoherentPourGenreConnu,
			EnsP,NumErreur);
		If (NumErreur<>0) then exit;
		Ens:=Ens+EnsP;
	end;
end;


{ANALYSE A L'AIDE DES ANTECEDENTS}

Function NbeDonnees(Liste:string):byte;
var i,j:byte;
begin If Liste = '' then NbeDonnees:=0 else
begin j:=1; for i:=1 to length(Liste) do if Liste[i] =';' then j:=j+1;
NbeDonnees:=j; end;end;
                      {-----------------------------------}
Function NbeCorrectAnteSelonCode(Ante:string;code:byte):boolean;
{vérification de la cohérence entre le nbe de noms d'antécédents donnés dans la liste
et le code}
begin If NbeDonnees(Ante)= NbAnSelonCode(code)then
      NbeCorrectAnteSelonCode:=true Else NbeCorrectAnteSelonCode:=False;end;
								 {-----------------------------------}
							  {****}
 function L12(Liste:string):string;      {échange le premier et le second noms de la liste}
  var nom1, nom2:string;
  begin
  nom1:=IsoleDonnee(Liste);nom2:=IsoleDonnee(Liste);
  If Liste ='' then L12:=nom2+';'+nom1 else L12:=nom2+';'+nom1+';'+Liste;
  end;
									{****}
 function L13(Liste:string):string;     {échange le premier et le troisième noms de la liste}
  var nom1, nom2,nom3:string;
  begin
  nom1:=IsoleDonnee(Liste);nom2:=IsoleDonnee(Liste);
  nom3:=IsoleDonnee(Liste);
  If Liste ='' then L13:=nom3+';'+nom2+';'+nom1 else L13:=nom3+';'+nom2+';'+nom1+';'+Liste
  end;
                           {****}
  function L23(Liste:string):string;
  var nom1, nom2,nom3:string;
  begin
  nom1:=IsoleDonnee(Liste);nom2:=IsoleDonnee(Liste);
  nom3:=IsoleDonnee(Liste);
  If Liste ='' then L23:=nom1+';'+nom3+';'+nom2 else L23:=nom1+';'+nom3+';'+nom2+';'+Liste;
  end;
                            {****}
  function L24(Liste:string):string;
  var nom1, nom2,nom3,nom4:string;
  begin
  nom1:=IsoleDonnee(Liste);nom2:=IsoleDonnee(Liste);
  nom3:=IsoleDonnee(Liste);nom4:=IsoleDonnee(Liste);
  If Liste ='' then L24:=nom1+';'+nom4+';'+nom3+';'+nom2 else L24:=nom1+';'+nom4+';'+nom3+';'+nom2+';'+Liste;
  end;
								 {-----------------------------------}
Procedure ListeAnteExacte(fig:PfigureGeospace;NumOC:byte;Ante:string;
			var Exacte:boolean;var NumErreur:byte);
                            {****}
 Function AutreListe(Liste:string;D:byte):string; {permettra pour les listes d'antécédents
 comportant des droites de permuter n1 et n2 de la dte si elle est définie par 2 pts}
  var i:byte;     {D est la position de n1 de la droite dans Ante}
     nom1,nom2,L1,L2:string;
  begin
  L2:=Liste;L1:='';Nom1:=IsoleDonnee(Liste);
  Nom2:=IsoleDonnee(Liste);
 begin for i:=2 to D do begin L1:=L1+';'+Nom1; Nom1:=Nom2;
	  Nom2:=IsoleDonnee(Liste); end;
 if (nom2<>'0') then
    begin l1:=L1+';'+nom2+';'+nom1+';'+Liste; delete(L1,1,1);
    If (D=NbeDonnees(L2)-1) then begin delete(L1,length(l1),1);end;
	 {suppression des ; en début et éventuellement en fin de chaîne}
    AutreListe:=L1;end
 Else AutreListe:=L2;
  end;end;

								  {****}
  Procedure AnteDansLOrdre(Liste:string;var Egal:boolean;var NumErreur:byte);
var l,k:byte;  {compare dans l'ordre les noms de la liste à ceux des antécédents de NumOC}


    Test:boolean;Donnee:chaine10;
begin
with fig^ do with OC[NumOC] do
	begin;Egal:=True;NumErreur:=0;l:=0;
   If (NoAn>0) then
   Repeat
		begin
		Donnee:=IsoleDonnee(Liste);
		if not ((Donnee ='0')or(Donnee ='?')or MiniControle) then
			begin if not(nomObjetValableQ(GenreInutile,Donnee)) then
				begin NumErreur:=4;exit;end;
			end;
			{contrôle une cohérence minimale de la liste}
		k:=AN[OC[NumOC].nuAn+l];
		if k=0 {pour les droites dont AN2=0}
			then if (Donnee ='0')or(Donnee ='?') then l:=l+1 else Egal:=False
		else if ((Donnee= NomOCAvecVec(k))or (donnee='?'))
		then l:=l+1 else Egal:=False
		end;
   until ( Not Egal)or (l=NoAn);
end;end;
                       {****}
  Procedure  AnteEqDansLOrdre(Liste:string;var Egal:boolean;var NumErreur:byte);{tient
compte des définitions équivalentes
  des droites de la liste: examine alors les permutations des points antécédents si dte
	déf. par 2 pts}
  var egal1,egal2,egal3,egal4:boolean;
  begin Egal:=True;NumErreur:=0;
  case fig^.OC[NumOC].code of
	cm_PointMobileSurDroite,cm_InterDC2pts,cm_InterDC1pt,cm_Parallele,{cm_Perpendiculaire,}
	cm_DroiteImage,{cm_CerCentreTangente,}cm_SymetrieAxiale:
	 begin
AnteDansLOrdre(Liste,Egal1,NumErreur);AnteDansLOrdre(AutreListe(Liste,1),Egal2,
NumErreur);
	 If (NumErreur<>0) then begin Egal:=false;exit;end;
	 Egal:=(Egal1 or Egal2);end;
	cm_ParSymetrieAxiale,{cm_ParProjection,cm_CalCoefficientDirecteur,}
	cm_CalDistancePointDroite,
	cm_CalAbscissePointSurDroite:begin
		AnteDansLOrdre(Liste,Egal1,NumErreur);AnteDansLOrdre(AutreListe(Liste,2
),Egal2,NumErreur);
	 If (NumErreur<>0) then begin Egal:=false;exit;end;
    Egal:=(Egal1 or Egal2);end;
 cm_InterDroites:begin
	 AnteDansLOrdre(Liste,Egal1,NumErreur);
	 AnteDansLOrdre(AutreListe(Liste,1),Egal2,NumErreur);
	 AnteDansLOrdre(AutreListe(Liste,3),Egal3,NumErreur);
	 AnteDansLOrdre(AutreListe(AutreListe(Liste,1),3),Egal4,NumErreur);
	 If (NumErreur<>0) then begin Egal:=false;exit;end;
    Egal:=(Egal1 or Egal2 or Egal3 or Egal4);end;
 Else AnteDansLOrdre(Liste,Egal,NumErreur);
  end;end;
								{****}
var Exacte1,Exacte2,Exacte3,exacte4:boolean;
begin {compare les noms de la liste à ceux des antécédents de NumOC, en tenant compte
des listes équivalentes - ex:milieu de [AB] ou de [BA]}
Exacte:=false;NumErreur:=0;
with fig^ do with OC[NumOC] do
	 begin
	 AnteEqDansLOrdre(Ante,Exacte,NumErreur); If (Exacte or (NumErreur<>0)) then
exit;
	if code in [cm_PointMobileSurSegment,cm_Milieu,cm_InterCC2pts,
cm_InterCC1pt,cm_CentreDeGravite,cm_CentreCercleInscrit,cm_CentreCercleCirconscrit,
cm_Orthocentre,
cm_Segments,cm_Droites2pts,{cm_Mediatrice,cm_RectDiagonale,cm_DemiCercle,}
cm_CerCirconscrit,cm_CerInscrit,{cm_CerDiametre,cm_CalLongueurSegment,}
cm_CalAireTriangle,cm_cylindreAxeRayon]
{2 premiers antecedents permutables}
then begin AnteEqDansLOrdre(L12(Ante),Exacte,NumErreur);
	If (Exacte or (NumErreur<>0)) then exit;end;

	 if code in
[cm_CentreDeGravite,cm_CentreCercleInscrit,cm_CentreCercleCirconscrit,
cm_Orthocentre,cm_CerCirconscrit,cm_CerInscrit,cm_CalAireTriangle]
then begin AnteEqDansLOrdre(L13(Ante),Exacte1,NumErreur);{3 premiers antecédents
permutables}
			  AnteEqDansLOrdre(L23(Ante),Exacte2,NumErreur);
			  AnteEqDansLOrdre(L12(L23(Ante)),Exacte3,NumErreur);
			  AnteEqDansLOrdre(L13(L12(Ante)),Exacte4,NumErreur);
	 Exacte:=(Exacte1 or Exacte2 or Exacte3 or Exacte4);
	If (Exacte or (NumErreur<>0)) then exit;end;

                                { premier et troisième antécédents permutables}
	 if code in [cm_Bissectrice,cm_CalAngleGeometrique]
then begin AnteEqDansLOrdre(L13(Ante),Exacte,NumErreur);
	 If (Exacte or (NumErreur<>0)) then exit;end;

	 if code in [cm_InterDroites]{couples (n1,n2) et (n3,n4) antécédents permutables}
then begin AnteEqDansLOrdre(L24(L13(Ante)),Exacte,NumErreur);
	If (Exacte or (NumErreur<>0)) then exit;end;

   end;
end;

						{-----------------------------------}
 Procedure EnsNumOCSelonCodeAnte(fig:PfigureGeospace;cod:byte;Noms,
			 Ante:string;var Ens:ByteSet;var NumErreur:byte);
 var EnsP:byteSet;
     i:byte;
     Exacte:boolean;
begin Ens:=[];with fig^ do begin
If (cod=CodeInutile) or (not NbeCorrectAnteSelonCode(Ante,cod))
	then begin NumErreur:=5; exit;end;
EnsNumOCSelonCodeGenreListeNoms(fig,cod,GenreInutile,Noms,True,EnsP,NumErreur);
If  (NumErreur<>0) then exit;
For i:=premOC to NbOC do if i in EnsP then
	 begin ListeAnteExacte(fig,i,Ante,Exacte,NumErreur);
	 if exacte then  Ens:=Ens+[i] else if (NumErreur<>0) then exit; end;
end;end;

 {-------------------------------------------------------------------------------------}

                  {ANALYSE DES EXPRESSIONS}
{Types pour l'analyse d'existence d'après les expressions.
Cette analyse a été conçue pour au max 6 expressions à analyser, ce qui est le nbe max
d'expressions intervenant dans la création d'un objet au 3/2/98}
 type TabExp=array [1..6] of byte;{Stocke les NumOC des expressions données dans une
liste}

					  {-----------------------------------}

Procedure compareCR(fig:PfigureGeospace;N:byte;TableExp:TabExp;var
TestReussi:boolean);
var code,i:byte; {compare les CR de OC[N], convenablement choisis selon le code
 de OC[N] à ceux des TableExp[i], qui seront les NumOC d'objets de genre Scalaire ou
 de genre vecteur (définissant les expressions)sauf si TableExp[i] est égal à 255 -objet
 fictif- auquel cas le test reste à true.}

                            {...}
   Function TestR(R,T:real):boolean;  {compare deux réels}
	 Begin if (abs(R-T)<1E-1) then TestR:=True Else TestR:=False end;
                            {...}
    Function TestExpNum(R:real;i:byte):boolean;   {compare un réel avec le CR d'une
expression de NumOC stocké dans TableExp[i] lorsque TableExp[i] n'est pas égal à 255}
 begin
 with fig^ do begin
 if TableExp[i]=255 then TestExpNum:=True
 {cas où l'expression n'est pas spécifiée dans les données}
 Else TestExpNum:=(TestR(R,CR1(TableExp[i])) or (OC[TableExp[i]].HS and OC[N].HS) ) ;
end ;end;
{lorsque TableExp[i] et OC[N] sont HS simultanément, les valeurs sont considérées égales}
                               {...}
    Function TestExpVec(R1,R2,R3:real;i:byte):boolean;
 begin   {compare deux réels avec les CR d'une expression vectorielle}
 with fig^ do begin
  if TableExp[i]=255 then  TestExpVec:=True
  Else TestExpVec:=(TestR(R1,CR1(TableExp[i])) and TestR(R2,CR2(TableExp[i])) and TestR(R3,CR3(TableExp[i]))
  or (OC[TableExp[i]].HS and OC[N].HS));
 end ;end;


	 {...}
begin
TestReussi:=True;
with fig^ do begin
code:=OC[N].code;
case {1} code of
            {comparaison avec des expressions numériques}
{cm_PolygoneRegulier,}cm_CourbeLieu,cm_HomothetieDefinieParRapport,
cm_CalculAlgebrique,cm_cylindreAxeRayon,cm_cone:
{E1/CR1}
TestReussi:=TestExpNum(CR1(N),1);

(*cm_VariableEntierelibre,cm_VariableReellelibre:
{CR2 à comparer avec une expression TableExp[1]}
TestReussi:=TestExpNum(CR2(N),1);*)

cm_PointLibre{,cm_PointRepereSurCercle},

{cm_ParRotAngleNum,cm_CerCentreRayon,}
{cm_F9ScalaireDejaDefini,}{,cm_AffichageEquationPlan}{,
cm_PointMobileSurCercle: }
{CR3/TableExp[1]}
 {TestReussi:=TestExpNum(CR3(N),1);}

 cm_PointRepereSurDroite,cm_PointRepereSurDemiDroite,
 cm_PointMobileSurSegment,cm_PointMobileSurDroite,
 cm_PointMobileSurDemiDroite,cm_PointMobileSurArc,
 cm_ParHomRapport:
 {abscisse en E1/CR4}
 TestReussi:=TestExpNum(CR4(N),1);

{cm_PointDansCadre,cm_PointACoordonneesEntieres,cm_DroitePtCoef:}
{repère n1; coord/n1 en CR4,CR5,CR6}
{TestReussi:=TestExpNum(CR4(N),CR5(N),CR6(N),1);}

cm_RotAngleNum:{E1/CR13}
TestReussi:=TestExpNum(CR[OC[N].NuCR+13],1);

cm_suiteNonRecurrente:{CR1/E1 CR2/E2}
 TestReussi:=((TestExpNum(CR1(N),1))and (TestExpNum(CR2(N),2)));

cm_suiteRecurrenteDordre1:{CR1/E1, CR2/E2,CR6/E3}
 TestReussi:=((TestExpNum(CR1(N),1))and (TestExpNum(CR2(N),2))and
(TestExpNum(CR6(N),3)));

cm_troncDeCone:{E1/CR1 E2/CR2}
 TestReussi:=((TestExpNum(CR1(N),1))and (TestExpNum(CR2(N),2)));

cm_suiteRecurrenteDordre2:{CR1/E1, CR2/E2,CR6/E3,CR7/E4}
 TestReussi:=((TestExpNum(CR1(N),1))and (TestExpNum(CR2(N),2))and
(TestExpNum(CR6(N),3))
	and(TestExpNum(CR7(N),4)));

cm_VariableEntiere,cm_VariableReelle:
{CR2 /TableExp[1] , CR3/ E2 et CR5/E3}
 TestReussi:=((TestExpNum(CR2(N),1))and (TestExpNum(CR3(N),2))and
(TestExpNum(CR5(N),3)));

cm_PointRepereDansPlan:
{coord(E1/CR4;E2/CR5) plan repéré n1n2n3}
 TestReussi:=(TestExpNum(CR4(N),1)and TestExpNum(CR5(N),2));

cm_VecteurRepere:
{repère n1 coordonnees en E1/CR4, E2/CR5, E3/CR6}
TestReussi:=(TestExpNum(CR4(N),1)and TestExpNum(CR5(N),2)and TestExpNum(CR6(N),3));

cm_PointRepereEspace:{coord(E1/CR4;E2/CR5;E3/CR6}
 TestReussi:=(TestExpNum(CR4(N),1)and TestExpNum(CR5(N),2)and TestExpNum(CR6(N),3));

 {cm_SimilitudeCentreAngleRapport:{CR7 /TableExp[1] et CR8/ TableExp[2]}
{ TestReussi:=(TestExpNum(CR7(N),1)and TestExpNum(CR8(N),2));}

 {cm_CourbeGraphe:{CR3 /TableExp[1], CR4/ TableExp[2] et CR1/TableExp[3]}
 {TestReussi:=(TestExpNum(CR3(N),1)and TestExpNum(CR4(N),2)
 and TestExpNum(CR1(N),3));}

 {cm_CourbeGraphe:{CR3 /TableExp[1], CR4/ TableExp[2] et CR2/TableExp[1]}
{ TestReussi:=(TestExpNum(CR3(N),1)and TestExpNum(CR4(N),2)
 and TestExpNum(CR2(N),3)); }

 {cm_RectNumerique:{CR1 /TableExp[1],CR2/ TableExp[2], CR3/TableExp[3] et CR4/E4}
 {	TestReussi:=(TestExpNum(CR1(N),1)and TestExpNum(CR2(N),2)
 and TestExpNum(CR3(N),3)and TestExpNum(CR4(N),4));}

 {cm_Polaire,cm_GrapheExpression:{CR3 /TableExp[1],CR4/ TableExp[2], CR1/TableExp[3],
 CR5/E4}
 {	TestReussi:=(TestExpNum(CR3(N),1)and TestExpNum(CR4(N),2)
 and TestExpNum(CR1(N),3)and TestExpNum(CR5(N),4)and TestExpNum(CR6(N),5));}

 cm_courbeParametree:{CR3 /TableExp[1],CR4/ TableExp[2], CR1/TableExp[3], CR5/E4 et
CR6/E5}
	TestReussi:=(TestExpNum(CR3(N),1)and TestExpNum(CR4(N),2)
 and TestExpNum(CR1(N),3)and TestExpNum(CR5(N),4)and TestExpNum(CR6(N),5));

			 {comparaison avec des expressions vectorielles
       et éventuellement aussi des expressions numériques}
cm_CalculVectoriel:{CR1,CR2, CR3 /TableExp[1]}
TestReussi:=TestExpVec(CR1(N),CR2(N),CR3(N),1);

cm_UniteDeLongueur,cm_CalAbscisseVecteur,cm_CalOrdonneeVecteur:
{CR2,CR3,CR4 /TableExp[1]}
TestReussi:=TestExpVec(CR2(N),CR3(N),CR4(N),1);

cm_ParTranslation:{E1/CR4CR5CR6}
TestReussi:=TestExpVec(CR4(N),CR5(N),CR6(N),1);

cm_Translation:{E1/CR1,CR5,CR9}
TestReussi:=TestExpVec(CR1(N),CR5(N),CR9(N),1);

{cm_CalAngleVecteurs,cm_CalProduitScalaire:{CR2 et CR3 /TableExp[1],CR4 et CR5
/TableExp[2]}
{TestReussi:=(TestExpVec(CR2(N),CR3(N),1) and TestExpVec(CR4(N),CR5(N),2));}

cm_Repere:{vecteur 1 en E1/CR4,CR5,CR6, vecteur 2 en E2/CR7,CR8,CR9
		vecteur 3 en E3/CR10,CR11,CR12}
TestReussi:=(TestExpVec(CR4(N),CR5(N),CR6(N),1) and TestExpVec(CR7(N),CR8(N),CR9(N),2)
and TestExpVec(CR10(N),CR11(N),CR12(N),3)
and TestExpNum(CR[OC[N].NuCR+13],4)and TestExpNum(CR[OC[N].NuCR+14],5));

else exit;end ;
end;end;

						{-----------------------------------}
Procedure TableauxDonnees(fig:PfigureGeospace;Exp:string;var TableExp:TabExp;
			 var NumErreur:byte);
{Analyse Exp, range dans TableExp les NumOC des expressions de la liste
(objets créés par programmation pour la recherche)
Si l'expression n'est pas spécifiée, TableExp[i]=255.}
							  {-----------------------------------}
	Procedure CreeObjDApresExp(Expression:string;NomObj:chaine10; var
NumObj:byte);
			var ErreurCreeObj:word;
		begin
		ErreurCreeObj:=executeLigneFigure(fig,NomObj+' = '+Expression,1);
		If (ErreurCreeObj<>0) then begin  NumErreur:=7;exit;end;
		numObj:=fig^.NumOCselonGenre(NomObj,Ge_Scalaire)+fig^.NumOCselonGenre(NomObj,Ge_Vecteur);
		end;


var Donnee:string;s,NomObj:chaine10;
	 i,l,nu:byte;
Begin
l:=1;NumErreur:=0;
For i:=1 to 4 do TableExp[i]:=255;
If (Exp='') then exit;
with fig^ do begin
Repeat
	Donnee:=IsoleDonnee(Exp);
	if (Donnee<>'?')then
        begin
		  Str(l,s);
		  NomObj:='w"w'+s;   {pourquoi pas !}
		  CreeObjDApresExp(Donnee,NomObj,Nu);
		  TableExp[l]:=nu;
        end;
   inc(l);
until ((Exp='') or(l=4));
End;end;
						 {-----------------------------------}

procedure compareCRsurVariables(fig:PfigureGeospace;n:byte;TableExp:TabExp
		;var TestReussi:boolean);

Type PVarLoc=^TVarLoc;
	TVarLoc=record
		{ObjetsHS:boolean;}
  ens:byteset;
		ObjetsAgites:ObjetsAagiter;
		NombreDAgites,numero,decalage,IntervalleDeTemps{AMS}:byte;
		r,p,q,k:byte;
		UnTest{,AuMoinsDeuxieme}:boolean;
		newVal,Vitesse{AMS}:real;
		CasContinu:TCasContinu;
		TableVide:TNAChaines;
		end;

Var VarLoc:PVarLoc;
    i:byte;
	 {---------------------------------------------------}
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
 3:begin newval:=pi*2*reel-pi;end;
 5:begin newval:=50*reel;end;{réel positif entre 0 et 50}
 4:begin wo:=random(100);newval:=wo-50{;info(chaine(newval),'')};end;{entier entre -50 et
50}
 end;{of case}
    with fig^ do cr[OC[numero].NuCR+decalage]:=newVal;
  end;end;
		end;end;
begin
New(VarLoc);
with VarLoc^do begin
Testreussi:=true;k:=0;CasContinu.Continu:=False;
{repérage des agités}
Vitesse:=0;IntervalleDeTemps:=0;{AMS}
ConstruitLesAgites(fig,TableVide,255,Vitesse,ObjetsAgites,nombreDAgites,CasContinu,
IntervalleDeTemps);randomize;
ens:=[];
for i:=1 to NombreDAgites do Ens:=Ens+[objetsAgites[i].numeroOC];
{analyse des agités, comment les faire bouger et combien de fois}
         repeat
{         tirage;}k:=k+1;
         affecte;{preparetirage;}
         completeAvecDescendants(fig,ens);
					for i:=premOC to fig^.NbOC do if i in ens then
construitObjet(fig,i);
        { prepareMobilite(fig,numero);ReconstruitPartieMobile(fig);}{redessine(fig);}
compareCR(fig,n,TableExp,UnTest);
if (not UnTest){and(not ObjetsHS) }then begin TestReussi:=false;exit;end;
		  until ( k>250);
end{with VarLoc};Dispose(VarLoc);
end;

                 {-----------------------------------}

Procedure compareExp(fig:PfigureGeospace;n:byte;Exp:string;var egal:boolean;var
NumErreur:byte);
var TableExp:TabExp;
begin
frigoFigure(fig);
NumErreur:=0;Egal:=True;
TableauxDonnees(fig,Exp,TableExp,NumErreur);
If (NumErreur<>0) then begin Egal:=False;exit;end;
compareCRsurVariables(fig,n,TableExp,egal);
recupereFrigoLocal(fig);
end;
				{-----------------------------------}
Function NbeCorrectExpSelonCode(Exp:string;code:byte):boolean;
{vérification de la cohérence entre le nbe d'expressions données dans la liste et le code}
begin If NbeDonnees(Exp)= NbExSelonCode(code)then
NbeCorrectExpSelonCode:=true Else NbeCorrectExpSelonCode:=False;end;

                  {-----------------------------------}

Procedure EnsNumOCSelonCodeAnteExp(fig:PfigureGeospace;code:byte;Noms,
			 Ante,Exp:string;var Ens:ByteSet;var NumErreur:byte);
var i:byte;
    egal:boolean;
    EnsP:byteSet;
begin
Ens:=[];NumErreur:=0;{AV-correction du 3/2/98}
If Not NbeCorrectExpSelonCode(Exp,code) then begin NumErreur:=6;exit;end;
with fig^ do
	begin
	if Ante='' then
EnsNumOCSelonCodeGenreListeNoms(fig,code,GenreInutile,Noms,True,EnsP,NumErreur)
		else EnsNumOCSelonCodeAnte(fig,code,Noms,Ante,EnsP,NumErreur);
	If (NumErreur<>0)or (EnsP=[])then exit;
	For i:=premOC to NbOC do if i in EnsP then
	begin
		compareExp(fig,i,Exp,egal,NumErreur);
		if (NumErreur<>0) then exit;
		if Egal then Ens:=Ens+[i];
		end;
	end{with fig^};
end;


				 {-----------------------------------}

procedure ChercheObj(var Cherche:PCherche);
var AutreRecherche:Pcherche;
          {-----}
		procedure AfficheErreur(UneRecherche:PCherche);
			var S:String;
			begin
			If MiniControle then exit;
			case UneRecherche^.NumErreur of
			1: S:='Cherche^.genre proposé n''existant pas';
			2: S:='Pour une recherche à l''aide des antécédents ou des expressions, Cherche^.codes'+
			'doit comporter UN code exactement.';
			3:S:='Liste Cherche^.Noms mal construite :'+#10#13
			+'Certains noms ne conviennent pas(/Genre cherché), OU la liste comporte des blancs'+
			' ou un mauvais séparateur.';
			4:S:='Liste Cherche^.Ante mal construite :'+#10#13
			+'Certains noms ne conviennent pas, OU la liste comporte des blancs'+
			' ou un mauvais séparateur.';
			5: S:='La liste Cherche^.Ante n''a pas le bon nombre d''éléments.';
			6: S:='La liste Cherche^.Exp n''a pas le bon nombre d''éléments.';
			7: S:='Une donnée "anormale" dans La liste Cherche^.Exp.';
			8: S:='Certains éléments de Cherche^.Codes ne conviennent pas.';
			9: S:='Cherche^.genre et Cherche^.code incompatibles.';
			10: S:='CherchObj ne fait pas la recherche d''objets du code '+
			#10#13+'indiqué en fonction des expressions antécédentes.';
			11: S:='CherchObj ne fait pas la recherche des barycentres '+
			#10#13+'ni des polygones définis par sommets en fonction des antécédents.';
			end;{case}
			Info(S,'Echec de la recherche par ChercheObj');
			end;
				  {-----}
			 procedure PourAutreRechercheAvecPermutationCouples(code:byte);
{le pb des permutations possibles n'est pas traité plus haut s'il concerne des couples
d'objets antécédents et d'expression antécédentes}
			 begin
			 New(AutreRecherche);
			 AutreRecherche^:=Cherche^;
			 If code=cm_troncDeCone then
             begin
				 if (Cherche^.Ante<>'')then  AutreRecherche^.Ante:= L12(Cherche^.Ante);
				 if (Cherche^.Exp<>'')then  AutreRecherche^.Exp:= L12(Cherche^.Exp);
				end;
			 end;
				  {-----}

procedure RechercheSimple(UneRecherche:PCherche;var EnsSimple:byteSet);
var i:byte;
	UNOS:OS;
	code:byte;
begin
EnsSimple:=[];
With UneRecherche^ do begin
NbOS:=0;UnOS.NumOC:=255;UnOS.Nom:='';UnOS.Genre:=GenreInutile;
UnOS.code:=CodeInutile;UnOS.HS:=False;
NumErreur:=0;For i:=1 to NbOSmax do LesOS[i]:=UnOS;{initialisation de UneRecherche}
	if (Exp='')and(Ante='')then
	begin
		EnsNumOCSelonListeCodesGenreListeNoms(UneRecherche^.fig,Codes,Genre,
		Noms,EnsSimple,NumErreur);
		If (NumErreur<>0) then begin AfficheErreur(UneRecherche);exit;end;
	end
	else
		begin
		if (codes=[]) then begin NumErreur:=2;AfficheErreur(UneRecherche);exit;end;
		i:=0;
		Repeat inc(i) until i in codes;
		if codes-[i]<>[] then begin NumErreur:=2 ; AfficheErreur(UneRecherche);exit;end;
		if ((i in
[cm_FonctionNumerique,{cm_PolygoneParSommets,}cm_courbeParametree
			{cm_polaire ,cm_grapheExpression}]) and (Exp<>'')) then
			begin NumErreur:=10;AfficheErreur(UneRecherche);exit;end;
		if ((i in [cm_barycentre{,cm_PolygoneParSommets}]) and (Ante<>'')) then
			begin NumErreur:=11;AfficheErreur(UneRecherche);exit;end;
		if (Exp='') then EnsNumOCSelonCodeAnte(fig,i,Noms,Ante,EnsSimple,NumErreur)
				else
begin
EnsNumOCSelonCodeAnteExp(fig,i,Noms,Ante,Exp,EnsSimple,NumErreur);
end;
		end;
	If (NumErreur<>0) then begin AfficheErreur(UneRecherche);exit;end;
end{With UneRecherche^};end;

{--------------}
var Ens,EnsAutreRecherche:byteset;
begin With Cherche^ do begin
MiniControle:=ControleMinimal;
RechercheSimple(Cherche,Ens);If (NumErreur<>0)then exit;
If (cm_troncDeCone in Cherche^.codes) and ((Exp<>'')or(Ante<>''))then
   begin
	PourAutreRechercheAvecPermutationCouples(cm_troncDeCone);
	RechercheSimple(AutreReCherche,EnsAutreRecherche);
   Ens:=Ens+EnsAutreRecherche;
   DisposeCherche(AutreRecherche);
   end;
If (NumErreur<>0)then exit;
CreeLesOSSelonEnsNumOC(Cherche^.fig,Ens,LesOS,NbOS);
end{With Cherche^};end;
{____________________________________________________________________________}
begin
end.