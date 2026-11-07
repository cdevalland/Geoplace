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
{version delphi du 25/01/2001}
{PS: rajouté motCylindre,motPolyedreConvexe,motTroncDeCone}
unit GEexetes;
interface
uses Windows,Messages,SysUtils,BaseProc,BaseType,GEensCm,GEnumero,
	gEAtome,GEtype,GEctrl,GCconst,GEconst,GEctExpr,GeDetrob,GECreobj;
 {les numéros de phrases sont dans GEincH et les phrases dans GERappel.RC}
const
	tst_reussi=0;
	tst_phraseNonComprise=50;
	tst_objetInexistant=51;
	tst_inegauxParValeur=52;
	tst_egauxParValeurMaisNonParObjet=53;
	tst_ObjetsHS=54;
	tst_antecedentsManquants=55;
	tst_codeOUgenreIncorrect=56;
    tst_nonVariable=57;
    tst_PremierSeulHS=61;
    tst_DeuxiemeSeulHS=62;
    tst_ProblemeDeBorne=63; {pour les fonctions et les suites : bornes
    non cohérentes : pas des nombres ou hs ou pas des entiers naturels ...}
 type Int40=array[1..40] of integer;

function GETestParTexte(numFig:smallint;texte:Pchar):smallint;stdcall;
{valeur retournée par la fonction GETestParTexte
- 0 si le test est réussi,
- 50 si la phrase n'est pas reconnue ou si la 2° donnée n'est pas reconnue
	dans ce cas, la dll affiche un message d'erreur
-51 si l'objet #1 n'existe pas,
- 1 à 22 si l'objet #1 existe, mais que son genre ne convient pas pour #2
	dans ce cas le numero renvoyé est le genre de #1
- 52 si les objets sont inégaux même par valeur
- 53 si les objets sont égaux par valeur seulement et non par variable}

{-----------------------------------------------------------------}
implementation

uses geTest;

const parValeur=true;parObjet=false;

procedure LesnumOCDeGenre(fig:PfigureGeospace;numero:byte;genreRecu:byte;var ObjAdHoc:array40byte;var Nombre:byte);
var i:byte;
begin with fig^ do begin
Nombre:=0;

For i:=1 to NbOC do
    begin
    if (OC[i].genre=genreRecu)and(i<>numero) then
       begin
       Nombre:=Nombre+1;ObjAdHoc[nombre]:=i;
       end;
    end;
end;end;

function exeLigExistence(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee):byte;
var n1:byte;
begin with ligneEpluchee^ do begin
{contrôle de l'objet créé par l'élève}
controleObjetExistantSansGenre(fig,donneesEnOrdre[1],1,n1,codeErreurLigne);
if codeErreurLigne=0 then result:=tst_reussi else result:=tst_objetInexistant;
end;end;
{-----------------------------------------------------------------}
function exeLigExistenceValeurEgaleAPrecision(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee):byte;
type PVarLoc=^TvarLoc;
		TVarLoc=record
			LesNum:Array40byte;
			Nombre:byte;
            nom:chaine10;
            genre1,tolerance:byte;
            valeur:real;
            DonneesRegroupees:mot;
			end;
var VarLoc:PVarLoc;
    i,n1:byte;
begin
	New(VarLoc);
	With VarLoc^do
		begin
with fig^,ligneEpluchee^ do begin
{contrôle de l'objet créé par l'élève}
controleObjetExistantSansGenre(fig,donneesEnOrdre[1],1,n1,codeErreurLigne);
if codeErreurLigne<>0 then begin result:=tst_objetInexistant;dispose(VarLoc);exit;end;
genre1:=genreDonnee(fig,donneesEnOrdre[1]);
LesnumOCDeGenre(fig,n1,genre1,LesNum,Nombre);
if Nombre=0 then begin result:=tst_objetInexistant;dispose(VarLoc);exit;end;
{lecture de la tolérance}
calculValeurDonnee(fig,donneesEnOrdre[2],1,valeur,codeErreurLigne);
if (codeErreurLigne<>0)or(valeur<1)or(valeur>100) then begin
	nomConteste:=donneesEnOrdre[2];codeErreurLigne:=er_motNonReconnu;
	afficheMessageErreurN(codeErreurLigne);
	result:=tst_phraseNonComprise;dispose(VarLoc);exit;end;
tolerance:=round(valeur);
For i:=1 to Nombre do
    begin
      nom:=NomOCAvecVec(LesNum[i]);
      DonneesRegroupees:=donneesEnOrdre[1]+';'+nom;
      case egaliteStandard(fig,donneesRegroupees,genre1,tolerance,parValeur) of
	0:begin result:=tst_reussi;dispose(VarLoc);exit;end;
	{2:result:= tst_PremierSeulHS;
    3:result:= tst_DeuxiemeSeulHS}
    else result:=tst_inegauxParValeur;end;
    end;
end;
end;{VarLoc}dispose(VarLoc);
end;
{-----------------------------------------------------------------}
function exeLigExistenceValeurEgaleA(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee):byte;
type PVarLoc=^TvarLoc;
		TVarLoc=record
			LesNum:Array40byte;
			Nombre:byte;
            nom:chaine10;
            genre1:byte;
            valeur:real;
            DonneesRegroupees:mot;
			end;
var VarLoc:PVarLoc;
    i,n1:byte;

begin
	New(VarLoc);
	With VarLoc^do
		begin
with fig^,ligneEpluchee^ do begin
controleObjetExistantSansGenre(fig,donneesEnOrdre[1],1,n1,codeErreurLigne);
if codeErreurLigne<>0 then begin result:=tst_objetInexistant;dispose(VarLoc);exit;end;
genre1:=genreDonnee(fig,donneesEnOrdre[1]);
LesnumOCDeGenre(fig,n1,genre1,LesNum,Nombre);
if Nombre=0 then begin result:=tst_objetInexistant;dispose(VarLoc);exit;end;
For i:=1 to Nombre do
    begin
      nom:=NomOCAvecVec(LesNum[i]);
      DonneesRegroupees:=donneesEnOrdre[1]+';'+nom;
      case egaliteStandard(fig,donneesRegroupees,genre1,0,parValeur) of
	0:begin result:=tst_reussi;dispose(VarLoc);exit;end;
	{2:result:= tst_PremierSeulHS;
    3:result:= tst_DeuxiemeSeulHS}
    else result:=tst_inegauxParValeur;end;
    end;
end;
end;{VarLoc}dispose(VarLoc);
end;
{-----------------------------------------------------------------}
function exeLigExistenceEgaleAPrecision(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee):byte;
type PVarLoc=^TvarLoc;
		TVarLoc=record
			LesNum:Array40byte;
			Nombre:byte;
            nom:chaine10;
            Attente:Int40;
            genre1,tolerance:byte;
            valeur:real;
            DonneesRegroupees:mot;
			end;
var VarLoc:PVarLoc;
    i,n1:byte;

begin
	New(VarLoc);
	With VarLoc^do
		begin
with fig^,ligneEpluchee^ do begin
controleObjetExistantSansGenre(fig,donneesEnOrdre[1],1,n1,codeErreurLigne);
if codeErreurLigne<>0 then begin result:=tst_objetInexistant;dispose(VarLoc);exit;end;
genre1:=genreDonnee(fig,donneesEnOrdre[1]);
LesnumOCDeGenre(fig,n1,genre1,LesNum,Nombre);
if Nombre=0 then begin result:=tst_objetInexistant;dispose(VarLoc);exit;end;
{lecture de la tolérance}
calculValeurDonnee(fig,donneesEnOrdre[2],1,valeur,codeErreurLigne);
if (codeErreurLigne<>0)or(valeur<1)or(valeur>100) then begin
	nomConteste:=donneesEnOrdre[2];codeErreurLigne:=er_motNonReconnu;
	afficheMessageErreurN(codeErreurLigne);
	result:=tst_phraseNonComprise;dispose(VarLoc);exit;end;
tolerance:=round(valeur);
For i:=1 to Nombre do
    begin
      nom:=NomOCAvecVec(LesNum[i]);
      DonneesRegroupees:=donneesEnOrdre[1]+';'+nom;
      {test d'égalité par objet}
      case egaliteStandard(fig,donneesRegroupees,genre1,tolerance,parObjet) of
	  0:begin result:=tst_reussi;dispose(VarLoc);exit;end
      else begin
        if egaliteStandard(fig,donneesRegroupees,genre1,tolerance,parValeur)=0
        then begin Attente[i]:=tst_egauxParValeurMaisNonParObjet;end else
        Attente[i]:=tst_inegauxParValeur;
        end;{of else}
      end;{of case}
    end;
For i:=1 to Nombre do
    begin
     if Attente[i]=tst_egauxParValeurMaisNonParObjet then
      begin
       result:=tst_egauxParValeurMaisNonParObjet;dispose(VarLoc);exit;
      end;
    end;
Result:=tst_inegauxParValeur;
end;
end;{VarLoc}dispose(VarLoc);
end;
{-----------------------------------------------------------------}
function exeLigExistenceEgaleA(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee):byte;
type PVarLoc=^TvarLoc;
		TVarLoc=record
			LesNum:Array40byte;
			Nombre:byte;
            nom:chaine10;
            Attente:Int40;
            genre1:byte;
            DonneesRegroupees:mot;
			end;
var VarLoc:PVarLoc;
    i,n1:byte;

begin
	New(VarLoc);
	With VarLoc^do
		begin
with fig^,ligneEpluchee^ do begin
controleObjetExistantSansGenre(fig,donneesEnOrdre[1],1,n1,codeErreurLigne);
if codeErreurLigne<>0 then begin result:=tst_objetInexistant;dispose(VarLoc);exit;end;
genre1:=genreDonnee(fig,donneesEnOrdre[1]);
LesnumOCDeGenre(fig,n1,genre1,LesNum,Nombre);
if Nombre=0 then begin result:=tst_objetInexistant;dispose(VarLoc);exit;end;

For i:=1 to Nombre do
    begin
      nom:=NomOCAvecVec(LesNum[i]);
      {info(nom,'nom');
      info(DonneesEnOrdre[1],'DonneesEnOrdre[1]');}
      DonneesRegroupees:=donneesEnOrdre[1]+';'+nom;
      {info(DonnesRegroupees,'DonnesRegroupees'); }
      {test d'égalité par objet}
      case egaliteStandard(fig,donneesRegroupees,genre1,0,parObjet) of
	  0:begin result:=tst_reussi;
      {infonubox(i,'i');
      infonubox(n1,'n1'); }
      dispose(VarLoc);exit;end;
      else begin
        if egaliteStandard(fig,donneesRegroupees,genre1,0,parValeur)=0
        then begin Attente[i]:=tst_egauxParValeurMaisNonParObjet;end else
        Attente[i]:=tst_inegauxParValeur;
        end;{of else}
      end;{of case}
    end;
For i:=1 to Nombre do
    begin
     if Attente[i]=tst_egauxParValeurMaisNonParObjet then
      begin
       result:=tst_egauxParValeurMaisNonParObjet;dispose(VarLoc);exit;
      end;
    end;
Result:=tst_inegauxParValeur;
end;
end;{VarLoc}dispose(VarLoc);
end;
{-----------------------------------------------------------------}
function exeLigExistenceAvecAntecedents(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee):byte;
var n1,n2:byte;ensAnte,ensAnte2:byteSet;
begin with fig^,ligneEpluchee^ do begin
{contrôle de l'objet créé par l'élève}
controleObjetExistantSansGenre(fig,donneesEnOrdre[1],1,n1,codeErreurLigne);
if codeErreurLigne<>0 then begin result:=tst_objetInexistant;exit;end;
controleObjetExistantSansGenre(fig,donneesEnOrdre[2],1,n2,codeErreurLigne);
if codeErreurLigne<>0 then begin result:=tst_objetInexistant;exit;end;
{contrôle de la liste des antécédents}
controleEnSemble(fig,donneesEnOrdre[2],1,ensAnte,codeErreurLigne);
if codeErreurLigne<>0 then
  begin
   result:=tst_phraseNonComprise;
   nomConteste:=donneesEnOrdre[2];
   afficheMessageErreurN(er_motNonReconnu);
   exit;
  end;
ensembleAntecedents(fig,n1,ensAnte2);
if ensAnte-ensAnte2=[] then result:=tst_reussi
	else result:=tst_antecedentsManquants;
end;end;
{-----------------------------------------------------------------}
function exeLigExistenceAvecCode(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee):byte;
var i,n1:byte;codeVoulu:byte;
begin with fig^,ligneEpluchee^ do begin
{contrôle de l'objet créé par l'élève}

controleObjetExistantSansGenre(fig,donneesEnOrdre[1],1,n1,codeErreurLigne);
if codeErreurLigne<>0 then begin result:=tst_objetInexistant;exit;end;
{contrôle du code voulu}
codeVoulu:=0;

for i:=1 to 255 do
begin
if (i in ensCmMenuCreer)and
	(phraseDeNumero(i+basePhrCode)=donneesEnOrdre[2]) then begin
	codeVoulu:=i;break;end;
If i in EnsCmAnciensCodesGE then
   begin
    if phraseDeNumero(i+basePhrCodeBis)=donneesEnOrdre[2] then begin codeVoulu:=i;break;end;
   end;
end;
if codeVoulu=0 then
   begin
        result:=tst_phraseNonComprise;
        nomConteste:=donneesEnOrdre[2];
        afficheMessageErreurN(er_motNonReconnu);
        exit;
   end;
if fig^.OC[n1].code=codeVoulu then result:=tst_reussi

	else result:=tst_codeOUgenreIncorrect;
end;end;
{-----------------------------------------------------------------}
function exeLigExistenceDeGenre(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee):byte;
var motLu:mot;numMot:word;n1,genreVoulu:byte;
begin with fig^,ligneEpluchee^ do begin
{lecture du genre voulu}
isoleMot(donneesEnOrdre[2],motLu,numMot);
case numMot of
  MotPoint:genreVoulu:=ge_point;
  MotSegment:genreVoulu:=ge_segment;
	MotDroite:genreVoulu:=ge_droite;
	MotDemiDroite:genreVoulu:=ge_demiDroite;
	MotCercle:genreVoulu:=ge_cercle;
	MotArc:genreVoulu:=ge_arc;
	MotRepere:genreVoulu:=ge_repere;
	MotNombreReel:genreVoulu:=ge_scalaire;
	MotFonction:genreVoulu:=ge_fonction;
	MotUniteDeLongueur:genreVoulu:=ge_UniteDeLongueur;
  Motvecteur:genreVoulu:=ge_vecteur;
	MotTransformation:genreVoulu:=ge_transformation;
	MotCourbe:genreVoulu:=ge_courbe;
	MotAffichage:genreVoulu:=ge_affichage;
	MotCommande:genreVoulu:=ge_commande;
	MotSuite:genreVoulu:=ge_suite;
  MotFonctionA2Variables:genreVoulu:=ge_fonctionA2variables;
  MotFonctionA3Variables:genreVoulu:=ge_fonctionA3variables;
  MotPolyedreConvexe:genreVoulu:=ge_polyedreConvexe;
  MotPolygoneConvexe:genreVoulu:=ge_polygoneConvexe;
  MotSphere:genreVoulu:=ge_sphere;
  MotPlan:genreVoulu:=ge_plan;
  MotCylindre:genreVoulu:=ge_cylindre;
  MotCone:genreVoulu:=ge_cone;
	MotPatronPolyedre:genreVoulu:=ge_patronPolyedre;
  MotTroncDeCone:genreVoulu:=ge_troncDeCone;
	{MotCalotteSpherique:genreVoulu:=ge_calottespherique;}
	
	else begin nomConteste:=motLu;
		codeErreurLigne:=er_motNonReconnu;
		afficheMessageErreurN(codeErreurLigne);
		result:=tst_phraseNonComprise;exit;end;
	end;{of case}
{contrôle de l'objet créé par l'élève}
controleObjetExistantSansGenre(fig,donneesEnOrdre[1],1,n1,codeErreurLigne);
if codeErreurLigne<>0 then begin result:=tst_objetInexistant;exit;end;
{comparaison des genres}
if OC[n1].genre=genreVoulu then result:=tst_reussi else result:=tst_codeOUgenreIncorrect;
end;end;
{-----------------------------------------------------------------}
function TesteEgaliteCommun(fig:PfigureGeospace;ch1,ch2:mot;tolerance:byte;parValeurOuNon:boolean):byte;
var genre1,genre2:byte;i,NbOCavant:byte;nom1,nom2,nom1vec,nom2vec:chaine10;
vec,objHS,objRedef:boolean;

 procedure vireObjCree;
  begin with fig^ do if abs(NbOC-NbOCavant-1)<1E-1 then detruitSelection(fig,[NbOC]) else
if abs(NbOC-NbOCavant-2)<1E-1 then detruitSelection(fig,[NbOC,NbOC-1]) end;
begin with fig^ do begin
vec:=false;
if(pos('vec',ch1)>0)or(pos('vec',ch2)>0) then vec:=true;
NbOCavant:=NbOC;
{contrôle de l'objet 1}genre1:=genreDonnee(fig,ch1);
{contrôle de l'objet 2}genre2:=genreDonnee(fig,ch2);
if genre1=0 then
begin
	if (NbOC=NbOCmax) then begin
  	result:=tst_objetInexistant;exit;end;
	{recherche d'un nom inutilisé pour le nouvel objet}
  	for i:=0 to 255 do begin nom1:='Z'+chaine(i);nom1vec:='vec('+nom1+')';
    if (numOCSelonNomAvecVec(nom1)=0)and(numOCSelonNomAvecVec(nom1vec)=0) then break;end;
  if vec then nom1:=nom1vec;
	{création d'un nouvel objet}
  	signalerProblemes:=false;{si on ne veut pas le message d'erreur}
 	 if not creeObjetParTexte(fig,ch1+';'+nom1,1,cm_calculAlgebrique,nom1,objHS,objRedef) then
  	begin result:=tst_objetInexistant;signalerProblemes:=true;exit;end;
  	signalerProblemes:=true;
  	ch1:=nom1;{c'est le nouvel objet créé qui va être utilisé pour le test}
  	genre1:=OC[NbOC].genre;
end;
if genre2=0 then 
begin 
	if (NbOC=NbOCmax) then begin
  	result:=tst_objetInexistant;exit;end;
	{recherche d'un nom inutilisé pour le nouvel objet}
  	for i:=0 to 255 do begin nom2:='Z'+chaine(i);nom2vec:='vec('+nom2+')';
    if (numOCSelonNomAvecVec(nom2)=0)and(numOCSelonNomAvecVec(nom2vec)=0) then break;end;
  if vec then nom2:=nom2vec;
	{création d'un nouvel objet}
  	signalerProblemes:=false;{si on ne veut pas le message d'erreur}
 	 if not creeObjetParTexte(fig,ch2+';'+nom2,1,cm_calculAlgebrique,nom2,objHS,objRedef) then
  	begin result:=tst_objetInexistant;signalerProblemes:=true;exit;end;
  	signalerProblemes:=true;
  	ch2:=nom2;{c'est le nouvel objet créé qui va être utilisé pour le test}
  	genre2:=OC[NbOC].genre;
end;

{comparaison des genres}
if genre1<>genre2 then begin result:=tst_inegauxParValeur;vireObjCree;exit;end;
{tests}
case egaliteStandard(fig,ch1+';'+ch2,genre2,tolerance,parValeur) of
  0:if parValeurOuNon then begin result:=tst_reussi;vireObjCree;exit;end;
  1:begin result:=tst_inegauxParValeur;vireObjCree;exit;end;
  2:begin result:= tst_PremierSeulHS;vireObjCree;exit;end;
  3:begin result:=tst_DeuxiemeSeulHS;vireObjCree;exit;end;
  end;
case egaliteStandard(fig,ch1+';'+ch2,genre2,tolerance,parObjet) of
  0:result:=tst_reussi;
  1:result:=tst_egauxParValeurMaisNonParObjet;
  2:result:= tst_PremierSeulHS;
  3: result:=tst_DeuxiemeSeulHS;
  end;
vireObjCree;end;end;

{-----------------------------------------------------------------}
function exeLigEgaliteDesValeurs(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee):byte;
begin with ligneEpluchee^ do
result:=TesteEgaliteCommun(fig,donneesEnOrdre[1],donneesEnOrdre[2],0,parValeur);end;
{-----------------------------------------------------------------}
function exeLigEgaliteDesObjets(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee):byte;
begin with ligneEpluchee^ do
result:=TesteEgaliteCommun(fig,donneesEnOrdre[1],donneesEnOrdre[2],0,parObjet);end;
{-----------------------------------------------------------------}
function exeLigEgaliteDesValeursPrecision(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee):byte;
var tolerance:byte;valeur:real;
begin with fig^,ligneEpluchee^ do begin
{lecture de la tolérance}
calculValeurDonnee(fig,donneesEnOrdre[3],1,valeur,codeErreurLigne);
if (codeErreurLigne<>0)or(valeur<1)or(valeur>100) then begin
	nomConteste:=donneesEnOrdre[3];codeErreurLigne:=er_motNonReconnu;
	afficheMessageErreurN(codeErreurLigne);
	result:=tst_phraseNonComprise;exit;end;
tolerance:=round(valeur);
result:=TesteEgaliteCommun(fig,donneesEnOrdre[1],donneesEnOrdre[2],tolerance,parValeur);
end;end;
{-----------------------------------------------------------------}
function exeLigEgaliteDesObjetsPrecision(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee):byte;
var tolerance:byte;valeur:real;
begin with fig^,ligneEpluchee^ do begin
{lecture de la tolérance}
calculValeurDonnee(fig,donneesEnOrdre[3],1,valeur,codeErreurLigne);
if (codeErreurLigne<>0)or(valeur<1)or(valeur>100) then begin
	nomConteste:=donneesEnOrdre[3];codeErreurLigne:=er_motNonReconnu;
	afficheMessageErreurN(codeErreurLigne);
	result:=tst_phraseNonComprise;exit;end;
tolerance:=round(valeur);
result:=TesteEgaliteCommun(fig,donneesEnOrdre[1],donneesEnOrdre[2],tolerance,parObjet);
end;end;

{-----------------------------------------------------------------}
function exeLigEgaliteDesValeursDesFonctions(fig:PfigureGeospace;
				 ligneEpluchee:PligneEpluchee):byte;
var genre1,genre2:byte;valeur:real;
begin with fig^,ligneEpluchee^ do begin
{contrôle de la fonction 1}
genre1:=genreDonnee(fig,donneesEnOrdre[1]);
{info('','passage dans GPexetes');}
if genre1=0 then begin result:=tst_objetInexistant;exit;end;
if (genre1<>ge_fonction)and (genre1<>ge_suite) then
   begin
        nomConteste:=donneesEnOrdre[1];
		result:=tst_phraseNonComprise;
		afficheMessageErreurN(er_motNonReconnu);exit;
   end;
{contrôle de l'objet 2}
genre2:=genreDonnee(fig,donneesEnOrdre[2]);
if genre2=0 then begin result:=tst_objetInexistant;exit;end;
if genre2<>genre1 then
   begin
        nomConteste:=donneesEnOrdre[2];
		result:=tst_phraseNonComprise;
		afficheMessageErreurN(er_motNonReconnu);exit;
   end;

{lecture des bornes}
calculValeurDonnee(fig,donneesEnOrdre[3],1,valeur,codeErreurLigne);
if (codeErreurLigne<>0) then begin
	nomConteste:=donneesEnOrdre[3];codeErreurLigne:=er_motNonReconnu;
	afficheMessageErreurN(codeErreurLigne);
	result:=tst_phraseNonComprise;exit;end;
calculValeurDonnee(fig,donneesEnOrdre[4],1,valeur,codeErreurLigne);
if (codeErreurLigne<>0) then begin
	nomConteste:=donneesEnOrdre[4];codeErreurLigne:=er_motNonReconnu;
	afficheMessageErreurN(codeErreurLigne);
	result:=tst_phraseNonComprise;exit;end;
{test d'égalité par valeur}
case egaliteStandard(fig,donneesRegroupees,genre1,0,parValeur) of
	0:result:=tst_reussi;
	2:result:= tst_PremierSeulHS;
  3:result:= tst_DeuxiemeSeulHS;
  4:result:=tst_ProblemeDeBorne;
	else result:=tst_inegauxParValeur;end;
end;end;
{-----------------------------------------------------------------}
function exeLigEgaliteDesValeursDesFonctionsPrecision(fig:PfigureGeospace;
				 ligneEpluchee:PligneEpluchee):byte;
var genre1,genre2,tolerance:byte;valeur:real;
begin with fig^,ligneEpluchee^ do begin
{contrôle de la fonction 1}
genre1:=genreDonnee(fig,donneesEnOrdre[1]);
if genre1=0 then begin result:=tst_objetInexistant;exit;end;
if (genre1<>ge_fonction)and (genre1<>ge_suite) then
   begin
        nomConteste:=donneesEnOrdre[1];
		result:=tst_phraseNonComprise;
		afficheMessageErreurN(er_motNonReconnu);exit;
   end;
{contrôle de l'objet 2}
genre2:=genreDonnee(fig,donneesEnOrdre[2]);
if genre2=0 then begin result:=tst_objetInexistant;exit;end;
if genre2<>genre1 then
   begin
        nomConteste:=donneesEnOrdre[2];
		result:=tst_phraseNonComprise;
		afficheMessageErreurN(er_motNonReconnu);exit;
   end;
{lecture des bornes}
calculValeurDonnee(fig,donneesEnOrdre[3],1,valeur,codeErreurLigne);
if (codeErreurLigne<>0) then begin
	nomConteste:=donneesEnOrdre[3];codeErreurLigne:=   er_motNonReconnu;
	afficheMessageErreurN(codeErreurLigne);
	result:=tst_phraseNonComprise;exit;end;
calculValeurDonnee(fig,donneesEnOrdre[4],1,valeur,codeErreurLigne);
if (codeErreurLigne<>0) then begin
	nomConteste:=donneesEnOrdre[4];codeErreurLigne:=er_motNonReconnu;
	afficheMessageErreurN(codeErreurLigne);
	result:=tst_phraseNonComprise;exit;end;
{lecture de la tolérance}
calculValeurDonnee(fig,donneesEnOrdre[5],1,valeur,codeErreurLigne);
if (codeErreurLigne<>0)or(valeur<1)or(valeur>100) then begin
	nomConteste:=donneesEnOrdre[5];codeErreurLigne:=er_motNonReconnu;
	afficheMessageErreurN(codeErreurLigne);
	result:=tst_phraseNonComprise;exit;end;
tolerance:=round(valeur);
{on retire la tolérance des données regroupées}
donneesRegroupees:=donneesEnOrdre[1]+';'+donneesEnOrdre[2]+';'
+donneesEnOrdre[3]+';'+donneesEnOrdre[4];
{test d'égalité par valeur}
case egaliteStandard(fig,donneesRegroupees,genre1,tolerance,parValeur) of
	0:result:=tst_reussi;
	2:result:= tst_PremierSeulHS;
  3:result:= tst_DeuxiemeSeulHS;
  4:result:=tst_ProblemeDeBorne;
	else result:=tst_inegauxParValeur;end;
end;end;
{-----------------------------------------------------------------}
function exeLigEgaliteDesFonctions(fig:PfigureGeospace;
				 ligneEpluchee:PligneEpluchee):byte;
var genre1,genre2:byte;valeur:real;
begin with fig^,ligneEpluchee^ do begin
{contrôle de la fonction 1}
genre1:=genreDonnee(fig,donneesEnOrdre[1]);
if genre1=0 then begin result:=tst_objetInexistant;exit;end;
if (genre1<>ge_fonction)and (genre1<>ge_suite) then
   begin
        nomConteste:=donneesEnOrdre[1];
		result:=tst_phraseNonComprise;
		afficheMessageErreurN(er_motNonReconnu);exit;
   end;
{contrôle de l'objet 2}
genre2:=genreDonnee(fig,donneesEnOrdre[2]);
if genre2=0 then begin result:=tst_objetInexistant;exit;end;
if genre2<>genre1 then
   begin
        nomConteste:=donneesEnOrdre[2];
		result:=tst_phraseNonComprise;
		afficheMessageErreurN(er_motNonReconnu);exit;
   end;
{lecture des bornes}
calculValeurDonnee(fig,donneesEnOrdre[3],1,valeur,codeErreurLigne);
if (codeErreurLigne<>0) then begin
	nomConteste:=donneesEnOrdre[3];codeErreurLigne:=er_motNonReconnu;
	afficheMessageErreurN(codeErreurLigne);
	result:=tst_phraseNonComprise;exit;end;
calculValeurDonnee(fig,donneesEnOrdre[4],1,valeur,codeErreurLigne);
if (codeErreurLigne<>0) then begin
	nomConteste:=donneesEnOrdre[4];codeErreurLigne:=er_motNonReconnu;
	afficheMessageErreurN(codeErreurLigne);
	result:=tst_phraseNonComprise;exit;end;
{test d'égalité par valeur}
if egaliteStandard(fig,donneesRegroupees,genre2,0,parValeur)=1
 then begin result:=tst_inegauxParValeur;exit;end;
if egaliteStandard(fig,donneesRegroupees,genre2,0,parValeur)=2
 then begin result:=tst_PremierSeulHS;exit;end;
if egaliteStandard(fig,donneesRegroupees,genre2,0,parValeur)=3
 then begin result:=tst_DeuxiemeSeulHS;exit;end;
{test d'égalité par objet}
case egaliteStandard(fig,donneesRegroupees,genre2,0,parObjet) of
	0:result:=tst_reussi;
	2:result:= tst_PremierSeulHS;
  3:result:= tst_DeuxiemeSeulHS;
  4:result:=tst_ProblemeDeBorne;
    else result:=tst_egauxParValeurMaisNonParObjet;end;

end;end;
{-----------------------------------------------------------------}
function exeLigEgaliteDesFonctionsPrecision(fig:PfigureGeospace;
				 ligneEpluchee:PligneEpluchee):byte;
var genre1,genre2,tolerance:byte;valeur:real;
begin with fig^,ligneEpluchee^ do begin
{contrôle de la fonction 1}
genre1:=genreDonnee(fig,donneesEnOrdre[1]);
if genre1=0 then begin result:=tst_objetInexistant;exit;end;
if (genre1<>ge_fonction)and (genre1<>ge_suite) then
   begin
        nomConteste:=donneesEnOrdre[1];
		result:=tst_phraseNonComprise;
		afficheMessageErreurN(er_motNonReconnu);exit;
   end;
{contrôle de l'objet 2}
genre2:=genreDonnee(fig,donneesEnOrdre[2]);
if genre2=0 then begin result:=tst_objetInexistant;exit;end;
if genre2<>genre1 then
   begin
        nomConteste:=donneesEnOrdre[2];
		result:=tst_phraseNonComprise;
		afficheMessageErreurN(er_motNonReconnu);exit;
   end;
{lecture des bornes}
calculValeurDonnee(fig,donneesEnOrdre[3],1,valeur,codeErreurLigne);
if (codeErreurLigne<>0) then begin
	nomConteste:=donneesEnOrdre[3];codeErreurLigne:=er_motNonReconnu;
	afficheMessageErreurN(codeErreurLigne);
	result:=tst_phraseNonComprise;exit;end;
calculValeurDonnee(fig,donneesEnOrdre[4],1,valeur,codeErreurLigne);
if (codeErreurLigne<>0) then begin
	nomConteste:=donneesEnOrdre[4];codeErreurLigne:=er_motNonReconnu;
	afficheMessageErreurN(codeErreurLigne);
	result:=tst_phraseNonComprise;exit;end;
{lecture de la tolérance}
calculValeurDonnee(fig,donneesEnOrdre[5],1,valeur,codeErreurLigne);
if (codeErreurLigne<>0)or(valeur<1)or(valeur>100) then begin
	nomConteste:=donneesEnOrdre[5];codeErreurLigne:=er_motNonReconnu;
	afficheMessageErreurN(codeErreurLigne);
	result:=tst_phraseNonComprise;exit;end;
tolerance:=round(valeur);
{on retire la tolérance des données regroupées}
donneesRegroupees:=donneesEnOrdre[1]+';'+donneesEnOrdre[2]+';'
+donneesEnOrdre[3]+';'+donneesEnOrdre[4];
{test d'égalité par valeur}
if egaliteStandard(fig,donneesRegroupees,genre2,tolerance,parValeur)=1
 then begin result:=tst_inegauxParValeur;exit;end;
if egaliteStandard(fig,donneesRegroupees,genre2,tolerance,parValeur)=2
 then begin result:=tst_PremierSeulHS;exit;end;
if egaliteStandard(fig,donneesRegroupees,genre2,tolerance,parValeur)=3
 then begin result:=tst_DeuxiemeSeulHS;exit;end;
{test d'égalité par objet}
case egaliteStandard(fig,donneesRegroupees,genre2,tolerance,parObjet) of
	0:result:=tst_reussi;
	2:result:= tst_PremierSeulHS;
  3:result:= tst_DeuxiemeSeulHS;
  4:result:=tst_ProblemeDeBorne;
    else result:=tst_egauxParValeurMaisNonParObjet;end;
end;end;
{-----------------------------------------------------------------}
function exeLigValeurDuPointSurValeurDe(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee):byte;
var genre1,genre2:byte;
begin with fig^,ligneEpluchee^ do begin
{contrôle du point}

genre1:=genreDonnee(fig,donneesEnOrdre[1]);
if genre1=0 then begin result:=tst_objetInexistant;exit;end;
if genre1<>ge_point then
   begin
        nomConteste:=donneesEnOrdre[1];
		result:=tst_phraseNonComprise;
		afficheMessageErreurN(er_motNonReconnu);exit;
   end;
{contrôle de l'objet 2}
genre2:=genreDonnee(fig,donneesEnOrdre[2]);
if genre2=0 then begin result:=tst_objetInexistant;exit;end;
if not(genre2 in [ge_segment,ge_droite,ge_demiDroite,ge_cercle,ge_arc,
	ge_sphere,ge_plan]) then begin nomConteste:=donneesEnOrdre[2];
		result:=tst_phraseNonComprise;
		afficheMessageErreurN(er_motNonReconnu);exit;end;
{test d'appartenance par valeur}
case PointSur(fig,donneesRegroupees,genre2,0,parValeur) of
	0:result:=tst_reussi;
	2:result:=tst_ObjetsHS;
	else result:=tst_inegauxParValeur;end;
end;end;
{-----------------------------------------------------------------}
function exeLigPointSur(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee):byte;
var genre1,genre2:byte;
begin with fig^,ligneEpluchee^ do begin
{contrôle du point}
{info('on entre','exeLig');}
genre1:=genreDonnee(fig,donneesEnOrdre[1]);
if genre1=0 then begin result:=tst_objetInexistant;exit;end;
if genre1<>ge_point then
   begin
        nomConteste:=donneesEnOrdre[1];
		result:=tst_phraseNonComprise;
		afficheMessageErreurN(er_motNonReconnu);exit;
   end;

{contrôle de l'objet 2}
genre2:=genreDonnee(fig,donneesEnOrdre[2]);
if genre2=0 then begin result:=tst_objetInexistant;exit;end;
if not(genre2 in [ge_segment,ge_droite,ge_demiDroite,ge_cercle,ge_arc,
	ge_sphere,ge_plan]) then begin nomConteste:=donneesEnOrdre[2];
		result:=tst_phraseNonComprise;
		afficheMessageErreurN(er_motNonReconnu);exit;end;

 {infoNuBox(genre2,'genre2');}
{test }
result:=tst_egauxParValeurMaisNonParObjet;{en attente}
{test d'appartenance par valeur}
if PointSur(fig,donneesRegroupees,genre2,0,parValeur)=1
 then begin result:=tst_inegauxParValeur;exit;end;
if PointSur(fig,donneesRegroupees,genre2,0,parValeur)=2
 then result:=tst_ObjetsHS;
{test d'appartenance par objet}
if PointSur(fig,donneesRegroupees,genre2,0,parObjet)=0
then result:=tst_reussi;
end;end;
{-----------------------------------------------------------------}
function exeLigValeurDuPointSurValeurDePrecision(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee):byte;
var genre1,genre2,tolerance:byte;valeur:real;
begin with fig^,ligneEpluchee^ do begin
{contrôle du point}
genre1:=genreDonnee(fig,donneesEnOrdre[1]);
if genre1=0 then begin result:=tst_objetInexistant;exit;end;
if genre1<>ge_point then
   begin
        nomConteste:=donneesEnOrdre[1];
		result:=tst_phraseNonComprise;
		afficheMessageErreurN(er_motNonReconnu);exit;
   end;
{contrôle de l'objet 2}
genre2:=genreDonnee(fig,donneesEnOrdre[2]);
if genre2=0 then begin result:=tst_objetInexistant;exit;end;
if not(genre2 in [ge_segment,ge_droite,ge_demiDroite,ge_cercle,ge_arc,
	ge_sphere,ge_plan]) then begin nomConteste:=donneesEnOrdre[2];
		result:=tst_phraseNonComprise;
		afficheMessageErreurN(er_motNonReconnu);exit;end;
{lecture de la tolérance}
calculValeurDonnee(fig,donneesEnOrdre[3],1,valeur,codeErreurLigne);
if (codeErreurLigne<>0)or(valeur<1)or(valeur>100) then begin
	nomConteste:=donneesEnOrdre[3];codeErreurLigne:=er_motNonReconnu;
	afficheMessageErreurN(codeErreurLigne);
	result:=tst_phraseNonComprise;exit;end;
tolerance:=round(valeur);
{on retire la tolérance des données regroupées}
donneesRegroupees:=donneesEnOrdre[1]+';'+donneesEnOrdre[2];
{test d'appartenance par valeur}
case PointSur(fig,donneesRegroupees,genre2,tolerance,parValeur) of
	0:result:=tst_reussi;
	2:result:= tst_ObjetsHS;
	else result:=tst_inegauxParValeur;end;
end;end;
{-----------------------------------------------------------------}
function exeLigPointSurPrecision(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee):byte;
var genre1,genre2,tolerance:byte;valeur:real;
begin with fig^,ligneEpluchee^ do begin
{contrôle du point}
genre1:=genreDonnee(fig,donneesEnOrdre[1]);
if genre1=0 then begin result:=tst_objetInexistant;exit;end;
if genre1<>ge_point then
   begin
        nomConteste:=donneesEnOrdre[1];
		result:=tst_phraseNonComprise;
		afficheMessageErreurN(er_motNonReconnu);exit;
   end;
{contrôle de l'objet 2}
genre2:=genreDonnee(fig,donneesEnOrdre[2]);
if genre2=0 then begin result:=tst_objetInexistant;exit;end;
if not(genre2 in [ge_segment,ge_droite,ge_demiDroite,ge_cercle,ge_arc,
	ge_sphere,ge_plan]) then begin nomConteste:=donneesEnOrdre[2];
		result:=tst_phraseNonComprise;
		afficheMessageErreurN(er_motNonReconnu);exit;end;
{lecture de la tolérance}
calculValeurDonnee(fig,donneesEnOrdre[3],1,valeur,codeErreurLigne);
if (codeErreurLigne<>0)or(valeur<1)or(valeur>100) then begin
	nomConteste:=donneesEnOrdre[3];codeErreurLigne:=er_motNonReconnu;
	afficheMessageErreurN(codeErreurLigne);
	result:=tst_phraseNonComprise;exit;end;
tolerance:=round(valeur);
{on retire la tolérance des données regroupées}
donneesRegroupees:=donneesEnOrdre[1]+';'+donneesEnOrdre[2];
{test }
result:=tst_egauxParValeurMaisNonParObjet;{en attente}
{test d'appartenance par valeur}
if PointSur(fig,donneesRegroupees,genre2,tolerance,parValeur)=1
 then begin result:=tst_inegauxParValeur;exit;end;
if PointSur(fig,donneesRegroupees,genre2,tolerance,parValeur)=2
 then result:=tst_ObjetsHS;
{test d'appartenance par objet}
if PointSur(fig,donneesRegroupees,genre2,tolerance,parObjet)=0
then result:=tst_reussi;
end;end;

{-----------------------------------------------------------------}
function exeLigVariable(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee;TypeVar:byte):byte;
var i,n1:byte;codeVoulu:byte;
begin with fig^,ligneEpluchee^ do begin
{contrôle de l'objet}
controleObjetExistantSansGenre(fig,donneesEnOrdre[1],1,n1,codeErreurLigne);
if codeErreurLigne<>0 then begin result:=tst_objetInexistant;exit;end;
Case EstVariable(fig,donneesEnOrdre[1],TypeVar) of
        0:result:=tst_reussi;
        1:result:=tst_nonVariable;
end;
end;end;
{essai}
{-----------------------------------------------------------------}
function exeLigPositionRelativeDesValeurs(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee;typeposition:byte;
    premiergenre,deuxiemegenre:byte):byte;
var genre1,genre2:byte;
begin with fig^,ligneEpluchee^ do begin
{contrôle de  1}
genre1:=genreDonnee(fig,donneesEnOrdre[1]);
if genre1=0 then begin result:=tst_objetInexistant;exit;end;
if genre1<>premiergenre then begin
	nomConteste:=donneesEnOrdre[1];result:=tst_phraseNonComprise;
	afficheMessageErreurN(er_motNonReconnu);exit;end;
{contrôle de la droite 2}
genre2:=genreDonnee(fig,donneesEnOrdre[2]);
if genre2=0 then begin result:=tst_objetInexistant;exit;end;
if genre2<>deuxiemegenre then begin
	nomConteste:=donneesEnOrdre[2];result:=tst_phraseNonComprise;
	afficheMessageErreurN(er_motNonReconnu);exit;end;
{test de position relative par valeur}
case PositionRelative(fig,donneesRegroupees,typeposition,0,parValeur) of
	0:result:=tst_reussi;
	2:result:= tst_ObjetsHS;
	else result:=tst_inegauxParValeur;end;
end;end;
{-----------------------------------------------------------------}
function exeLigPositionRelative(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee;typeposition:byte;
    premiergenre,deuxiemegenre:byte):byte;
var genre1,genre2:byte;
begin with fig^,ligneEpluchee^ do begin
{contrôle de la droite 1}
genre1:=genreDonnee(fig,donneesEnOrdre[1]);
if genre1=0 then begin result:=tst_objetInexistant;exit;end;
if genre1<>premiergenre then begin
	nomConteste:=donneesEnOrdre[1];result:=tst_phraseNonComprise;
	afficheMessageErreurN(er_motNonReconnu);exit;end;
{contrôle de la droite 2}
genre2:=genreDonnee(fig,donneesEnOrdre[2]);
if genre2=0 then begin result:=tst_objetInexistant;exit;end;
if genre2<>deuxiemegenre then begin
	nomConteste:=donneesEnOrdre[2];result:=tst_phraseNonComprise;
	afficheMessageErreurN(er_motNonReconnu);exit;end;
    {test }
result:=tst_egauxParValeurMaisNonParObjet;{en attente}
    {test de position relative par valeur}
if PositionRelative(fig,donneesRegroupees,typeposition,0,parValeur)=1
 then begin result:=tst_inegauxParValeur;exit;end;
if PositionRelative(fig,donneesRegroupees,typeposition,0,parValeur)=2
 then result:=tst_ObjetsHS;
{test de position relative par objet}
if PositionRelative(fig,donneesRegroupees,typeposition,0,parObjet)=0
 then result:=tst_reussi;
end;end;
{-----------------------------------------------------------------}
function exeLigPositionRelativeDesValeursPrecision(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee;typeposition:byte;
    premiergenre,deuxiemegenre:byte):byte;
var genre1,genre2,tolerance:byte;valeur:real;
begin with fig^,ligneEpluchee^ do begin
{contrôle de la droite 1}
genre1:=genreDonnee(fig,donneesEnOrdre[1]);
if genre1=0 then begin result:=tst_objetInexistant;exit;end;
if genre1<>premiergenre then begin
	nomConteste:=donneesEnOrdre[1];result:=tst_phraseNonComprise;
	afficheMessageErreurN(er_motNonReconnu);exit;end;
{contrôle de la droite 2}
genre2:=genreDonnee(fig,donneesEnOrdre[2]);
if genre2=0 then begin result:=tst_objetInexistant;exit;end;
if genre2<>deuxiemegenre then begin
	nomConteste:=donneesEnOrdre[2];result:=tst_phraseNonComprise;
	afficheMessageErreurN(er_motNonReconnu);exit;end;
{lecture de la tolérance}
calculValeurDonnee(fig,donneesEnOrdre[3],1,valeur,codeErreurLigne);
if (codeErreurLigne<>0)or(valeur<1)or(valeur>100) then begin
	nomConteste:=donneesEnOrdre[3];codeErreurLigne:=er_motNonReconnu;
	afficheMessageErreurN(codeErreurLigne);
	result:=tst_phraseNonComprise;exit;end;
tolerance:=round(valeur);
{on retire la tolérance des données regroupées}
donneesRegroupees:=donneesEnOrdre[1]+';'+donneesEnOrdre[2];
{test de position relative par valeur}
case PositionRelative
		(fig,donneesRegroupees,typeposition,tolerance,parValeur) of
	0:result:=tst_reussi;
	2:result:= tst_ObjetsHS;
	else result:=tst_inegauxParValeur;end;
end;end;
{-----------------------------------------------------------------}
function exeLigPositionRelativePrecision(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee;typeposition:byte;
    premiergenre,deuxiemegenre:byte):byte;
var genre1,genre2,tolerance:byte;valeur:real;
begin with fig^,ligneEpluchee^ do begin
{contrôle de la droite 1}
genre1:=genreDonnee(fig,donneesEnOrdre[1]);
if genre1=0 then begin result:=tst_objetInexistant;exit;end;
if genre1<>premiergenre then begin
	nomConteste:=donneesEnOrdre[1];result:=tst_phraseNonComprise;
	afficheMessageErreurN(er_motNonReconnu);exit;end;
{contrôle de la droite 2}
genre2:=genreDonnee(fig,donneesEnOrdre[2]);
if genre2=0 then begin result:=tst_objetInexistant;exit;end;
if genre2<>deuxiemegenre then begin
	nomConteste:=donneesEnOrdre[2];result:=tst_phraseNonComprise;
	afficheMessageErreurN(er_motNonReconnu);exit;end;
{lecture de la tolérance}
calculValeurDonnee(fig,donneesEnOrdre[3],1,valeur,codeErreurLigne);
if (codeErreurLigne<>0)or(valeur<1)or(valeur>100) then begin
	nomConteste:=donneesEnOrdre[3];codeErreurLigne:=er_motNonReconnu;
	afficheMessageErreurN(codeErreurLigne);
	result:=tst_phraseNonComprise;exit;end;
tolerance:=round(valeur);
{on retire la tolérance des données regroupées}
donneesRegroupees:=donneesEnOrdre[1]+';'+donneesEnOrdre[2];
{test de position relative par valeur}
{test }
result:=tst_egauxParValeurMaisNonParObjet;{en attente}
    {test de position relative par valeur}
if PositionRelative(fig,donneesRegroupees,typeposition,tolerance,parValeur)=1
 then begin result:=tst_inegauxParValeur;exit;end;
if PositionRelative(fig,donneesRegroupees,typeposition,tolerance,parValeur)=2
 then result:=tst_ObjetsHS;
{test de position relative par objet}
if PositionRelative(fig,donneesRegroupees,typeposition,tolerance,parObjet)=0
 then result:=tst_reussi;
end;end;
{-------------------------------------------------------------------}
function exeLigMemesAntecedentsDirects(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee):byte;
var i,n1,n2:byte;
ens1,ens2:byteSet;
begin with fig^,ligneEpluchee^ do begin
{contrôle des objets}
controleObjetExistantSansGenre(fig,donneesEnOrdre[1],1,n1,codeErreurLigne);
if codeErreurLigne<>0 then begin result:=tst_objetInexistant;exit;end;
{contrôle de l'objet 2}
controleObjetExistantSansGenre(fig,donneesEnOrdre[2],1,n2,codeErreurLigne);
if codeErreurLigne<>0 then begin result:=tst_objetInexistant;exit;end;
EnsembleAntecedents(fig,n1,ens1);
EnsembleAntecedents(fig,n2,ens2);
if ens1=ens2 then result:=tst_reussi else result:=tst_inegauxParValeur;
end;end;
{-----------------------------------------------------------------}
function TesteInEgaliteCommun(fig:PfigureGeospace;ch1,ch2:mot;parValeurOuNon:boolean):byte;
var genre1,genre2:byte;i,NbOCavant:byte;nom1,nom2:chaine10;objHS,objRedef:boolean;
    constanteDeChoix:byte;
  procedure vireObjCree;
  begin with fig^ do if abs(NbOC-NbOCavant-1)<1E-1 then detruitSelection(fig,[NbOC]) else
if abs(NbOC-NbOCavant-2)<1E-1 then detruitSelection(fig,[NbOC,NbOC-1]) end;
begin with fig^ do begin

NbOCavant:=NbOC;
ConstantedeChoix:=Inferieur_A;
{contrôle de l'objet 1}genre1:=genreDonnee(fig,ch1);
{contrôle de l'objet 2}genre2:=genreDonnee(fig,ch2);
if genre1=0 then
begin
	if (NbOC=NbOCmax) then begin
  	result:=tst_objetInexistant;exit;end;
	{recherche d'un nom inutilisé pour le nouvel objet}
  	for i:=0 to 255 do begin nom1:='Z'+chaine(i);
 	if (numOCSelonNomAvecVec(nom1)=0) then break;end;
	{création d'un nouvel objet}
  	signalerProblemes:=false;{si on ne veut pas le message d'erreur}
 	 if not creeObjetParTexte(fig,ch1+';'+nom1,1,cm_calculAlgebrique,nom1,objHS,objRedef) then
  	begin result:=tst_objetInexistant;signalerProblemes:=true;exit;end;
  	signalerProblemes:=true;
  	ch1:=nom1;{c'est le nouvel objet créé qui va être utilisé pour le test}
  	genre1:=OC[NbOC].genre;
end;
if genre2=0 then 
begin 
	if (NbOC=NbOCmax) then begin
  	result:=tst_objetInexistant;exit;end;
	{recherche d'un nom inutilisé pour le nouvel objet}
  	for i:=0 to 255 do begin nom2:='Z'+chaine(i);
    	if (numOCSelonNomAvecVec(nom2)=0) then break;end;
	{création d'un nouvel objet}
  	signalerProblemes:=false;{si on ne veut pas le message d'erreur}
 	 if not creeObjetParTexte(fig,ch2+';'+nom2,1,cm_calculAlgebrique,nom2,objHS,objRedef) then
  	begin result:=tst_objetInexistant;signalerProblemes:=true;exit;end;
  	signalerProblemes:=true;
  	ch2:=nom2;{c'est le nouvel objet créé qui va être utilisé pour le test}
  	genre2:=OC[NbOC].genre;
end;
{controle des genres}
if (genre1<>ge_scalaire)or (genre2<>ge_scalaire)then begin result:=tst_codeOUgenreIncorrect;vireObjCree;exit;end;
{tests}
case OrdreNombres(fig,ch1+';'+ch2,ConstanteDeChoix,parValeur) of
  0:if parValeurOuNon then begin result:=tst_reussi;vireObjCree;exit;end;
  1:begin result:=tst_inegauxParValeur;vireObjCree;exit;end;
	2:begin result:= tst_PremierSeulHS;vireObjCree;exit;end;
  3:begin result:=tst_DeuxiemeSeulHS;vireObjCree;exit;end;
  end;
case OrdreNombres(fig,ch1+';'+ch2,ConstanteDeChoix,parObjet) of
  0:result:=tst_reussi;
  1:result:=tst_egauxParValeurMaisNonParObjet;
	2:result:= tst_PremierSeulHS;
  3:result:=tst_DeuxiemeSeulHS;
  end;
vireObjCree;end;end;
{------------------------------------------------------------------}
function exeLigOrdreCroissantDesValeursDesNombres(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee):byte;
begin with ligneEpluchee^ do
result:=TesteInEgaliteCommun(fig,donneesEnOrdre[1],donneesEnOrdre[2],parValeur);end;
{------------------------------------------------------------------}
function exeLigOrdreCroissantDesNombres(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee):byte;
begin with ligneEpluchee^ do
result:=TesteInEgaliteCommun(fig,donneesEnOrdre[1],donneesEnOrdre[2],parObjet);end;
{-----------------------------------------------------------------}
function exeLigExpressionAlgebrique(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee):byte;
var expr:Pformule;
    codeErreur:word;
const nivControle=1;
begin with fig^,ligneEpluchee^ do begin
codeErreur:=0;
new(expr);
with expr^ do begin niveauControleExp:=nivControle;NbVarMu:=0;
  texteformule:=donneesEnOrdre[1];
	{5/a/numérique}genreResultat:=ge_scalaire;
	analyseExpression(fig,expr,false,codeErreur);
	if codeErreur<er_lim then result:=tst_reussi else result:=tst_codeOUgenreIncorrect;
		dispose(expr);exit;end;
    end;end;
	{5/b/vectorielle}{genreResultat:=ge_vecteur;
	analyseExpression(fig,expr,false,codeErreur);
	if codeErreur<er_lim then begin result:=ge_vecteur;
		dispose(expr);exit;end;
	{5/c/condition}{genreResultat:=ge_condition;
	analyseExpression(fig,expr,false,codeErreur);
	if codeErreur<er_lim then begin result:=ge_condition;
		dispose(expr);exit;end;
	end;{with expr^}
{dispose(expr);
 infonubox(1,'procédure non faite');
 case ensembleSimplifiable(DonneesEnOrdre[1]) of
 err_Aincorrect:result:=tst_PasUnEnsemble;
 err_simplifiable:result:=tst_EnsembleSimplifiable;
 0:result:=tst_reussi;

end;
end;end;
{-----------------------------------------------------------------}
function exeLigExpressionVectorielle(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee):byte;
var expr:Pformule;
    codeErreur:word;
const nivControle=1;
begin with fig^,ligneEpluchee^ do begin
codeErreur:=0;
new(expr);
with expr^ do begin niveauControleExp:=nivControle;NbVarMu:=0;
  texteformule:=donneesEnOrdre[1];
	{5/a/numérique}genreResultat:=ge_vecteur;
	analyseExpression(fig,expr,false,codeErreur);
	if codeErreur<er_lim then result:=tst_reussi else result:=tst_codeOUgenreIncorrect;
		dispose(expr);exit;end;
    end;end;
{-----------------------------------------------------------------}
function GETestParTexte(numFig:smallint;texte:Pchar):smallint;
var ligneEpluchee:PligneEpluchee;
begin if not existeFigureDeNumero(numFig) then exit;
new(ligneEpluchee);with ligneEpluchee^ do begin
ligneComplete:=strpas(texte);
prepareEplucheLigne;eplucheLigne;
{infonubox(numeroPhrase,'numeroPhrase');
infonubox(phraseDeTestMin,'phraseDeTestMin');
infonubox(phraseDeTestMin+31,'phraseDeTestMin+31');}
if (codeErreurLigne<>0)or(numeroPhrase<phraseDeTestMin)
	or(numeroPhrase>phraseDeTestMax) then begin
	info(strpas(texte),'Phrase de test non reconnue');
	GETestParTexte:=tst_phraseNonComprise;dispose(ligneEpluchee);exit;end;
regroupeDonnees;
{La donnée correspondant à #1 se trouve dans donneesEnOrdre[1], etc...
donneesGroupees contient toutes les données, dans l'ordre correspondant
à #1, #2, etc... séparées par des point-virgules}
case numeroPhrase of
{anciennes phrases de test}
	phrExistence:result:=exeLigExistence
		(tableDesFigures[numFig],ligneEpluchee);
	phrExistenceAvecAntecedents:result:=exeLigExistenceAvecAntecedents
		(tableDesFigures[numFig],ligneEpluchee);
	phrExistenceAvecCode:result:=exeLigExistenceAvecCode
		(tableDesFigures[numFig],ligneEpluchee);
	phrExistenceDeGenre:result:=exeLigExistenceDeGenre
		(tableDesFigures[numFig],ligneEpluchee);
	phrEgaliteDesValeurs:result:=exeLigEgaliteDesValeurs
		(tableDesFigures[numFig],ligneEpluchee);
	phrEgaliteDesValeursPrecision:result:=exeLigEgaliteDesValeursPrecision
		(tableDesFigures[numFig],ligneEpluchee);
	phrEgaliteDesObjets:result:=exeLigEgaliteDesObjets
		(tableDesFigures[numFig],ligneEpluchee);
	phrEgaliteDesObjetsPrecision:result:=exeLigEgaliteDesObjetsPrecision
		(tableDesFigures[numFig],ligneEpluchee);
	phrValeurDuPointSurValeurDe:result:=exeLigValeurDuPointSurValeurDe
		(tableDesFigures[numFig],ligneEpluchee);
	phrValeurDuPointSurValeurDePrecision:result:=exeLigValeurDuPointSurValeurDePrecision
		(tableDesFigures[numFig],ligneEpluchee);
	phrPointSur:result:=exeLigPointSur
		(tableDesFigures[numFig],ligneEpluchee);
	phrPointSurPrecision:result:=exeLigPointSurPrecision
		(tableDesFigures[numFig],ligneEpluchee);
	phrParallelismeDesValeursDesDroites:result:=exeLigPositionRelativeDesValeurs
		(tableDesFigures[numFig],ligneEpluchee,Droites_Paralleles,ge_droite,ge_droite);
	phrParallelismeDesValeursDesDroitesPrecision:result:=exeLigPositionRelativeDesValeursPrecision
		(tableDesFigures[numFig],ligneEpluchee,Droites_Paralleles,ge_droite,ge_droite);
	phrParallelismeDesDroites:result:=exeLigPositionRelative
		(tableDesFigures[numFig],ligneEpluchee,Droites_Paralleles,ge_droite,ge_droite);
	phrParallelismeDesDroitesPrecision:result:=exeLigPositionRelativePrecision
		(tableDesFigures[numFig],ligneEpluchee,Droites_Paralleles,ge_droite,ge_droite);
	phrOrthogonaliteDesValeursDesDroites:
		result:=exeLigPositionRelativeDesValeurs
		(tableDesFigures[numFig],ligneEpluchee,Droites_OrthogonalesADroite,ge_droite,ge_droite);
	phrOrthogonaliteDesValeursDesDroitesPrecision:
		result:=exeLigPositionRelativeDesValeursPrecision
		(tableDesFigures[numFig],ligneEpluchee,Droites_OrthogonalesADroite,ge_droite,ge_droite);
	phrOrthogonaliteDesDroites:result:=exeLigPositionRelative
		(tableDesFigures[numFig],ligneEpluchee,Droites_OrthogonalesADroite,ge_droite,ge_droite);
	phrOrthogonaliteDesDroitesPrecision:
		result:=exeLigPositionRelativePrecision
		(tableDesFigures[numFig],ligneEpluchee,Droites_OrthogonalesADroite,ge_droite,ge_droite);
	phrCoplanariteDesValeursDesDroitesPrecision:
		result:=exeLigPositionRelativeDesValeursPrecision
		(tableDesFigures[numFig],ligneEpluchee,Droites_Coplanaires,ge_droite,ge_droite);
	phrCoplanariteDesDroitesPrecision:
		result:=exeLigPositionRelativePrecision
		(tableDesFigures[numFig],ligneEpluchee,Droites_Coplanaires,ge_droite,ge_droite);
	phrCoplanariteDesValeursDesDroites:
		result:=exeLigPositionRelativeDesValeurs
		(tableDesFigures[numFig],ligneEpluchee,Droites_Coplanaires,ge_droite,ge_droite);
	phrCoplanariteDesDroites:result:=exeLigPositionRelative
		(tableDesFigures[numFig],ligneEpluchee,Droites_Coplanaires,ge_droite,ge_droite);
  {fin des anciennes phrases de test}
  phrTestExistenceValeurEgaleAPrecision:result:=exeLigExistenceValeurEgaleAPrecision
		(tableDesFigures[numFig],ligneEpluchee);
    phrTestExistenceValeurEgaleA:result:=exeLigExistenceValeurEgaleA
		(tableDesFigures[numFig],ligneEpluchee);
    phrTestExistenceEgaleAPrecision:result:=exeLigExistenceEgaleAPrecision
		(tableDesFigures[numFig],ligneEpluchee);
    phrTestExistenceEgaleA:result:=exeLigExistenceEgaleA
		(tableDesFigures[numFig],ligneEpluchee);
    phrTestExistence:result:=exeLigExistence
		(tableDesFigures[numFig],ligneEpluchee);
	phrTestExistenceAvecAntecedents:result:=exeLigExistenceAvecAntecedents
		(tableDesFigures[numFig],ligneEpluchee);
	phrTestExistenceAvecCode:result:=exeLigExistenceAvecCode
		(tableDesFigures[numFig],ligneEpluchee);
	phrTestExistenceDeGenre:result:=exeLigExistenceDeGenre
		(tableDesFigures[numFig],ligneEpluchee);
	phrTestEgaliteDesValeurs:result:=exeLigEgaliteDesValeurs
		(tableDesFigures[numFig],ligneEpluchee);
	phrTestEgaliteDesValeursPrecision:result:=exeLigEgaliteDesValeursPrecision
		(tableDesFigures[numFig],ligneEpluchee);
	phrTestEgaliteDesObjets:result:=exeLigEgaliteDesObjets
		(tableDesFigures[numFig],ligneEpluchee);
	phrTestEgaliteDesObjetsPrecision:result:=exeLigEgaliteDesObjetsPrecision
		(tableDesFigures[numFig],ligneEpluchee);
  phrTestEgaliteDesValeursDesFonctions,phrTestEgaliteDesValeursDesSuites:result:=exeLigEgaliteDesValeursDesFonctions
		(tableDesFigures[numFig],ligneEpluchee);
	phrTestEgaliteDesValeursDesFonctionsPrecision,phrTestEgaliteDesValeursDesSuitesPrecision:result:=exeLigEgaliteDesValeursDesFonctionsPrecision
		(tableDesFigures[numFig],ligneEpluchee);
	phrTestEgaliteDesFonctions,phrTestEgaliteDesSuites:result:=exeLigEgaliteDesFonctions
		(tableDesFigures[numFig],ligneEpluchee);
	phrTestEgaliteDesFonctionsPrecision,phrTestEgaliteDesSuitesPrecision:result:=exeLigEgaliteDesFonctionsPrecision
		(tableDesFigures[numFig],ligneEpluchee);
	phrTestValeurDuPointSurValeurDe:result:=exeLigValeurDuPointSurValeurDe
		(tableDesFigures[numFig],ligneEpluchee);
	phrTestValeurDuPointSurValeurDePrecision:result:=exeLigValeurDuPointSurValeurDePrecision
		(tableDesFigures[numFig],ligneEpluchee);
	phrTestPointSur:result:=exeLigPointSur
		(tableDesFigures[numFig],ligneEpluchee);
	phrTestPointSurPrecision:result:=exeLigPointSurPrecision
		(tableDesFigures[numFig],ligneEpluchee);
	phrTestParallelismeDesValeursDesDroites:result:=exeLigPositionRelativeDesValeurs
		(tableDesFigures[numFig],ligneEpluchee,Droites_Paralleles,ge_droite,ge_droite);
	phrTestParallelismeDesValeursDesDroitesPrecision:result:=exeLigPositionRelativeDesValeursPrecision
		(tableDesFigures[numFig],ligneEpluchee,Droites_Paralleles,ge_droite,ge_droite);
	phrTestParallelismeDesDroites:result:=exeLigPositionRelative
		(tableDesFigures[numFig],ligneEpluchee,Droites_Paralleles,ge_droite,ge_droite);
	phrTestParallelismeDesDroitesPrecision:result:=exeLigPositionRelativePrecision
		(tableDesFigures[numFig],ligneEpluchee,Droites_Paralleles,ge_droite,ge_droite);
	phrTestOrthogonaliteDesValeursDesDroites:
		result:=exeLigPositionRelativeDesValeurs
		(tableDesFigures[numFig],ligneEpluchee,Droites_OrthogonalesADroite,ge_droite,ge_droite);
	phrTestOrthogonaliteDesValeursDesDroitesPrecision:
		result:=exeLigPositionRelativeDesValeursPrecision
		(tableDesFigures[numFig],ligneEpluchee,Droites_OrthogonalesADroite,ge_droite,ge_droite);
	phrTestOrthogonaliteDesDroites:result:=exeLigPositionRelative
		(tableDesFigures[numFig],ligneEpluchee,Droites_OrthogonalesADroite,ge_droite,ge_droite);
	phrTestOrthogonaliteDesDroitesPrecision:
		result:=exeLigPositionRelativePrecision
		(tableDesFigures[numFig],ligneEpluchee,Droites_OrthogonalesADroite,ge_droite,ge_droite);
	phrTestCoplanariteDesValeursDesDroitesPrecision:
		result:=exeLigPositionRelativeDesValeursPrecision
		(tableDesFigures[numFig],ligneEpluchee,Droites_Coplanaires,ge_droite,ge_droite);
	phrTestCoplanariteDesDroitesPrecision:
		result:=exeLigPositionRelativePrecision
		(tableDesFigures[numFig],ligneEpluchee,Droites_Coplanaires,ge_droite,ge_droite);
	phrTestCoplanariteDesValeursDesDroites:
		result:=exeLigPositionRelativeDesValeurs
		(tableDesFigures[numFig],ligneEpluchee,Droites_Coplanaires,ge_droite,ge_droite);
	phrTestCoplanariteDesDroites:result:=exeLigPositionRelative
		(tableDesFigures[numFig],ligneEpluchee,Droites_Coplanaires,ge_droite,ge_droite);
    phrTestValeursDesDroitesSecantesPrecision:
    result:=exeLigPositionRelativeDesValeursPrecision
		(tableDesFigures[numFig],ligneEpluchee,DeuxDroites_Secantes,ge_droite,ge_droite);
    phrTestValeursDesDroitesSecantes:
    result:=exeLigPositionRelativeDesValeurs
		(tableDesFigures[numFig],ligneEpluchee,DeuxDroites_Secantes,ge_droite,ge_droite);
    phrTestDroitesSecantesPrecision:
    result:=exeLigPositionRelativePrecision
		(tableDesFigures[numFig],ligneEpluchee,DeuxDroites_Secantes,ge_droite,ge_droite);
    phrTestDroitesSecantes:result:=exeLigPositionRelative
		(tableDesFigures[numFig],ligneEpluchee,DeuxDroites_Secantes,ge_droite,ge_droite);
    phrTestValeurDeDroiteDansValeurDePlan:
      result:=exeLigPositionRelativeDesValeurs
         (tableDesFigures[numFig],ligneEpluchee,Droites_DansPlan,ge_droite,ge_plan);
    phrTestValeurDeDroiteDansValeurDePlanPrecision:
      result:=exeLigPositionRelativeDesValeursPrecision
         (tableDesFigures[numFig],ligneEpluchee,Droites_DansPlan,ge_droite,ge_plan);
    phrTestDroiteDansPlan:
      result:=exeLigPositionRelative
         (tableDesFigures[numFig],ligneEpluchee,Droites_DansPlan,ge_droite,ge_plan);
    phrTestDroiteDansPlanPrecision:
      result:=exeLigPositionRelativePrecision
         (tableDesFigures[numFig],ligneEpluchee,Droites_DansPlan,ge_droite,ge_plan);
    phrTestValeurDeDroiteParalleleAValeurDePlan:
      result:=exeLigPositionRelativeDesValeurs
         (tableDesFigures[numFig],ligneEpluchee,Droites_ParallelesAPlan,ge_droite,ge_plan);
    phrTestValeurDeDroiteParalleleAValeurDePlanPrecision:
    result:=exeLigPositionRelativeDesValeursPrecision
         (tableDesFigures[numFig],ligneEpluchee,Droites_ParallelesAPlan,ge_droite,ge_plan);
    phrTestDroiteParalleleAPlan:
    result:=exeLigPositionRelative
         (tableDesFigures[numFig],ligneEpluchee,Droites_ParallelesAPlan,ge_droite,ge_plan);
    phrTestDroiteParalleleAPlanPrecision:
    result:=exeLigPositionRelativePrecision
         (tableDesFigures[numFig],ligneEpluchee,Droites_ParallelesAPlan,ge_droite,ge_plan);
    phrTestValeurDeDroitePerpendiculaireAValeurDePlan:
    result:=exeLigPositionRelativeDesValeurs
         (tableDesFigures[numFig],ligneEpluchee,Droites_PerpendiculairesAPlan,ge_droite,ge_plan);
    phrTestValeurDeDroitePerpendiculaireAValeurDePlanPrecision:
    result:=exeLigPositionRelativeDesValeursPrecision
         (tableDesFigures[numFig],ligneEpluchee,Droites_PerpendiculairesAPlan,ge_droite,ge_plan);
    phrTestDroitePerpendiculaireAPlan:
    result:=exeLigPositionRelative
         (tableDesFigures[numFig],ligneEpluchee,Droites_PerpendiculairesAPlan,ge_droite,ge_plan);
    phrTestDroitePerpendiculaireAPlanPrecision:
    result:=exeLigPositionRelativePrecision
         (tableDesFigures[numFig],ligneEpluchee,Droites_PerpendiculairesAPlan,ge_droite,ge_plan);
    phrTestParallelismeDesValeursDesPlans:
    result:=exeLigPositionRelativeDesValeurs
		(tableDesFigures[numFig],ligneEpluchee,Plans_Paralleles,ge_plan,ge_plan);
    phrTestParallelismeDesValeursDesPlansPrecision:
    result:=exeLigPositionRelativeDesValeursPrecision
		(tableDesFigures[numFig],ligneEpluchee,Plans_Paralleles,ge_plan,ge_plan);
	phrTestParallelismeDesPlans:
    result:=exeLigPositionRelative
		(tableDesFigures[numFig],ligneEpluchee,Plans_Paralleles,ge_plan,ge_plan);
	phrTestParallelismeDesPlansPrecision:
    result:=exeLigPositionRelativePrecision
		(tableDesFigures[numFig],ligneEpluchee,Plans_Paralleles,ge_plan,ge_plan);
    phrTestObjetVariable:
    result:=exeLigVariable
		(tableDesFigures[numFig],ligneEpluchee,1);
    phrTestObjetAAntecedentsVariables:
    result:=exeLigVariable
		(tableDesFigures[numFig],ligneEpluchee,2);
    phrTestValeurDuCercleDansValeurDuPlanPrecision:
    result:=exeLigPositionRelativeDesValeursPrecision
        (tableDesFigures[numFig],ligneEpluchee,Cercles_DansPlan,ge_cercle,ge_plan);
    phrTestValeurDuCercleDansValeurDuPlan:
    result:=exeLigPositionRelativeDesValeurs
        (tableDesFigures[numFig],ligneEpluchee,Cercles_DansPlan,ge_cercle,ge_plan);
    phrTestCercleDansPlanPrecision:
    result:=exeLigPositionRelativePrecision
        (tableDesFigures[numFig],ligneEpluchee,Cercles_DansPlan,ge_cercle,ge_plan);
    phrTestCercleDansPlan:
    result:=exeLigPositionRelative
        (tableDesFigures[numFig],ligneEpluchee,Cercles_DansPlan,ge_cercle,ge_plan);
    phrTestValeurDuCercleSurValeurDeSpherePrecision:
      result:=exeLigPositionRelativeDesValeursPrecision
        (tableDesFigures[numFig],ligneEpluchee,Cercles_SurSphere,ge_cercle,ge_sphere);
    phrTestValeurDuCercleSurValeurDeSphere:
      result:=exeLigPositionRelativeDesValeurs
        (tableDesFigures[numFig],ligneEpluchee,Cercles_SurSphere,ge_cercle,ge_sphere);
    phrTestCercleSurSpherePrecision:
      result:=exeLigPositionRelativePrecision
        (tableDesFigures[numFig],ligneEpluchee,Cercles_SurSphere,ge_cercle,ge_sphere);
    phrTestCercleSurSphere:
      result:=exeLigPositionRelative
        (tableDesFigures[numFig],ligneEpluchee,Cercles_SurSphere,ge_cercle,ge_sphere);
    phrTestValeurDuPolygoneInclusDansValeurDuPolygonePrecision:
      result:=exeLigPositionRelativeDesValeursPrecision
        (tableDesFigures[numFig],ligneEpluchee,PolygoneConvexe_InclusDansPolygoneConvexe,ge_polygoneConvexe,ge_polygoneConvexe);
    phrTestValeurDuPolygoneInclusDansValeurDuPolygone:
      result:=exeLigPositionRelativeDesValeurs
        (tableDesFigures[numFig],ligneEpluchee,PolygoneConvexe_InclusDansPolygoneConvexe,ge_polygoneConvexe,ge_polygoneConvexe);
    phrTestPolygoneInclusDansPolygonePrecision:
      result:=exeLigPositionRelativePrecision
        (tableDesFigures[numFig],ligneEpluchee,PolygoneConvexe_InclusDansPolygoneConvexe,ge_polygoneConvexe,ge_polygoneConvexe);
    phrTestPolygoneInclusDansPolygone:
      result:=exeLigPositionRelative
        (tableDesFigures[numFig],ligneEpluchee,PolygoneConvexe_InclusDansPolygoneConvexe,ge_polygoneConvexe,ge_polygoneConvexe);
   phrTestMemesAntecedentsDirects:result:=exeLigMemesAntecedentsDirects
  (tableDesFigures[numFig],ligneEpluchee);
  phrTestOrdreCroissantDesValeursDesNombres:result:=exeLigOrdreCroissantDesValeursDesNombres
  (tableDesFigures[numFig],ligneEpluchee);
  phrTestOrdreCroissantDesNombres:result:=exeLigOrdreCroissantDesNombres
  (tableDesFigures[numFig],ligneEpluchee);
  phrTestExpressionAlgebrique:result:=exeLigExpressionAlgebrique
  (tableDesFigures[numFig],ligneEpluchee);
  phrTestExpressionVectorielle:result:=exeLigExpressionVectorielle
  (tableDesFigures[numFig],ligneEpluchee);
	end;
end;dispose(ligneEpluchee);end;
{-----------------------------------------------------------------}
begin end.
