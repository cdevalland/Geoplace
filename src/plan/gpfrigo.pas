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
{version delphi du 28-11-2002}
unit GPfrigo;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,SysUtils,GCconst,GPconst,baseType,BaseProc,GPnumero,GPType,GPconstr,
	GPDesFig,GPatome,GPctExpr,GPtexFig,GPexetex,GPmodele,GPmenu,GPfonction,fenExpr, Types, WinCompat, SurfaceDessin;

procedure reInitFigure(fig:PfigureGeoplan);
procedure initFigureSansBlocDessin(fig:PfigureGeoplan);{pour une figure de prototype}
function executeAnnuler(fig:PfigureGeoplan):boolean;
function executeAnnulerAnnuler(fig:PfigureGeoplan):boolean;
function metAuFrigo(fig,copie:PfigureGeoplan):boolean;export;
	{vrai si l'opération a réussi}
procedure videFrigosdeFigure(fig:PfigureGeoplan);
	{à inclure dans detruitFigure}

implementation

type Tfrigo=record blocMemoire:Thandle;proprietaire:PfigureGeoplan;end;
const NbFrigoMax=30;
var NbFrigo:byte;frigo:array[1..NbFrigoMax] of Tfrigo;
	{les frigos sont rangés dans l'ordre de leur création}

procedure initPointeursAnil(fig:PfigureGeoplan);
begin with fig^ do begin
end;end;
{-----------------------------------------------------------------}  
procedure reInitFigure(fig:PfigureGeoplan);
var i:byte;P:array[0..20] of char;
begin with fig^ do begin numeroVersion:=2;
GPdetruitMenuFigure(numeroFigure);
if blocPC<>nil then begin dispose(blocPC);blocPC:=nil;end;
disposeBlocImport(fig);
disposeBlocFonction(blocFonctions);
newBlocFonction(blocFonctions);
new(blocPC);
Araffiner:=false;LettresPlacees:=false;crayoncree:=false;pinceauCree:=false;
DCenService:=false;BoutonDroitEnService:=false;BoutonGaucheEnService:=false;
figureModifiee:=false;
ChangementDeCadrageInterdit:=false;
AvoirDeLoin:=false;
modeRepetition:=false;
ImpressionEnCours:=false;CopieEnCours:=false;
optionCopieNB:=false;modeTrace:=false;modetraceAlaDemande:=false;
sauvegardeInutile:=true;
annulerPossible:=false;annulerAnnulerPossible:=false;
historiqueEnCours:=false;delaiTempsModifie:=false;
controleClavier:=false;
TracesArafraichir:=nil;LeDialogue:=nil;
Pselection:=nil;
EnsSelectionTrace:=[];
ensTouchesInterdites:=[];
TypeSelection:=0;
CouleurParDefautNonRVB:=ExNoir;
delaiTemps:=delaiTempsDefaut;
copieImpressionMMdefaut:=0;
copieVectoriseeDemandee:=false;
copieImpressionLargeurImageDefaut:=true;
copieImpressionCadreDefaut:=0;
typeDeCopieParDefaut:=typCopie_VectoriseeCouleur{typCopie_BitmapCouleurAjustee};
Xorig:=0;Yorig:=0;uX:=20;
{provisoire en attendant de savoir où on met cette
 initialisation} ratX:=hautCadre/200;
if largCadre>hautCadre then ratX:=hautCadre/200 else ratX:=largCadre/200;
DCdeLaFigure:=nil;cadreDessin:=0;
UniteDeLongueurEnCours:=7;RepereEnCours:=4;DegresEnCours:=false;
commandeEnCours:=0;CommandePrecedente:=0;
numObjetAModifier:=0;
uXinit:=uX;XorigInit:=Xorig;YorigInit:=Yorig;
CR[1]:=0;CR[2]:=0;{origine pour o, pour ox et pour oxy /oxy}
CR[3]:=1;CR[4]:=0;{vecteur i ou vecteur 1 pour ox et  pour oxy /oxy}
CR[5]:=0;CR[6]:=1;{vecteur 2 pour oxy /oxy}
{CR[7] à CR[10] pour ranger Xmin, Xmax, Ymin, Ymax de la fenêtre /oxy}
CR[11]:=1;CR[12]:=1;{pas de graduation pour oxy}
CR[13]:=0;CR[14]:=0;CR[15]:=0;CR[16]:=1;{origine et vecteur pour oy /oxy}
{ceci parce que oy doit exister en tant que droite (il a le code cm_droiteReperee)
avec ses CR successifs dans le tableau des CR}
CR[17]:=0;{valeur du temps qui sera mis à jour à l'activation ?}
for i:=0 to NbOCpreDEf do with OC[i] do begin HS:=false;noAN:=0;nuAN:=0;noEX:=0;nuCdr:=0;
	nuEX:=0;noPC:=0;nuPC:=0;nuUL:=0;
	nuModele:=0;nuFonction:=0;numCauseHS:=0;numeroAimant:=0;
	avecCurseur:=false;xCurseur:=0;yCurseur:=0;pasCurseur:=0;longueurCurseur:=0;end;{portage : sous Delphi la figure
	neuve était remplie de zéros ; avec FPC, un nuModele quelconque provoquait un Range check error}
for i:=0 to NbOCpreDef do if i<>4 then with OC[i] do begin GD.donneesGroupees:=0;
	booleensGroupes:=rb_protege;nuCdr:=0;end;
TX:='UoxyoyijRoxytime';
{o}with OC[1] do begin noTX:=1;nuTX:=2;noCR:=2;nuCR:=1;
	 code:=cm_PointRepereDansPlan;genre:=ge_point;end;
{ox}with OC[2] do begin noTX:=2;nuTX:=2;noCR:=4;nuCR:=1;
	code:=cm_droiteAvecRepere;genre:=ge_droite;end;
{oy}with OC[3] do begin noTX:=2;nuTX:=5;noCR:=4;nuCR:=13;
	code:=cm_droiteAvecRepere;genre:=ge_droite;end;
{Roxy}with OC[4] do begin noTX:=4;nuTX:=9;noCR:=12;nuCR:=1;code:=cm_Repere;
	genre:=ge_repere;GD.donneesGroupees:=cd_nonDessine;
  GD.recoitCouleurStandard(exRouge);
	GD.typeCourbe:=false;booleensGroupes:=0;end;
{vecteur i}with OC[5] do begin noTX:=1;nuTX:=7;noCR:=2;nuCR:=3;
	code:=cm_CalculVectoriel;genre:=ge_vecteur;end;
{vecteur j}with OC[6] do begin noTX:=1;nuTX:=8;noCR:=2;nuCR:=5;
	code:=cm_CalculVectoriel;genre:=ge_vecteur;end;
{Uoxy}with OC[7] do begin noTX:=4;nuTX:=1;noCR:=1;nuCR:=3;
	code:=cm_UniteDeLongueur;genre:=ge_uniteDeLongueur;end;
{time}with OC[8] do begin noTX:=4;nuTX:=13;noCR:=1;nuCR:=17;
	code:=cm_variableReelleLibre;genre:=ge_scalaire;end;
OkLettres:=true;
NomFic:='';
NbOC:=NbOCpreDef;NbCR:=17;NbEX:=0;NbPC:=0;NbBC:=0;NbCTEX:=0;CHEX:='';
NbAN:=0;NbCom:=0;ensembleOptions:=[0..255];NlibreActif:=0;
Ycloison:=0;
with CadreImpressionCopie do begin XG:=0.1;YG:=0.1;XD:=0.9;YD:=0.9;end;
CadreImpressionCopieAffiche:=false;
calculeNouveauRepere(fig);
Commentaire:=NIL;paragrapheAexecutionDifferee:=Nil;Import:=false;
NePasEnregistrerLesTraces:=false;
disposeBlocModeles(fig);
exportAutorise:=true;
DemarrerAffichageEnGrosCaractere:=false;
CreationObjetsHSHorsCFG:=false;
ensembleSelectionne:=[];{D2}
DernierLibreBouge:=0;{D2}
PlusMoinsAffiche:=false;plusMoinsAafficher:=false;
chainePas:='';
creerHS:=tableDesVariablesPartagees^.pref_creerHS;
fonctionParValeursAmodifier:=0;
executionDeParagrapheProgrammeurEnCours:=false;
ensFonctionsDefiniesParValeurModifiees:=[];
couleurFondParTexte:=0;
chaineCouleurFond:='';
figurePrototypeInterditAuMenu:=false;
ensDonnesReperes:=[];
ensLibresParametresDansPrototype:=[];
NumCadreCopieImpressionEnCours:=0;
end;end;
{-----------------------------------------------------------------}
procedure initFigureSansBlocDessin(fig:PfigureGeoplan);{pour une figure de prototype}
begin with fig^ do begin blocAdessiner:=nil;TexteFaux:=nil;TX:='';
blocPC:=nil;blocModeles:=nil;blocImportFig:=nil;menuFigure:=0;figureMere:=fig;
fournitureDeTexteEnCours:=false;
blocFonctions:=nil;
NomFichierImage:='';bitmapDeFond:=nil;fenetreControle:=0;fenetreInterne:=0;
couleurFond:=blancCR;nomFigure:='';
nbrepete[#2]:=0;nbrepete[#3]:=0;nbrepete[#4]:=0;nbrepete[#5]:=0;toucheEsp:=#0;   {22/11/95 MD}
espion:=false;tempsActif:=false;erreur:=false;
reInitFigure(fig);end;end;
{-----------------------------------------------------------------}
procedure videFrigo(num:byte);
var i:byte;
begin if (num=0)or(num>NbFrigo) then exit;
with frigo[num] do begin globalFree(blocMemoire);blocMemoire:=0;end;
dec(NbFrigo);for i:=num to NbFrigo do frigo[i]:=frigo[i+1];end;
{-----------------------------------------------------------------}
function nombreDeFrigoDe(fig:PfigureGeoplan):byte;
var i,nb:byte;
begin nb:=0;if fig<>nil then for i:=1 to NbFrigo do
if frigo[i].proprietaire=fig then inc(nb);nombreDeFrigoDe:=nb;end;
{-----------------------------------------------------------------}
function frigoLePlusRecent(fig:PfigureGeoplan):byte;
var i:byte;
begin if fig<>nil then for i:=NbFrigo downto 1 do
if frigo[i].proprietaire=fig then begin frigoLePlusRecent:=i;exit;end;
frigoLePlusRecent:=0;end;
{-----------------------------------------------------------------}
procedure videVieuxFrigo(figureDemandeuse:PfigureGeoplan);
var i,nbFriMax:byte;figChoisie:PfigureGeoplan;
	NbFriFig:array[1..64] of byte;
	procedure videPlusVieuxFrigoDe(fig:PfigureGeoplan);
	var num:byte;
	begin num:=0;repeat inc(num) until frigo[num].proprietaire=fig;
	videFrigo(num);
	with fig^ do if nombreDeFrigoDe(fig)=0 then begin annulerPossible:=false;
	annulerAnnulerPossible:=false;end;
	end;
begin {Si une figure non active a déjà plus de 6 frigos, on vide le plus
	vieux frigo de celle qui en a le plus.
Sinon, si la figure demandeuse a déjà plus de 8 frigos,on lui vide le plus
	vieux.
Sinon si au moins une autre figure possède un frigo,on vide le plus vieux
	frigo de celle qui en possède le plus
Sinon on vide le plus vieux frigo de la figure demandeuse
Les 2 derniers cas ne peuvent se produire que si Windows manque de
	mémoire même en utilisant le disque}
for i:=1 to NumeroFigMax do if TableDesFigures[i]<>NIL then NbFriFig[i]:=nombreDeFrigoDe(TableDesFigures[i]);
nbFriMax:=0;figChoisie:=nil;
for i:=1 to NumeroFigMax do if (TableDesFigures[i]<>NIL)and(TableDesFigures[i]<>figureDemandeuse)
												and(NbFriFig[i]>nbFriMax) then begin
	nbFriMax:=NbFriFig[i];figChoisie:=TableDesFigures[i];end;
{figChoisie est la figure qui a le plus de frigos et nbFrimax est le
 nombre de frigos qu'elle possède}
if nbFriMax>6 then begin videPlusVieuxFrigoDe(figChoisie);exit;end;
if nombreDeFrigoDe(figureDemandeuse)>8 then begin
	 videPlusVieuxFrigoDe(figureDemandeuse);exit;end;
if nbFriMax>0 then videPlusVieuxFrigoDe(figChoisie)
	else videPlusVieuxFrigoDe(figureDemandeuse);
end;
{-----------------------------------------------------------------}
function metAuFrigoSimple(fig:PfigureGeoplan):boolean;
var numeroLibre:byte;blocMem:Thandle;texte:Pchar;
begin if NbFrigo=NbFrigoMax then videVieuxFrigo(fig);
repeat blocMem:=globalAlloc(Gmem_moveable,tailleMaxTexteFigure);
 if blocMem=0 then if NbFrigo=0 then
		begin metAuFrigoSimple:=false;exit;end else videVieuxFrigo(fig);
until blocMem<>0;
inc(NbFrigo);
with frigo[NbFrigo] do begin blocMemoire:=blocMem;proprietaire:=fig;end;
texte:=globalLock(blocMem);commandesEtAffichagesTries:=false;
remplitTexteFigure(fig,texte);commandesEtAffichagesTries:=true;globalUnLock(blocMem);
metAuFrigoSimple:=true;end;
{-----------------------------------------------------------------}
function metAuFrigo(fig,copie:PfigureGeoplan):boolean;
var numeroLibre:byte;blocMem:Thandle;texte:Pchar;
begin if NbFrigo=NbFrigoMax then videVieuxFrigo(fig);
repeat blocMem:=globalAlloc(Gmem_moveable,tailleMaxTexteFigure);
 if blocMem=0 then if NbFrigo=0 then
		begin metAuFrigo:=false;exit;end else videVieuxFrigo(fig);
until blocMem<>0;
if fig^.annulerAnnulerPossible then begin videFrigo(frigoLePlusRecent(fig));
	fig^.annulerAnnulerPossible:=false;end;
inc(NbFrigo);fig^.annulerPossible:=true;
with frigo[NbFrigo] do begin blocMemoire:=blocMem;proprietaire:=fig;end;
texte:=globalLock(blocMem);commandesEtAffichagesTries:=false;
remplitTexteFigure(copie,texte);commandesEtAffichagesTries:=true;
globalUnLock(blocMem);metAuFrigo:=true;end;
{-----------------------------------------------------------------}
function executeAnnuler(fig:PfigureGeoplan):boolean;
var num:byte;texte:Pchar;stockAvoirDeLoin:boolean;
		stockTempsActif:boolean;stockDelaiTemps:word;
begin with fig^ do begin executeAnnuler:=false;
if not annulerPossible then exit;
num:=frigoLePlusRecent(fig);
if num=0 then begin annulerPossible:=false;exit;end;
if annulerAnnulerPossible then begin videFrigo(num);
	annulerAnnulerPossible:=false;
	num:=frigoLePlusRecent(fig);
	if num=0 then begin annulerPossible:=false;exit;end;
	end;
if metAuFrigoSimple(fig) then begin annulerAnnulerPossible:=true;end;
with frigo[num] do begin texte:=globalLock(blocMemoire);
	stockAvoirDeLoin:=AvoirDeLoin;
	stockTempsActif:=tempsActif;
	stockDelaiTemps:=delaiTemps;
	if commentaire<>nil then begin strdispose(Commentaire);Commentaire:=nil;end;
  if paragrapheAexecutionDifferee<>nil then begin
  	strdispose(paragrapheAexecutionDifferee);paragrapheAexecutionDifferee:=nil;end;
  reInitFigure(fig);executerPhrasesDifferees:=false;executeTexteFigure(fig,texte,1);
	executerPhrasesDifferees:=true;
	tempsActif:=stockTempsActif;
	if tempsActif and(delaiTemps<>stockDelaiTemps) then begin
		killTimer(fenetreCourrier,timer_Id);setTimer(fenetreCourrier,timer_Id,delaiTemps,nil);end;
	AvoirDeLoin:=stockAvoirDeLoin;
	AppliqueNouveauCadre(fig);
	annulerAnnulerPossible:=true;
	executeAnnuler:=true;
	figureModifiee:=true;
	annulerPossible:=nombreDeFrigoDe(fig)>1;
	globalUnLock(blocMemoire);end;
actualiserTexteSelonFig(numeroFigure,true);  
videFrigo(num);end;end;
{-----------------------------------------------------------------}
function executeAnnulerAnnuler(fig:PfigureGeoplan):boolean;
var num:byte;texte:Pchar;stockAvoirDeLoin:boolean;
		stockTempsActif:boolean;stockDelaiTemps:word;
begin with fig^ do begin executeAnnulerAnnuler:=false;
if not annulerAnnulerPossible then exit;
num:=frigoLePlusRecent(fig);
annulerAnnulerPossible:=false;
if num=0 then exit;
if metAuFrigoSimple(fig) then begin annulerPossible:=true;end;
with frigo[num] do begin texte:=globalLock(blocMemoire);
	stockAvoirDeLoin:=AvoirDeLoin;
	stockTempsActif:=tempsActif;
	stockDelaiTemps:=delaiTemps;
	if commentaire<>nil then begin strdispose(Commentaire);Commentaire:=nil;end;
  if paragrapheAexecutionDifferee<>nil then begin
  	strdispose(paragrapheAexecutionDifferee);paragrapheAexecutionDifferee:=nil;end;
	if blocModeles<>nil then disposeBlocModeles(fig);
  reInitFigure(fig);executerPhrasesDifferees:=false;executeTexteFigure(fig,texte,1);
	executerPhrasesDifferees:=true;
	tempsActif:=stockTempsActif;
	if tempsActif and(delaiTemps<>stockDelaiTemps) then begin
		killTimer(fenetreCourrier,timer_Id);setTimer(fenetreCourrier,timer_Id,delaiTemps,nil);end;
	AvoirDeLoin:=stockAvoirDeLoin;
	AppliqueNouveauCadre(fig);
	executeAnnulerAnnuler:=true;
	annulerPossible:=true;
	figureModifiee:=true;
	globalUnLock(blocMemoire);end;
actualiserTexteSelonFig(numeroFigure,true);
videFrigo(num);end;end;
{-----------------------------------------------------------------}
procedure videFrigosDeFigure(fig:PfigureGeoplan);
var num:byte;
begin if nbFrigo=0 then exit;num:=NbFrigo;
repeat if frigo[num].proprietaire=fig then videFrigo(num);dec(num);
until num=0;end;
{-----------------------------------------------------------------}
var i:byte;
begin NbFrigo:=0;end.
