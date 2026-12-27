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
unit GEfrigo;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,SysUtils,gcconst,Geconst,basetype,BaseProc,GEnumero,GEtype,GEcovex0,GEconstr,
	GEctexpr,GEpreDes,GEDesFig,GEatome,GEtexFig,GEexetex,GElibre,GEcovex2
	,GEmenu,GEfonction,GEmodele,GPGEimpor,GEmaillage, Types, WinCompat, SurfaceDessin;

const numCRTime=13;

procedure initPointeursAnil(fig:PfigureGeospace);
procedure reInitFigure(fig:PfigureGeospace);
procedure initFigureSansBlocDessin(fig:PfigureGeospace);
function executeAnnuler(fig:PfigureGeospace):boolean;
function executeAnnulerAnnuler(fig:PfigureGeospace):boolean;
function metAuFrigo(fig,copie:PfigureGeospace):boolean;export;
	{vrai si l'opération a réussi}
procedure videFrigosdeFigure(fig:PfigureGeospace);
	{à inclure dans detruitFigure}

implementation

type Tfrigo=record blocMemoire:Thandle;proprietaire:PfigureGeospace;end;
const NbFrigoMax=30;
var NbFrigo:byte;frigo:array[1..NbFrigoMax] of Tfrigo;
	{les frigos sont rangés dans l'ordre de leur création}

procedure initPointeursAnil(fig:PfigureGeospace);
begin with fig^ do begin blocPC:=nil;blocLibre:=nil;blocModeles:=nil;
blocConvexe:=nil;dessinTournable:=nil;blocAdessiner:=nil;blocFonctions:=nil;
tracesTournables:=nil;blocSouris:=nil;LeDialogue:=nil;Pselection:=nil;
Commentaire:=nil;tableDesVues:=nil;blocImportFig:=nil;blocMaillages:=nil;end;end;
{-----------------------------------------------------------------}
procedure reInitFigure(fig:PfigureGeospace);
var i:byte;
begin with fig^ do begin numeroVersion:=1;
if blocPC<>nil then begin dispose(blocPC);blocPC:=nil;end;new(blocPC);
if blocLibre<>nil then disposeBlocLibre(blocLibre);newBlocLibre(blocLibre);
if blocConvexe<>nil then disposeBlocConvexe(blocconvexe);newBlocConvexe(blocConvexe);
if blocSouris<>nil then begin dispose(blocSouris);blocSouris:=nil;end;
if commentaire<>nil then begin strDispose(commentaire);commentaire:=nil;end;
if leDialogue<>nil then begin dispose(LeDialogue);LeDialogue:=nil;end;
if Pselection<>nil then begin dispose(Pselection);Pselection:=nil;end;
if blocImportFig<>nil then disposeBlocImport(fig);
if blocMaillages<>nil then disposeBlocMaillages(blocMaillages);newBlocMaillages(blocMaillages);
disposeBlocFonction(blocFonctions);newBlocFonction(blocFonctions);
disposeBlocModeles(fig);
{if tableDesVues<>nil then begin dispose(TableDesVues);TableDesVues:=nil;end;}
Araffiner:=false;LettresPlacees:=false;crayoncree:=false;
DCenService:=false;
figureModifiee:=false;
ChangementDeCadrageInterdit:=false;
AvoirDeLoin:=false;
CreerHS:=GPtableDesVariablesPartagees^.pref_creerHS;
projectionOblique:=false;
abscisseProjete:=-0.3;ordonneeProjete:=-0.3;
modeRepetition:=false;
ImpressionEnCours:=false;CopieEnCours:=false;
optionCopieNB:=false;modeTrace:=false;modetraceAlaDemande:=false;
sauvegardeInutile:=true;
annulerPossible:=false;annulerAnnulerPossible:=false;
historiqueEnCours:=false;delaiTempsModifie:=false;
controleClavier:=false;
EnsSelectionTrace:=[];
ensTouchesInterdites:=[];
TypeSelection:=0;
CouleurParDefautNonRVB:=ExNoir;
delaiTemps:=delaiTempsDefaut;
coefDeVisibilite:=coefDeVisibiliteParDefaut;
UxyzParRapportAFenetre:=0.1;
rotVerticale:=-20*pi/180;
rotHorizontale:=25*pi/180;
rotFrontale:=0;
pasRotClavier:=5;
filDeFer:=false;
NbObjetsCachants:=0;
partiesCacheesEnPointille:=false;
partiesCachantesModifiees:=false;
planIsoleModifie:=false;
planIsoleHS:=false;VuePlanIsole:=false;
planDeFaceMaintenu:=false;
XorigRel:=0.5;YorigRel:=0.5;
initialisationCoefficientsPourDessin(fig);
DC:=nil;
UniteDeLongueurEnCours:=numUxyz;RepereEnCours:=numRxyz;DegresEnCours:=false;
commandeEnCours:=0;CommandePrecedente:=0;
numObjetAModifier:=0;
rotVerticaleInit:=rotVerticale;
rotHorizontaleInit:=rotHorizontale;
rotFrontaleInit:=rotFrontale;
CR[1]:=0;CR[2]:=0;CR[3]:=0;{origine pour o et Rxyz /Rxyz}
CR[4]:=1;CR[5]:=0;CR[6]:=0;{coord/Rxyz de vec(i)}
CR[7]:=0;CR[8]:=1;CR[9]:=0;{coord/Rxyz de vec(j)}
CR[10]:=0;CR[11]:=0;CR[12]:=1;{coord/Rxyz de vec(k)}
CR[13]:=0;{valeur du temps qui sera mis à jour à l'activation ?}
{coefficients de ox}
CR[14]:=0;CR[15]:=0;CR[16]:=0;CR[17]:=1;CR[18]:=0;CR[19]:=0;
CR[20]:=1;CR[21]:=0;CR[22]:=0;CR[23]:=1;CR[24]:=-7;CR[25]:=7;
{coefficients de oy}
CR[26]:=0;CR[27]:=0;CR[28]:=0;CR[29]:=0;CR[30]:=1;CR[31]:=0;
CR[32]:=0;CR[33]:=1;CR[34]:=0;CR[35]:=1;CR[36]:=-7;CR[37]:=7;
{coefficients de oz}
CR[38]:=0;CR[39]:=0;CR[40]:=0;CR[41]:=0;CR[42]:=0;CR[43]:=1;
CR[44]:=0;CR[45]:=0;CR[46]:=1;CR[47]:=1;CR[48]:=-7;CR[49]:=7;
{coefficients de oxy}
{équation}CR[50]:=0;CR[51]:=0;CR[52]:=1;CR[53]:=0;
{premier vecteur}CR[54]:=1;CR[55]:=0;CR[56]:=0;
{deuxième vecteur}CR[57]:=0;CR[58]:=1;CR[59]:=0;
{origine}CR[60]:=0;CR[61]:=0;CR[62]:=0;
{coefficients de oyz}
{équation}CR[63]:=1;CR[64]:=0;CR[65]:=0;CR[66]:=0;
{premier vecteur}CR[67]:=0;CR[68]:=1;CR[69]:=0;
{deuxième vecteur}CR[70]:=0;CR[71]:=0;CR[72]:=1;
{origine}CR[73]:=0;CR[74]:=0;CR[75]:=0;
{coefficients de ozx}
{équation}CR[76]:=0;CR[77]:=1;CR[78]:=0;CR[79]:=0;
{premier vecteur}CR[80]:=0;CR[81]:=0;CR[82]:=1;
{deuxième vecteur}CR[83]:=1;CR[84]:=0;CR[85]:=0;
{origine}CR[86]:=0;CR[87]:=0;CR[88]:=0;
NbCR:=88;
for i:=0 to NbOCpreDEf do with OC[i] do begin HS:=false;noAN:=0;nuAN:=0;noEX:=0;
	nuEX:=0;noPC:=0;nuPC:=0;nuUL:=0;nuCdr:=0;nuCvx:=0;
	nuModele:=0;nuFonction:=0;numCauseHS:=0;numeroAimant:=0;
	avecCurseur:=false;xCurseur:=0;yCurseur:=0;pasCurseur:=0;longueurCurseur:=0;end;{portage : sous Delphi la figure
	neuve était remplie de zéros ; avec FPC, un nuModele quelconque provoquait un Range check error}
for i:=0 to NbOCpreDef do with OC[i] do begin GD.donneesGroupees:=0;
	booleensGroupes:=rb_protege;end;
TX:='Rxyz'+'Uxyz'+'time'+'i'+'j'+'k'+'ox'+'oy'+'oz'+'oxy'+'oyz'+'ozx';
with OC[numRxyz] do begin noTX:=4;nuTX:=1;noCR:=12;nuCR:=1;code:=cm_Repere;
	genre:=ge_repere;GD.donneesGroupees:=cd_nonDessine;{pour masquer les autres}end;
with OC[numUxyz] do begin noTX:=4;nuTX:=5;noCR:=1;nuCR:=4;
	code:=cm_UniteDeLongueur;genre:=ge_uniteDeLongueur;end;
with OC[numtime] do begin noTX:=4;nuTX:=9;noCR:=1;nuCR:=numCRtime;
	code:=cm_variableReelleLibre;genre:=ge_scalaire;end;
with OC[numveci] do begin noTX:=1;nuTX:=13;noCR:=3;nuCR:=4;
	code:=cm_calculVectoriel;genre:=ge_vecteur;end;
with OC[numvecj] do begin noTX:=1;nuTX:=14;noCR:=3;nuCR:=7;
	code:=cm_calculVectoriel;genre:=ge_vecteur;end;
with OC[numveck] do begin noTX:=1;nuTX:=15;noCR:=3;nuCR:=10;
	code:=cm_calculVectoriel;genre:=ge_vecteur;end;
with OC[numo] do begin noTX:=1;nuTX:=16;noCR:=3;nuCR:=1;
	code:=cm_pointRepereEspace;genre:=ge_point;booleensGroupes:=0;
	GD.donneesGroupees:=cd_aMarquer;
  GD.recoitCouleurStandard(exRouge);end;
with OC[numox] do begin noTX:=2;nuTX:=16;noCR:=12;nuCR:=14;
	code:=cm_droiteAvecRepere;genre:=ge_droite;booleensGroupes:=0;
	GD.donneesGroupees:=0;GD.recoitCouleurStandard(exRouge);end;
with OC[numoy] do begin noTX:=2;nuTX:=18;noCR:=12;nuCR:=26;
	code:=cm_droiteAvecRepere;genre:=ge_droite;booleensGroupes:=0;
	GD.donneesGroupees:=0;GD.recoitCouleurStandard(exRouge);end;
with OC[numoz] do begin noTX:=2;nuTX:=20;noCR:=12;nuCR:=38;
	code:=cm_droiteAvecRepere;genre:=ge_droite;booleensGroupes:=0;
	GD.donneesGroupees:=0;GD.recoitCouleurStandard(exRouge);end;
with OC[numoxy] do begin noTX:=3;nuTX:=22;noCR:=13;nuCR:=50;
	code:=cm_planRepere;genre:=ge_plan;end;
with OC[numoyz] do begin noTX:=3;nuTX:=25;noCR:=13;nuCR:=63;
	code:=cm_planRepere;genre:=ge_plan;end;
with OC[numozx] do begin noTX:=3;nuTX:=28;noCR:=13;nuCR:=76;
	code:=cm_planRepere;genre:=ge_plan;end;
OkLettres:=true;
NomFic:='';
NbOC:=NbOCpreDef;NbEX:=0;NbPC:=0;NbBC:=0;NbCTEX:=0;
NbAN:=0;ensembleOptions:=[0..255];NlibreActif:=0;
Ycloison:=0;
with CadreImpressionCopie do begin XG:=0.1;YG:=0.1;XD:=0.9;YD:=0.9;end;
CadreImpressionCopieAffiche:=false;
copieImpressionLargeurImageDefaut:=true;
copieImpressionNBDefaut:=false;
copieImpressionMMdefaut:=0;
typeDeCopieParDefaut:=typCopie_VectoriseeCouleur{typCopie_BitmapCouleurAjustee};
Import:=false;
n1PF:=0;n2PF:=0;n3PF:=0;n1PI:=0;n2PI:=0;n3PI:=0;
netaPF:=1;netaPI:=1;
affectationAleatoireEnCours:=false;
ensAffecteAleatoirement:=[];
constructionLieuEnCours:=false;
FenPlusMoinsActivePourPasLibreActif:=false;
FenPlusMoinsActivePourPasRotationClavier:=false;
changementDeVueAutorise:=true;
exportationAutorisee:=true;
ensembleSelectionne:=[];
NlibreActif:=0;DernierLibreBouge:=0;
plusMoinsAafficher:=false;plusMoinsAffiche:=false;chainePas:='';
casControlPlusMoins:=false;
DemarrerAffichageEnGrosCaractere:=false;
CreationObjetsHSHorsCFG:=false;
paragrapheAexecutionDifferee:=Nil;
ExporterRotations:=false;ImporterRotations:=false;
fonctionParValeursAmodifier:=0;
ensFonctionsDefiniesParValeurModifiees:=[];
executionDeParagrapheProgrammeurEnCours:=false;
figurePrototypeInterditAuMenu:=false;
ensDonnesReperes:=[];
couleurFondParTexte:=0;
chaineCouleurFond:='';
ensLibresParametresDansPrototype:=[];
end;end;
{-----------------------------------------------------------------}
procedure initFigureSansBlocDessin(fig:PfigureGeospace);{pour une figure de prototype}
begin with fig^ do begin LargCadre:=491;HautCadre:=263;initPointeursAnil(fig);couleurFond:=blancCR;
tempsActif:=false;erreur:=false;nomFigure:='';figureMere:=fig;
fournitureDeTexteEnCours:=false;texteFaux:=nil;TX:='';CHEX:='';
NomFichierImage:='';bitmapDeFond:=nil;
affichagesTasses:=false;yCloisonRef:=0;
fenetreControle:=0;fenetreInterne:=0;{portage : comme dans gpfrigo. Non initialisés, ils gardaient
 ce qui restait en mémoire ; figureDeGeoplace (fenetreControle=0) devenait faux au hasard des
 allocations (réouverture d'une figure, vignettes) et la figure se dessinait comme dans Geospace
 seul : taille de création (491 x 263), cadre bleu, sans suivre la taille de la fenêtre.}
planIsoleDeFaceParDefaut:=true;menuFigure:=0;
reInitFigure(fig);end;end;
{-----------------------------------------------------------------}
procedure videFrigo(num:byte);
var i:byte;
begin if (num=0)or(num>NbFrigo) then exit;
with frigo[num] do begin globalFree(blocMemoire);blocMemoire:=0;end;
dec(NbFrigo);for i:=num to NbFrigo do frigo[i]:=frigo[i+1];end;
{-----------------------------------------------------------------}
function nombreDeFrigoDe(fig:PfigureGeospace):byte;
var i,nb:byte;
begin nb:=0;if fig<>nil then for i:=1 to NbFrigo do
if frigo[i].proprietaire=fig then inc(nb);nombreDeFrigoDe:=nb;end;
{-----------------------------------------------------------------}
function frigoLePlusRecent(fig:PfigureGeospace):byte;
var i:byte;
begin if fig<>nil then for i:=NbFrigo downto 1 do
if frigo[i].proprietaire=fig then begin frigoLePlusRecent:=i;exit;end;
frigoLePlusRecent:=0;end;
{-----------------------------------------------------------------}
procedure videVieuxFrigo(figureDemandeuse:PfigureGeospace);
var i,nbFriMax:byte;figChoisie:PfigureGeospace;
	NbFriFig:array[1..64] of byte;
	procedure videPlusVieuxFrigoDe(fig:PfigureGeospace);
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
nbFriMax:=0;figChoisie:=NIL;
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
function metAuFrigoSimple(fig:PfigureGeospace):boolean;
var blocMem:Thandle;texte:Pchar;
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
function metAuFrigo(fig,copie:PfigureGeospace):boolean;
var blocMem:Thandle;texte:Pchar;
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
remplitTexteFigure(copie,texte);commandesEtAffichagesTries:=true;globalUnLock(blocMem);
metAuFrigo:=true;end;
{-----------------------------------------------------------------}
function executeAnnuler(fig:PfigureGeospace):boolean;
var num:byte;texte:Pchar;stockAvoirDeLoin:boolean;
		stockTempsActif:boolean;stockDelaiTemps:word;
    stockCadreImpressionCopieAffiche:boolean;
begin with fig^ do begin executeAnnuler:=false;
if not annulerPossible then exit;
num:=frigoLePlusRecent(fig);
if num=0 then begin annulerPossible:=false;exit;end;
if annulerAnnulerPossible then begin videFrigo(num);
	annulerAnnulerPossible:=false;
	num:=frigoLePlusRecent(fig);
	if num=0 then begin annulerPossible:=false;exit;end;
	end;
GEdetruitMenuFigure(numeroFigure);
if metAuFrigoSimple(fig) then begin annulerAnnulerPossible:=true;end;
with frigo[num] do begin texte:=globalLock(blocMemoire);
  stockCadreImpressionCopieAffiche:=CadreImpressionCopieAffiche;
	stockAvoirDeLoin:=AvoirDeLoin;
	stockTempsActif:=tempsActif;
	stockDelaiTemps:=delaiTemps;
  if commentaire<>nil then begin strdispose(Commentaire);Commentaire:=nil;end;
	if paragrapheAexecutionDifferee<>nil then begin
		strdispose(paragrapheAexecutionDifferee);paragrapheAexecutionDifferee:=nil;end;
	reInitFigure(fig);executerPhrasesDifferees:=false;executeTexteFigure(fig,texte,1);
	CadreImpressionCopieAffiche:=stockCadreImpressionCopieAffiche;
	executerPhrasesDifferees:=true;
	tempsActif:=stockTempsActif;
	if tempsActif and(delaiTemps<>stockDelaiTemps) then begin
		killTimer(fenetre,timer_Id);setTimer(fenetre,timer_Id,delaiTemps,nil);end;
	AvoirDeLoin:=stockAvoirDeLoin;
	redessineBrutal(fig);
	annulerAnnulerPossible:=true;
	executeAnnuler:=true;
	figureModifiee:=true;
	annulerPossible:=nombreDeFrigoDe(fig)>1;
	globalUnLock(blocMemoire);end;
actualiserTexteSelonFig(numeroFigure,true);
  videFrigo(num);end;end;
{-----------------------------------------------------------------}
function executeAnnulerAnnuler(fig:PfigureGeospace):boolean;
var num:byte;texte:Pchar;stockAvoirDeLoin:boolean;
		stockTempsActif:boolean;stockDelaiTemps:word;
    stockCadreImpressionCopieAffiche:boolean;
begin with fig^ do begin executeAnnulerAnnuler:=false;
if not annulerAnnulerPossible then exit;
num:=frigoLePlusRecent(fig);
annulerAnnulerPossible:=false;
if num=0 then exit;
GEdetruitMenuFigure(numeroFigure);
if metAuFrigoSimple(fig) then begin annulerPossible:=true;end;
with frigo[num] do begin texte:=globalLock(blocMemoire);
	stockAvoirDeLoin:=AvoirDeLoin;
	stockTempsActif:=tempsActif;
	stockDelaiTemps:=delaiTemps;
  stockCadreImpressionCopieAffiche:=CadreImpressionCopieAffiche;
	if commentaire<>nil then begin strdispose(Commentaire);Commentaire:=nil;end;
	if paragrapheAexecutionDifferee<>nil then begin
		strdispose(paragrapheAexecutionDifferee);paragrapheAexecutionDifferee:=nil;end;
	reInitFigure(fig);executerPhrasesDifferees:=false;executeTexteFigure(fig,texte,1);
	CadreImpressionCopieAffiche:=stockCadreImpressionCopieAffiche;
	executerPhrasesDifferees:=true;
	tempsActif:=stockTempsActif;
	if tempsActif and(delaiTemps<>stockDelaiTemps) then begin
		killTimer(fenetre,timer_Id);setTimer(fenetre,timer_Id,delaiTemps,nil);end;
	AvoirDeLoin:=stockAvoirDeLoin;
	RedessineBrutal(fig);
	executeAnnulerAnnuler:=true;
	annulerPossible:=true;
	figureModifiee:=true;
	globalUnLock(blocMemoire);end;
actualiserTexteSelonFig(numeroFigure,true);  
videFrigo(num);end;end;
{-----------------------------------------------------------------}
procedure videFrigosDeFigure(fig:PfigureGeospace);
var num:byte;
begin if nbFrigo=0 then exit;num:=NbFrigo;
repeat if frigo[num].proprietaire=fig then videFrigo(num);dec(num);
until num=0;end;
{-----------------------------------------------------------------}
initialization
NbFrigo:=0;end.
