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
{version delphi du 04-04-2004}
unit GPctrl;
interface
uses windows,math,GCconst,GPconst,baseType,baseProc,GPbasCal,GPatome,GPfonction,
		 GPensCm,GPnumero,GPtype,GPconstr,GPctExpr,GPmodele;
{constantes de code de contrôle pour les donnees partielles, ces constantes
sont utilisées par la procédure contrôle donnee partielle.}
const ct_point=51;
  ct_2pts=52;
  ct_2ptsDiff=53;{AA refusé}
  ct_2ptsDist=54;{AA refusé et A,B confondus signalé ("erreur" tolérée)}
  ct_droite=55;{AB ou D1, AA refusé, A,B confondus est signalé}
  ct_3pts=56;
	ct_3ptsDiff=57;
	ct_angle3pts=58;
  ct_triangle=59;
	ct_cercle=60;
	ct_arc=61;
  ct_repere=62;
	ct_expr=63;
	ct_fonction=64;
	ct_UniteDeLongueur=65;
	ct_rectangle=66;
	ct_transformation=68;
	ct_courbe=69;
	ct_cadre=70;
	ct_reelOuComplexe=71;
	ct_demiDroite=72;{ox ou oy ou demi-droite nommée ou 2pts non confondus}
	ct_pilote=73;{ptSurSegment ou ptSurCercle ou variable réelle bornée}
	ct_constante=74;{pour stocker un paramètre initial de variable réelle}
	ct_droiteRepere=75;{ox ou oy ou droiteAvecRepere ou 2 pts}
	ct_exprVect=76;
	ct_muette=77;
	ct_distance=78;
	ct_uniteDangle=79;
	ct_exprFonc=80;
	ct_liste=81;
	ct_listeEtOrdonne=82;
	ct_ajouteListe=83;
	ct_exprRelation=84;
	ct_touche=85;
	ct_libre=86;
	ct_listeLibres=87;
	ct_ouvertFerme=88;
	ct_segmentPourMilieu=89;
	ct_segment2PtsDiff=90;
	ct_listeTracables=91;
	ct_listeDessinablesNonProteges=92;
	ct_listeCommandes=93;
	ct_exprParam=94;
	ct_bornes=95;
	ct_suite=96;
  ct_texteAafficher=97;
  ct_fonctionA2variables=98;
  ct_fonctionA3variables=99;
  ct_avecSans=100;
  ct_muette2=101;
  ct_muette3=102;
  ct_exprFonc2=103;
  ct_exprFonc3=104;
  ct_exprcomplexe=105;
  ct_exprfonctionDeCdansC=106;
  ct_fonctionDeCdansC=107;

var paramob1,paramob2:real;{utilises pour stocker le ou les
	parametres initiaux des objets mobiles, dans le cas d'une
	creation par programme (si niveauControle=0)
	affectes dans la unit creObjGP}

function Hors01(var X:real):boolean;
function toucheDapresNom(nom:chaine10):char;{renvoie #0 si nom non valable}
procedure retireElementsExpression(fig:PfigureGeoplan;numeroExpression:word);
function texteExpression(fig:PfigureGeoplan;numEx:word;pourDessin:boolean):string;
procedure retireElementsObjet(fig:PfigureGeoplan;numeroObjet:byte);
procedure LitOuiNonDansFenetre(texte:mot;var oui:boolean);
procedure ReclasseObjet(fig:PfigureGeoplan;ancN,nouvN:byte);
function reclassementPossible(fig:PfigureGeoplan;ancN,nouvN:byte):boolean;
function ClassementIrreparable(fig:PfigureGeoplan;var codeErreur:word):boolean;
function ilyaDesAffichages(fig:PfigureGeoplan):boolean;
procedure controleEtRetireVec(var nom:mot;var codeErreur:word);
procedure ControleNomObjet(genre:byte;nom:chaine10;var codeErreur:word);
function nomObjetValable(genre:byte;nom:chaine10):boolean;
procedure controleObjetExistant(fig:PfigureGeoplan;genre:byte;nom:chaine10;
	niveauControle:byte;var numero:byte;var codeErreur:word);
procedure controleObjetExistantSansGenre(fig:PfigureGeoplan;nomObj:chaine10;
	niveauControle:byte;var numObj:byte;var codeErreur:word);
procedure controleLibre(fig:PfigureGeoplan;nomObj:chaine10;niveauControle:byte;
					var numObj:byte;var codeErreur:word);
procedure controleEtOrdonneListe(fig:PfigureGeoplan;noms:string;
	niveauControle:byte;var liste:array250byte;
	var nbObj:byte;var codeErreur:word);{séparateur ESPACE utilisé}
procedure controleListe(fig:PfigureGeoplan;noms:string;
	niveauControle:byte;var liste:array250byte;
	var nbObj:byte;var codeErreur:word);{séparateur ESPACE utilisé}
procedure controleListeLibres(fig:PfigureGeoplan;noms:string;
	niveauControle:byte;var liste:array250byte;
	var nbObj:byte;var codeErreur:word);
procedure controleListeNonProteges(fig:PfigureGeoplan;noms:string;
	niveauControle:byte;var liste:array250byte;
	var nbObj:byte;var codeErreur:word);{séparateur ESPACE utilisé}
procedure controleListeDessinablesNonProteges(fig:PfigureGeoplan;noms:string;
	niveauControle:byte;var liste:array250byte;
	var nbObj:byte;var codeErreur:word);{séparateur ESPACE utilisé}
procedure controleListeRenommables(fig:PfigureGeoplan;noms:string;
	niveauControle:byte;var liste:array250byte;
	var nbObj:byte;var codeErreur:word);{séparateur ESPACE utilisé}
procedure controleListeReels(fig:PfigureGeoplan;ch:string;
	niveauControle:byte;var coef:array40real;
	var nbRe:byte;var codeErreur:word);{séparateur ESPACE utilisé}
procedure controleListeCommandes(fig:PfigureGeoplan;noms:string;
	niveauControle:byte;var liste:array250byte;
	var nbObj:byte;var codeErreur:word);{séparateur ESPACE utilisé}
procedure controleEnsemble(fig:PfigureGeoplan;noms:string;
	niveauControle:byte;var ens:byteSet;var codeErreur:word);
	{séparateur ESPACE ou virgule accepté, .. accepté à faire}
procedure controlePointExistant(fig:PfigureGeoplan;nom:chaine10;
	niveauControle:byte;var numero:byte;var codeErreur:word);
procedure controleNouveauNom(fig:PfigureGeoplan;genre:byte;
	nom:chaine10;var codeErreur:word);
procedure controleDroitePossible(fig:PfigureGeoplan;nomDr:mot;
	niveauControle:byte;var n1,n2:byte;var codeErreur:word);
{si n2=0,c'est la droite nommée n1, sinon, c'est la droite (n1n2)}
procedure controleDemiDroite(fig:PfigureGeoplan;
	nomDdr:mot;niveauControle:byte;var n1,n2:byte;var codeErreur:word);
procedure controleDeuxPointsDifferents(fig:PfigureGeoplan;
	nomPoints:chaine10;niveauControle:byte;var n1,n2:byte;var codeErreur:word);
procedure controleSegmentPossible(fig:PfigureGeoplan;nomSg:mot;
	niveauControle:byte;differentsExiges:boolean;var n1,n2:byte;var codeErreur:word);
procedure controleNomTouche(nomTouche:chaine10;var codeTouche:char;
	var codeErreur:word);
procedure controleListePoints(fig:PfigureGeoplan;donnee:shortString;
	niveauControle:byte;var NbPt:byte;var nuPt:array250byte;var codeErreur:word);
procedure controleEnsembleDeDonnees(fig:PfigureGeoplan;blocDonnees:PblocAnalyse);
procedure controleAffectation(fig:PfigureGeoplan;numLibre:byte;X,Y:real;
	var param1,param2:real;var codeErreur:word);
	{si numLibre est un scalaire,X est la valeur et param1 le paramètre
	si numLibre est un point, X,Y sont les coordonnees dans Roxy voulues
	param1 est le paramètre pour un point sur ligne
	param1 et param2 sont les paramètres dans les autres cas
	les paramètres ne sont pas affectés à l'objet numLib}
{ niveauControle:
 0:Creation par programmeur ancien modèle:
						- données annexes fournies
						- non respect des interdictions
						- pas de message sauf erreur majeure
 1:Création par programmeur par texte:
						- données annexes non fournies (traitées plus tard)
						- non respect des interdictions
						- pas de message sauf erreur majeure
 2:Création en direct par collage à partir de l'éditeur du presse-papiers
						- données annexes non fournies (traitées plus tard)
						- Respect des interdictions
						- signalement final des redéfinitions et objets invalides
							et demande de confirmation.
							si non confirmation, renvoi dans l'éditeur du presse-papiers
 3:Création en direct par collage immédiat
            - données annexes non fournies (traitées plus tard)
            - Respect des interdictions
						- signalement final des redéfinitions et objets invalides
              et demande de confirmation.
							si non confirmation, renvoi dans l'éditeur du presse-papiers
 4:Création en direct par boite de dialogue
						- données annexes non fournies
						- Respect des interdictions
            - signalement des redéfinitions
						- signalement des créations invalides}
procedure changeExpression(fig:PfigureGeoplan;numeroExpression:word;
	blocDonnees:PblocAnalyse);{pour les modifications de paramètre de pilotage}
procedure prepareDessinListeMixte(fig:PfigureGeoplan;var donnee:shortString;
	var codeErreur:word);
procedure prepareDessinListePointsPonderes(fig:PfigureGeoplan;
	var donnee:shortString;var codeErreur:word);
procedure prepareDessinListeVariablesEtDecimales(fig:PfigureGeoplan;
	var donnee:shortString;var codeErreur:word);
procedure prepareDessinBornes(fig:PfigureGeoplan;var donnee:shortString;
	var codeErreur:word);
procedure prepareDessinNomVecteur(var nom:shortString;var codeErreur:word);
procedure videMessages(fig:PfigureGeoplan;nature:word);
procedure controleEnsembleExistantsOuNon(fig:PfigureGeoplan;noms:string;
	var ens:byteSet);
function genreDonnee(fig:PfigureGeoplan;donnee:mot):byte;
{cette fonction teste et accepte:
- un objet existant
- une droite, demi-droite ou segment défini par 2 points
- une expression numérique ou vectorielle ou conditionnelle
- renvoie 0 en cas d'échec
Elle utilise un niveau de contrôle minimum (1)}
procedure controleObjetNouveauOuAredefinir(fig:PfigureGeoplan;genre:byte;
	nom:chaine10;niveauControle:byte;var num:byte;var codeErreur:word);
{-----------------------------------------------------------------}
implementation

procedure videMessages(fig:PfigureGeoplan;nature:word);
var mess:Tmsg;
begin with fig^ do if fenetre<>0 then while
	PeekMessage(mess,fenetre,nature,nature,pm_remove) do;end;
{-----------------------------------------------------------------}
function Hors01(var X:real):boolean;
	begin if (X<-1E-6)or(X>1+1E-6) then Hors01:=true
	else begin Hors01:=false;if X<0 then X:=0 else if X>1 then X:=1;end;end;
{-----------------------------------------------------------------}
procedure completeAvecGenre(var texte:shortString;genre:byte);
begin texte:=texte+' ('+phraseDeNumero(numeroMotGenre(genre))+')';end;
{-----------------------------------------------------------------}
procedure isolPtLocal(var nomPts:shortString;var nomPoint:chaine10;var codeErreur:word);
var i:byte;
begin if codeErreur>er_lim then exit;nomPoint:='';
while (nomPts<>'')and(nomPts[1] in [' ',',']) do delete(nomPts,1,1);
if nomPts=''then exit;
if not (nomPts[1] in ensLettres) then begin codeErreur:=er_premierCaractere;exit;end;
i:=2;
while (i<=4)and(i<=length(nomPts))and(nomPts[i] in ensPrimeChiffres) do inc(i);
dec(i);nomPoint:=copy(nomPts,1,i);delete(nomPts,1,i);end;
{-----------------------------------------------------------------}

	 {*****  PROCEDURES DE PASSAGES NOMS/NUMEROS  ****}

procedure LitOuiNonDansFenetre(texte:mot;var oui:boolean);
var stockFocus:Hwnd;
begin texte:=texte+#0;stockFocus:=getFocus;messageBoxAppele:=true;
oui:=messageBox(0,@texte[1],'',mb_taskModal or mb_YesNo)=idYes;messageBoxAppele:=false;
setFocus(stockFocus);end;
{-----------------------------------------------------------------}
function toucheDapresNom(nom:chaine10):char;{renvoie #0 si nom non valable}
var i:byte;
begin for i:=1 to length(nom) do nom[i]:=upCase(nom[i]);
if (nom=Majuscule(PhraseDeNumero(MotEspace))) then toucheDapresNom:=' '
else if (nom=Majuscule(PhraseDeNumero(MotAucuneSousEntenduTouche))) then toucheDapresNom:=to_aucune
else if (length(nom)=1)and(nom[1] in ['0'..'9','A'..'Z'])
	then toucheDapresNom:=nom[1]
else if (length(nom)=6)and(copy(nom,1,5)='CTRL-')and(nom[6] in (['A'..'Z']-['M','B']))
	then toucheDapresNom:=chr(byte(nom[6])+64)
else toucheDapresNom:=#0;end;
{-----------------------------------------------------------------}

	{********  TESTS DE VALIDITE DE REPONSES  *********}

function ArcValide(fig:PfigureGeoplan;codeOption,num1,num2,num3:byte):boolean;
var  X0,Y0,X,Y,R:real;
	function tilt:boolean;  begin tilt:=not egaleVecteurLongueur(X,Y,R);end;
begin with fig^ do begin
X0:=CR1(num3);Y0:=CR2(num3);X:=CR1(num1)-X0;Y:=CR2(num1)-Y0;
if codeOption=cm_ArcDefiniParCentre then R:=hypot(X,Y) else
	begin R:=CR3(num3);ArcValide:=not tilt;if tilt then exit;end;
X:=CR1(num2)-X0;Y:=CR2(num2)-Y0;ArcValide:=not tilt;if tilt then exit;
end;end;
{-----------------------------------------------------------------}
procedure retireCaracteresExpression(fig:PfigureGeoplan;numeroExpression:word);
var i,nu:word;nb:byte;
begin with fig^ do begin
with EX[numeroExpression] do begin nb:=ExNoCH;nu:=EXNuCH;EXnoCH:=0;end;
for i:=1 to NbEX do with EX[i] do if (EXNoCH>0)and(EXnuCH>nu) then dec(EXNuCH,nb);
delete(CHEX,nu,nb);
{dec(NbCHEX,nb);for i:=nu to NbCHEX do CHEX[i]:=CHEX[i+nb];}end;end;
{-----------------------------------------------------------------}
procedure retireElementsExpression(fig:PfigureGeoplan;numeroExpression:word);
var i,j,nu:word;nb:byte;
begin with fig^ do begin
{1/ retrait des coefficients constants appartenant à l'expression}
with EX[numeroExpression] do begin nb:=ExNoCT;nu:=EXNuCT;EXnoCT:=0;end;
if nb>0 then begin {corriger les numeros dans les autres expressions}
	for i:=1 to NbEX do with EX[i] do
		if (EXNoCT>0)and(EXnuCT>nu) then dec(EXNuCT,nb);
	dec(NbCTEX,nb);for i:=nu to NbCTEX do CTEX[i]:=CTEX[i+nb];
	end;
{2/ retrait des caractères appartenant à l'expression}
retireCaracteresExpression(fig,numeroExpression);
{3/ retrait des byte-Calcul appartenant à l'expression}
with EX[numeroExpression] do begin nb:=ExNoBC;nu:=EXNuBC;EXnoBC:=0;end;
if nb>0 then begin {corriger les numeros dans les autres expressions}
	for i:=1 to NbEX do with EX[i] do
		if (EXNoBC>0)and(EXnuBC>nu) then dec(EXNuBC,nb);
	dec(NbBC,nb);for i:=nu to NbBC do BC[i]:=BC[i+nb];
	end;
end;end;
{-----------------------------------------------------------------}
procedure changeExpression(fig:PfigureGeoplan;numeroExpression:word;
	blocDonnees:PblocAnalyse);{pour les modifications de paramètre de pilotage}
var k:byte;
begin with fig^,blocDonnees^,EX[numeroExpression],expr[1] do begin
retireElementsExpression(fig,numeroExpression);
EXnoCH:=length(texteFormule);
{if NbCHEX+EXNoCH>NbCHMax then begin codeErreur:=er_structureSaturee;exit;end;}
EXnuCH:=NbCHEX+1;CHEX:=CHEX+texteFormule;
{inc(NbCHEX,EXnoCH);for k:=1 to EXnoCH do CHEX[EXnuCH+k-1]:=texteFormule[k];}
EXnoBC:=Nbbyte;
if EXnoBC>0 then begin EXnuBC:=NbBC+1;
			if NbByte+NbBC>NbBCMax then begin codeErreur:=er_structureSaturee;exit;end;
			inc(NbBC,NbByte);
			for k:=1 to EXnoBC do BC[EXnuBC+k-1]:=pileByte[k];end;
		constante:=expressionConstante;if constante then PtConst:=12;
		EXnoCT:=PtConst-12;
		if EXnoCT>0 then begin EXnuCT:=NbCTEX+1;
			if NbCTEX+EXNoCT>NbCTMax then begin codeErreur:=er_structureSaturee;exit;end;
			inc(NbCTEX,EXnoCT);
			for k:=1 to EXnoCT do CTEX[EXnuCT+k-1]:=constantes[12+k];end;
end;end;
{-----------------------------------------------------------------}
procedure retireElementsObjet(fig:PfigureGeoplan;numeroObjet:byte);
var j,nu2,nuw:word;i,nu:byte;
begin with fig^,blocPC^ do begin
{1/retrait des coefficients réels appartenant à l'objet}
with OC[numeroObjet] do begin nu:=NoCR;nu2:=NuCr;end;
if nu>0 then begin{correction des numéros chez les objets}
	for i:=premOC to NbOC do with OC[i] do if (NoCR>0)and(nuCR>nu2) then dec(nuCR,nu);
	dec(NbCR,nu);for j:=nu2 to NbCR do CR[j]:=CR[j+nu];end;
{2/retrait des expressions appartenant à l'objet}
with OC[numeroObjet] do begin nu:=NoEX;nu2:=NuEX;end;
if nu>0 then begin {correction des numéros chez les objets}
	for j:=nu2 to nu2+nu-1 do retireElementsExpression(fig,j);
	for i:=premOC to NbOC do with OC[i] do if (NoEX>0)and(nuEX>nu2) then dec(nuEX,nu);
	dec(NbEX,nu);for j:=nu2 to NbEX do EX[j]:=EX[j+nu];end;
{3/retrait des numéros d'antécédents appartenant à l'objet}
with OC[numeroObjet] do begin nu:=NoAN;nu2:=NuAN;end;
if nu>0 then begin {correction des numéros chez les objets}
	for i:=premOC to NbOC do with OC[i] do if (NoAN>0)and(nuAN>nu2) then dec(nuAN,nu);
	dec(NbAN,nu);for j:=nu2 to NbAN do AN[j]:=AN[j+nu];end;
{4/retrait du texte appartenant à l'objet}
with OC[numeroObjet] do begin nu:=NoTX;nu2:=NuTX;end;
if nu>0 then begin
	for i:=premOC to NbOC do with OC[i] do if (NoTX>0)and(nuTX>nu2) then dec(nuTX,nu);
  delete(TX,nu2,nu);
	{dec(NbTX,nu);for j:=nu2 to NbTX do TX[j]:=TX[j+nu];}end;
{5/retrait des PointsDeCourbe appartenant à l'objet}
with OC[numeroObjet] do begin nuw:=NoPC;nu2:=NuPC;end;
if nuw>0 then begin
	for i:=premOC to NbOC do with OC[i] do if (NoPC>0)and(nuPC>nu2) then dec(nuPC,nuw);
	dec(NbPC,nuw);for j:=nu2 to NbPC do PC[j]:=PC[j+nuw];end;
if OC[numeroObjet].genre in [ge_suite,ge_fonction,ge_fonctionA2variables,
  ge_fonctionA3variables,ge_fonctionDeCdansC]
	 then retireFonction(fig,numeroObjet);
end;end;
{-----------------------------------------------------------------}
procedure ReclasseObjet(fig:PfigureGeoplan;ancN,nouvN:byte);
var i,nu1,nu2:byte;stock:TobjetConstruit;j,k:word;newEnsSelectionTrace:byteSet;
	procedure rec(var n:byte);
	begin if n=ancN then n:=nouvN
	else if (n<ancN)and(n>=nouvN) then inc(n)
	else if (n>ancN)and(n<=nouvN) then dec(n);end;
begin with fig^ do begin
if ensSelectionTrace<>[] then begin newEnsSelectionTrace:=[];
	for nu1:=4 to NbOC do if nu1 in ensSelectionTrace then
	begin nu2:=nu1;rec(nu2);include(newEnsSelectionTrace,nu2);end;
	ensSelectionTrace:=newEnsSelectionTrace;end;
rec(NlibreActif);rec(numObjetAmodifier);
rec(uniteDeLongueurEnCours);rec(repereEnCours);
rec(copieImpressionCadreDefaut);
for i:=premOC to NbOC do with OC[i] do begin rec(nuCdr);rec(nuUL);rec(numeroAimant);
  rec(GD.numRouge);rec(GD.numVert);rec(GD.numBleu);
	if noAN>0 then for j:=nuAN to nuAN+noAN-1 do rec(AN[j]);end;
for j:=1 to NbEX do with EX[j] do if (EXnoBC>0)and(BC[EXnuBC+1]>0) then
	{BC[EXnuBC+1] est le nombre des antécédents de l'expression et les
	numéros de ces antécédents sont rangés à partir de EXnuBC+3 dans le
	tableau des BC}
	for k:=EXnuBC+3 to EXnuBC+2+BC[EXnuBC+1] do rec(BC[k]);
stock:=OC[ancN];
if ancN>nouvN then for i:=ancN downto nouvN+1 do OC[i]:=OC[i-1]
	else for i:=ancN to nouvN-1 do OC[i]:=OC[i+1];
OC[nouvN]:=stock;end;end;
{-----------------------------------------------------------------}
function reclassementPossible(fig:PfigureGeoplan;ancN,nouvN:byte):boolean;
var possible:boolean;i:byte;ensAnte:byteSet;
begin if nouvN<ancN then begin ensembleAntecedents(fig,ancN,ensAnte);
	{tous les antécédents doivent avoir un numéro inférieur à nouvN}
	reclassementPossible:=ensAnte*[nouvN..ancN]=[];end
else begin {nouvN>ancN}possible:=true;i:=ancN-1;
	while possible and(i<nouvN) do begin inc(i);
		ensembleAntecedents(fig,i,ensAnte);
		possible:=possible and not (ancN in ensAnte);end;
	reclassementPossible:=possible;end;end;
{-----------------------------------------------------------------}
function ClassementIrreparable(fig:PfigureGeoplan;var codeErreur:word):boolean;
var numeroAreculer,imauvais:byte;possible:boolean;

	function mauvaisClassement(var numeroAreculer:byte):boolean;
	var i,j:byte;mauvais:boolean;ensAnte:byteSet;
	begin mauvais:=false;
	with fig^ do for i:=premOC to NbOC do begin ensembleAntecedents(fig,i,ensAnte);
		if i in ensAnte then begin numeroAreculer:=0;mauvaisClassement:=true;
			nomConteste:=nomOCavecVec(i);
			codeErreur:=er_objetDefiniApartirDeLuiMeme;exit;
		end else for j:=i+1 to NbOC do if j in ensAnte then
			begin mauvais:=true;numeroAreculer:=j;imauvais:=i;break;end;
		if mauvais then break;end;
	mauvaisClassement:=mauvais;end;

	procedure recule(numero:byte;var possible:boolean);
	var numeroAavancer:byte;
	begin possible:=numero>premOC;if not possible then exit;
	numeroAavancer:=numero-1;
	repeat possible:=reclassementPossible(fig,numeroAavancer,numero);
		if possible then reclasseObjet(fig,numeroAavancer,numero);
		dec(numeroAavancer);
	until possible or (numeroAavancer<premOC);end;

begin possible:=true;
while possible and mauvaisClassement(numeroAreculer) do
	recule(numeroAreculer,possible);
if not possible and(numeroAreculer<>0) then with fig^ do begin
	nomConteste:=nomOCavecVec(numeroAreculer);
	nomConteste2:=nomOCavecVec(imauvais);
	codeErreur:=er_definitionCirculaire;end;
classementIrreparable:=not possible;end;
{-----------------------------------------------------------------}
function ilyaDesAffichages(fig:PfigureGeoplan):boolean;
var i:byte;
begin with fig^ do for i:=premOC to NbOC do if OC[i].genre=ge_affichage then begin
	ilyaDesAffichages:=true;exit;end;
ilyaDesAffichages:=false;end;
{-----------------------------------------------------------------}
procedure controleEtRetireVec(var nom:mot;var codeErreur:word);
begin if codeErreur>er_lim then exit;
if not ((upCase(nom[1])='V')and(upCase(nom[2])='E')
	and(upCase(nom[3])='C')and(nom[4]='(')and(nom[length(nom)]=')')) then
	begin nomConteste:=nom;codeErreur:=er_utiliserVecPourUnVecteur;end
else nom:=copy(nom,5,length(nom)-5);end;
{-----------------------------------------------------------------}
function contientNomDeFonction(nom:chaine10):boolean;
var trouve:boolean;
	procedure ct(nomFonction:chaine10);
	begin if trouve then exit;trouve:=pos(nomFonction,nom)>0;
	if trouve then nomConteste2:=nomFonction;end;
begin nom:=majuscule(nom);trouve:=false;
ct('MIN');ct('MAX');ct('NORM');ct('DIST');ct('ANP');ct('CNP');ct('ABS');
ct('COS');ct('SIN');ct('TAN');ct('EXP');ct('INT');ct('LN');ct('PI');
ct('SQRT');ct('VEC');ct('ET');ct('OU');ct('NON');ct('RAC');
ct('ARC');ct('HAT');ct('PROD');ct('LIM');ct('BAR');ct('ROOT');
contientNomDeFonction:=trouve;end;
{-----------------------------------------------------------------}
procedure controleNomObjet(genre:byte;nom:chaine10;var codeErreur:word);
var i:byte;valable:boolean;
begin if codeErreur>er_lim then exit;
if not (length(nom) in [1..4]) then begin
	codeErreur:=er_tailleNom;exit;end;
if not(nom[1] in ensLettres) then begin
	codeErreur:=er_premierCaractere;exit;end;
if (genre in [ge_point,ge_droite])and((nom='x')or(nom='y')) then begin
	codeErreur:=er_PointOuDroitexOuy;exit;end;
if (genre=ge_suite)and((length(nom)>1)or(nom[1]='n')) then begin
	codeErreur:=er_nomDuneSuiteIncorrect;exit;end;
if length(nom)=1 then exit;
case genre of
	ge_fonction,ge_fonctionA2variables,ge_fonctionA3variables,
    ge_fonctionDeCdansC:valable:=nom[2] in ensLettresChiffres;
	ge_point,ge_droite,ge_demiDroite,ge_vecteur:
		valable:=nom[2] in ensPrimeChiffres;
	else valable:=nom[2] in ensLettresPrimeChiffres;end;
if not valable then begin codeErreur:=er_deuxiemeCaractere;
	nomConteste:=nom;exit;end;
if length(nom)>2 then for i:=3 to length(nom) do begin
	if genre in	[ge_point,ge_vecteur,ge_droite,ge_demiDroite,ge_segment] then
		valable:=valable and(nom[i] in ensChiffres)
	else valable:=valable and(nom[i] in ensLettresChiffres);
	if not valable then begin
		if i=3 then codeErreur:=er_troisiemeCaractere else codeErreur:=er_quatriemeCaractere;
		nomconteste:=nom;exit;end;
	end;
if (genre in [ge_scalaire,ge_fonction, ge_point,ge_vecteur,ge_fonctionA2variables,
  ge_complexe,ge_fonctionDeCdansC,
	ge_fonctionA3variables,ge_suite])and contientNomDeFonction(nom)
	then begin codeErreur:=er_contientNomDeFonction;nomconteste:=nom;exit;end;
end;
{-----------------------------------------------------------------}
function nomObjetValable(genre:byte;nom:chaine10):boolean;
var codeErreur:word;
begin codeErreur:=0;controleNomObjet(genre,nom,codeErreur);
nomObjetValable:=codeErreur=0;end;
{-----------------------------------------------------------------}
procedure prepareDessinNomVecteur(var nom:shortString;var codeErreur:word);
var nomMot:mot;
begin nomMot:=nom;
controleEtRetireVec(nomMot,codeErreur);if codeErreur<>0 then exit;
controleNomObjet(ge_vecteur,nomMot,codeErreur);if codeErreur<>0 then exit;
nom:='\vec('+nomMot+');s:'+nomMot+'\';end;
{-----------------------------------------------------------------}

procedure controleNouveauNom(fig:PfigureGeoplan;genre:byte;nom:chaine10;
	var codeErreur:word);
var i:byte;
begin with fig^ do for i:=1 to NbOC do
	if not(OC[i].genre in [ge_segment,ge_droite,ge_demidroite])and(nom =nomOC(i))
	and(genre<>OC[i].genre) then begin nomConteste:=nom;codeErreur:=er_nomDejaUtilise;
	end;end;
{-----------------------------------------------------------------}
procedure controleObjet(fig:PfigureGeoplan;genreR:byte;nom:chaine10;
	niveauControle:byte;var numero:byte;var codeErreur:word);
{numero=NbOC+1 si l'objet est nouveau (sauf droite2pt,demiDroite,segment)}
begin with fig^ do begin if codeErreur>er_lim then exit;
retireBlancsEnBoutsChaine10(nom);
if nom='' then begin codeErreur:=er_donneeManquante;exit;end;
numero:=numOCselonNomAvecVec(nom);
if (numero=0){and(genreR<>ge_vecteur)} then numero:=numOCselonGenre(nom,ge_vecteur);
if (numero>0)and(OC[numero].code in ensCmLignesDefiniesParDeuxPoints) then
	numero:=0;
if numero=0 then numero:=NbOC+1;
if (niveauControle>1)and(numero<=NbOC)and OC[numero].accesInterdit then
	begin nomConteste:=nomOC(numero);codeErreur:=er_objetNonAccessible;end
else if (numero<=NbOC)and(OC[numero].genre<>genreR) then begin
	nomConteste:=nomOC(numero);
	completeAvecGenre(nomConteste,OC[numero].genre);
	codeErreur:=er_nomDunObjetExistantNeConvenantPas;end
else if (numero>NbOC)then controleNomObjet(genreR,nom,codeErreur);
end;end;
{-----------------------------------------------------------------}
procedure controleObjetExistant(fig:PfigureGeoplan;genre:byte;nom:chaine10;
	niveauControle:byte;var numero:byte;var codeErreur:word);
begin controleObjet(fig,genre,nom,niveauControle,numero,codeErreur);
if (codeErreur<er_lim)and(numero>fig^.NbOC) then begin codeErreur:=er_nomInconnu;
	nomConteste:=nom;end;
if (codeErreur=0)and(niveauControle=4)and(fig^.OC[numero].HS) then
	begin codeErreur:=er_antecedentInvalide;nomConteste:=nom;end;
end;
{-----------------------------------------------------------------}
procedure controleObjetExistantSansGenre(fig:PfigureGeoplan;nomObj:chaine10;
	niveauControle:byte;var numObj:byte;var codeErreur:word);
begin with fig^ do begin numObj:=numOCselonNomAvecVec(nomObj);nomConteste:=nomObj;
if numObj=0 then begin nomConteste:=nomObj;codeErreur:=er_nomInconnu;end else
if (niveauControle>1)and OC[numObj].accesInterdit then begin nomConteste:=nomObj;
	codeErreur:=er_objetNonAccessible;end;
end;end;
{-----------------------------------------------------------------}
procedure controleReelOuComplexe(fig:PfigureGeoplan;nomObj:chaine10;niveauControle:byte;
					var numObj:byte;var codeErreur:word);
begin controleObjetExistantSansGenre(fig,nomObj,niveauControle,numObj,codeErreur);
if (codeErreur<er_lim)and not (fig^.OC[numObj].genre in[ge_scalaire,ge_complexe])then
   begin nomConteste:=nomObj;codeErreur:=er_nomDunObjetExistantNeConvenantPas;end;end;
{-----------------------------------------------------------------}
procedure controleLibre(fig:PfigureGeoplan;nomObj:chaine10;niveauControle:byte;
					var numObj:byte;var codeErreur:word);
begin controleObjetExistantSansGenre(fig,nomObj,niveauControle,numObj,codeErreur);
if (codeErreur<er_lim)and not fig^.OC[numObj].libre then begin nomConteste:=nomObj;
	codeErreur:=er_objetNonLibre;end;end;
{-----------------------------------------------------------------}
procedure controleExpression(fig:PfigureGeoplan;blocDonnees:Pblocanalyse;
	typeControle:byte;numExpr:byte);
var valable:boolean;
begin with blocdonnees^,expr[numExpr] do begin
niveauControleExp:=niveauControle;
if codeErreur>er_lim then exit;
NbVarMu:=0;genreResultat:=ge_scalaire;
genreVarMu1:=ge_scalaire;genreVarMu2:=ge_scalaire;genreVarMu3:=ge_scalaire;
case typeControle of
	ct_exprVect:genreResultat:=ge_vecteur;
	ct_exprRelation:genreResultat:=ge_condition;
  ct_exprFonc:NbVarMu:=1;
  ct_exprFonc2:NbVarMu:=2;
  ct_exprFonc3:NbVarMu:=3;
  ct_exprComplexe:genreResultat:=ge_complexe;
  ct_exprFonctionDeCdansC:begin NbVarMu:=1;genreVarMu1:=ge_complexe;
    genreResultat:=ge_complexe;end;
	end;
if (obj.code=cm_grapheFonction)and(numExpr=4) then varMu1:='X';
analyseExpression(fig,@expr[numExpr],false,codeErreur);
if expr[numExpr].ULnecessaireExp then ULnecessaire:=true;
if genreResultat=ge_complexe then ULnecessaire:=false;
end;end;
{-----------------------------------------------------------------}
procedure controlePointsPonderes(fig:PfigureGeoplan;blocDonnees:PblocAnalyse);
var i,po,po2,nu,NbObj:byte;donnee:string;
	pointPondere,point,coef:mot;profPar:integer;
	constants:boolean;somCoef:real;
	function posCoupe:byte;
	var j:byte;
	begin profPar:=0;
	for j:=1 to length(donnee) do case donnee[j] of
	'(':inc(profPar);
	')':begin dec(profPar);
		if profPar=0 then begin posCoupe:=j+1;exit;end;end;
		end;
	posCoupe:=0;end;
begin with fig^,blocDonnees^ do begin NbAnte:=0;Nbformules:=0;
donnee:=isoleDonnee(donnees);
while (donnee<>'')and(codeErreur<er_lim) do begin
	while (donnee<>'')and(donnee[1] in [' ',',']) do delete(donnee,1,1);
	if donnee='' then break;
	po:=posCoupe;{on recherche la fin de parenthèse}
	if po=0 then begin codeErreur:=er_syntaxeIncorrecte;break;end;
	pointPondere:=copy(donnee,1,po-1);
	delete(donnee,1,po-1);
	if pointPondere[1]<>'(' then begin codeErreur:=er_syntaxeIncorrecte;break;end;
	{on retire les parenthèses}
	delete(pointPondere,1,1);delete(PointPondere,length(pointPondere),1);
	if pointPondere='' then begin codeErreur:=er_donneeManquante;break;end;
	{on recherche la virgule entre point et coefficient}
	po:=0;profPar:=0;
	for i:=1 to length(pointPondere) do case pointPondere[i] of
	'(':inc(profPar);
	',':if profPar=0 then begin po:=i;break;end;
	')':dec(profPar);
	end;
	if po=0 then begin codeErreur:=er_syntaxeIncorrecte;break;end;
	inc(NbAnte);
	controlePointExistant
		(fig,copy(pointpondere,1,po-1),niveauControle,ante[NbAnte],codeErreur);
	if codeErreur>er_lim then break;
	{contrôle expression}inc(NbFormules);
	if NbFormules>10 then begin codeErreur:=er_tropDexpressions;break;end;
	expr[NbFormules].texteFormule:=
		copy(pointPondere,po+1,length(pointPondere)-po);
	controleExpression(fig,blocdonnees,ct_expr,NbFormules);
	if expr[NbFormules].expressionConstante then
			coef[NbFormules+2]:=expr[NbFormules].constantes[13];
	end;
if NbAnte=0 then codeErreur:=er_donneeManquante;
obj.NoEX:=NbFormules;obj.noCR:=NbFormules+2;obj.noAN:=NbAnte;
constants:=true;
for i:=1 to NbAnte do constants:=constants and expr[i].expressionConstante;
if constants and (codeErreur<er_lim) then begin somCoef:=0;
	for i:=1 to NbAnte do somCoef:=somCoef+coef[i+2];
	if somCoef=0 then codeErreur:=er_sommeCoefNulle;end;
if LeDialogue<>nil then with leDialogue^ do if codeErreur>er_lim then
	ligneErronee:=ligneEtudiee else inc(ligneEtudiee);end;end;
{-----------------------------------------------------------------}
procedure prepareDessinListePointsPonderes(fig:PfigureGeoplan;
	var donnee:shortString;var codeErreur:word);
var i,po,po2,nu,numpoint:byte;
	donneePreparee,bout:shortString;
	pointPondere,point,coef:mot;profPar:integer;
	constants:boolean;somCoef:real;
	function posCoupe:byte;
	var j:byte;
	begin profPar:=0;
	for j:=1 to length(donnee) do case donnee[j] of
	'(':inc(profPar);
	')':begin dec(profPar);
		if profPar=0 then begin posCoupe:=j+1;exit;end;end;
		end;
	posCoupe:=0;end;
begin with fig^ do begin donneePreparee:='';
if donnee='' then begin codeErreur:=er_donneeManquante;exit;end;
while (donnee<>'')and(codeErreur<er_lim) do begin
	while (donnee<>'')and(donnee[1] in [' ',',']) do delete(donnee,1,1);
	if donnee='' then break;
	po:=posCoupe;{on recherche la fin de parenthèse}
	if po=0 then begin codeErreur:=er_syntaxeIncorrecte;exit;end;
	pointPondere:=copy(donnee,1,po-1);
	delete(donnee,1,po-1);
	if pointPondere[1]<>'(' then begin codeErreur:=er_syntaxeIncorrecte;exit;end;
	{on retire les parenthèses}
	delete(pointPondere,1,1);delete(PointPondere,length(pointPondere),1);
	if pointPondere='' then begin codeErreur:=er_donneeManquante;exit;end;
	{on recherche la virgule entre point et coefficient}
	po:=0;profPar:=0;
	for i:=1 to length(pointPondere) do case pointPondere[i] of
	'(':inc(profPar);
	',':if profPar=0 then begin po:=i;break;end;
	')':dec(profPar);
	end;
	if po=0 then begin codeErreur:=er_syntaxeIncorrecte;exit;end;
	bout:=copy(pointpondere,1,po-1);
	controlePointExistant(fig,bout,1,numPoint,codeErreur);
	if codeErreur>er_lim then exit;
	donneePreparee:=donneePreparee+' (\'+bout+';s:'+bout+'\,';
	{contrôle expression}
	bout:=copy(pointPondere,po+1,length(pointPondere)-po);
	prepareDessinExpression(fig,bout,codeErreur);
	if codeErreur>er_lim then exit;
	donneePreparee:=donneePreparee+bout+')';
	end;
donnee:=donneePreparee;
end;end;
{-----------------------------------------------------------------}
procedure controleVariablesEtDecimales(fig:PfigureGeoplan;blocDonnees:PblocAnalyse);
var i,po,po2,nu,NbObj:byte;donnee:string;
	pointPondere,point,coef:mot;profPar:integer;
	constants:boolean;somCoef:real;
	function posCoupe:byte;
	var j:byte;
	begin profPar:=0;
	for j:=1 to length(donnee) do case donnee[j] of
	'(':inc(profPar);
	')':begin dec(profPar);
		if profPar=0 then begin posCoupe:=j+1;exit;end;end;
		end;
	posCoupe:=0;end;
begin with fig^,blocDonnees^ do begin NbAnte:=0;Nbformules:=3;
donnee:=isoleDonnee(donnees);
while (donnee<>'')and(codeErreur<er_lim) do begin
	while (donnee<>'')and(donnee[1] in [' ',',']) do delete(donnee,1,1);
	if donnee='' then break;
	po:=posCoupe;{on recherche la fin de parenthèse}
	if po=0 then begin codeErreur:=er_syntaxeIncorrecte;break;end;
	pointPondere:=copy(donnee,1,po-1);
	delete(donnee,1,po-1);
	if pointPondere[1]<>'(' then begin codeErreur:=er_syntaxeIncorrecte;break;end;
	{on retire les parenthèses}
	delete(pointPondere,1,1);delete(PointPondere,length(pointPondere),1);
	if pointPondere='' then begin codeErreur:=er_donneeManquante;break;end;
	{on recherche la virgule entre valeur et décimale}
	po:=0;profPar:=0;
	for i:=1 to length(pointPondere) do case pointPondere[i] of
	'(':inc(profPar);
	',':if profPar=0 then begin po:=i;break;end;
	')':dec(profPar);
	end;
	if po=0 then begin codeErreur:=er_syntaxeIncorrecte;break;end;
	inc(NbAnte);
	controleObjetExistant
		(fig,ge_scalaire,copy(pointpondere,1,po-1),niveauControle,ante[NbAnte],codeErreur);
  if (NbAnte=1)and(codeErreur<er_lim)and not OC[ante[NbAnte]].libre then codeErreur:=er_premierPilote;
	if codeErreur>er_lim then break;
	{contrôle expression}inc(NbFormules);
	if NbFormules>10 then begin codeErreur:=er_tropDexpressions;break;end;
	expr[NbFormules].texteFormule:=
		copy(pointPondere,po+1,length(pointPondere)-po);
	controleExpression(fig,blocdonnees,ct_expr,NbFormules);
	if expr[NbFormules].expressionConstante then begin
    coef[NbFormules]:=expr[NbFormules].constantes[13];
    if (codeErreur<er_lim)and expr[NbFormules].expressionConstante
			and((coef[NbFormules]<0)or(coef[NbFormules]>6)or(coef[NbFormules]<>round(coef[NbFormules])))
      then begin codeErreur:=er_ValeurIncorrecte;nomConteste:=expr[NbFormules].texteFormule;end;
    end;
	end;
if (codeErreur<er_lim)and(NbAnte<2) then codeErreur:=er_donneeManquante;
if codeErreur<er_lim then begin obj.noAN:=NbAnte;obj.NoEX:=NbAnte+3;obj.noCR:=NbAnte+3;end;
if LeDialogue<>nil then with leDialogue^ do if codeErreur>er_lim then
	ligneErronee:=ligneEtudiee else inc(ligneEtudiee);end;end;
{-----------------------------------------------------------------}
procedure prepareDessinListeVariablesEtDecimales(fig:PfigureGeoplan;
	var donnee:shortString;var codeErreur:word);
var i,po,po2,nu,numpoint:byte;
	donneePreparee,bout:shortString;
	pointPondere,point,coef:mot;profPar:integer;
	constants:boolean;somCoef:real;
	function posCoupe:byte;
	var j:byte;
	begin profPar:=0;
	for j:=1 to length(donnee) do case donnee[j] of
	'(':inc(profPar);
	')':begin dec(profPar);
		if profPar=0 then begin posCoupe:=j+1;exit;end;end;
		end;
	posCoupe:=0;end;
begin with fig^ do begin donneePreparee:='';
if donnee='' then begin codeErreur:=er_donneeManquante;exit;end;
while (donnee<>'')and(codeErreur<er_lim) do begin
	while (donnee<>'')and(donnee[1] in [' ',',']) do delete(donnee,1,1);
	if donnee='' then break;
	po:=posCoupe;{on recherche la fin de parenthèse}
	if po=0 then begin codeErreur:=er_syntaxeIncorrecte;exit;end;
	pointPondere:=copy(donnee,1,po-1);
	delete(donnee,1,po-1);
	if pointPondere[1]<>'(' then begin codeErreur:=er_syntaxeIncorrecte;exit;end;
	{on retire les parenthèses}
	delete(pointPondere,1,1);delete(PointPondere,length(pointPondere),1);
	if pointPondere='' then begin codeErreur:=er_donneeManquante;exit;end;
	{on recherche la virgule entre point et coefficient}
	po:=0;profPar:=0;
	for i:=1 to length(pointPondere) do case pointPondere[i] of
	'(':inc(profPar);
	',':if profPar=0 then begin po:=i;break;end;
	')':dec(profPar);
	end;
	if po=0 then begin codeErreur:=er_syntaxeIncorrecte;exit;end;
	bout:=copy(pointpondere,1,po-1);
	controleObjetExistant(fig,ge_scalaire,bout,1,numPoint,codeErreur);
	if codeErreur>er_lim then exit;
	donneePreparee:=donneePreparee+' (\'+bout+';s:'+bout+'\,';
	{contrôle expression}
	bout:=copy(pointPondere,po+1,length(pointPondere)-po);
	prepareDessinExpression(fig,bout,codeErreur);
	if codeErreur>er_lim then exit;
	donneePreparee:=donneePreparee+bout+')';
	end;
donnee:=donneePreparee;
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinListeMixte(fig:PfigureGeoplan;var donnee:shortString;
	var codeErreur:word);
{pour commandes d'affectation, séparateur ESPACE utilisé}
var i,numPoint,po:byte;profPar:integer;
	bout,donneePreparee:shortString;

begin with fig^ do begin donneePreparee:='';
profPar:=0;
for i:=1 to length(donnee) do case donnee[i] of
	'(':inc(profPar);
	',':if profPar=0 then donnee[i]:=' ';{espace à la place de virgule}
	')':dec(profPar);
	end;
while pos('  ',donnee)>0 do delete(donnee,pos('  ',donnee),1);
if donnee[1]=' ' then delete(donnee,1,1);
if donnee='' then begin codeErreur:=er_donneeManquante;exit;end;
if donnee[length(donnee)]<>' ' then donnee:=donnee+' ';
while (codeErreur<er_lim)and(donnee<>'') do begin
	po:=pos(' ',donnee);
	bout:=copy(donnee,1,po-1);
	controlePointExistant(fig,bout,4,numPoint,codeErreur);
	if codeErreur<er_lim then
		donneePreparee:=donneePreparee+' \'+bout+';s:'+bout+'\'
	else begin prepareDessinExpression(fig,bout,codeErreur);
		if codeErreur<er_lim then donneePreparee:=donneePreparee+' '+bout
		else exit;end;
	delete(donnee,1,po);
	end;
end;donnee:=donneePreparee;end;
{-----------------------------------------------------------------}
procedure controleListeMixte(fig:PfigureGeoplan;blocDonnees:PblocAnalyse);
{pour commandes d'affectation, séparateur ESPACE utilisé}
var i,po,nu,NbObj:byte;donnee:string;profPar:integer;
begin with fig^,blocDonnees^ do begin NbObj:=NbAnte;Nbformules:=0;
donnee:=isoleDonnee(donnees);
if donnee='' then begin codeErreur:=er_donneeManquante;exit;end;
profPar:=0;
for i:=1 to length(donnee) do case donnee[i] of
	'(':inc(profPar);
	',':if profPar=0 then donnee[i]:=' ';{espace à la place de virgule}
	')':dec(profPar);
	end;
while pos('  ',donnee)>0 do delete(donnee,pos('  ',donnee),1);
if donnee[1]=' ' then delete(donnee,1,1);
if donnee='' then codeErreur:=er_donneeManquante;
if donnee[length(donnee)]<>' ' then donnee:=donnee+' ';
for i:=1 to NbObj do if codeErreur<er_lim then begin
	if donnee='' then begin codeErreur:=er_donneeManquante;break;end;
	po:=pos(' ',donnee);
	if OC[ante[i]].genre=ge_point then begin inc(NbAnte);
		controlePointExistant(fig,copy(donnee,1,po-1),niveauControle,ante[NbAnte],codeErreur);
		end else begin {contrôle expression}inc(NbFormules);
		if NbFormules>10 then begin codeErreur:=er_tropDexpressions;break;end;
		expr[NbFormules].texteFormule:=copy(donnee,1,po-1);
		controleExpression(fig,blocdonnees,ct_expr,NbFormules);
		if expr[NbFormules].expressionConstante then
			coef[NbFormules]:=expr[NbFormules].constantes[13];
		end;
	delete(donnee,1,po);
	end;
if LeDialogue<>nil then with leDialogue^ do if codeErreur>er_lim then
	ligneErronee:=ligneEtudiee else inc(ligneEtudiee);
end;end;
{-----------------------------------------------------------------}
procedure controleListePremiersTermes(fig:PfigureGeoplan;blocDonnees:PblocAnalyse);
{pour premiers termes d'une suite récurrente d'ordre 2, 3 ou 4, séparateur ESPACE utilisé}
var i,po,nu,NbObj:byte;donnee:string;profPar:integer;
begin with fig^,blocDonnees^ do begin NbObj:=NbAnte;Nbformules:=0;
donnee:=isoleDonnee(donnees);
if donnee='' then begin codeErreur:=er_donneeManquante;exit;end;
profPar:=0;
for i:=1 to length(donnee) do case donnee[i] of
	'(':inc(profPar);
	',':if profPar=0 then donnee[i]:=' ';{espace à la place de virgule}
	')':dec(profPar);
	end;
while pos('  ',donnee)>0 do delete(donnee,pos('  ',donnee),1);
if donnee[1]=' ' then delete(donnee,1,1);
if donnee='' then codeErreur:=er_donneeManquante;
if donnee[length(donnee)]<>' ' then donnee:=donnee+' ';
for i:=1 to NbObj do if codeErreur<er_lim then begin
	if donnee='' then begin codeErreur:=er_donneeManquante;break;end;
	po:=pos(' ',donnee);
	{contrôle expression}inc(NbFormules);
	if NbFormules>5 then begin codeErreur:=er_tropDexpressions;break;end;
	expr[NbFormules].texteFormule:=copy(donnee,1,po-1);
	controleExpression(fig,blocdonnees,ct_expr,NbFormules);
	if expr[NbFormules].expressionConstante then
		coef[NbFormules]:=expr[NbFormules].constantes[13];
	delete(donnee,1,po);
	end;
if LeDialogue<>nil then with leDialogue^ do if codeErreur>er_lim then
	ligneErronee:=ligneEtudiee else inc(ligneEtudiee);
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinBornes(fig:PfigureGeoplan;var donnee:shortString;
	var codeErreur:word);
var i,numPoint,po:byte;profPar:integer;
	bout,donneePreparee:shortString;

begin with fig^ do begin donneePreparee:='';
profPar:=0;
for i:=1 to length(donnee) do case donnee[i] of
	'(':inc(profPar);
	',':if profPar=0 then donnee[i]:=' ';{espace à la place de virgule}
	')':dec(profPar);
	end;
while pos('  ',donnee)>0 do delete(donnee,pos('  ',donnee),1);
if donnee[1]=' ' then delete(donnee,1,1);
if donnee='' then begin codeErreur:=er_donneeManquante;exit;end;
if donnee[length(donnee)]<>' ' then donnee:=donnee+' ';
while (codeErreur<er_lim)and(donnee<>'') do begin
	po:=pos(' ',donnee);
	bout:=copy(donnee,1,po-1);
	prepareDessinExpression(fig,bout,codeErreur);
	if codeErreur<er_lim then donneePreparee:=donneePreparee+' '+bout
		else exit;
	delete(donnee,1,po);
	end;
end;donnee:=donneePreparee;end;
{-----------------------------------------------------------------}
procedure controleBornes(fig:PfigureGeoplan;blocDonnees:PblocAnalyse;
	donnee:string;n1,n2:byte);
{n1 numéro relatif de l'expression de la premiere borne
n2 numéro relatif du coefficient réel correspondant}
var i,po,nu,NbObj:byte;profPar:integer;
begin with fig^,blocDonnees^ do begin
profPar:=0;
for i:=1 to length(donnee) do case donnee[i] of
	'(':inc(profPar);
	',':if profPar=0 then donnee[i]:=' ';{espace à la place de virgule}
	')':dec(profPar);
	end;
while pos('  ',donnee)>0 do delete(donnee,pos('  ',donnee),1);
if donnee[1]=' ' then delete(donnee,1,1);
if donnee='' then codeErreur:=er_donneeManquante;
if donnee[length(donnee)]<>' ' then donnee:=donnee+' ';
for i:=1 to 2 do if codeErreur<er_lim then begin
	if donnee='' then begin codeErreur:=er_borneManquante;break;end;
	po:=pos(' ',donnee);
	expr[n1+i-1].texteFormule:=copy(donnee,1,po-1);
	controleExpression(fig,blocdonnees,ct_expr,n1+i-1);
	if expr[n1+i-1].expressionConstante then
		coef[n2+i-1]:=expr[n1+i-1].constantes[13];
	delete(donnee,1,po);
	end;
if (codeErreur<er_lim)and expr[n1].expressionConstante
	and expr[n1+1].expressionConstante then begin
	{if coef[n2]=coef[n2+1] then codeErreur:=er_bornesConfondues
	else}
	if coef[n2]>coef[n2+1] then begin {échange des expressions}
		expr[10]:=expr[n1];expr[n1]:=expr[n1+1];expr[n1+1]:=expr[10];
		coef[40]:=coef[n2];coef[n2]:=coef[n2+1];coef[n2+1]:=coef[40];
		end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure controleListe(fig:PfigureGeoplan;noms:string;
	niveauControle:byte;var liste:array250byte;
	var nbObj:byte;var codeErreur:word);{séparateur ESPACE utilisé}
var po,nu,i,j:byte;
begin with fig^ do begin if codeErreur>er_lim then exit;
nbobj:=0;if noms='' then exit;
while pos(',',noms)>0 do noms[pos(',',noms)]:=' ';{espace à la place de virgule}
while pos('  ',noms)>0 do delete(noms,pos('  ',noms),1);
if noms[length(noms)]<>' ' then noms:=noms+' ';
if noms[1]=' ' then delete(noms,1,1);
repeat po:=pos(' ',noms);
	controleObjetExistantSansGenre(fig,copy(noms,1,po-1),niveauControle,nu,codeErreur);
  if codeErreur>er_lim then begin
  	if not executionDeParagrapheProgrammeurEnCours then exit;
    codeErreur:=0;
  end else begin inc(nbObj);liste[nbObj]:=nu;end;
  delete(noms,1,po);
until noms='';
for i:=2 to NbObj do for j:=1 to i-1 do if liste[i]=liste[j] then begin
	nomConteste:=nomOCavecVecEtCrochets(liste[i]);
	codeErreur:=er_repetitionDansUneListe;exit;end;
end;end;
{-----------------------------------------------------------------}
procedure controleListeLibres(fig:PfigureGeoplan;noms:string;
	niveauControle:byte;var liste:array250byte;
	var nbObj:byte;var codeErreur:word);{séparateur ESPACE utilisé}
var nu:byte;
begin with fig^ do begin if codeErreur>er_lim then exit;
controleListe(fig,noms,niveauControle,liste,NbObj,codeErreur);
if codeErreur>er_lim then exit;
for nu:=1 to NbObj do if not OC[liste[nu]].libre then begin
	nomConteste:=nomOCavecVecEtCrochets(liste[nu]);
	codeErreur:=er_objetNonLibre;exit;end;
end;end;
{-----------------------------------------------------------------}
procedure controleListeCommandes(fig:PfigureGeoplan;noms:string;
	niveauControle:byte;var liste:array250byte;
	var nbObj:byte;var codeErreur:word);{séparateur ESPACE utilisé}
var nu:byte;
begin with fig^ do begin if codeErreur>er_lim then exit;
controleListe(fig,noms,niveauControle,liste,NbObj,codeErreur);
if codeErreur>er_lim then exit;
for nu:=1 to NbObj do with OC[liste[nu]]do if not(genre=ge_commande) then
	begin nomConteste:=nomOC(liste[nu]);
	completeAvecGenre(nomConteste,OC[liste[nu]].genre);
	codeErreur:=er_nomDunObjetExistantNeConvenantPas;exit;end;
end;end;
{-----------------------------------------------------------------}

procedure controleListePossiblesPourTraces(fig:PfigureGeoplan;noms:string;
	niveauControle:byte;var liste:array250byte;
	var nbObj:byte;var codeErreur:word);{séparateur ESPACE utilisé}
var nu:byte;
begin with fig^ do begin if codeErreur>er_lim then exit;
controleListe(fig,noms,niveauControle,liste,NbObj,codeErreur);
if codeErreur>er_lim then exit;
for nu:=1 to NbObj do with OC[liste[nu]] do if not dessinable
	or(genre=ge_repere) then begin
	nomConteste:=nomOCavecVecEtCrochets(liste[nu]);
	codeErreur:=er_objetNePouvantLaisserDeTraces;exit;end;
end;end;
{-----------------------------------------------------------------}
procedure controleListeNonProteges(fig:PfigureGeoplan;noms:string;
	niveauControle:byte;var liste:array250byte;
	var nbObj:byte;var codeErreur:word);{séparateur ESPACE utilisé}
var po,nu:byte;
begin with fig^ do begin if codeErreur>er_lim then exit;
nbobj:=0;if noms='' then exit;
while pos(',',noms)>0 do noms[pos(',',noms)]:=' ';{espace à la place de virgule}
while pos('  ',noms)>0 do delete(noms,pos('  ',noms),1);
if noms[length(noms)]<>' ' then noms:=noms+' ';
if noms[1]=' ' then delete(noms,1,1);
repeat po:=pos(' ',noms);
	controleObjetExistantSansGenre(fig,copy(noms,1,po-1),niveauControle,nu,codeErreur);
	if (codeErreur<er_lim)and(niveauControle>1)and OC[nu].accesInterdit then begin
		nomConteste:=copy(noms,1,po-1);codeErreur:=er_objetNonAccessible;end;
	if (codeErreur<er_lim)and(niveauControle>1)and OC[nu].protege then begin
		nomConteste:=copy(noms,1,po-1);codeErreur:=er_objetNonModifiable;end;
  if codeErreur>er_lim then begin
  	if not executionDeParagrapheProgrammeurEnCours then exit;
    codeErreur:=0;
  end else begin inc(nbObj);liste[nbObj]:=nu;end;
  delete(noms,1,po);
until noms='';
end;end;
{-----------------------------------------------------------------}
procedure controleListeDessinablesNonProteges(fig:PfigureGeoplan;noms:string;
	niveauControle:byte;var liste:array250byte;
	var nbObj:byte;var codeErreur:word);{séparateur ESPACE utilisé}
var nu:byte;
begin with fig^ do begin if codeErreur>er_lim then exit;
controleListeNonProteges(fig,noms,niveauControle,liste,NbObj,codeErreur);
if codeErreur>er_lim then exit;
for nu:=1 to NbObj do if not OC[liste[nu]].dessinable then begin
	nomConteste:=nomOCavecVecEtCrochets(liste[nu]);
	codeErreur:=er_objetNonDessinable;exit;end;
end;end;
{-----------------------------------------------------------------}
procedure controleListeRenommables(fig:PfigureGeoplan;noms:string;
	niveauControle:byte;var liste:array250byte;
	var nbObj:byte;var codeErreur:word);{séparateur ESPACE utilisé}
var nu:byte;
begin with fig^ do begin if codeErreur>er_lim then exit;
controleListeNonProteges(fig,noms,niveauControle,liste,NbObj,codeErreur);
if codeErreur>er_lim then exit;
for nu:=1 to NbObj do if OC[liste[nu]].code in [cm_segments,cm_demiDroites] then begin
	nomConteste:=nomOCavecVecEtCrochets(liste[nu]);
	codeErreur:=er_objetNonRenommable;exit;end;
end;end;
{-----------------------------------------------------------------}
procedure controleEnsembleExistantsOuNon(fig:PfigureGeoplan;noms:string;
	var ens:byteSet);
	{séparateur ESPACE ou virgule accepté, .. accepté à faire}
var po,nu:byte;
begin with fig^ do begin 
ens:=[];if noms='' then exit;
while pos(',',noms)>0 do noms[pos(',',noms)]:=' ';{espace à la place de virgule}
while pos('  ',noms)>0 do delete(noms,pos('  ',noms),1);
if noms[length(noms)]<>' ' then noms:=noms+' ';
if noms[1]=' ' then delete(noms,1,1);
repeat po:=pos(' ',noms);
	nu:=numOCSelonNomAvecVec(copy(noms,1,po-1));
	if nu>=premOC then include(ens,nu);delete(noms,1,po);
until noms='';
end;end;
{-----------------------------------------------------------------}
procedure controleEnsemble(fig:PfigureGeoplan;noms:string;
	niveauControle:byte;var ens:byteSet;var codeErreur:word);
	{séparateur ESPACE ou virgule accepté, .. accepté à faire}
var po,nu:byte;
begin with fig^ do begin if codeErreur>er_lim then exit;
ens:=[];if noms='' then exit;
while pos(',',noms)>0 do noms[pos(',',noms)]:=' ';{espace à la place de virgule}
while pos('  ',noms)>0 do delete(noms,pos('  ',noms),1);
if noms[length(noms)]<>' ' then noms:=noms+' ';
if noms[1]=' ' then delete(noms,1,1);
repeat po:=pos(' ',noms);
	controleObjetExistantSansGenre(fig,copy(noms,1,po-1),niveauControle,nu,codeErreur);
	if codeErreur>er_lim then exit;include(ens,nu);delete(noms,1,po);
until noms='';
end;end;
{-----------------------------------------------------------------}
procedure controleEtOrdonneListe(fig:PfigureGeoplan;noms:string;
	niveauControle:byte;var liste:array250byte;
	var nbObj:byte;var codeErreur:word);{séparateur ESPACE utilisé}
var i,j:byte;ens:byteSet;
begin controleListe(fig,noms,niveaucontrole,liste,nbObj,codeErreur);
if (codeErreur>er_lim)or(nbObj<2) then exit;
ens:=[];for i:=1 to nbobj do include(ens,liste[i]);
nbobj:=0;for i:=1 to fig^.NbOC do if i in ens then begin
	inc(nbobj);liste[nbobj]:=i;end;end;
{-----------------------------------------------------------------}
procedure controleListeReels(fig:PfigureGeoplan;ch:string;
	niveauControle:byte;var coef:array40real;
	var nbRe:byte;var codeErreur:word);{séparateur ESPACE utilisé}
var po,nu:byte;
begin with fig^ do begin if codeErreur>er_lim then exit;
nbRe:=0;if ch='' then exit;
while pos(',',ch)>0 do ch[pos(',',ch)]:=' ';{espace à la place de virgule}
while pos('  ',ch)>0 do delete(ch,pos('  ',ch),1);
if ch[length(ch)]<>' ' then ch:=ch+' ';
if ch[1]=' ' then delete(ch,1,1);
repeat inc(nbRe);
	if nbRe>40 then begin codeErreur:=er_TropDexpressions;exit;end;
	po:=pos(' ',ch);
	calculValeurDonnee(fig,copy(ch,1,po-1),niveauControle,coef[nbRe],codeErreur);
	if codeErreur>er_lim then exit;delete(ch,1,po);
until ch='';
end;end;
{-----------------------------------------------------------------}
procedure controleObjetNouveauOuAredefinir(fig:PfigureGeoplan;genre:byte;
	nom:chaine10;niveauControle:byte;var num:byte;var codeErreur:word);
var oui:boolean;ch:shortString;
	procedure preciseNomConteste;
	begin with fig^,OC[num] do begin nomConteste:=nomOC(num);
	if not accesInterdit then completeAvecGenre(nomConteste,genre);
	if accesInterdit then
		nomConteste:=nomConteste+#13#10+phraseDeNumero(phrInfoAccesInterdit)
	else if (codeErreur<>er_nomDunObjetExistantNeConvenantPas)and
		(protege or(num<premOC))and not protegeSaufRedefinition then
		nomConteste:=nomConteste+#13#10+phraseDeNumero(phrInfoProtege);
	codeErreur:=er_nomDejaUtilise;end;end;
begin with fig^ do begin if codeErreur>er_lim then exit;
{if genre=ge_vecteur then begin
	controleObjet(fig,genre,'vec('+nom+')',niveauControle,num,codeErreur);
	if num>NbOC then
		controleObjet(fig,genre,nom,niveauControle,num,codeErreur);
end else} controleObjet(fig,genre,nom,niveauControle,num,codeErreur);
if (codeErreur=er_nomDunObjetExistantNeConvenantPas)
	or(codeErreur=er_objetNonAccessible) then begin
	preciseNomConteste;exit;end;
if num<premOC then begin codeErreur:=er_nomDejaUtilise;preciseNomConteste;
	exit;end;
if num>NbOC then controleNouveauNom(fig,genre,nom,codeErreur);
if codeErreur=er_nomDejaUtilise then preciseNomConteste;
if (codeErreur>er_lim)or(niveauControle<2)or(num>NbOC) then exit;
if OC[num].protege and not OC[num].protegeSaufRedefinition then begin
	preciseNomConteste;exit;end;
if niveauControle=4 then begin
	ch:=phraseDeNumero(phrVoulezVousRedefinir);
	remplace(ch,'#1',nomOCavecVec(num));LitOuiNonDansFenetre(ch,oui);
	if not oui then codeErreur:=er_creationAbandonnee;end;
end;end;
{-----------------------------------------------------------------}
procedure controlePointExistant(fig:PfigureGeoplan;nom:chaine10;
	niveauControle:byte;var numero:byte;var codeErreur:word);
begin
controleObjetExistant(fig,ge_point,nom,niveauControle,numero,codeErreur);end;
{-----------------------------------------------------------------}
procedure controleDeuxPointsExistants(fig:PfigureGeoplan;nomPoints:chaine10;
	niveauControle:byte;var n1,n2:byte;var codeErreur:word);
var nomBis:shortString;nomPt:chaine10;
begin if codeErreur>er_lim then exit;nomBis:=retireBlanc(nomPoints);
IsolPtLocal(nomBis,nomPt,codeErreur);
if codeErreur>er_lim then begin codeErreur:=er_nomIncorrect;
	nomConteste:=nomPoints;exit;end;
controlePointExistant(fig,nomPt,niveauControle,n1,codeErreur);
if codeErreur>er_lim then exit;
IsolPtLocal(nomBis,nomPt,codeErreur);
if codeErreur>er_lim then begin codeErreur:=er_nomIncorrect;
	nomConteste:=nomPoints;exit;end;
controlePointExistant(fig,nomPt,niveauControle,n2,codeErreur);
if (codeErreur<er_lim)and(nomBis<>'') then begin codeErreur:=er_nomIncorrect;
	nomConteste:=nomPoints;exit;end;
end;
{-----------------------------------------------------------------}
procedure controleDeuxPointsDifferents(fig:PfigureGeoplan;
	nomPoints:chaine10;niveauControle:byte;var n1,n2:byte;var codeErreur:word);
begin
controleDeuxPointsExistants(fig,nomPoints,niveauControle,n1,n2,codeErreur);
if (codeErreur<er_Lim)and(n1=n2) then begin
	codeErreur:=er_pointsDifferentsExiges;nomConteste:=nomPoints;exit;end;
end;
{-----------------------------------------------------------------}
{procedure controleSegmentPourMilieu(fig:PfigureGeoplan;
	nomPoints:chaine10;niveauControle:byte;var n1,n2:byte;var codeErreur:word);
begin retireCaracteres(nomPoints,['[',']']);
controleDeuxPointsExistants(fig,nomPoints,niveauControle,n1,n2,codeErreur);
end;
{-----------------------------------------------------------------}
procedure controleDeuxPointsNonConfondus(fig:PfigureGeoplan;
	nomPoints:chaine10;niveauControle:byte;var n1,n2:byte;var codeErreur:word);
begin
controleDeuxPointsDifferents(fig,nomPoints,niveauControle,n1,n2,codeErreur);
if (codeErreur=0)and(niveauControle>1) and PointsConfondus(fig,n1,n2) then
	begin nomConteste:=nomPoints;codeErreur:=er_PointsConfondus;end;end;
{-----------------------------------------------------------------}
procedure controleSegmentPossible(fig:PfigureGeoplan;nomSg:mot;
	niveauControle:byte;differentsExiges:boolean;var n1,n2:byte;var codeErreur:word);
{si n2=0,c'est le segment nommé n1, sinon, c'est le segment [n1n2]}
var trouve:boolean;
begin with fig^ do begin if codeErreur>er_lim then exit;n1:=0;n2:=0;
if (nomSg[1]='[') then begin delete(nomSg,1,1);
	if nomSg[length(nomSg)]=']' then delete(nomSg,length(nomSg),1);end;
repeat inc(n1);
	with OC[n1] do
	trouve:=(genre=ge_segment)and not(code=cm_segments)and(nomOC(n1)=nomSg)
	until (n1=NbOC)or trouve;
if trouve and OC[n1].HS then codeErreur:=er_antecedentInvalide;
if not trouve then if differentsExiges then
	controleDeuxPointsNonConfondus(fig,nomSg,niveauControle,n1,n2,codeErreur)
  else controleDeuxPointsExistants(fig,nomSg,niveauControle,n1,n2,codeErreur);
end;end;
{-----------------------------------------------------------------}
{procedure controleSegment2PtsDiff(fig:PfigureGeoplan;
	nomPoints:chaine10;niveauControle:byte;var n1,n2:byte;var codeErreur:word);
begin retireCaracteres(nomPoints,['[',']']);
controleDeuxPointsNonConfondus(fig,nomPoints,niveauControle,n1,n2,codeErreur);
end;
{-----------------------------------------------------------------}
procedure controleDemiDroite(fig:PfigureGeoplan;
	nomDdr:mot;niveauControle:byte;var n1,n2:byte;var codeErreur:word);
var trouve:boolean;
begin with fig^ do begin if codeErreur>er_lim then exit;n1:=0;n2:=0;
retireCaracteresMot(nomDdr,['(','[',')',']',',',' ']);
if nomDdr='ox' then begin n1:=2;n2:=0;end else
if nomDdr='oy' then begin n1:=3;n2:=0;end else
begin
repeat inc(n1);
	with OC[n1] do
	trouve:=(genre=ge_demidroite)and not(code=cm_demidroites)and(nomOC(n1)=nomDdr)
	until (n1=NbOC)or trouve;
if not trouve then
	controleDeuxPointsNonConfondus(fig,nomDdr,niveauControle,n1,n2,codeErreur)
else if OC[n1].HS then codeErreur:=er_antecedentInvalide;
end;end;end;
{-----------------------------------------------------------------}
procedure controleDroitePossible(fig:PfigureGeoplan;nomDr:mot;
	niveauControle:byte;var n1,n2:byte;var codeErreur:word);
{si n2=0,c'est la droite nommée n1, sinon, c'est la droite (n1n2)}
var trouve:boolean;
begin with fig^ do begin if codeErreur>er_lim then exit;n1:=0;n2:=0;
if (nomDr[1]='(') then begin delete(nomDr,1,1);
	if nomDr[length(nomDr)]=')' then delete(nomDr,length(nomDr),1);end;
repeat inc(n1);
	with OC[n1] do
	trouve:=(genre=ge_droite)and not(code=cm_droites2pts)and(nomOC(n1)=nomDr)
	until (n1=NbOC)or trouve;
if not trouve then
	controleDeuxPointsNonConfondus(fig,nomDr,niveauControle,n1,n2,codeErreur)
else if OC[n1].HS then codeErreur:=er_antecedentInvalide;
end;end;
{-----------------------------------------------------------------}
procedure controleTroisPointsExistants(fig:PfigureGeoplan;nomPoints:mot;
	niveauControle:byte;var n1,n2,n3:byte;var codeErreur:word);
var nomBis:shortString;nomPt:chaine10;
begin nomBis:=retireBlanc(nomPoints);
retireCaracteres(nomBis,[' ',',','[',']','(',')']);
IsolPtLocal(nomBis,nomPt,codeErreur);
if codeErreur>er_lim then begin codeErreur:=er_nomIncorrect;
	nomConteste:=nomPoints;exit;end;
controlePointExistant(fig,nomPt,niveauControle,n1,codeErreur);
if codeErreur>er_lim then exit;
IsolPtLocal(nomBis,nomPt,codeErreur);
if codeErreur>er_lim then begin codeErreur:=er_nomIncorrect;
	nomConteste:=nomPoints;exit;end;
controlePointExistant(fig,nomPt,niveauControle,n2,codeErreur);
if codeErreur>er_lim then exit;
IsolPtLocal(nomBis,nomPt,codeErreur);
if codeErreur>er_lim then begin codeErreur:=er_nomIncorrect;
	nomConteste:=nomPoints;exit;end;
controlePointExistant(fig,nomPt,niveauControle,n3,codeErreur);
if (codeErreur<er_lim)and(nomBis<>'') then begin codeErreur:=er_nomIncorrect;
	nomConteste:=nomPoints;exit;end;
end;
{-----------------------------------------------------------------}
procedure controleTroisPointsPourAngle(fig:PfigureGeoplan;nomPoints:mot;
	niveauControle:byte;var n1,n2,n3:byte;var codeErreur:word);
begin
controleTroisPointsExistants(fig,nomPoints,niveauControle,n1,n2,n3,codeErreur);
if (codeErreur<er_lim)and((n1=n2)or(n2=n3)) then codeErreur:=er_angleNonDefini;
if (codeErreur=0)and(pointsConfondus(fig,n1,n2) or pointsConfondus(fig,n2,n3))
	then codeErreur:=er_actAngleNonDefini;end;
{-----------------------------------------------------------------}
procedure controleTroisPointsDifferents(fig:PfigureGeoplan;nomPoints:mot;
	niveauControle:byte;var n1,n2,n3:byte;var codeErreur:word);
begin
controleTroisPointsExistants(fig,nomPoints,niveauControle,n1,n2,n3,codeErreur);
if (codeErreur<er_lim)and((n1=n2)or(n1=n3)or(n2=n3)) then begin
	codeErreur:=er_pointsDifferentsExiges;nomConteste:=nomPoints;exit;end;
end;
{-----------------------------------------------------------------}
procedure controleTriangle(fig:PfigureGeoplan;nomPoints:mot;
	niveauControle:byte;var n1,n2,n3:byte;var codeErreur:word);
begin
controleTroisPointsDifferents(fig,nomPoints,niveauControle,n1,n2,n3,codeErreur);
if (codeErreur=0)and(niveauControle>1) and PointsAlignes(fig,n1,n2,n3) then
	codeErreur:=er_pointsAlignes;end;
{-----------------------------------------------------------------}
function toucheDejaUtilisee(fig:PfigureGeoplan;codeTouche:char;numObj:byte):boolean;
var i:byte;
begin with fig^ do begin for i:=1 to NbOC do if i<>numObj then with OC[i] do
	if (genre=ge_commande)and(touche=codeTouche)and(touche<>to_aucune) then begin
		toucheDejaUtilisee:=true;exit;end;
toucheDejaUtilisee:=false;end;end;
{-----------------------------------------------------------------}
procedure controleNomTouche(nomTouche:chaine10;var codeTouche:char;
	var codeErreur:word);
begin if codeErreur>er_lim then exit;
codeTouche:=toucheDapresNom(nomTouche);
if codeTouche=#0 then begin nomConteste:=nomTouche;
	codeErreur:=er_toucheNonValable;end;
end;
{-----------------------------------------------------------------}
procedure controleDefinitionDeLaSuite(fig:PfigureGeoplan;blocDonnees:PblocAnalyse);
var i,po,po2,nu:byte;donnee:string;nomSuite:char;bout:chaine10;
begin with fig^,blocDonnees^ do begin if codeErreur>er_lim then exit;
nomSuite:=donnees[length(donnees)];
if not(nomSuite in ensLettres-['n'])or(donnees[length(donnees)-1]<>';')
	then codeErreur:=er_nomDuneSuiteIncorrect;
donnee:=isoleDonnee(donnees);retireBlanc(donnee);
if (codeErreur<er_lim)and creationParTexte then begin {contrôler la cohérence
 avec U(n)= en tête de chaine et le retirer}
	if (donnee[1]<>nomSuite)or(pos('(n)=',donnee)<>2) then begin
		nomConteste:=nomsuite;codeErreur:=er_definitionDuTermedindiceN;end;
	if codeErreur<er_lim then delete(donnee,1,5);{reste le membre de droite}
	end;
if codeErreur<er_lim then with expr[2] do begin
	varMu1:='n';genreVarMu1:=ge_scalaire;NbVarMu:=1;
	genreResultat:=ge_scalaire;end;
if (codeErreur<er_lim)and(codeOption<>cm_suiteNonRecurrente) then
	with expr[2] do begin {remplacer U(n-1) par la variable muette sp_Unmoins1}
	NbVarMu:=2;varMu2:=sp_Unmoins1;genreVarMu2:=ge_scalaire;
	bout:=nomSuite+'(n-1)';po:=pos(bout,donnee);
	while po>0 do begin delete(donnee,po,6);insert(sp_Unmoins1,donnee,po);
		po:=pos(bout,donnee);end;
	end;
if (codeErreur<er_lim)and(codeOption=cm_suiteRecurrenteDordre2) then
	with expr[2] do begin {remplacer U(n-2) par la variable muette sp_Unmoins2}
	NbVarMu:=3;varMu3:=sp_Unmoins2;genreVarMu3:=ge_scalaire;
	bout:=nomSuite+'(n-2)';po:=pos(bout,donnee);
	while po>0 do begin delete(donnee,po,6);insert(sp_Unmoins2,donnee,po);
		po:=pos(bout,donnee);end;
	end;
{on peut maintenant contrôler l'expression}
if codeerreur<er_lim then with expr[2] do begin
	texteFormule:=donnee;
	if codeOption<>cm_suiteNonRecurrente then begin {prévenir GPctexpr}
		codeSuiteCtExpr:=codeOption;nomSuiteCtExpr:=nomsuite;end;
	AnalyseExpression(fig,@expr[2],false,codeErreur);
	codeSuiteCtExpr:=0;
	if codeErreur<er_lim then begin
		delete(texteformule,1,nbVarMu);{inutile de stocker les variables muettes}
		with expr[2] do if expressionConstante then coef[2]:=constantes[13];
		end;
	end;
if LeDialogue<>nil then with leDialogue^ do if codeErreur>er_lim then
	ligneErronee:=ligneEtudiee else inc(ligneEtudiee);end;end;
{-----------------------------------------------------------------}

procedure controleDonneeElementaire(fig:PfigureGeoplan;
	blocDonnees:PblocAnalyse;
	typeControle:byte;donnee:shortString;n1,n2,n3:byte);
{n1,n2,n3 sont des numéros d'ordre dans la table d'antécédents ou dans la
table d'expressions ou dans la table de coefficients où devront être placés
les résultats de l'analyse}
var i,NbAnteLocal:byte;anteLocal:array250byte;codeTouche:char;
	procedure Existant(genre:byte);
	begin with blocDonnees^ do
	controleObjetExistant(fig,genre,donnee,niveauControle,ante[n1],codeErreur);end;

	procedure Nouveau(genre:byte);
  var donneeMot:mot;
	begin with blocDonnees^ do begin donneeMot:=donnee;
	if genre=ge_vecteur then controleEtRetireVec(donneeMot,codeErreur);
	controleObjetNouveauOuAredefinir(fig,genre,donneeMot,niveauControle,numObj,codeErreur);
	texteObj:=donneeMot;donnee:=donneeMot;end;end;

begin with fig^,blocDonnees^ do begin if codeErreur>er_lim then exit;
retireBlancsEnBouts(donnee);
case typeControle of
	1..50:Nouveau(typeControle);
	ct_point:if creationParTexte and(length(donnee)>4)
		and(codeOption in [cm_CalAbscissePointDansPlan,cm_CalOrdonneePointDansPlan])
		then begin
			if codeOption=cm_CalAbscissePointDansPlan then codeOption:=cm_calAbscisseVecteur
				else codeOption:=cm_calOrdonneeVecteur;
			with obj do begin code:=codeOption;NoCR:=3;noAN:=1;noEX:=1;
				genre:=genreSelonCode(code);end;
			expr[1].texteFormule:=donnee;
			controleExpression(fig,blocDonnees,ct_exprVect,1);
		if codeErreur>er_lim then exit;
		end else Existant(ge_point);
	ct_2pts:controleDeuxPointsExistants(fig,donnee,niveauControle,ante[n1],ante[n2],codeErreur);
	ct_2ptsDiff:controleDeuxPointsDifferents(fig,donnee,niveauControle,ante[n1],ante[n2],codeErreur);
	ct_2ptsDist:controleDeuxPointsNonConfondus
			(fig,donnee,niveauControle,ante[n1],ante[n2],codeErreur);
	ct_Segment2ptsDiff:controleSegmentPossible
			(fig,donnee,niveauControle,true,ante[n1],ante[n2],codeErreur);
	ct_SegmentPourMilieu:controleSegmentPossible
			(fig,donnee,niveauControle,false,ante[n1],ante[n2],codeErreur);
	ct_droite:controleDroitePossible(fig,donnee,niveauControle,ante[n1],ante[n2],codeErreur);
	ct_droiteRepere:begin
		controleDroitePossible(fig,donnee,niveauControle,ante[n1],ante[n2],codeErreur);
		if (codeErreur<er_lim)and(ante[n2]=0)and(ante[n1]>NbOCpreDef)and
			(OC[ante[n1]].code<>cm_DroiteAvecRepere) then begin nomConteste:=donnee;
      if OC[ante[n1]].code=cm_droiteDonnee then include(ensDonnesReperes,ante[n1]) else
			codeErreur:=er_droiteNonReperee;end;end;
	ct_demiDroite:controleDemiDroite(fig,donnee,niveauControle,ante[n1],ante[n2],codeErreur);
	ct_3pts:controleTroisPointsExistants
		(fig,donnee,niveauControle,ante[n1],ante[n2],ante[n3],codeErreur);
	ct_3ptsDiff:controleTroisPointsDifferents
		(fig,donnee,niveauControle,ante[n1],ante[n2],ante[n3],codeErreur);
	ct_triangle:controleTriangle
		(fig,donnee,niveauControle,ante[n1],ante[n2],ante[n3],codeErreur);
	ct_angle3pts:controleTroisPointsPourAngle
		(fig,donnee,niveauControle,ante[n1],ante[n2],ante[n3],codeErreur);
	ct_cercle:Existant(ge_cercle);
	ct_transformation:Existant(ge_transformation);
	ct_arc:Existant(ge_arc);
	ct_cadre:Existant(ge_cadre);
	ct_repere:begin Existant(ge_repere);
		if (codeErreur<er_lim)and(leDialogue<>nil) then
			RepereEnCours:=ante[n1];end;
	ct_reelOuComplexe:controleReelOuComplexe(fig,donnee,niveauControle,ante[n1],codeErreur);
	ct_suite:Existant(ge_suite);
	ct_rectangle:Existant(ge_rectangle);
	ct_fonction:Existant(ge_fonction);
  ct_fonctionA2variables:Existant(ge_fonctionA2variables);
  ct_fonctionA3variables:Existant(ge_fonctionA3variables);
  ct_fonctionDeCdansC:Existant(ge_fonctionDeCdansC);
	ct_expr,ct_exprVect,ct_exprFonc,ct_constante,ct_distance,ct_exprRelation,
    ct_exprComplexe,ct_exprFonctionDeCdansC,
		ct_exprFonc2,ct_exprFonc3,ct_exprParam:begin expr[n1].texteFormule:=donnee;
		if creationParTexte and(codeOption=cm_calculAlgebrique)
		and(majuscule(copy(donnees,1,3))='VEC')then with obj do begin
			codeOption:=cm_calculVectoriel;noCR:=2;code:=cm_calculVectoriel;
			typeControle:=ct_exprVect;genre:=genreSelonCode(code);end;
		controleExpression(fig,blocDonnees,typeControle,n1);
		if codeErreur>er_lim then exit;
		if expr[n1].expressionConstante then coef[n2]:=expr[n1].constantes[13];
		if (typeControle=ct_constante)and not expr[n1].expressionConstante then
			begin nomConteste:=donnee;codeErreur:=er_aucuneVariableAutorisee;end;
		if (typeControle=ct_distance)and expr[n1].expressionConstante
			and (coef[n2]<0) then begin nomConteste:=donnee;codeErreur:=er_distanceNegative;end;
		end;
	ct_bornes:controleBornes(fig,blocDonnees,donnee,n1,n2);
	ct_muette:if (length(donnee)=1)and(donnee[1] in ensLettres) then
		begin expr[n1].varMu1:=donnee[1];
			if n2>0 then expr[n2].varMu1:=donnee[1];end
		else begin codeErreur:=er_nomIncorrect;
			nomConteste:=donnee;end;
  ct_muette2:if (length(donnee)=1)and(donnee[1] in ensLettres) then begin
		expr[n1].varMu2:=donnee[1];
    if donnee[1]=expr[n1].varMu1 then codeErreur:=er_variablesMuettesDeMemeNom;
    end else begin codeErreur:=er_nomIncorrect;nomConteste:=donnee;end;
  ct_muette3:if (length(donnee)=1)and(donnee[1] in ensLettres) then begin
		expr[n1].varMu3:=donnee[1];
    if (donnee[1]=expr[n1].varMu1)or(donnee[1]=expr[n1].varMu2) then
    	codeErreur:=er_variablesMuettesDeMemeNom;
    end else begin codeErreur:=er_nomIncorrect;nomConteste:=donnee;end;
	ct_UniteDeLongueur:begin controleObjetExistant
	(fig,ge_UniteDeLongueur,donnee,niveauControle,obj.nuUL,codeErreur);
	if (codeErreur<er_lim)and(leDialogue<>nil) then UniteDeLongueurEnCours:=obj.nuUL;end;
	ct_uniteDangle:if donnee=phraseDeNumero(motDegre) then
		begin degresEnCours:=true;obj.recoitBooleen(rb_EnDegres,true);end
		else if donnee=phraseDeNumero(motRadian) then
			begin degresEnCours:=false;obj.recoitBooleen(rb_EnDegres,false);end
		else begin nomConteste:=donnee;codeErreur:=er_uniteDangleIncorrecte;exit;end;
	ct_ouvertferme:if donnee=phraseDeNumero(motOuvert) then
		obj.recoitBooleen(rb_ferme,false)
		else if donnee=phraseDeNumero(motFerme) then
		obj.recoitBooleen(rb_ferme,true)
		else begin nomConteste:=donnee;codeErreur:=er_FermeOuvert;exit;end;
  ct_avecSans:if donnee=phraseDeNumero(motAvec) then obj.recoitBooleen(rb_sansInterpolation,false)
		else if donnee=phraseDeNumero(motSans) then obj.recoitBooleen(rb_sansInterpolation,true)
		else begin nomConteste:=donnee;codeErreur:=er_avecSans;exit;end;
	ct_pilote:begin controleObjetExistantSansGenre(fig,donnee,niveauControle,ante[n1],codeErreur);
		if (codeErreur<er_lim)and not OC[ante[n1]].pilotePossible then begin
		codeErreur:=er_objetNePouvantEtrePilote;nomConteste:=donnee;end;end;
	ct_libre:begin controleObjetExistantSansGenre(fig,donnee,niveauControle,ante[n1],codeErreur);
		if (codeErreur<er_lim)and(not OC[ante[n1]].libre) then begin
		codeErreur:=er_objetNonLibre;nomConteste:=donnee;end;end;
	ct_liste:controleListe(fig,donnee,niveauControle,ante,nbAnte,codeErreur);
	ct_listeLibres:controleListeLibres(fig,donnee,niveauControle,ante,nbAnte,codeErreur);
	ct_listeCommandes:controleListeCommandes(fig,donnee,niveauControle,ante,nbAnte,codeErreur);
	ct_listeTracables:controleListePossiblesPourTraces
		(fig,donnee,niveauControle,ante,nbAnte,codeErreur);
	ct_listedessinablesNonProteges:controleListeDessinablesNonProteges
		(fig,donnee,niveauControle,ante,nbAnte,codeErreur);
	ct_ListeEtOrdonne:controleEtOrdonneListe
		(fig,donnee,niveauControle,ante,nbAnte,codeErreur);
	ct_ajouteListe:begin
		controleListe(fig,donnee,niveauControle,anteLocal,nbAnteLocal,codeErreur);
		if codeErreur>er_lim then exit;
		for i:=1 to NbAnteLocal do begin inc(NbAnte);ante[nbAnte]:=anteLocal[i];end;
		end;
	ct_touche:begin controleNomTouche(donnee,codeTouche,codeErreur);
		if codeErreur<er_lim then obj.recoitTouche(codeTouche);end;
  ct_texteAafficher:texteAffichage:=donnee;
	end;{of case}
end;end;
{-----------------------------------------------------------------}
procedure controleListePoints(fig:PfigureGeoplan;donnee:shortString;
	niveauControle:byte;var NbPt:byte;var nuPt:array250byte;var codeErreur:word);
const NbSommetsMax=40;var nomPt:chaine10;
begin if codeErreur>er_lim then exit;
retireCaracteres(donnee,[' ',',','[',']','(',')']);NbPt:=0;
if donnee='' then codeErreur:=er_donneeManquante;
while (codeErreur<er_lim)and(donnee<>'')and(NbPt<NbSommetsMax) do begin inc(NbPt);
	IsolPtLocal(donnee,nomPt,codeErreur);
	if codeErreur>er_lim then begin codeErreur:=er_nomIncorrect;
		nomConteste:=donnee;exit;end;
	controlePointExistant(fig,nomPt,niveauControle,nuPt[NbPt],codeErreur);
	if codeErreur>er_lim then exit;
	end;
if (codeErreur<er_lim)and(donnee<>'') then begin codeErreur:=er_nomIncorrect;
	nomConteste:=donnee;exit;end;
end;
{-----------------------------------------------------------------}
procedure controleSommetsPolygone(fig:PfigureGeoplan;donnee:string;
	niveauControle:byte;var NbSo:byte;var nuSo:array250byte;var codeErreur:word);
var i:byte;
begin controleListePoints(fig,donnee,niveauControle,NbSo,nuSo,codeErreur);
if (codeErreur<er_lim)and((NbSo<3)or(NbSo>40)) then
	codeErreur:=er_nombreDeSommetsIncorrect;
for i:=2 to NbSo do if (codeErreur<er_lim)and(nuSo[i-1]=nuSo[i]) then
	codeErreur:=er_sommetsConsecutifsIdentiques;
if (codeErreur<er_lim)and(nuSo[1]=nuSo[NbSo]) then
	codeErreur:=er_sommetsConsecutifsIdentiques;
end;
{-----------------------------------------------------------------}
procedure controleLignes2pts(fig:PfigureGeoplan;cod:byte;donnee:shortString;
	niveauControle:byte;var NbSo:byte;var nuSo:array250byte;var codeErreur:word);
	function numLg(nu1,nu2:byte):byte;
	var i:byte;trouve:boolean;
	begin with fig^ do begin i:=0;
	repeat inc(i);with OC[i] do
		trouve:=(code=cod)and(((nu1=AN1(i))and(nu2=AN2(i)))
	or((code<>cm_DemiDroites)and((nu1=AN2(i))and(nu2=AN1(i)))));
	until trouve or(i>NbOC);
	numLg:=i;end;end;

var i,j,numExistant:byte;
begin with fig^ do begin
retireCaracteres(donnee,[' ','(',')','[',']',',']);
controleListePoints(fig,donnee,niveauControle,NbSo,nuSo,codeErreur);
if codeErreur>er_lim then exit;
if (NbSo mod 2 <>0) then begin codeErreur:=er_nombreImpairDePoints;exit;end;
NbSo:=NbSo div 2;
for i:=1 to NbSo do begin
	numExistant:=numLg(nuSo[2*i-1],nuSo[2*i]);
	if numExistant<=NbOC then begin
		nomConteste:=nomOCavecVecEtCrochets(numExistant);
		codeErreur:=er_ligneDejaCreee;exit;end;end;
{for i:=NbSo downTo 1 do
	if (codeErreur<er_lim)and(numLg(nuSo[2*i-1],nuSo[2*i])<=fig^.NbOC)
	then begin dec(NbSo);
	for j:=i to NbSo do begin nuSo[2*j]:=nuSo[2*j+2];nuSo[2*j-1]:=nuSo[2*j+1];end;end;}
if NbSo+NbOC>NbOCMax then begin codeErreur:=er_tropDeCreations;exit;end;
for i:=1 to NbSo do if (codeErreur<er_lim)and(nuSo[2*i-1]=nuSo[2*i])
	then begin codeErreur:=er_pointsDifferentsExiges;exit;end;
if cod<>cm_Segments then for i:=1 to NbSo do if (codeErreur=0)and
  not OC[nuSo[2*i-1]].HS and not OC[nuSo[2*i-1]].HS and
	pointsConfondus(fig,nuSo[2*i-1],nuSo[2*i]) then codeErreur:=er_pointsConfondus;
end;end;
{-----------------------------------------------------------------}
procedure controleEnsembleDeDonnees(fig:PfigureGeoplan;blocdonnees:PblocAnalyse);
var X1,Y1,X2,Y2:real;nul:boolean;
		i,nb1,nb2:byte;ensListe,ensAnte:byteSet;
			{utilisés pour les commandes de création itérative}
		nuXmin:word;{utilisé pour l'initialisation d'un point à coordonnees	entières}
	donnee:shortString;

	procedure controleDonneePartielle(typeControle:byte;n1,n2,n3:byte);
	begin with fig^,blocDonnees^ do begin
	if codeErreur>er_lim then exit;
	donnee:=isoleDonnee(donnees);
  metPointVirgulePourDieze255(donnee);
	if donnee='' then codeErreur:=er_donneeManquante;
	nomConteste:=donnee;
	controleDonneeElementaire(fig,blocDonnees,typeControle,donnee,n1,n2,n3);
	if LeDialogue<>nil then with leDialogue^ do if codeErreur>er_lim then
	ligneErronee:=ligneEtudiee else inc(ligneEtudiee);
	end;end;

	procedure ct1(typeControle:byte;num:byte);
	begin controleDonneePartielle(typeControle,num,0,0);end;
	procedure ct2(typeControle:byte;num1,num2:byte);
  begin	controleDonneePartielle(typeControle,num1,num2,0);end;
	{pour une expression, le premier numéro est celui (relatif)de l'expression,
	 le second est le numéro (relatif aussi) du réel où sera stocké la valeur}
	procedure ct3(typeControle:byte;num1,num2,num3:byte);
	begin controleDonneePartielle(typeControle,num1,num2,num3);end;
	procedure ctUL;
	begin controleDonneePartielle(ct_UniteDeLongueur,0,0,0);
	blocDonnees^.ULdejaFournie:=true;end;
	procedure ctUA;
	begin controleDonneePartielle(ct_UniteDangle,0,0,0);end;
	procedure ctOF;
	begin controleDonneePartielle(ct_OuvertFerme,0,0,0);end;
	procedure ctTouche;
	begin controleDonneePartielle(ct_touche,0,0,0);end;
	procedure DecLigneEtudiee;
	begin with fig^ do if leDialogue<>nil then dec(LeDialogue^.ligneEtudiee);end;
	procedure ligErr(numeroErreur:word;numLig:byte);
	begin with fig^,blocDonnees^ do if codeErreur<er_lim then begin
	codeErreur:=numeroErreur;
	if leDialogue<>nil then LeDialogue^.ligneErronee:=numLig;end;end;

begin with fig^ do with blocDonnees^ do begin
if LeDialogue<>nil then with leDialogue^ do
	ligneEtudiee:=numeroPremiereLigne;
codeErreur:=0;{numObj:=0;}
if niveauControle>0 then begin paramob1:=random;paramob2:=random;end;
if obj.numodele<>0 then with obj,
	PblocModeles(figureMere^.blocModeles)^,modele[numodele]^ do begin
	noAN:=0;noCR:=noCRresultat;noEX:=0;
	noPC:=figureDuModele^.OC[figureDuModele^.NbOC].noPC;
	for i:=1 to NbPseudosAntecedents do case genreAntecedent[i] of
		ge_point:begin inc(noAN);numRel[i]:=noAN;ct1(ct_point,noAN)end;
		ge_droite:begin inc(noAN);numRel[i]:=noAN;
      if (NbOCpreDef+i)in ensDonnesAreperer then ct2(ct_droiteRepere,noAN,noAN+1) else
    	ct2(ct_droite,noAN,noAN+1);
    	inc(noAN);end;
    ge_demidroite:begin inc(noAN);numRel[i]:=noAN;ct2(ct_demidroite,noAN,noAN+1);inc(noAN);end;
    ge_segment:begin inc(noAN);numRel[i]:=noAN;ct2(ct_segmentPourMilieu,noAN,noAN+1);inc(noAN);end;
		ge_cercle:begin inc(noAN);numRel[i]:=noAN;ct1(ct_cercle,noAN);end;
    ge_arc:begin inc(noAN);numRel[i]:=noAN;ct1(ct_arc,noAN);end;
		ge_transformation:begin inc(noAN);numRel[i]:=noAN;ct1(ct_transformation,noAN);end;
		ge_repere:begin inc(noAN);numRel[i]:=noAN;ct1(ct_repere,noAN);end;
		ge_uniteDeLongueur:begin inc(noAN);numRel[i]:=noAN;ct1(ct_uniteDeLongueur,noAN);end;
		ge_scalaire:begin inc(noEX);numRel[i]:=noEX;inc(noCR);
		ct2(ct_expr,noEX,noCR);end;
		ge_vecteur:begin inc(noEX);numRel[i]:=noEX;inc(noCR);ct2(ct_exprVect,noEX,noCR);
			inc(noCR);end;
    ge_complexe:begin inc(noEX);numRel[i]:=noEX;inc(noCR);ct2(ct_exprComplexe,noEX,noCR);
			inc(noCR);end;
    ge_suite:begin inc(noAN);numRel[i]:=noAN;ct1(ct_suite,noAN)end;
    ge_fonction:begin inc(noAN);numRel[i]:=noAN;ct1(ct_fonction,noAN)end;
    ge_fonctionDeCdansC:begin inc(noAN);numRel[i]:=noAN;ct1(ct_fonctionDeCdansC,noAN)end;
    ge_fonctionA2variables:begin inc(noAN);numRel[i]:=noAN;ct1(ct_fonctionA2variables,noAN)end;
    ge_fonctionA3variables:begin inc(noAN);numRel[i]:=noAN;ct1(ct_fonctionA3variables,noAN)end;
		end;
	controleDonneePartielle(genre,0,0,0);{contrôle du nom  de l'objet créé}
	exit;end;
case codeOption of
{contrôle des points}
	cm_PointLibre:begin {init pas clavier}
		donnees:='0.01;'+donnees;ct2(ct_expr,1,3);decLigneEtudiee;end;
		{choix des coordonnées après connaissance du nom du point}
	cm_PointMobileSurSegment:begin ct2(ct_Segment2ptsDiff,1,2);coef[3]:=paramob1;
		if codeErreur<er_lim then begin decLigneEtudiee;{init pas clavier}
		donnees:='0.01;'+donnees;ct2(ct_expr,1,4);end;end;
	cm_PointMobileSurDroite:begin ct2(ct_droite,1,2);coef[3]:=paramob1;
		if codeErreur<er_lim then begin decLigneEtudiee;{init pas clavier}
		donnees:='0.01;'+donnees;ct2(ct_expr,1,4);end;end;
	cm_PointAabscisseEntiere:begin ct2(ct_droiteRepere,1,2);
		if niveauControle=0 then coef[3]:=paramob1 else coef[3]:=round(-3+3*random);
		if codeErreur<er_lim then begin decLigneEtudiee;{init pas clavier}
		donnees:='1;'+donnees;ct2(ct_expr,1,4);end;end;
	cm_PointMobileSurDemiDroite:begin ct2(ct_demiDroite,1,2);coef[3]:=paramob1;
		if codeErreur<er_lim then begin decLigneEtudiee;{init pas clavier}
		donnees:='0.01;'+donnees;ct2(ct_expr,1,4);end;end;
	cm_PointMobileSurCercle:begin ct1(ct_cercle,1);
		if codeErreur<er_lim then begin decLigneEtudiee;{init pas clavier}
			donnees:='0.01;'+donnees;ct2(ct_expr,1,4);obj.recoitBooleen(rb_enDegres,true);end;
		if niveauControle>0 then paramob1:=-180+360*random;
		coef[3]:=paramob1*pi/180;end;
	cm_PointMobileSurArc:begin ct1(ct_arc,1);coef[3]:=paramob1;
		if codeErreur<er_lim then begin decLigneEtudiee;{init pas clavier}
			donnees:='0.01;'+donnees;ct2(ct_expr,1,4);obj.recoitBooleen(rb_enDegres,true);end;
		end;
	cm_PointDansCadre:begin ct1(ct_cadre,1);coef[3]:=paramob1;coef[4]:=paramob2;
		if codeErreur<er_lim then begin decLigneEtudiee;{init pas clavier}
			donnees:='0.01;'+donnees;ct2(ct_expr,1,5);end;end;
	cm_PointaCoordonneesEntieres:begin ct1(ct_repere,1);coef[3]:=paramob1;coef[4]:=paramob2;
		if codeErreur<er_lim then begin decLigneEtudiee;{init pas clavier}
			donnees:='1;'+donnees;ct2(ct_expr,1,5);end;
		if niveauControle in [2,3] then begin coef[3]:=0;coef[4]:=0;end;
		if (niveauControle=4)then if codeErreur=0 then begin
			{création par dialogue, repère valide}
			nuXmin:=OC[ante[1]].nuCR+6;{nuXmin est l'abscisse minimale d'un point
	dans le repère proposé (7° CR du repère ante[1]),pour qu'il ait des
		chances d'apparaître sur l'écran.
		on aurait nuXmax=nuXmin+1, nuYmin=nuXmin+2,nuYmax:=nuXmin+3}
			X1:=CR[nuXmin]{Xmin};X2:=CR[nuXmin+1]{Xmax};
			Y1:=CR[nuXmin+2]{Ymin};Y2:=CR[nuXmin+3]{Ymax};
			coef[3]:=round((X1+X2)/2+0.3*(random-0.5)*(X2-X1));
			coef[4]:=round((Y1+Y2)/2+0.3*(random-0.5)*(Y2-Y1));
			end else begin coef[3]:=0;coef[4]:=0;end;end;
	cm_PointRepereSurCercle:begin ctUA;ct1(ct_cercle,1);ct2(ct_expr,1,3);end;
	cm_PointReperesurDroite:begin ct2(ct_droiteRepere,1,2);ct2(ct_expr,1,3);end;
	cm_PointRepereDansPlan:begin ct1(ct_repere,1);ct2(ct_expr,1,3){abscisse};
		ct2(ct_expr,2,4){ordonnée};end;
  cm_PointRepereAffixe:ct2(ct_exprComplexe,1,1){affixe};
	cm_Milieu:ct2(ct_segmentPourMilieu,1,2);
	cm_barycentre:controlePointsPonderes(fig,blocDonnees);
	cm_PointRepereSurDemiDroite:begin ctUL;ct2(ct_demiDroite,1,2);
		ct2(ct_distance,1,3);end;
	cm_InterDroites:begin ct2(ct_droite,1,2);ct2(ct_droite,3,4);
		{if (niveauControle>1)and(codeErreur=0) then begin
			vecteurU(ante[1],ante[2],X1,Y1,nul);
			vecteurU(ante[3],ante[4],X2,Y2,nul);
			if  colineaires(X1,Y1,X2,Y2) then codeErreur:=er_actDroitesNonsecantes;
			end;}
		end;
	cm_InterDC2pts:begin ct2(ct_droite,1,2);ct1(ct_cercle,3);
		{if (niveauControle>1)and(codeErreur=0)and
			(distPtDr(fig,ante[3],ante[1],ante[2],nul)>CR3(ante[3])+1E-10)
			then codeErreur:=er_actDroiteCercleNonSecants;}
		end;
 cm_InterCC2pts:begin ct1(ct_cercle,1);ct1(ct_cercle,2);
		{if (niveauControle>1)and(codeErreur=0) then begin X1:=CR3(ante[1]);
			X2:=CR3(ante[2]);Y2:=1E-10;
			Y1:=norme(CR1(ante[2])-CR1(ante[1]),CR2(ante[2])-CR2(ante[1]));
			if (X1>X2+Y1+Y2)or(X2>X1+Y1+Y2)or(Y1>X1+X2+Y2)then
			codeErreur:=er_actCerclesNonSecants;
			end;}
		end;
 cm_InterDC1pt:begin ct2(ct_droite,1,2);ct1(ct_cercle,3);ct1(ct_point,4);
		{if (niveauControle>1)and(codeErreur=0) then begin
			if not pointSurCercle(fig,ante[4],ante[3])
	then codeErreur:=er_pointNonSurCercle;
			if not pointSurDroite(fig,ante[4],ante[1],ante[2]) then
	codeErreur:=er_pointNonSurDroite;
			end;}
	 end;
 cm_InterCC1pt:begin ct1(ct_cercle,1);ct1(ct_cercle,2);ct1(ct_point,3);
	 {if (niveauControle>1)and(codeErreur=0)and not
		 (pointSurCercle(fig,ante[3],ante[1])and pointSurCercle(fig,ante[3],ante[2]))
		 then codeErreur:=er_pointNonSurCercle;}
	 end;
 cm_CentreDeGravite,cm_CentreCercleInscrit,cm_CentreCercleCirconscrit,
	 cm_Orthocentre:ct3(ct_triangle,1,2,3);
 cm_CentreCerclePredefini:ct1(ct_cercle,1);

{contrôle point transformé}
 cm_ParPredefinie:begin ct1(ct_transformation,2);ct1(ct_point,1){antécédent};end;
 cm_ParTranslation:begin ct2(ct_exprVect,1,3);ct1(ct_point,1){antécédent};end;
 cm_ParTranslationPointImage:begin ct1(ct_point,2){point};
	 ct1(ct_point,3){son image};ct1(ct_point,1){antécédent};end;
 cm_ParSymetrieCentrale:begin ct1(ct_point,2){centre};
	 ct1(ct_point,1){antécédent};end;
 cm_ParSymetrieAxiale,cm_ParProjection:begin ct2(ct_droite,2,3);
	 ct1(ct_point,1){antécédent};end;
 cm_ParHomRapport:begin ct1(ct_point,2);ct2(ct_expr,1,3){rapport};
	 if (codeErreur<er_lim)and expr[1].expressionConstante and(coef[3]=0)
		 then ligErr(er_rapportHomothetieNonValable,2);
	 ct1(ct_point,1){antécédent};end;
 cm_ParHomImage:begin ct1(ct_point,2);ct1(ct_point,3);ct1(ct_point,4);
	 if ante[2]=ante[3] then ligErr(er_antecedentDifferentDuCentre,2);
		if ante[2]=ante[4] then ligErr(er_rapportHomothetieNonValable,3);
	 {if (codeErreur=0)and(pointsConfondus(fig,ante[2],ante[3])
		 or pointsConfondus(fig,ante[2],ante[4])) then
			 codeErreur:=er_actRapportNonValable;
	if (codeErreur=0)and not pointsAlignes(fig,ante[2],ante[3],ante[4]) then
		codeErreur:=er_pointsNonAlignes;}
	ct1(ct_point,1){antécédent};end;
 cm_ParRotAngleNum:begin ctUA;ct1(ct_point,2);ct2(ct_expr,1,3);
		ct1(ct_point,1){antécédent};end;
 cm_ParRotAngle3pt:begin ct1(ct_point,2);
		ct3(ct_angle3pts,4,3,5){sommet en 3};
		ct1(ct_point,1){antécédent};end;
 cm_ParSimilitudeCentreAngleRapport:begin ctUA;ct1(ct_point,2);{centre}
		ct2(ct_expr,1,3);{angle}ct2(ct_expr,2,4);{rapport}
		if (codeErreur<er_lim)and expr[2].expressionConstante and(coef[4]=0)then
			ligErr(er_rapportSimilitudeNonValable,3);
		ct1(ct_point,1){antécédent};end;
 cm_ParSimilitudeCentrePointImage:begin ct1(ct_point,2);{centre}
		ct1(ct_point,3);{antecedent modèle};ct1(ct_point,4);{image modèle};
		if (ante[2]=ante[3])or(ante[2]=ante[4]) then
			ligErr(er_RapportSimilitudeNonValable,1);
		ct1(ct_point,1){antécédent};end;
 cm_ParProjectionSurDroiteParallelementADroite:begin ct2(ct_droite,2,3);ct2(ct_droite,4,5);
    ct1(ct_point,1){antécédent};end;


{contrôle des cercles}
	cm_CerCentrePoint:begin ct1(ct_point,1){centre};
		ct1(ct_point,2){point du cercle};end;
	cm_CerCirconscrit,cm_CerInscrit:ct3(ct_triangle,1,2,3);
	cm_CerCentreTangente:begin ct1(ct_point,1){centre};
		ct2(ct_droite,2,3){tangente};end;
	cm_CerDiametre:ct2(ct_SegmentPourMilieu,1,2);
	cm_CerCentreRayon:begin ctUL;ct1(ct_point,1){centre};
		ct2(ct_distance,1,4){rayon};end;
	cm_CerImage:begin ct1(ct_cercle,1);ct1(ct_transformation,2);end;

{contrôle des arcs}
	cm_DemiCercle:begin ct1(ct_point,1){origine};ct1(ct_point,2){extrémité};end;
	cm_ArcDefiniParCercle:begin ct1(ct_cercle,3);
		ct1(ct_point,1){origine};ct1(ct_point,2){extrémité};
		{if (codeErreur=0)and not arcValide(fig,obj.code,ante[1],ante[2],ante[3])
			then codeErreur:=er_pointNonSurCercle;}
		end;
	cm_ArcDefiniParCentre:begin ct1(ct_point,3){centre};
		ct1(ct_point,1){origine};ct1(ct_point,2){extrémité};
		{if (niveauControle>1)and(codeErreur=0)and not
			arcValide(fig,obj.code,ante[1],ante[2],ante[3])then
	codeErreur:=er_distanceAuCentre;}
		end;

{contrôle des courbes}
	cm_CourbeLieu:begin ct1(ct_pilote,2);
		ct1(ct_point,1){point piloté};ct2(ct_expr,1,1){NbPt max};
		if (codeErreur<er_lim)and expr[1].expressionConstante and
			((coef[1]>NbPCmaxPC)or(coef[1]<20)or(coef[1]<>round(coef[1])))
			then ligErr(er_decoupageIncorrect,3);
		if (codeErreur<er_lim)and expr[1].expressionConstante then
			obj.noPC:=round(coef[1]) else obj.noPC:=NbPCmaxPC;
		if (codeErreur<er_lim)and(OC[ante[2]].code=cm_variableEntiere) then
			obj.GD.recoitStyle(sty_tireteFin);
		end;
	cm_CourbeGraphe:begin ct1(ct_repere,1);ct1(ct_fonction,2);
		ct2(ct_bornes,1,3){bornes};ct2(ct_expr,3,1){NbPt max};
		if (codeErreur<er_lim)and expr[3].expressionConstante and
			((coef[1]>NbPCmaxPC)or(coef[1]<20)or(coef[1]<>round(coef[1])))
			then ligErr(er_decoupageIncorrect,3);
		if (codeErreur<er_lim)and expr[3].expressionConstante then
			obj.noPC:=round(coef[1]) else obj.noPC:=NbPCmaxPC;
		end;
	cm_CourbeParametree:begin ct1(ct_repere,1);
		ct2(ct_muette,4,5);{paramètre pour les expressions 4 et 5}
		ct2(ct_exprFonc,4,5){abscisse};ct2(ct_exprFonc,5,6){ordonnée};
		ct2(ct_bornes,1,3){bornes};ct2(ct_expr,3,1){NbPt max};
		if (codeErreur<er_lim)and expr[3].expressionConstante and
		 ((coef[1]>NbPCmaxPC)or(coef[1]<20)or(coef[1]<>round(coef[1])))
		 then ligErr(er_decoupageIncorrect,5);
		if (codeErreur<er_lim)and expr[3].expressionConstante then
			obj.noPC:=round(coef[1]) else obj.noPC:=NbPCmaxPC;
		end;
	cm_Polaire:begin ct1(ct_repere,1);
		ct1(ct_muette,4);{param pour l'expression 4}
		ct2(ct_exprFonc,4,5){rayonVecteur};
		ct2(ct_bornes,1,3){bornes};ct2(ct_expr,3,1){NbPt max};
		if (codeErreur<er_lim)and expr[3].expressionConstante and
		 ((coef[1]>NbPCmaxPC)or(coef[1]<20)or(coef[1]<>round(coef[1])))
			then ligErr(er_decoupageIncorrect,4);
		if (codeErreur<er_lim)and expr[3].expressionConstante then
			obj.noPC:=round(coef[1]) else obj.noPC:=NbPCmaxPC;
		end;
	cm_grapheFonction:begin ct1(ct_repere,1);ct2(ct_exprFonc,4,5){ordonnee};
		ct2(ct_bornes,1,3){bornes};ct2(ct_expr,3,1){NbPt max};
		if (codeErreur<er_lim)and expr[3].expressionConstante and
		 ((coef[1]>NbPCmaxPC)or(coef[1]<20)or(coef[1]<>round(coef[1])))
			then ligErr(er_decoupageIncorrect,3);
		if (codeErreur<er_lim)and expr[3].expressionConstante then
			obj.noPC:=round(coef[1]) else obj.noPC:=NbPCmaxPC;
		end;
	cm_GrapheSuite:begin ct1(ct_repere,1);ct1(ct_suite,2);
		ct2(ct_bornes,1,3){bornes};coef[1]:=0;{inutilisé}
		obj.noPC:=NbPCmaxPC;end;

{contrôle des polygones}
	cm_PolygoneParSommets:begin controleSommetsPolygone(fig,
		isoleDonnee(donnees),niveauControle,NbAnte,ante,codeErreur);
		if codeErreur<er_lim then obj.noPC:=NbAnte;
		if LeDialogue<>nil then with leDialogue^ do if codeErreur>er_lim then
	ligneErronee:=ligneEtudiee else inc(ligneEtudiee);
		end;
	cm_PolygoneRegulier:begin ct2(ct_expr,1,1){nombre de sommets};
		ct1(ct_point,1){centre};ct1(ct_point,2){premier sommet};
		if (codeErreur<er_lim)and expr[1].expressionConstante and
			((coef[1]>40)or(coef[1]<3)or(coef[1]<>round(coef[1])))
			then ligErr(er_nomBreDeSommetsIncorrect,1);
		if (codeErreur<er_lim)and expr[1].expressionConstante then
			obj.noPC:=round(coef[1]) else obj.noPC:=40;
		end;
{controle des demi-plans}
	cm_demiPlanDroitePoint:begin ctOF;ct2(ct_droite,1,2);ct1(ct_point,3);
		if (codeErreur<er_lim)and(ante[3] in [ante[1],ante[2]]) then
			codeErreur:=er_pointSurDroite;
		if (codeErreur=0)and pointSurDroite(fig,ante[3],ante[1],ante[2]) then
			codeErreur:=er_pointActuellementSurDroite;end;
	cm_demiPlanInequation:begin ct1(ct_repere,1);
		if codeErreur<er_lim then controleEquationDeDroite(fig,blocDonnees);
		if (codeErreur<er_lim)and expr[2].expressionConstante
			and expr[3].expressionConstante and(coef[5]=coef[7])and(coef[6]=coef[7]) then
			ligErr(er_AetBtousDeuxNuls,1);
		end;

{contrôle des segments, demi-droites et droites}
	cm_Segments,cm_DemiDroites,cm_Droites2pts:controleLignes2pts
		(fig,obj.code,donnees,niveauControle,NbAnte,ante,codeErreur);
  cm_demiDroiteNommee:begin ct1(ct_point,1);ct1(ct_point,2);end;
  cm_segmentNomme:ct2(ct_2pts,1,2);
	cm_Parallele,cm_Perpendiculaire:begin ct1(ct_point,3);ct2(ct_droite,1,2);end;
	cm_Mediatrice:ct2(ct_segment2PtsDiff,1,2);
	cm_DroitePtCoef:begin ct1(ct_repere,1);ct1(ct_point,2);ct2(ct_expr,1,5);end;
	cm_Bissectrice:ct3(ct_angle3pts,1,2,3){sommet en 2};
	cm_DroiteEquation:begin ct1(ct_repere,1);
		if codeErreur<er_lim then controleEquationDeDroite(fig,blocDonnees);
		if (codeErreur<er_lim)and expr[2].expressionConstante
			and expr[3].expressionConstante and(coef[5]=coef[7])and(coef[6]=coef[7]) then
			ligErr(er_AetBtousDeuxNuls,1);
		end;
	cm_DroiteImage:begin ct2(ct_droite,1,2);ct1(ct_transformation,3);end;
	cm_DroiteAvecRepere:begin ct1(ct_point,1);{origine}
		ct1(ct_exprVect,1);{vecteur unitaire}
		ct2(ct_expr,2,7);{pas de graduation}end;
  cm_DroiteNommeeDeuxPoints:ct2(ct_droite,1,2);
{contrôle des cadres, rectangles, repères, vecteurs, unités de longueur}
	cm_Cadre,cm_RectDiagonale:ct2(ct_Segment2ptsDiff,1,2);
	cm_RectNumerique:begin ct1(ct_repere,1);{controler si orthogonal}
		ct2(ct_expr,1,5){Xgauche};ct2(ct_expr,2,6){Ybas};
		ct2(ct_expr,3,7){largeur};ct2(ct_expr,4,8){hauteur};end;
	cm_Repere:begin ct1(ct_point,1){origine};ct1(ct_exprVect,1);
		ct1(ct_exprVect,2);
		ct2(ct_expr,3,11){pas de graduation 1};
		if (codeErreur<er_lim)and expr[3].expressionConstante and(coef[11]<=0)
		 then ligErr(er_pasDePilotagePositif,4);
		ct2(ct_expr,4,12){pas de graduation 2};
		if (codeErreur<er_lim)and expr[4].expressionConstante and(coef[12]<=0)
		 then ligErr(er_pasDePilotagePositif,5);
		end;
	cm_CalculVectoriel,cm_UniteDeLongueur:ct1(ct_exprVect,1);
	cm_VecteurRepere:begin ct1(ct_repere,1);ct2(ct_expr,1,3);ct2(ct_expr,2,4);end;
  cm_vecteurRepereAffixe:ct2(ct_exprComplexe,1,1);{affixe}

{contrôle des scalaires}
	cm_CalculAlgebrique:ct2(ct_expr,1,1);
  cm_indicePremierNul:ct1(ct_suite,1);
	cm_VariableEntiere:begin ct2(ct_bornes,1,2){bornes};
		if codeErreur<er_lim then begin decLigneEtudiee;{init pas clavier}
			donnees:='1;'+donnees;ct2(ct_expr,3,5);end;
			coef[1]:=0;{pour le cas où l'objet serait HS}
		if niveauControle=0 then coef[4]:=paramob1 else Coef[4]:=random;end;
	cm_variableEntiereLibre:begin {init pas clavier}
		donnees:='1;'+donnees;ct2(ct_expr,1,2);decLigneEtudiee;
		if niveauControle=0 then coef[1]:=roundSecurite(paramob1) else
		Coef[1]:=round(10*random-5);end;
	cm_variableReelleLibre:begin {init pas clavier}
		donnees:='0.1;'+donnees;ct2(ct_expr,1,2);decLigneEtudiee;
		if niveauControle=0 then coef[1]:=paramob1 else Coef[1]:=-5+5*random;end;
	cm_VariableReelle:begin ct2(ct_bornes,1,2){bornes};
		if codeErreur<er_lim then begin decLigneEtudiee;{init pas clavier}
			donnees:='0.1;'+donnees;ct2(ct_expr,3,5);end;
		if niveauControle=0 then coef[4]:=paramob1 else Coef[4]:=random;end;
	cm_CalLongueurSegment:begin ctUL;ct2(ct_segmentPourMilieu,1,2);end;
	cm_CalDistancePointDroite:begin ctUL;ct1(ct_point,1);ct2(ct_droite,2,3);end;
	cm_CalRayonCercle:begin ctUL;ct1(ct_cercle,1);end;
	cm_CalAireTriangle:begin ctUL;ct3(ct_triangle,1,2,3);end;
	cm_CalProduitScalaire:begin ctUL;ct1(ct_exprVect,1);ct1(ct_exprVect,2);end;
	cm_CalAngleVecteurs:begin ctUA;ct1(ct_exprVect,1);ct1(ct_exprVect,2);end;
	cm_CalAngleGeometrique:begin ctUA;ct3(ct_angle3pts,1,2,3){sommet en 2};end;
	cm_CalAbscissePointSurDroite:begin ct1(ct_point,1);ct2(ct_droiteRepere,2,3);
		if (niveauControle>1)and(codeErreur=0) and not
			pointSurDroite(fig,ante[1],ante[2],ante[3]) then codeErreur:=er_pointNonSurDroite;end;
	cm_CalAbscissePointDansPlan,cm_CalOrdonneePointDansPlan:begin
			ct1(ct_repere,1);ct1(ct_point,2);end;
	cm_CalAbscisseVecteur,cm_CalOrdonneeVecteur:begin
			ct1(ct_repere,1);ct1(ct_exprVect,1);end;
	cm_CalCoefficientDirecteur:begin ct1(ct_repere,1);ct2(ct_droite,2,3);end;
	cm_FonctionNumerique:begin ct1(ct_muette,1);ct2(ct_exprFonc,1,1);end;
  cm_FonctionExpression2var:begin ct1(ct_muette,1);ct1(ct_muette2,1);
  	ct2(ct_exprFonc2,1,1);end;
  cm_FonctionExpression3var:begin ct1(ct_muette,1);ct1(ct_muette2,1);
  	ct1(ct_muette3,1);ct2(ct_exprFonc3,1,1);end;
  cm_fonctionDefinieParValeurs:controleDonneePartielle(ct_avecSans,0,0,0);
  {contrôles numériques dans C}
  cm_affixePoint:ct1(ct_point,1);
  cm_affixeVecteur:ct1(ct_exprVect,1);
  cm_expressionComplexe:ct2(ct_exprComplexe,1,1);
  cm_FonctionDeCdansC:begin ct1(ct_muette,1);ct2(ct_exprFonctionDeCdansC,1,1);end;
{controle des suites}
	cm_suiteNonRecurrente,cm_suiteRecurrenteDordre1,cm_suiteRecurrenteDordre2:
		begin ct2(ct_expr,1,1);{indice initial}
		if (codeErreur<er_lim)and expr[1].expressionConstante
			and((coef[1]<0)or(coef[1]>30000)or(coef[1]<>round(coef[1]))) then
			ligErr(er_entierNaturelAttendu,1);
		if codeOption<>cm_suiteNonRecurrente then
			ct2(ct_expr,3,6);{E3/CR6 premier terme}
		if codeOption=cm_suiteRecurrenteDordre2 then
			ct2(ct_expr,4,7);{E4/CR7 deuxième terme}
		controleDefinitiondeLaSuite(fig,blocdonnees);{U(n)=...}
		end;
{contrôle des transformations}
	cm_Translation:begin ct1(ct_exprVect,1);
		coef[1]:=1;coef[2]:=0;coef[4]:=0;coef[5]:=1;end;
	cm_TranslationPointImage:begin ct1(ct_point,1);ct1(ct_point,2);
		coef[1]:=1;coef[2]:=0;coef[4]:=0;coef[5]:=1;end;
	cm_Composee:begin ct1(ct_transformation,1);ct1(ct_transformation,2);end;
	cm_SymetrieCentrale:begin ct1(ct_point,1);
		coef[1]:=-1;coef[2]:=0;coef[4]:=0;coef[5]:=-1;end;
	cm_SymetrieAxiale:ct2(ct_droite,1,2);
	cm_HomothetieDefinieParRapport:begin ct1(ct_point,1){centre};
		ct2(ct_expr,1,1);coef[2]:=0;coef[4]:=0;coef[5]:=coef[1];
			if (codeErreur<er_lim)and expr[1].expressionConstante and(coef[1]=0)
		 then ligErr(er_rapportHomothetieNonValable,2);
		end;
	cm_HomothetieDefinieParImage:begin ct1(ct_point,1){centre};
		ct1(ct_point,2){antécédent particulier};
		ct1(ct_point,3);coef[2]:=0;coef[4]:=0;
		if ante[1]=ante[2] then ligErr(er_antecedentDifferentDuCentre,2);
		if ante[1]=ante[3] then ligErr(er_rapportHomothetieNonValable,3);
		{if (codeErreur=0)and(pointsConfondus(fig,ante[1],ante[2])
			or pointsConfondus(fig,ante[1],ante[3])) then codeErreur:=er_actRapportNonValable;
		if (codeErreur=0)and not pointsAlignes(fig,ante[1],ante[2],ante[3]) then
			codeErreur:=er_pointsNonAlignes;}
		end;
	cm_RotAngleNum:begin ctUA;ct1(ct_point,1){centre};ct2(ct_expr,1,7);end;
	cm_RotAngle3pt:begin ct1(ct_point,1){centre};
		ct3(ct_angle3pts,3,2,4){sommet en 2};end;
	cm_SimilitudeCentreAngleRapport:begin ctUA;ct1(ct_point,1){centre};
		ct2(ct_expr,1,7);{angle}ct2(ct_expr,2,8);{rapport}
		if (codeErreur<er_lim)and expr[2].expressionConstante and(coef[8]=0)then
			ligErr(er_rapportSimilitudeNonValable,3);end;
	cm_SimilitudeCentrePointImage:begin ct1(ct_point,1){centre};
		ct1(ct_point,2){antécédent};ct1(ct_point,3);{image}
		if (ante[1]=ante[2])or(ante[1]=ante[3]) then
			ligErr(er_pointsDifferentsExiges,1);end;

	{controle des affichages}
	cm_F9scalaireDejaDefini:begin ct1(ct_reelOuComplexe,1);ct2(ct_expr,1,3);
	if (codeErreur<er_lim)and expr[1].expressionConstante
			and((coef[3]<0)or(coef[3]>6)or(coef[3]<>round(coef[3]))) then
			ligErr(er_ValeurIncorrecte,2);
			end;
	cm_F9coordonneesPoint:begin ct1(ct_repere,1);ct1(ct_point,2);
		ct2(ct_expr,1,3);
		if (codeErreur<er_lim)and expr[1].expressionConstante
			and((coef[3]<0)or(coef[3]>6)or(coef[3]<>round(coef[3]))) then
			ligErr(er_ValeurIncorrecte,2);end;
	cm_F9equationdroite,cm_F9equationreduite:begin ct1(ct_repere,1);
		ct2(ct_droite,2,3);ct2(ct_expr,1,3);
		if (codeErreur<er_lim)and expr[1].expressionConstante
			and((coef[3]<0)or(coef[3]>6)or(coef[3]<>round(coef[3]))) then
			ligErr(er_ValeurIncorrecte,2);;end;
	cm_AffichageLongueurSegment:begin ctUL;ct2(ct_segmentPourMilieu,1,2);ct2(ct_expr,1,3);
	if (codeErreur<er_lim)and expr[1].expressionConstante
			and((coef[3]<0)or(coef[3]>6)or(coef[3]<>round(coef[3]))) then
			ligErr(er_ValeurIncorrecte,2);
			end;
  cm_AffichageAireTriangle:begin ctUL;ct3(ct_triangle,1,2,3);ct2(ct_expr,1,3);
	if (codeErreur<er_lim)and expr[1].expressionConstante
			and((coef[3]<0)or(coef[3]>6)or(coef[3]<>round(coef[3]))) then
			ligErr(er_ValeurIncorrecte,2);
			end;
  cm_AffichageAngleGeometrique:begin ctUA;ct3(ct_angle3pts,1,2,3){sommet en 2};ct2(ct_expr,1,3);
	if (codeErreur<er_lim)and expr[1].expressionConstante
			and((coef[3]<0)or(coef[3]>6)or(coef[3]<>round(coef[3]))) then
			ligErr(er_ValeurIncorrecte,2);
			end;
  cm_affichageTexte:controleDonneePartielle(ct_texteAafficher,0,0,0);
	{controle des commandes}
	cm_ComZoomSurPoint:begin ct1(ct_point,1);ct2(ct_expr,1,1);
		if (codeErreur<er_lim)and expr[1].expressionConstante
			and((coef[1]<0.1)or(coef[1]>10)) then ligErr(er_ValeurIncorrecte,2);
			ctTouche;end;
	cm_ComDessin,cm_comDessinParEtapes:begin controleDonneePartielle
		(ct_ListeDessinablesNonProteges,0,0,0);ctTouche;end;
	cm_ComAleatoire:begin controleDonneePartielle(ct_listeLibres,0,0,0);
		if codeErreur<er_lim then for i:=1 to NbAnte do
			if not OC[ante[i]].librePourAleatoire then begin
				nomConteste:=nomOC(ante[i]);
				codeErreur:=er_LibreNonAleatoire;break;end;
		ctTouche;end;
	cm_comPosition:begin with obj do begin
		controleDonneePartielle(ct_liste,0,0,0);
		noCR:=0;
		for i:=1 to NbAnte do case OC[ante[i]].code of
			cm_PointLibre:begin inc(noCR);coef[noCR]:=CR1(ante[i]);
			inc(noCR);coef[noCR]:=CR2(ante[i]);end;
			cm_PointAcoordonneesEntieres,cm_PointDansCadre:begin inc(noCR);
			coef[noCR]:=CR3(ante[i]);inc(noCR);coef[noCR]:=CR4(ante[i]);end;
			cm_PointMobileSurSegment,cm_PointMobileSurDroite,cm_PointMobileSurDemiDroite,
			cm_PointMobileSurCercle,cm_PointMobileSurArc,cm_pointAabscisseEntiere:
				begin inc(noCR);coef[noCR]:=CR3(ante[i]);end;
			cm_VariableEntiere,cm_VariableReelle:
				begin inc(noCR);coef[noCR]:=CR4(ante[i]);end;
			cm_VariableEntiereLibre,cm_VariableReelleLibre:
				begin inc(noCR);coef[noCR]:=CR1(ante[i]);end;
			else if ante[i]=4{Roxy} then begin inc(noCR);coef[noCR]:=uX;
				inc(noCR);coef[noCR]:=Xorig;inc(noCR);coef[noCR]:=Yorig;end
			else begin ligErr(er_objetNonLibre,1);
				nomConteste:=nomOCavecVec(ante[i]);break;end;
			end;{of case}
		ctTouche;
		end;end;
	cm_ComAffectation:begin
		controleDonneePartielle(ct_listeLibres,0,0,0);nb1:=NbAnte;
		controleListeMixte(fig,blocdonnees);
		obj.NoEX:=NbFormules;obj.noCR:=NbFormules;ctTouche;end;
	cm_ComTrace,cm_comTraceAlaDemande:begin controleDonneePartielle(ct_listeTracables,0,0,0);
		ctTouche;end;
	cm_ComCreationIterative:begin controleDonneePartielle(ct_liste,0,0,0);
		{L1 liste des objets à reproduire de 1 à obj.nuPC}
		if codeErreur>er_lim then exit;
		for i:=1 to NbAnte do if OC[ante[i]].genre in [ge_affichage,ge_commande]
			then begin codeErreur:=er_objetNonReproductible;exit;end;
		obj.nuPC:=NbAnte;{obj.nuPC nombre des objets à reproduire}
		controleDonneePartielle(ct_ajouteListe,0,0,0);
		{L2 liste des antécédents à remplacer de obj.nuPC+1 à obj.nuPC+nb1}
		if codeErreur>er_lim then exit;
		nb1:=NbAnte-obj.nuPC;{nb1 nombre des antécédents à remplacer}
		{contrôle L1 et L2 disjointes}
		ensListe:=[];for i:=1 to obj.nuPC do include(ensListe,ante[i]);{L1}
		for i:=obj.nuPC+1 to obj.nuPC+nb1 do if ante[i] in ensListe then begin
			nomConteste:=nomOCavecVecEtCrochets(ante[i]);
			codeerreur:=er_listesNonDisjointesDansCommandeIterative;
			exit;end;
		{contrôle des liens entre L1 et L2}
		for i:=obj.nuPC+1 to obj.nuPC+nb1 do include(ensListe,ante[i]);{L1+L2}
		for i:=1 to obj.nuPC do begin ensembleAntecedents(fig,ante[i],ensAnte);
			if ensAnte*ensListe=[] then begin
				nomConteste:=nomOCavecVecEtCrochets(ante[i]);
				codeErreur:=er_dependanceDirecteDansCommandeIterative;exit;end;
			end;
		ensListe:=[];
		for i:=1 to obj.nuPC do begin ensembleAntecedents(fig,ante[i],ensAnte);
			ensListe:=ensListe+ensAnte;end;{ensemble des antécédents de L1}
		for i:=obj.nuPC+1 to obj.nuPC+nb1 do if not(ante[i] in ensListe) then
			begin nomConteste:=nomOCavecVecEtCrochets(ante[i]);
				codeErreur:=er_dependanceDirecteBisDansCommandeIterative;exit;end;
		controleDonneePartielle(ct_ajouteListe,0,0,0);{remplaçants}
		if codeErreur>er_lim then exit;nb2:=NbAnte-nb1-obj.nuPC;
		if (nb1=0)or(nb2=0)or(nb1<>nb2) then begin
			codeErreur:=er_listesIncompatibles;exit;end;
		for i:=1 to nb2 do
			if OC[ante[obj.nuPC+i]].genre<>OC[ante[obj.nuPC+i+nb2]].genre
				then begin nomConteste:=nomOC(ante[obj.nuPC+i+nb2]);
				completeAvecGenre(nomConteste,OC[ante[obj.nuPC+i+nb2]].genre);
				nomConteste2:=nomOC(ante[obj.nuPC+i]);
				completeAvecGenre(nomConteste2,OC[ante[obj.nuPC+i]].genre);
				ligErr(er_objetsIncompatiblesDansCommandeIterative,2);exit;end;
		ensListe:=[];for i:=1 to obj.nuPC do include(ensListe,ante[i]);{L1}
		for i:=1 to nb2 do if not(ante[obj.nuPC+nb1+i] in ensListe) then begin
			codeerreur:=er_listeRemplacantsDansCommandeIterative;
			exit;end;

		ctTouche;end;
	cm_comSelection:begin ct1(ct_libre,1);ctTouche;end;
	cm_comRepetition:begin controleDonneePartielle(ct_listeCommandes,0,0,0);
		ct2(ct_expr,1,1){nombre de répétitions};
		if (codeErreur<er_lim)and(expr[1].expressionConstante)
			and((coef[1]<1)or(coef[1]>1E8)or(coef[1]<>round(coef[1])))
				 then ligErr(er_ValeurIncorrecte,2);
		ct2(ct_expr,2,2){période minimum};
		if (codeErreur<er_lim)and(expr[2].expressionConstante)
			and((coef[2]<20)or(coef[2]>60000)or(coef[2]<>round(coef[2])))
				 then ligErr(er_ValeurIncorrecte,3);
		ctTouche;end;
	cm_comNettoyageTraces:ctTouche;
  cm_comTableauDeValeurs:begin controleVariablesEtDecimales(fig,blocDonnees){variables et décimales};
    ct2(ct_expr,1,1){valeur initiale};ct2(ct_expr,2,2){pas de variation};
    ct2(ct_expr,3,3){nombre de lignes};ctTouche;
    end;
	{contrôle de la chaine de modification des paramètres de pilotage}
	cm_ModifierParametresPilotage:begin ct2(ct_expr,1,1);
		if (codeErreur<er_lim) and expr[1].expressionConstante and(coef[1]<=0) then
			ligErr(er_pasDePilotagePositif,1);
		if (codeErreur<er_lim)and(obj.code in [cm_PointACoordonneesEntieres,
			cm_PointAabscisseEntiere,cm_VariableEntiere,cm_variableEntiereLibre])
			and expr[1].expressionConstante and(coef[1]<>round(coef[1])) then
			ligErr(er_pasDePilotageEntier,1);
		end;
	{contrôle des objets donnés}
	cm_pointDonne,cm_droiteDonnee,cm_cercleDonne,cm_reelDonne,cm_vecteurDonne,
	cm_repereDonne,cm_uniteDeLongueurDonnee,cm_transformationDonnee,cm_arcDonne,
  cm_fonctionDonnee,cm_suiteDonnee,cm_fonction2variablesDonnee,cm_fonction3variablesDonnee,
  cm_variableMuette,cm_demiDroiteDonnee:
		begin for i:=1 to 10 do coef[i]:=0;
		if codeOption=cm_repereDonne then begin coef[3]:=1;coef[6]:=1;end;
		end;
	end;{of case}

with obj do if not(codeOption in [cm_Segments,cm_DemiDroites,cm_Droites2pts,
	cm_ModifierParametresPilotage]) then
	controleDonneePartielle(genre,0,0,0);{contrôle du nom  de l'objet créé}
{contrôle d'une UL éventuelle en rab}
if (codeErreur<er_lim)and ULnecessaire and not ULdejaFournie then
	if UniteLongueurUnique then obj.nuUL:=7
	else begin CtUL;if (codeErreur>er_lim) then codeErreur:=er_ULaPreciser;end;
{contrôles spéciaux}
if (codeErreur<er_lim)and(obj.genre=ge_commande)
	and  toucheDejaUtilisee(fig,obj.Touche,numObj) and(niveauControle=4)
	and not confirmeGroupementDecommandes
			then codeErreur:=er_creationAbandonnee;
if (codeErreur<er_lim)and(obj.genre=ge_affichage) then {place affichage}
	if niveauControle=0 then begin coef[1]:=paramob1;coef[2]:=paramob2;end
	else if Ycloison=0 {1er affichage} then begin coef[1]:=2;coef[2]:=1;end
	else if (numObj<=NbOC) then begin coef[1]:=CR1(numObj);coef[2]:=CR2(numObj);end
	else begin coef[1]:=2+random(largCadre-100);coef[2]:=1;end;
if (codeErreur<er_lim)and(codeOption=cm_PointLibre) then
	if niveauControle<4 then begin coef[1]:=paramob1;coef[2]:=paramob2;
	end else
	if (numObj<=NbOC)and not OC[numObj].HS then begin
		coef[1]:=CR1(numObj);coef[2]:=CR2(numObj);end
	else begin coef[1]:=Xreal(round(largCadre*(0.1+0.8*random)));
		coef[2]:=Yreal(Ycloison+round((hautCadre-Ycloison)*(0.1+0.8*random)));end;
if (codeErreur<er_lim)and(codeOption=cm_PointaCoordonneesEntieres) then
	if niveauControle=0 then begin coef[3]:=paramob1;coef[4]:=paramob2;
	end else if niveauControle=4 then
	if (numObj<=NbOC)and not OC[numObj].HS and(ante[1]=4{oxy}) then begin
		coef[3]:=round(CR1(numObj));coef[4]:=round(CR2(numObj));end
	else begin coef[3]:=round(-3+6*random);coef[4]:=round(-3+6*random);end;
end;end;
{---------------------------------------------------------------}
procedure controleAffectation(fig:PfigureGeoplan;numLibre:byte;X,Y:real;
	var param1,param2:real;var codeErreur:word);
var i,n1,n2:byte;
		X1,Y1,X2,Y2,Nmin,ZZ:real;coe:real;valable:boolean;
		function cardinalDintervalle:real;{pour variable entière sur intervalle}
	var Xmax,Xmin,Nmax:real;
	begin with fig^ do begin Xmin:=CR2(NumLibre);Xmax:=CR3(numLibre);
		if Xmin>Xmax then begin Nmin:=Xmin;Xmin:=Xmax;Xmax:=Nmin;end;
		Nmin:=round(Xmin);Nmax:=round(Xmax);
		if Nmin<Xmin-1E-10 then Nmin:=Nmin+1;
		if Nmax>Xmax+1E-10 then Nmax:=Nmax-1;
		Xmax:=Nmax-Nmin+1;if Xmax<0 then Xmax:=0;
		cardinalDintervalle:=Xmax;
	end;end;
begin with fig^ do with OC[numLibre] do begin nomConteste:=nomOC(numLibre);n1:=0;n2:=0;
if HS then begin codeErreur:=er_affectationImpossible;exit;end;
if noAN>0 then n1:=AN[nuAN];if noAN>1 then n2:=AN[nuAN+1];
case code of
	cm_PointLibre:begin param1:=X;param2:=Y;end;
	cm_variableReelleLibre:param1:=X;
	cm_variableEntiereLibre:begin param1:=roundSecurite(X);
		 if abs(X-param1)>0.5 then codeErreur:=er_affectationImpossible;end;
	cm_PointMobileSurSegment,cm_PointMobileSurDroite,cm_PointMobileSurDemiDroite,
		cm_PointAabscisseEntiere:
		begin vecteurN(n1,n2,X1,Y1);X2:=X-CR1(n1);Y2:=Y-CR2(n1);
		if (hypot(X1,Y1)<1E-8)or not colineaires(X1,Y1,X2,Y2) then
			begin codeErreur:=er_affectationImpossible;exit;end;
		if abs(X1)>1E-10 then coe:=X2/X1 else coe:=Y2/Y1;
		if (code=cm_PointMobileSurSegment)and Hors01(coe) then
			begin codeErreur:=er_affectationImpossible;exit;end;
		if (code=cm_PointMobileSurDemiDroite) then begin
			if coe<-1E-6 then begin codeErreur:=er_affectationImpossible;exit;end;
      if coe<0 then coe:=0;end;
		if code=cm_PointAabscisseEntiere then if abs(roundsecurite(coe)-coe)>0.5 then
			begin codeErreur:=er_affectationImpossible;exit;end else coe:=round(coe);
		param1:=coe;end;
	cm_PointMobileSurCercle:begin X1:=X-CR1(n1);Y1:=Y-CR2(n1);
    if abs(hypot(X1,Y1)-CR3(n1))>1E-10 then
			begin codeErreur:=er_affectationImpossible;exit;end;
    param1:=ArcTan2(Y1,X1);end;
	cm_PointDansCadre:begin X1:=CR3(n1)-CR1(n1);Y1:=CR4(n1)-CR2(n1);
    if (abs(X1)<1E-10)or(abs(Y1)<1E-10) then
			begin codeErreur:=er_affectationImpossible;exit;end;
		param1:=(X-CR1(n1))/X1;
		if Hors01(param1) then begin codeErreur:=er_affectationImpossible;exit;end;
    param2:=(Y-CR2(n1))/Y1;
		if Hors01(param2) then begin codeErreur:=er_affectationImpossible;exit;end;
		end;
	cm_PointACoordonneesEntieres:begin
		coordonneesVdansRep(fig,n1,X-CR1(n1),Y-CR2(n1),X1,Y1);
		param1:=roundSecurite(X1);param2:=roundSecurite(Y1);
		if (abs(X1-param1)>0.5)or(abs(Y1-param2)>0.5) then
			begin codeErreur:=er_affectationImpossible;exit;end;
		end;
	cm_PointMobileSurArc:begin X1:=X-CR1(n1);Y1:=Y-CR2(n1);
		if not egaleVecteurLongueur(X1,Y1,CR3(n1)) then
			begin codeErreur:=er_affectationImpossible;exit;end;
				{cible non sur cercle}
		Y2:=hypot(X1,Y1);Y1:=anglePourArc(X1/Y2,Y1/Y2);{angle cible/ox}
		X1:=CR4(n1);X2:=CR5(n1);if X2<X1 then X2:=X2+360;{angDeb et angFin}
		if X2-X1<1E-6 then begin codeErreur:=er_affectationImpossible;exit;end;
		if Y1<X1-1E-6 then Y1:=Y1+360;param1:=(Y1-X1)/(X2-X1);
		if Hors01(param1) then begin codeErreur:=er_affectationImpossible;exit;end;
		end;
	cm_VariableReelle:
		begin X1:=CR[nuCR+2]-CR[nuCR+1];
			if abs(X1)<1E-10 then begin if abs(X-CR[nuCR+2])>1E-10 then
					codeErreur:=er_affectationImpossible else param1:=0;exit;end;
		param1:=(X-CR[nuCR+1])/X1;
		if enBoucle then begin param1:=param1-int(param1);
			if param1<0 then if param1<-1E-10 then param1:=param1+1 else param1:=0;
			end;
		if Hors01(param1) then begin codeErreur:=er_affectationImpossible;exit;end;
		end;
	cm_VariableEntiere:
		begin X1:=CR[nuCR+2]-CR[nuCR+1];
			if abs(X1)<1E-10 then begin if abs(X-CR[nuCR+2])>1E-10 then
					codeErreur:=er_affectationImpossible else param1:=0;exit;end;
		if abs(X)>1E10 then begin codeErreur:=er_affectationImpossible;exit;end;
		X2:=round(X);
		if abs(X2-X)>0.5 then begin codeErreur:=er_affectationImpossible;exit;end;
		param1:=(X2-CR[nuCR+1])/X1;
		if hors01(param1) then if not enBoucle then begin
			codeErreur:=er_affectationImpossible;exit;end
		else begin{on sort, mais le pilotage est en boucle, il faut rentrer
		en respectant le modulo}
			Y2:=cardinalDintervalle;{nombre d'éléments de l'intervalle}
			if Y2=0 then begin codeErreur:=er_affectationImpossible;exit;end;
			X2:=X2-Nmin;{écart par rapport au minimum}
			Y1:=X2/Y2;{nombre de fois qu'il faut retirer le cardinal}
			{troncage adéquat de la valeur obtenue}
			if (Y1>0) then Y1:=trunc(Y1) else begin ZZ:=trunc(Y1);
				if ZZ>Y1 then ZZ:=ZZ-1;Y1:=ZZ;end;
			X2:=X2+Nmin-Y1*Y2;
			param1:=(X2-CR[nuCR+1])/X1;
		end;
		end;
	else codeErreur:=er_ObjetNonLibre;{affectation sur objet non libre}
	end; {of case}
end;end;
{-----------------------------------------------------------------}
function texteExpression(fig:PfigureGeoplan;numEx:word;pourDessin:boolean):string;
{numEx: n° de l'expr à écrire}
var i,po,num:byte;texte1,texte2,ls,lf:shortString;
		c,ci,cj:char;ch:chaine10;j:word;
begin texte1:='';texte2:='';
with fig^,Ex[NumEx] do begin
	if EXnoCH>0 then for j:=ExNuCh to ExNuCh+ExNoCh-1 do	texte1:=texte1+CHEX[j];
	{texte1 est le texte de l'expression où les var sont codées}
  lf:='';ls:='';if pos(sp_i,texte1)>0 then ls:='i,';
  remplaceSp_i(texte1);
  if pourDessin then remplaceConjBar(texte1);
	if pourDessin then remplacePetit2(texte1);
	if ExnoBC=0 then texte2:=texte1 {expr constante ex 3+sqrt(2)}
	else  {il y a au moins un antécédent}  begin
		if pourDessin then begin {rajouteDist}
			po:=1;
			while po<length(texte1) do begin
				ci:=texte1[po];cj:=texte1[po+1];
				if (ci in ['A'..'Z'])and(cj in ['A'..'Z'])
					and(OC[BC[ExnuBC+3+ord(ci)-65]].genre=ge_point)
					and(OC[BC[ExnuBC+3+ord(cj)-65]].genre=ge_point) then begin
					delete(texte1,po,2);
					insert('dist('+ci+','+cj+')',texte1,po);end;
			inc(po);end;
		end;
		if pourDessin then for i:=1 to BC[EXnuBC+1] do begin
		 {récolte des noms des antécédents pour le dessin}
			num:=BC[EXnuBC+2+i];case OC[num].genre of
				ge_fonction,ge_fonctionA2variables,ge_fonctionA3variables,
          ge_fonctionDeCdansC:lf:=lf+nomOc(num)+',';
				ge_scalaire,ge_suite,ge_complexe:ls:=ls+nomOc(num)+',';end;end;
		for i:=1 to length(texte1) do begin c:=texte1[i];
			if (c in ['A'..'Z']) then begin num:=BC[ExnuBC+3+ord(c)-65];
					{numéro de l'antécédent correspondant à la lettre}
				texte2:=texte2+nomOc(num);{remplacer la lettre par le nom de l'antécédent}
				if pourDessin and (OC[num].genre=ge_suite) then
						texte2:=texte2+sp_indice;
				end else texte2:=texte2+c;
			end;{for}
		end;{cas général}
	end;
if pourDessin then begin
	parentheseTermeSuite(texte2);
  if ls<>'' then Delete(ls,length(ls),1); {retirer la virgule à la fin}
  if lf<>'' then Delete(lf,length(lf),1); {retirer la virgule à la fin}
  if ls<>'' then begin texte2:=texte2+#255+'s:'+ls; {#255 remplace provisoirement ;}
		if lf<>'' then texte2:=texte2+#255+'f:'+lf;
		end else if lf<>'' then texte2:=texte2+#255+'f:'+lf;
	texte2:='\'+texte2+'\';
  end;
texteExpression:=texte2;end;
{---------------------------------------------------------}
function genreDonnee(fig:PfigureGeoplan;donnee:mot):byte;
const nivControle=1;
var n1,n2:byte;codeErreur:word;expr:Pformule;
begin codeErreur:=0;
{1/ on teste si c'est un objet existant de la figure}
controleObjetExistantSansGenre(fig,donnee,nivControle,n1,codeErreur);
if codeErreur<er_lim then begin result:=fig^.OC[n1].genre;exit;end;
{2/ on teste si c'est une droite définie par 2 points}
codeErreur:=0;
if (donnee[1]='(')and(donnee[length(donnee)]=')') then begin
	controleDroitePossible(fig,donnee,nivControle,n1,n2,codeErreur);
	if codeErreur<er_lim then begin result:=ge_droite;exit;end;
	end;
{3/ On teste si c'est un segment défini par 2 points}
codeErreur:=0;
if (donnee[1]='[')and(donnee[length(donnee)]=']') then begin
	controleSegmentPossible(fig,donnee,nivControle,true,n1,n2,codeErreur);
	if codeErreur<er_lim then begin result:=ge_segment;exit;end;
	end;
{4/ On teste si c'est une demi-droite définie par 2 points}
codeErreur:=0;
if (donnee[1]='[')and(donnee[length(donnee)]=')') then begin
	controleDemiDroite(fig,donnee,nivControle,n1,n2,codeErreur);
	if codeErreur<er_lim then begin result:=ge_demiDroite;exit;end;
	end;
{5/ on teste si c'est une expression}
{codeErreur:=0;
new(expr);
with expr^ do begin niveauControleExp:=nivControle;NbVarMu:=0;
  texteformule:=donnee;
	{5/a/numérique}{genreResultat:=ge_scalaire;
	analyseExpression(fig,expr,false,codeErreur);
	if codeErreur<er_lim then begin result:=ge_scalaire;
		dispose(expr);exit;end;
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
{6/ on teste si ce pourrait être un nom d'objet inexistant}
result:=0;
end;
{-----------------------------------------------------------------}
begin paramob1:=0;paramob2:=0;nomConteste:='';end.









