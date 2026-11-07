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
{version delphi du 06-04-2004}
unit GPctExpr;
interface
uses windows,messages,GCconst,GPconst,baseType,baseProc,GPbasCal,GPnumero,GPtype,
	GPatome,GPconstr,fenExpr;



{****    PÏLE DES BYTES-CALCUL    ****

CAS n°1: Si l'expression ou la fonction est une constante, la pile des
	bytes est inexistante et la valeur est stockée directement dans le CR
	correspondant de l'objet propriétaire de l'expression.
	(cas reconnaissable à noBC=0)

Dans les autres cas, les 3 premiers bytes ont la signification suivante:
 1:	genre du résultat: ge_scalaire=8, ge_condition=18, ge_vecteur=14
 2: nombre des antécédents
 3: nombre des variables

CAS n°2: x=a ou f(x)=a ou f(x,y)=a où a est l'unique antécédent:
	le byte 4 donne le numéro de cet unique antécédent.
	(cas reconnaissable à noBC=4 et BC[nuBC+1]=1)

CAS n°3: f(x)=x ou f(x,y)=x ou f(x,V,z)=z : (aucun antécédent)
	le byte 4 donne le numéro dans le tableau des valeurs recues
	de la valeur à prendre. Si le genre du résultat est ge_vecteur
	ou ge_point, on prend aussi la valeur suivante.
	(cas reconnaissable à noBC=4 et BC[nuBC+1]=0)

CAS GENERAL: Il y a des calculs à faire:
	4 et suivants: numéros des antécédents
	puis: genre des variables:
		 le genre des variables peut être
			 ge_scalaire=8 ou ge_vecteur=14 ou ge_point=1
	puis l'accumulation des branches de calcul

	organisation d'une branche de calcul:

	- Pour une opération ou fonction connue:
		1:code correspondant à l'opération ou fonction considérée
		2:numéro dans la pile des réels où sera stocké le résultat
			(si le résultat est un vecteur, il occupera aussi le numéro suivant)
		numéro(s) suivant(s): numéro(s) dans la pile des réels des
		valeurs des arguments de l'opération ou de la fonction
			(si un argument est un vecteur, il occupera aussi le numéro suivant)

	- Pour une fonction définie par l'utilisateur
		1: code de 201 à 226 selon le numéro de l'antécédent dans le début
			de la pile des byte-calcul (201 pour le premier antécédent)
		2:numéro dans la pile des réels où sera stocké le résultat
			(si le résultat est un vecteur, il occupera aussi le numéro suivant)
		3: Nombre des coefficients réels à envoyer pour le calcul de la
			 valeur prise par la fonction
		4 et suivants: numéros de ces réels dans la pile des Reels

****    PILE DES REELS    **** (array[1..180] of real)

cette pile est créée et utilisée lors du calcul d'une expression:
	 1 à 3: places attribuées au résultat du calcul
	 4 à 12:       "          aux valeurs des variables muettes
	 13 à 40:     "           aux valeurs des constantes (28 places)
	 41 à 80:     "                   "       antécédents (40 places)
		le nombre d'antécédents y compris les variables muettes est limité à 26,
			certains (vecteurs par exemple) pouvant occuper plusieurs places.
		Les noms des variables (muettes ou antécédents)sont remplacés par A à Z
		 dans le texte de l'expression.
   81-82: place pour stocker la valeur de i, imaginaire pur
	 83 à 180:places attribuées aux résultats intermédiaires (100 places)

****    TABLEAU DES CARACTERES    ****

Ce tableau contient la chaine tapée par l'utilisateur avec les
modifications suivantes:
	- Les fonctions standards sont mises en lettres minuscules
			elles pourraient être remplacées par des codes: économie de place
			et analyse simplifiée pour l'écriture des expressions
	- Les variables muettes et les antécédents sont remplacés par des
			majuscules de A à Z:
			- Si aucune variable: A pour le premier antécédent etc..
			- Si une variable: A pour elle, B pour le premier antécédent etc..
			- Si 2 variables: A la première, B la deuxième, C le premier
					antécédent, etc..
	- Les noms réels des variables muettes, supposés n'avoir qu'un caractère
		sont éventuellement collés dans l'ordre au début du tableau des
		caractères

					 }
type Pformule=^Tformule;
		 Tformule=record
			 PileByte:array[1..255] of byte;{futurs byte-calculs}
			 NbVarMu,genreVarMu1,genreVarMu2,genreVarMu3:byte;
			 varMu1,varMu2,varMu3:char;
			 genreResultat:byte;
			 NbByte:byte;{indique à la fin de l'analyse la taille de la pile des
		 bytes-calcul à stocker}
       NbParam:byte;{on doit avoir NbVarMu+NbParam<=26}
			 nuParam:array40byte;{il s'agit des numéros dans fig des antécédents
				 (paramètres) de l'expression}
			 place:array['A'..'Z'] of byte;
			 {place attribuée à chacune des première valeur des paramètres
	 ou des variables dans la pile des réels.
	 (le nombre de places prises dans la pile des réels par la valeur
		dépend de son genre: scalaire: 1 place    fonction: 0 place
		point ou vecteur du plan: 2 places
		point ou vecteur de l'espace: 3 places)
		les places sont attribuées dans la zone des paramètres (41 à 80)
		ou dans la zone des variables muettes (4 à 12)
		de la pile des réels
	Les places sont attribuées par la procédure remplaceVariables}
			 geVar:array['A'..'Z'] of byte;{genre des variables ou paramètres
		 déterminé par la procédure remplaceVariables}
			 PtParam:byte;{PtParam pointe sur le dernier numéro utilisé
		dans la zone des paramètres (41 à 80) de la pile des réels}
			 texteFormule:shortString;
			 PtConst:byte;{PtConst pointe sur le dernier numéro utilisé dans
			la zone des constantes (13 à 40) de la pile des réels}
			 constantes:array[13..40] of real;
			 expressionConstante:boolean;{ si oui, sa valeur est constantes[13]}
			 ULnecessaireExp:boolean;{si oui, l'expression utilise une fonction telle que
				 scal, dist, norm, ou le carré scalaire}
			 niveauControleExp:byte;
			 separateurPrincipal:char;{pour équations de droite ou inéquations
				de demiPlans}
       bouloc:mot; 
       end;

		 PblocAnalyse=^TblocAnalyse;
			 {cette structure est destinée à recueillir les résultats de l'analyse
				des donnees avant leur incorporation éventuelle dans la figure}
			 TblocAnalyse=record
			 ULnecessaire:boolean;{si oui, l'une des expressions de l'objet utilise
				 une unité de longueur}
			 ULdejaFournie:boolean;
			 creationParTexte:boolean;{si oui conversions de codes à prévoir pour
				des phrases ayant la même syntaxe}
			 codeOption:word;
			 codeErreur:word;
			 niveauControle:byte;
			 donnees:shortString;
			 NbFormules:byte;
			 expr:array[1..10] of Tformule;{structure définie dans GPctExpr}
			 obj:TobjetConstruit;
			 texteObj:mot;{futur nom}
       texteAffichage:mot;
			 frigoAlias:mot;{pour stocker provisoirement l'alias en cas de redéfinition}
			 coef:array[1..40] of real;{futurs CR de l'objet}
			 numObj:byte;
			 NbAnte:byte;
			 ante:array250byte;{numéros des antécédents directs de l'objet}
			 petitProblemeRedef,petitProblemeHS:boolean;{mémorisent une redéfinition
			 ou un objet invalide lors d'une création par texte avec collage,
			 pour un signalement collectif ultérieur}
			 end;

var nomConteste,nomConteste2:shortString;{pour messages d'erreurs}
		codeSuiteCtExpr:byte;
		{0 si inutilisé, sinon signale à la procédure de contrôle d'expression
		que on est en train de contrôler le terme d'indice n d'une suite
		récurrente avec le code de la suite considéré,
		le nom de la suite étant stocké dans nomSuiteCtExpr}
		nomSuiteCtExpr:char;

function confirmeGroupementDeCommandes:boolean;
procedure afficheMessageErreurN(fenetre:Hwnd;codeErreur:word);
procedure AnalyseExpression(fig:PfigureGeoplan;form:PFormule;
						pourDessin:boolean;var codeErreur:word);
	{form doit arriver avec texteFormule, le genre du résultat,
	le nombre, le nom et le genre des variables muettes initialisés}
procedure preparedessinExpression(fig:PfigureGeoplan;
	var reponse:shortString;var codeErreur:word);
	{Si c'est l'expression d'une fonction, le premier caractère de reponse doit
	 être le nom de la variable muette, suivie par un point-virgule.
	 En sortie, la chaine reponse est complétée si nécessaire par:
		 ;s: suivi des noms des paramètres scalaires
		 ;f:  suivi des noms des paramètres fonctions
	 les noms des paramètres sont séparés par des virgules}
procedure calculValeurDonnee(fig:PfigureGeoplan;donnee:string;
	niveauControle:byte;var valeur:real;var codeErreur:word); export;
procedure calculConditionDonnee(fig:PfigureGeoplan;donnee:string;
	niveauControle:byte;var valeur:boolean;var codeErreur:word);
procedure initFormule(fig:PfigureGeoplan;donnee:string;niveauControle,geResultat:byte;
	var form:Pformule;var codeErreur:word);
{procedure initBlocCalculDeFormule(fig:PfigureGeoplan;form:Pformule;
	var blocCalcul:PblocCalcul);}
function placeParam(numDansFig:byte;var form:Tformule):byte;
	{place du paramètre dans la pile des réels du blocCalcul}
procedure controleEquationDeDroite(fig:PfigureGeoplan;blocDonnees:PblocAnalyse);
{traite aussi les inequations de demi-plans}
{ajoute des parenthèses autour de U(n) si suivi d'un ^ ou !}
procedure remplacePartiesVariables(fig:PfigureGeoplan;var ch:shortString;var HS:boolean);export;
procedure prepareTextePourDessinRappels(fig:PfigureGeoplan;var ch:shortString);
procedure prepareTextePourDessinExpression(fig:PfigureGeoplan;var ch:shortString);

{*** POUR IMPORT - EXPORT ***}
procedure inscription(blocImportRecu:PblocImport);export;
{lorsqu'une figure demande son inscription, elle doit avoir avant
- initialisé le pointeur
- affecté les noms, valeurs, numéros et nombre de ses variables libres
-mis ensembleDesVariablesModifiees à vide
- si elle n'a aucune variable libre, elle ne sera pas inscrite
{l'ensemble de toutes ces formalités est placé dans GP(GE)CtExpr:
procedure newBlocImport seule importatrice de cette procedure}
procedure desinscription(numeroDinscription:integer);export;
{la désinscription n'assure pas la destruction du pointeur,
dont la responsabilité incombe à la figure.
Les formalités sont réglées par la procedure disposeBlocImport
de GP(GE)ctexpr, seule importatrice}
function GPTableDesVariablesPartagees:PtableDesVariablesPartagees;export;
{importée par GE32 pour le partage d'un certain nombre de variables communes
aux deux DLL, notamment pour l'import-export, et la gestion des fenêtres annexes
{1/ permet à une figure exportatrice de connaitre la liste des variables
qui désirent être importées, de modifier leur valeur,puis s'il y a eu
 modification,d'appeler la procedure previentFiguresImportatricesSaufMoi.
Tout ceci étant réalisé par la procedure exporteMouvement de GP(GE)premob

2/ permet aussi à GP32 et GE32 d'inscrire  et de tenir à jour un numéro
de fenêtre valide pour que GPEimport puisse leur envoyer des messages
de demande de mise à jour de la table des valeurs sans passer
par des procedures qui imposeraient le chargement systématique des 3 dll
cette mise à jour est réalisée par la procedure
miseAjourFenetrePourGPEimpor de GP(GE)ctexpr}
{Les messages wm_importationAintegrer sont réceptionnés dans GP(GE)FenFig, ou dans
la fenetre figure de Geoplace et aussitôt exécutés par la procedure importeMouvementde GP(GE)premob}
procedure disposeBlocImport(fig:PfigureGeoplan);
procedure newBlocImport(fig:PfigureGeoplan);
{-----------------------------------------------------------------}
implementation

var genreResultatAcontroler,EQDRaControler:boolean;

function confirmeGroupementDeCommandes:boolean;
var texte,titre:string;stockFocus:Hwnd;
begin texte:=phraseDeNumero(phrToucheCommandeDejaUtilisee)+#0;
titre:=phraseDeNumero(messGoSaisieAttention)+#0;
stockFocus:=getFocus; messageBoxAppele:=true;
confirmeGroupementDeCommandes:=
	messageBox(0,@texte[1],@titre[1],mb_TaskModal or mb_yesNo)=id_yes;
messageBoxAppele:=false;
setFocus(stockFocus);end;
{-----------------------------------------------------------------}
procedure afficheMessageErreurN(fenetre:Hwnd;codeErreur:word);
var texteErreur,phr2:string;po:byte;
begin
phr2:=phraseDeNumero(codeerreur);
po:=0;texteErreur:='';
while po<length(phr2) do begin inc(po);
  if phr2[po]='#' then begin
  		if po<length(phr2) then inc(po);
      if phr2[po]='2' then texteErreur:=texteErreur+nomConteste2
        else texteErreur:=texteErreur+nomConteste;
  	end else texteErreur:=texteErreur+phr2[po];
  end;
texteErreur:=texteErreur+#0;
if dejateste then info(texteErreur,phraseDeNumero(er_Erreur))
	else dejateste:=true;end;
{-----------------------------------------------------------------}
function taille(genre:byte):byte;
{détermine le nombre de réels nécessaires au stockage d'une variable
selon le genre de cette variable}
begin case genre of ge_scalaire,ge_condition:taille:=1;
	ge_point,ge_vecteur,ge_complexe:taille:=2;
  ge_fonction:taille:=0;else taille:=0;end;end;
{-----------------------------------------------------------------}
procedure etoilise(fig:PfigureGeoplan;form:Pformule;var codeErreur:word);
{cette fonction ajoute * pour marquer le produit, puis elle contrôle que
 toutes les variables vectorielles sont incluses dans un vec, puis elle remplace
 sp_vec par sp_bipoint si nécessaire}
var i,profPar:byte;resul:mot;ci,cj:char;
begin with fig^,form^ do begin
{controle du parenthésage}
profPar:=0;
for i:=1 to length(texteFormule) do case texteFormule[i] of
	'(':inc(profPar);
	')':if profPar=0 then begin codeErreur:=er_parenthesage;exit;end else dec(profPar);
	end;
if profPar>0 then begin codeErreur:=er_parenthesage;exit;end;
{étoilisation}
i:=1;
while i<length(texteFormule) do begin ci:=texteFormule[i];
	cj:=texteFormule[i+1];
	if ((ci in ['A'..'Z',sp_i,'0'..'9',')',sp_pi,'!','²'])
		and(cj in [#1..#31,sp_conj,sp_arg,sp_Re,sp_Im,
    sp_cosh,sp_sinh,sp_tanh,sp_arcCosh,sp_arcSinh,sp_arcTanh,
    'A'..'Z',sp_i,'(',sp_pi,'µ'])
		and(not(ci in ensMajuscules)or(geVar[ci]=ge_scalaire)))
		or((ci in ['!','²',')'])and(cj in ['0'..'9']))
		then begin inc(i);Insert('*',texteFormule,i);end;
	inc(i);end;
for i:=1 to length(texteFormule) do begin ci:=texteFormule[i];
	if (ci in EnsMajuscules)and(geVar[ci]=ge_vecteur) then begin
		if (i<3)or(i=length(texteFormule))or(texteFormule[i+1]<>')')
			or(texteFormule[i-1]<>'(')or(texteFormule[i-2]<>sp_vec) then begin
				nomConteste:=nomOC(nuParam[byte(ci)-64-NbVarMu]);
			codeErreur:=er_UtiliserVecPourUnVecteur;exit;end;end;end;
if length(texteFormule)>5 then
	for i:=1 to length(texteFormule)-4 do if (texteFormule[i]=sp_vec)
	and(texteFormule[i+3]=',') then texteFormule[i]:=sp_bipoint;
end;end;
{-----------------------------------------------------------------}
procedure rechercheSeparateur(texte:string;var opertyp:byte;var separateur:char;
			form:Pformule;var position:byte;var valeur:real);
{dans l'ordre: et, ou, non,
 < > <= >= = <> *(ou sp_grosPoint) / & ^ + - ! ² (hors bloc parenthésé)
 nom (codé) de fonction en tête,
 parenthèse ouvrante en tête (bloc),
 variable, pi, i, nombre
 si nombre: separateur='N',resultat dans valeur; si erreur: separateur='#'}
var i,L:byte;c:char;err:integer;

	function trouve(c:charset):boolean;  {hors parenthèses}
  var profondeur:integer;i:byte;
  begin profondeur:=0;trouve:=false;
	for i:=L downto 1 do if texte[i]='(' then inc(profondeur)
		else if texte[i]=')' then dec(profondeur)
		else if (texte[i] in c)and(profondeur=0) then begin trouve:=true;
			separateur:=texte[i];
			if i=L then separateur:='#';position:=i;exit;end;end;

begin opertyp:=0;
L:=length(texte);if L=0 then begin separateur:='#';exit;end;
c:=texte[1];
if trouve([',']) then opertyp:=10 {argument d'une fonction
	à plusieurs variables; virgules trouvées de droite à gauche}
else if trouve([sp_et,sp_ou]) then opertyp:=0 {opération binaire}
else if trouve([sp_non]) then opertyp:=4 {operation unaire}
else if trouve(['<','>','=',sp_infEgal,sp_supEgal,sp_nonEgal])
 then opertyp:=0 {opération binaire}
else if trouve(['+','-']) then begin
	if position=1 then opertyp:=4 {opération unaire} else opertyp:=0;end
else if trouve(['*','/']) or trouve(['&']) or trouve(['^'])
 then opertyp:=0 {opération binaire}
else if texte[L] in ['!','²'] then begin opertyp:=4;position:=L;
	separateur:=texte[L];end
else if (c in [#1..#31,'µ',sp_conj,sp_arg,sp_Re,sp_Im,
  sp_cosh,sp_sinh,sp_tanh,sp_arccosh,sp_arcsinh,sp_arctanh]) then begin {fonction}
	position:=1;separateur:=c;opertyp:=1;
	if c in [sp_min,sp_max,sp_anp,sp_cnp,sp_dist,sp_bipoint] then opertyp:=6;
		 {fonction à 2 variables}
	if (L<4)or(texte[2]<>'(')or(texte[L]<>')') then separateur:='#';end
else if c='(' then begin position:=1;separateur:='(';opertyp:=5;  {bloc}
	if (L<3) or(texte[L]<>')') then separateur:='#';end
else if (c in ensMajuscules) then begin position:=1;separateur:=c;
	if form^.geVar[c] in[ge_fonction,ge_suite,ge_fonctionA2variables,ge_fonctionA3variables,
    ge_fonctionDeCdansC] then begin
  	opertyp:=1;
    if form^.geVar[c]=ge_fonctionDeCdansC then opertyp:=8;
    if form^.geVar[c]=ge_fonctionA2variables then opertyp:=6;
    if form^.geVar[c]=ge_fonctionA3variables then opertyp:=7;
		if (L<4)or(texte[2]<>'(')or(texte[L]<>')') then separateur:='#';
		end else begin opertyp:=2;
		if (L>1) then separateur:='#';end;end  {f. numérique ou variable}
else if c=sp_pi then begin position:=1;separateur:='N';valeur:=pi;opertyp:=3;
	if (L>1) then separateur:='#';end              {cas de pi}
else if c=sp_i then begin position:=1;separateur:=sp_i;opertyp:=2;
	if (L>1) then separateur:='#';end              {cas de i}
else begin i:=pos('.',texte);  {cas d'un nombre entier ou décimal}
	if (i>0) then if (i=1)or(i=L)or (pos('.',copy(texte,i+1,L-i))>0) then
		begin separateur:='#';exit;end; {'.' au début, à la fin ou présent 2 fois}
	for i:=1 to L do if not(texte[i] in ['0'..'9','.']) then begin
		separateur:='#';exit;end;
	val(texte,valeur,err);separateur:='n';opertyp:=3;
	if err<>0 then separateur:='#';end;
end;
{-----------------------------------------------------------------}
function numeroVariable(fig:PfigureGeoplan;posi:byte;
	form:Pformule;var NbPlace,geVarParam:byte):byte;
{les éventuelles variables muettes sont repérées par les numéros 2, 3, 4
 leur genre et leur place ont déjà été installés.
 NbPlace est le nombre de places à réserver dans la zone des paramètres
 de la pile des réels; il dépend du genre de la variable}
var num:byte;

	procedure cherche(longueur:byte);
	var nom:chaine10;
		procedure chercheSelonGenre(genre:byte);
		begin with fig^ do begin if num>0 then exit;
		num:=numOCselonGenre(nom,genre);
		if num>0 then case genre of
			ge_fonction,ge_suite,ge_fonctionA2variables,ge_fonctionA3variables,
        ge_fonctionDeCdansC:NbPlace:=0;
      ge_scalaire,ge_condition:NbPlace:=1;
			ge_point,ge_vecteur,ge_complexe:NbPlace:=2; end;
		if num>0 then geVarParam:=genre;end;end;
	begin with form^ do begin
	if (posi+longueur-1>length(texteFormule))or(num>0) then exit;
	nom:=copy(texteFormule,posi,longueur);
  if (nom='i')and((posi<3)or(texteFormule[posi-2]<>sp_vec)) then begin
     num:=255;geVarParam:=ge_complexe;NbPlace:=0;exit;end;
	{rechercher d'abord nom de fonction standard de cette longueur,
	faire le remplacement,et renvoyer le numero 7}
	chercheSelonGenre(ge_scalaire);chercheSelonGenre(ge_complexe);
  chercheSelonGenre(ge_vecteur);
	chercheSelonGenre(ge_fonction);chercheSelonGenre(ge_point);
	chercheSelongenre(ge_suite);chercheSelongenre(ge_fonctionA2variables);
  chercheSelongenre(ge_fonctionA3variables);
  chercheSelongenre(ge_fonctionDeCdansC);end;end;

begin with form ^do begin
NbPlace:=0;num:=0;cherche(4);cherche(3);cherche(2);
if (num=0)and(NbVarMu>0)and(varMu1=texteFormule[posi]) then num:=2
	{1° variable muette et non ox}
else if (num=0)and(NbVarMu>1)and(varMu2=texteFormule[posi]) then num:=3
	{2° variable muette et non oy}
else if (num=0)and(NbVarMu>2)and(varMu3=texteFormule[posi]) then num:=4;
	{3° variable muette et non oxy}
cherche(1);
	{tentative de repéchage pour x, y au lieu de X, Y}
{if (num=0)and(texteFormule[posi] in ['x','y'])
	and(NbVarMu>0)and(varMu1='X') then begin
	dec(texteFormule[posi],32);
	if varMu1=texteFormule[posi] then num:=2
	else if (NbVarMu>1)and(varMu2=texteFormule[posi]) then num:=3
	else if (NbVarMu>2)and(varMu3=texteFormule[posi]) then num:=4;
	inc(texteFormule[posi],32);
end;}
numeroVariable:=num;end;end;
{-----------------------------------------------------------------}
procedure remplaceVariables(fig:PfigureGeoplan;form:Pformule;
	var codeErreur:word);
var i,posi,numOC,numV,NbPlace,genreVar:byte;nomV:char;
	procedure controleDefinitionSuite;
	{pour un nom de suite utilisé indument}
	var profPar:integer;po:byte;
	begin with form^ do begin
	if (posi=length(texteformule))or(texteFormule[posi+1]<>'(') then begin
		codeErreur:=er_parenthesageFonctionSuite;exit;end;
	po:=posi+1;profPar:=1;
	repeat inc(po);if po>length(texteFormule) then begin
		codeErreur:=er_syntaxeIncorrecte;exit;end;
		if texteFormule[po]='(' then inc(profPar);
		if texteFormule[po]=')' then dec(profPar);
	until (texteFormule[po]=')')and(profPar=0);

	nomConteste:=texteFormule[posi];
	nomconteste:=copy(texteFormule,posi,po-posi+1);
	remplaceBis(sp_Unmoins1,texteFormule[posi]+'(n-1)',nomconteste);
	remplaceBis(sp_Unmoins2,texteFormule[posi]+'(n-2)',nomconteste);
	end;end;
begin with fig^,form^ do begin
i:=0;posi:=0;PtParam:=40;NbParam:=0;
if NbVarMu>0 then begin place['A']:=4;i:=4;geVar['A']:=genreVarMu1;
	{i est un pointeur sur la zone des variables muettes}
	inc(i,taille(genreVarMu1));end;
if NbvarMu>1 then begin place['B']:=i;inc(i,taille(genreVarMu2));
	geVar['B']:=genreVarMu2;end;
if NbVarMu>2 then begin place['C']:=i;geVar['C']:=genreVarMu3;end;
while IlResteDesLettres(texteFormule,posi) do begin
	numOC:=numeroVariable(fig,posi,form,NbPlace,genreVar);
		{numOC=0 si variable inconnue, 2, 3 ou 4 si variable muette
    255 si i imaginaire pur}
	if numOC=0 then begin nomConteste:=texteFormule[posi];
		while (posi<length(texteFormule))
			and(texteFormule[posi+1]in ensLettresPrimeChiffres) do begin
			inc(posi);nomConteste:=nomConteste+texteFormule[posi];end;
		codeErreur:=er_nomInconnu;
		if (nomConteste='x')and(NbVarMu>0)and(varMu1='X') then
			begin codeErreur:=er_MajusculeOublieePourX;exit;end;
		if (nomConteste='y')and(NbVarMu>1)and(varMu2='Y') then
			begin codeErreur:=er_MajusculeOublieePourY;exit;end;
		if (codeSuiteCtExpr<>0)and(nomConteste=nomSuiteCtExpr)
			then case codeSuiteCtExpr of
			cm_suiteRecurrenteDordre1:codeErreur:=er_suiteRecurrenteDordre1MalDefinie;
			cm_suiteRecurrenteDordre2:codeErreur:=er_suiteRecurrenteDordre2MalDefinie;
			end;
		exit;end;
	if numOC in [2,3,4] then begin {variable muette}
		texteFormule[posi]:=chr(numOC+63);continue;end;
  if numOC=255{i imaginaire pur} then begin texteFormule[posi]:=sp_i;continue;end;
	if numOC=7{fonction standard déjà remplacée} then continue;
	if (OC[numOC].AccesInterdit)and(niveauControleExp>1) then begin
codeErreur:=er_objetNonAccessible;nomConteste:=nomOC(numOC);exit;end;
	if (codeSuiteCtExpr<>0)and(OC[numOC].genre=ge_suite)
		and(nomOC(numOC)=nomSuiteCtexpr) then begin nomConteste:=nomSuiteCtExpr;
		case codeSuiteCtExpr of
			cm_suiteRecurrenteDordre1:codeErreur:=er_suiteRecurrenteDordre1MalDefinie;
			cm_suiteRecurrenteDordre2:codeErreur:=er_suiteRecurrenteDordre2MalDefinie;
			end;
		exit;end;
	if OC[numOC].HS and(niveauControleExp>1)then codeErreur:=er_antecedentInvalide;
	numV:=0;repeat inc(numV) until (numV>NbParam)or(nuParam[numV]=numOC);
	nomV:=chr(NbVarMu+numV+64); { de 'A' à 'Z'}
	if numV>NbParam then begin inc(NbParam);
		if (NbVarMu+NbParam>26)or(PtParam+NbPlace>80) then begin
			codeErreur:=er_tropDeVariables;exit;end;
		nuParam[NbParam]:=numOC;
		place[nomV]:=PtParam+1;inc(PtParam,NbPlace);
		geVar[nomV]:=genreVar;
		end;
	if (codeSuiteCtExpr<>0)and(nomOC(numOC)=nomSuiteCtExpr) then
		begin controledefinitionsuite;exit;end;
	delete(texteFormule,posi,length(nomOC(numOC)));
	insert(nomV,texteFormule,posi); {'A' pour la 1° variable,'B' la 2°, etc..}
end;{of while IlResteDesLettres}
end;end;
{-----------------------------------------------------------------}
procedure rajouteDist(var texte:shortString;form:Pformule);
var po:byte;ci,cj:char;
begin with form^ do begin po:=1;
while po<length(texte) do begin
	ci:=texte[po];cj:=texte[po+1];
		if (ci in ['A'..'Z'])and(cj in ['A'..'Z'])and(gevar[ci]=ge_point)
			and(geVar[cj]=ge_point) then begin
			delete(texte,po,2);
			insert(sp_dist+'('+ci+','+cj+')',texte,po);end;
	inc(po);end;
end;end;
{-----------------------------------------------------------------}
procedure analyseTexte(fig:PfigureGeoplan;form:Pformule;var codeErreur:word);
type Tbranche= record codOp,numR,genreR,NbRameau:byte;rameau:array10byte;
  end;
{brancheMorte sert à éliminer les références à X et/ou Y dans la recherche
de A, B, C d'une expression du type AX+BY+C}
var PtInt,PtParam,numCte,NbBranches,genreResultatTrouve:byte;
		ensResXY:byteSet;{utilisé pour contrôler les equations de droite}
{PtInt pointe sur le dernier numéro utilisé dans la zone des calculs
	intermédiaires (81 à 180) de la pile des réels
 PtParam pointe sur le dernier numéro utilisé dans la zone des paramètres
	 (41 à 80) de la pile des réels}
		nbre,pui:real;Npui:integer;
		branche:array[1..40] of Tbranche;
		numRR,numDrR,i,j:byte;sep:char;
							{ch:mot;}

	procedure ajouteConstante(valeur:real;var numero:byte);
	var i:byte;
	begin with form^ do begin
	i:=12;repeat inc(i) until (i>PtConst)or(valeur=constantes[i]);
	if i>PtConst then begin inc(PtConst);
		if PtConst>28 then begin codeErreur:=er_tropDeConstantes;exit;end;
		constantes[i]:=valeur;end;numero:=i;end;end;

	procedure retireResultatIntermediaire(numInt:byte);
	var i,j:byte;
		procedure rec(var nu:byte);    begin if nu>numInt then dec(nu);end;
	begin for i:=1 to NbBranches do with branche[i] do begin
		rec(numR);for j:=1 to NbRameau do rec(rameau[j]);end;dec(PtInt);end;

	procedure retireConstante(numCt:byte);
	var i,j:byte;
		procedure rec(var nu:byte);
		begin if (nu>numCt)and(nu<41) then dec(nu);end;
	begin with form^ do begin for i:=1 to NbBranches do with branche[i] do
		for j:=1 to NbRameau do rec(rameau[j]);
		dec(PtConst);for i:=numCt to PtConst do constantes[i]:=constantes[i+1];
	end;end;

	procedure retireBranche(numBr,nouveauNumRes:byte);
	{cette procédure rebranche sur nouveauNumRes les branches utilisant le}
	{résultat de la branche numBr, décale les numéros de résultats supérieurs}
	{au sien dans les branches ultérieures et retire la branche}
	var i,j:byte;
		procedure rec(var nu:byte);
		begin if nu=branche[numBr].numR then nu:=nouveauNumRes;end;
	begin for i:=numBr+1 to NbBranches do with branche[i] do
		for j:=1 to NbRameau do rec(rameau[j]);
	retireResultatIntermediaire(branche[numBr].numR);dec(NbBranches);
	for i:=NumBr to NbBranches do branche[i]:=branche[i+1];end;

	function branchesEgales(b1,b2:Tbranche):boolean;
	var egal:boolean;i:byte;
	begin egal:=(b1.codOp=b2.codOP)and(b1.genreR=b2.genreR)and(b1.NbRameau=b2.NbRameau);
	if egal then for i:=1 to b1.NbRameau do
		egal:=egal and(b1.rameau[i]=b2.rameau[i]);
	branchesEgales:=egal;end;

	procedure retireBranchesEndouble;
	var i,j:byte;
	begin i:=1;while i<NbBranches do begin j:=i+1;
		while j<=NbBranches do if branchesEgales(branche[i],branche[j]) then
      retireBranche(j,branche[i].numR) else inc(j);
		inc(i);end;end;

	procedure retireConstantesInutilisees;
  var i,j,k:byte;trouve:boolean;
  begin i:=13;
	with form^ do while i<=PtConst do begin trouve:=false;
	{on cherche si la constante i est utilisée dans une branche  quelconque}
	for j:=1 to NbBranches do with branche[j] do
    for k:=1 to NbRameau do trouve:=trouve or(rameau[k]=i);
	if not trouve and not((NbBranches=0)and(PtConst=13))
	{il ne faut pas retirer la constante s'il n'y a plus qu'elle}
		then retireConstante(i) else inc(i);end;end;

  procedure retireBranchesConstantes;
	var i,j:byte;possible:boolean;resu:real;HS:boolean;
  {une branche est constante si tous ses rameaux sont constants
	et qu'il ne s'agit pas d'une fonction définie par l'utilisateur}
	begin i:=1;
	with form^ do  while i<=NbBranches do with branche[i] do begin
		HS:=false;
		possible:=(codOp<151) {sinon c'est une fonction utilisateur}
      and not (codOp in [op_conjugueR,op_argumentR]);
    for j:= 1 to NbRameau do possible:=possible and(rameau[j] in [13..40]);
	{[13..40] est la zone des constantes dans la pile des réels}
    if possible then begin inc(ptConst);
			if PtConst>40 then begin codeErreur:=er_tropDeConstantes;exit;end;
      if NbRameau=1 then operationUnaire(codOp,constantes[rameau[1]],constantes[PtConst],HS)
      else operationBinaire(codOp,constantes[rameau[1]],constantes[rameau[2]],
							constantes[PtConst],HS);
			if HS then begin codeErreur:=er_calculImpossible;exit;end;
			if NbBranches=1 then begin constantes[13]:=constantes[PtConst];
	PtConst:=13;NbBranches:=0;exit;end;{expression constante}
			retireBranche(i,PtConst);retireConstantesInutilisees;end
		else inc(i);end;end;

  procedure empileBranche(texte:mot;var numRes,numDr,genreV:byte;var sep:char);
  var opertyp,po,po2,numR1,numR2,numR3,numDr1,numDr2,numDr3,
	genreV1,genreV2,genreV3:byte;sep1,sep2,sep3:char;nbre:real;
	begin retireBlancsEnBoutsMot(texte);
	rechercheSeparateur(texte,opertyp,sep,form,po,nbre);
  {sep: type de séparateur  po: sa position dans la chaine texte}
	if sep='#' then begin if opertyp=1 then codeerreur:=er_parenthesageFonctionsuite
		else codeErreur:=er_syntaxeIncorrecte;exit;end;
	with form^ do case opertyp of
    0:begin {opération binaire}
    	empileBranche(copy(texte,1,po-1),numR1,numDr1,genreV1,sep1);
			if codeErreur>er_Lim then exit;
      empileBranche(copy(texte,po+1,length(texte)-po),numR2,numDr2,genreV2,sep2);
			if codeErreur>er_Lim then exit;
      {traitement spécial de la double inégalité}
      if ((sep in ['<',sp_infEgal])and(sep1 in ['<',sp_infEgal]))
        or((sep in ['>',sp_supEgal])and(sep1 in ['>',sp_supEgal])) then begin
        {ex:a<b<c:  il faut créer la branche correspondant à b<c}
        if not(genreV2=ge_scalaire) then begin
					codeErreur:=er_typesIncompatiblesDansUneOperation;exit;end;
        inc(NbBranches);inc(PtInt);
				with branche[NbBranches] do begin numR:=PtInt;NbRameau:=2;
					genreR:=ge_condition;codop:=codoper(sep,ge_scalaire,ge_scalaire,ge_condition);
					rameau[1]:=numDR1;{le membre de droite de l'inégalité de gauche}
          rameau[2]:=numR2;end;
        {il faut présenter les branches fictives pour la branche "et"}
        sep:=sp_et;genreV2:=ge_condition;numR2:=PtInt;
				end;{a<b<c remplacé par a<b et b<c}
      {fin du traitement spécial de la double inégalité}
			inc(NbBranches);inc(PtInt);
			with branche[NbBranches] do begin {création de la nouvelle branche}
      	numR:=PtInt;
				controleBinaire(genreV1,genreV2,sep,codOp,genreV,codeErreur);
				if codeErreur>er_Lim then exit;
        inc(PtInt,taille(genreV)-1);{pour la 2° coordonnée du résultat si nécessaire}
				NbRameau:=2;rameau[1]:=numR1;rameau[2]:=numR2;genreR:=genreV;
				numRes:=numR;numDr:=numR2;
        {contrôles pour équations de droites : X, Y n'ont droit qu'à certaines opérations}
				if EQDRaControler and((numR1 in ensResXY)or(numR2 in ensResXY)) then begin
					if not (codop in [op_som,op_diff,op_mul,op_div])
					or((codop=op_div)and(numR2 in ensResXY))or
					((codop=op_mul)and(numR1 in ensResXY)and(numR2 in ensResXY)) then begin
						codeErreur:=er_equationDeDroiteIncorrecte;exit;end;
					include(ensResXY,numR);end;
				{traitement spéciaux pour certaines opérations}
				case sep of
          '&':ULnecessaireExp:=true;{le produit scalaire exige une unité de longueur}
					'*':if sep1='/' then codeErreur:=er_ambiguAsurBfoisC;{a/b*c ambigu}
					'/':if sep1='/' then codeErreur:=er_ambiguAsurBsurC {a/b/c ambigu}
          	else
    				if (numR2 in [13..40]){diviseur constant}and(constantes[numR2]=0)
      				then codeErreur:=er_calculImpossible;{division par zéro}
					'^':begin
						if sep1='^' then begin codeErreur:=er_ambiguApuissanceBpuissanceC;exit;end;
	    			if (genreV1=ge_vecteur) and not(numR2 in [13..40]) then begin
							codeErreur:=er_syntaxeIncorrecte;exit;end;{vecteur à puissance variable}
            {traitements spéciaux pour des puissances constantes}
						if (codop=op_puiss)and(numR2 in [13..40]) then begin {puissance constante d'un réel}
						  pui:=constantes[numR2];
							if (genreV1=ge_vecteur)and(pui<>2) then begin
								codeErreur:=er_syntaxeIncorrecte;exit;end;{carré scalaire seul toléré}
              {traitements spéciaux pour des puissances constantes entières petites}
							if (abs(pui)<10)and(abs(pui-round(pui))<1E-10)then begin
								Npui:=round(pui);
		  					case Npui of
									2:begin NbRameau:=1;if genreV1=ge_vecteur then
										codOp:=op_carreScal else codOp:=op_carre;
              			if codOp=op_carreScal then ULnecessaireExp:=true;end;
		    					3:begin NbRameau:=1;codOp:=op_cube;end;
		    					-1:begin NbRameau:=1;codOp:=op_inv;end;
									else codOp:=op_puissE;end;
                end;{fin du cas puissances constantes entières petites}
            	end;{fin des traitements spéciaux pour des puissances constantes}
	      		end;{fin des traitements spéciaux de la puissance}
					end;{fin des traitement spéciaux pour certaines opérations}
				end;{fin de la création de la nouvelle branche}
			end;{fin du cas opération binaire}
    1:{fonction numérique à une variable} begin
			empileBranche(copy(texte,3,length(texte)-3),numR1,numDr1,genreV1,sep1);
			if codeErreur>er_lim then exit;
      if EQDRaControler and(numR1 in  ensResXY) then begin
				codeerreur:=er_equationDeDroiteIncorrecte;exit;end;
			if (genreV1=ge_condition) and not (sep='µ') then begin
				codeErreur:=er_utiliserMuPourUneRelation;exit;end;
			if not(genreV1=ge_condition) and(sep='µ') then begin
				codeErreur:=er_argumentDeMuDoitEtreRelation;exit;end;
				{µ exige une condition et vice versa}
			if sep=sp_vec then begin
				if (sep1 in EnsMajuscules)and(genreV1=ge_vecteur) then begin {vec(U)}
					genreV:=ge_vecteur;numRes:=numR1;end
   				else codeErreur:=er_ArgumentDeVecNonValable;
				exit;end;{cas de la pseudo-fonction vec}
      inc(NbBranches);inc(PtInt);
			if sep=sp_norm then ULnecessaireExp:=true;
			with branche[NbBranches] do begin numR:=PtInt;
				NbRameau:=1;rameau[1]:=numR1;numRes:=numR;
				if sep in [#1..#31,'A'..'Z',sp_conj,sp_arg,sp_Re,sp_Im,
          sp_cosh,sp_sinh,sp_tanh,sp_arccosh,sp_arcsinh,sp_arctanh] then begin
    			controleUnaire(genreV1,sep,codOp,genreV,codeErreur);
    			if codeErreur>er_Lim then exit;
					if sep in ['A'..'Z'] then dec(codOp,NbVarMu);
						{si fonction, B correspond en fait au premier antécédent}
					end;
				if sep='µ' then begin dec(NbBranches);dec(PtInt);
					numRes:=numR1;genreV:=ge_scalaire;exit;end;
        inc(PtInt,taille(genreV)-1);
				genreR:=genreV;
				end;{with branche}
    	end;
    2:{variable utilisateur}if sep=sp_i then begin
      genreV:=ge_complexe;numRes:=81;{81 et 82 : place de i imaginaire pur}end
      else begin {vraie variable utilisateur}
      numRes:=place[sep];{1ère place attribuée à la variable}
			genreV:=geVar[sep];end;
    3:{constante}begin ajouteConstante(nbre,numRes);genreV:=ge_scalaire;end;
		4:{opération unaire}begin
			if (sep='!')or(sep='²') then delete(texte,length(texte),1) else delete(texte,1,1);
			empileBranche(texte,numR1,numDr1,genreV1,sep1);
			inc(NbBranches);inc(PtInt);
			with branche[NbBranches] do begin
  			numR:=PtInt;rameau[1]:=numR1;numRes:=numR;NbRameau:=1;
    		controleUnaire(genreV1,sep,codOp,genreV,codeErreur);
        if codeErreur>er_Lim then exit;
				if codOp=op_carreScal then ULnecessaireExp:=true;
				if sep='+' then begin dec(NbBranches);dec(PtInt);numRes:=numR1;exit;end;
				inc(PtInt,taille(genreV)-1);
				genreR:=genreV;
        if EQDRaControler and(numR1 in ensResXY) then
          if codOp=op_opp then include(ensResXy,numR) else begin
						codeErreur:=er_equationDeDroiteIncorrecte;exit;end;
				end;end;
		5:{bloc parenthésé}
    	empileBranche(copy(texte,2,length(texte)-2),numRes,numDr,genreV,sep1);
    6:{fonction à 2 variables}begin texte:=copy(texte,3,length(texte)-3);
			rechercheSeparateur(texte,opertyp,sep1,form,po,nbre);
			if sep1<>',' then begin
				codeErreur:=er_virguleManquanteDansFonctionAdeuxVariables;exit;end;
      empileBranche(copy(texte,1,po-1),numR1,numDr1,genreV1,sep1);
			if codeErreur>er_lim then exit;
      empileBranche(copy(texte,po+1,length(texte)-po),numR2,numDr2,genreV2,sep2);
			if codeErreur>er_lim then exit;
			if EQDRaControler and((numR1 in ensResXY)or(numR2 in ensResXY)) then
				begin codeErreur:=er_equationDeDroiteIncorrecte;exit;end;
			if sep =sp_dist then ULnecessaireExp:=true;
			inc(NbBranches);inc(PtInt);
			with branche[NbBranches] do begin numR:=PtInt;NbRameau:=2;
				rameau[1]:=numR1;rameau[2]:=numR2;
				numRes:=numR;
        controleBinaire(genreV1,genreV2,sep,codOp,genreV,codeErreur);
        if codeErreur>er_Lim then exit;
        if sep in ['A'..'Z'] then dec(codOp,NbVarMu);
					{si fonction utilisateur, C correspond en fait au premier antécédent}
				inc(PtInt,taille(genreV)-1);
				genreR:=genreV;
				end;
			end;
    7:{fonction à 3 variables}begin texte:=copy(texte,3,length(texte)-3);
			retireBlancsEnBoutsMot(texte);
			rechercheSeparateur(texte,opertyp,sep1,form,po,nbre);
			if sep1<>',' then begin
      	codeErreur:=er_virguleManquanteDansFonctionAtroisVariables;exit;end;
      rechercheSeparateur(copy(texte,1,po-1),opertyp,sep2,form,po2,nbre);
			if sep2<>',' then begin
      	codeErreur:=er_virguleManquanteDansFonctionAtroisVariables;exit;end;
      empileBranche(copy(texte,1,po2-1),numR1,numDr1,genreV1,sep1);
			if codeErreur>er_lim then exit;
      empileBranche(copy(texte,po2+1,po-1-po2),numR2,numDr2,genreV2,sep2);
			if codeErreur>er_lim then exit;
      empileBranche(copy(texte,po+1,length(texte)-po),numR3,numDr3,genreV3,sep3);
			if codeErreur>er_lim then exit;
			 if EQDRaControler and((numR1 in ensResXY)or(numR2 in ensResXY)or(numR3 in ensResXY)) then
				 begin codeErreur:=er_equationDeDroiteIncorrecte;exit;end;
			inc(NbBranches);inc(PtInt);
			with branche[NbBranches] do begin numR:=PtInt;NbRameau:=3;
				rameau[1]:=numR1;rameau[2]:=numR2;rameau[3]:=numR3;
				genreV:=ge_scalaire;
				numRes:=numR;codOp:=codOper(sep,genreV1,genreV2,genreV);
        if sep in ['A'..'Z'] then dec(codOp,NbVarMu);
						{si fonction utilisateur, D correspond en fait au premier antécédent}
				inc(PtInt,taille(genreV)-1);
				genreR:=genreV;
				end;
			end;
    8:{fonction utilisateur de C dans C} begin
			empileBranche(copy(texte,3,length(texte)-3),numR1,numDr1,genreV1,sep1);
			if codeErreur>er_lim then exit;
      if EQDRaControler and(numR1 in  ensResXY) then begin
				codeerreur:=er_equationDeDroiteIncorrecte;exit;end;
      if genreV1=ge_scalaire then begin
        {si une fonction à valeur complexe reçoit un réel,
         on rajoute une branche pour le transtyper}
        inc(NbBranches);inc(PtInt);
        with branche[NbBranches] do begin genreR:=ge_complexe;
          NbRameau:=1;rameau[1]:=numR1;codop:=op_reelAcomplexe;end;
        numR1:=ptInt;{pour présenter le nouveau résultat à la fonction}
        inc(Ptint);{pour laisser la place de la partie imaginaire}
        genreV1:=ge_complexe;{nouveau genre à présenter à la fonction}
        end;
      if genreV1<>ge_complexe then begin codeErreur:=er_syntaxeIncorrecte;exit;end;
      inc(NbBranches);inc(PtInt);
			with branche[NbBranches] do begin numR:=PtInt;
				NbRameau:=2;rameau[1]:=numR1;rameau[2]:=numR1+1;numRes:=numR;
				genreV:=ge_complexe;genreR:=ge_complexe;
        codOp:=codOper(sep,genreV1,genreV2,genreV);
				dec(codOp,NbVarMu);{si fonction, B correspond en fait au premier antécédent}
        inc(PtInt);{partie imaginaire du résultat}
				end;{with branche}
    	end;
		10:codeErreur:=er_virguleHorsFonctionAdeuxVariables;
		end; {case opertyp}
	end;

begin with form^ do begin ULnecessaireExp:=false;
if EQDRaControler then ensResXY:=[4,5];{numéros de X,Y dans la pile des réels}
NbBranches:=0;PtInt:=82;PtConst:=12;NbByte:=0;
if (genreResultat=ge_complexe)and {antiproblèmes}
  ((length(texteFormule)=1)or(pos(sp_i,texteFormule)=0))
  then empileBranche(texteFormule+'+0*'+sp_i,numRR,numDrR,genreResultatTrouve,sep)
  else empileBranche(texteFormule,numRR,numDrR,genreResultatTrouve,sep);
if codeErreur>er_lim then exit;
separateurPrincipal:=sep;
if genreResultatAcontroler and (genreResultat<>genreResultatTrouve)
	 then case genreResultat of
	 ge_scalaire:codeErreur:=er_nombreAttendu;
	 ge_vecteur:codeErreur:=er_vecteurAttendu;
   {ge_complexe:codeErreur:=er_complexeAttendu;}
	 ge_condition:codeErreur:=er_relationAttendue;
	 {sera convertie plus loin pour une équation de droite}
	 end;
if codeErreur>er_lim then exit;
genreResultat:=genreResultatTrouve;
retireBranchesEnDouble;
retireBranchesConstantes;if codeErreur>er_lim then exit;
retireConstantesInutilisees;
expressionConstante:=(NbBranches=0)and(PtConst=13);
if expressionConstante then exit;
PileByte[1]:=genreResultat;
PileByte[2]:=NbParam;
PileByte[3]:=NbVarMu;
if (NbBranches=0)and(NbParam=0) then begin PileByte[4]:=numRR-3;
	{en effet dans ce cas le résultat est la valeur d'une variable muette
	 et sera pris dans GPconstr non pas dans la pile des réels où la zone
	 des variables muettes commence à 4 mais dans le tableau des valeurs
	 recues qui est rempli en commençant au numéro 1}
	NbByte:=4;exit;end;
if (NbBranches=0) then begin PileByte[4]:=nuParam[1];NbByte:=4;exit;end;
branche[NbBranches].numR:=1;{renvoie le résultat du dernier calcul à son
	adresse définitive qui doit être 1}
NbByte:=3;
for i:=1 to NbParam do begin inc(NbByte);PileByte[NbByte]:=nuParam[i];end;
if NbVarMu>0 then begin inc(NbByte);PileByte[NbByte]:=genreVarMu1;
	if NbVarMu>1 then begin inc(NbByte);PileByte[NbByte]:=genreVarMu2;
		if NbVarMu>2 then begin inc(NbByte);PileByte[NbByte]:=genreVarMu3;
		end;end;end;
for i:=1 to NbBranches do with branche[i] do begin
	inc(NbByte);PileByte[NbByte]:=codOp;
	inc(NbByte);PileByte[NbByte]:=numR;{numéro du résultat}
	if codOp>200 then begin {fonction définie par l'utilisateur}
		inc(NbByte);PileByte[NbByte]:=NbRameau{nombre de variables};end;
	for j:=1 to NbRameau do begin inc(NbByte);PileByte[NbByte]:=rameau[j];end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure AnalyseExpression(fig:PfigureGeoplan;form:Pformule;
							pourDessin:boolean;var codeErreur:word);
var copie:shortString;
begin with form^ do begin nomconteste:=texteFormule;
camoufleNomsDeFonction(texteFormule);
remplaceVariables(fig,form,codeErreur);
if codeErreur>er_lim then exit;
if pourDessin then begin remplacePetit2(texteFormule);
	rajouteDist(texteformule,form);copie:=texteFormule;end
else begin copie:=texteFormule;remplacePetit2(texteFormule);
	rajouteDist(texteFormule,form);end;
texteFormule:=retireBlanc(texteFormule);
etoilise(fig,form,codeErreur);
if codeErreur>er_lim then exit;
analyseTexte(fig,form,codeErreur);
if codeErreur>er_lim then exit;
remetNomsDeFonction(copie);
if pourDessin then remplaceConjBar(copie);
texteFormule:=copie;
if NbVarMu>2 then texteFormule:=varMu3+texteFormule;
if NbVarMu>1 then texteFormule:=varMu2+texteFormule;
if NbVarMu>0 then texteFormule:=varMu1+texteFormule;
end;end;
{-----------------------------------------------------------------}

procedure preparedessinExpression(fig:PfigureGeoplan;
	var reponse:shortString;var codeErreur:word);
var form:Pformule;casFonction,casSuiteRecurrente,parametrePresent:boolean;i:byte;
	function nomVarDapresLettre(lettre:char):chaine10;
	var suppl:chaine10;nu:byte;
	begin with fig^,form^ do begin
  if lettre=sp_i then begin result:='i';exit;end;
  nu:=nuParam[byte(lettre)-64-NbVarMu];
	if OC[nu].genre=ge_suite then suppl:=sp_indice else suppl:='';
	nomVarDapresLettre:=nomOC(nu)+suppl;end;end;
	procedure remetNomsdeVariables;
	var i:byte;ci:char;copie:string;bout:chaine10;
	begin with form^ do begin copie:='';
	delete(texteFormule,1,NbVarMu);
	for i:=1 to length(texteFormule) do begin
		ci:=texteFormule[i];
		case ci of
		'A':if NbVarMu>0 then begin bout:=varMu1;
			if genreVarMu1=ge_suite then bout:=bout+sp_indice;end else
			bout:=nomVarDapresLettre('A');
		'B':if NbVarMu>1 then begin bout:=varMu2;
			if genreVarMu2=ge_suite then bout:=bout+sp_indice;end else
			bout:=nomVarDapresLettre('B');
		'C':if NbVarMu>2 then begin bout:=varMu3;
			if genreVarMu3=ge_suite then bout:=bout+sp_indice;end else
			bout:=nomVarDapresLettre('C');
		'D'..'Z',sp_i:bout:=nomVarDapresLettre(ci);
		else bout:=ci;end;
		copie:=copie+bout;
		end;
	texteFormule:=copie;end;end;
begin with fig^ do begin new(form);
with form^ do begin codeErreur:=0;
casSuiteRecurrente:=pos(';',reponse)=1;{la chaine commence par un point-virgule, donc
	l'expression peut faire référence à U(n-1) par exemple}
if casSuiteRecurrente then begin
	NbVarMu:=2;varMu1:=reponse[2];genreVarMu1:=ge_suite;varMu2:='n';
	genreVarMu2:=ge_scalaire;delete(reponse,1,2);end;
casFonction:=pos(';',reponse)>0;niveauControleExp:=4;
if casFonction then begin NbVarMu:=1;varMu1:=reponse[1];delete(reponse,1,1);
	genreVarMu1:=ge_scalaire;
  if reponse[1]<>';' then begin NbVarMu:=2;varMu2:=reponse[1];delete(reponse,1,1);
		genreVarMu2:=ge_scalaire;end;
  if reponse[1]<>';' then begin NbVarMu:=3;varMu3:=reponse[1];delete(reponse,1,1);
		genreVarMu3:=ge_scalaire;end;
  delete(reponse,1,1);{suppression du ;}
  end else
	if not casSuiterecurrente then NbVarMu:=0;
texteFormule:=reponse;
genreResultatAcontroler:=false;
if (commandeEnCours<256) and
  (commandeEnCours in [cm_droiteEquation,cm_demiPlanInequation]) then begin
	genreResultat:=ge_condition;
	NbVarMu:=2;genreVarMu1:=ge_scalaire;genreVarMu2:=ge_scalaire;
	VarMu1:='X';varMu2:='Y';end;
AnalyseExpression(fig,form,true,codeErreur);
genreResultatAcontroler:=true;
if codeErreur>er_Lim then begin dispose(form);exit;end;
remetNomsDeVariables;
reponse:=form^.texteFormule;
parentheseTermeSuite(reponse);
{recherche des paramètres scalaires ou suite,
	en commençant par les variables muettes}
parametrePresent:=NbVarMu>0;
if parametrePresent then begin reponse:=reponse+';s:'+varMu1;
	if NbVarMu>1 then reponse:=reponse+','+varMu2;
	if NbVarMu>2 then reponse:=reponse+','+varMu3;end;
for i:=1 to NbParam do with OC[nuParam[i]] do
	if genre in [ge_scalaire,ge_suite] then
	if parametrePresent then reponse:=reponse+','+nomOC(nuParam[i])
	else begin parametrePresent:=true;
		reponse:=reponse+';s:'+nomOC(nuParam[i]);end;
{recherche des paramètres fonctions}
parametrePresent:=false;
for i:=1 to NbParam do with OC[nuParam[i]] do
	if genre in [ge_fonction,ge_fonctionA2variables,ge_fonctionA3variables,
    ge_fonctionDeCdansC] then
	if parametrePresent then reponse:=reponse+','+nomOC(nuParam[i])
	else begin parametrePresent:=true;
		reponse:=reponse+';f:'+nomOC(nuParam[i]);end;
reponse:='\'+reponse+'\';
end;dispose(form);end;end;
{-----------------------------------------------------------------}
procedure initBlocCalculDeFormule(fig:PfigureGeoplan;form:Pformule;
	var blocCalcul:PblocCalcul);
var i:byte;
begin with fig^,form^ do begin new(blocCalcul);
with blocCalcul^ do begin bc_HSlocal:=false;aucunCalcul:=false;
{ensemble.NbCoup:=0;ensemble.ensPartiesIncluses:=[];{ensemble vide}
{ensemble.reduitAlaConstruction:=false;}
bcc_CpBmax:=NbByte; bcc_PR[1]:=0;bcc_PR[2]:=0;
for i:=1 to NbByte do bcc_PB[i]:=pileByte[i];
for i:=13 to Ptconst do bcc_PR[i]:=constantes[i];
for i:=1 to NbParam do if not (OC[nuParam[i]].genre in [ge_fonction,ge_suite,
	ge_fonctionA2variables,ge_fonctionA3variables,ge_fonctionDeCdansC]) then begin
	bcc_PR[place[char(NbVarMu+i+64)]]:=CR1(nuParam[i]);
  if OC[nuParam[i]].HS then bc_HSlocal:=true;
	if OC[nuParam[i]].genre in [ge_point,ge_vecteur,ge_complexe] then
		bcc_PR[place[char(NbVarMu+i+64)]+1]:=CR2(nuParam[i]);end;
bcc_CpBinitial:=NbParam+NbVarMu+4;
bcc_valeurUL:=1;bccPlan_fig:=fig;
bcc_initBlocCalculCommun;
end;end;end;
{-----------------------------------------------------------------}
function placeParam(numDansFig:byte;var form:Tformule):byte;
var i:byte;
begin with form do begin
for i:=1 to nbParam do if nuParam[i]=numDansFig then begin
	placeParam:=place[char(NbVarMu+i+64)];exit;end;
placeParam:=4;
end;end;
{-----------------------------------------------------------------}
procedure initFormule(fig:PfigureGeoplan;donnee:string;niveauControle,geResultat:byte;
	var form:Pformule;var codeErreur:word);
begin with fig^ do begin new(form);codeErreur:=0;
with form^ do begin niveauControleExp:=niveauControle;
if pos(';',donnee)>0 then begin {il y a des variables muettes}
	NbVarMu:=pos(';',donnee)-1;
	if NbVarMu>0 then begin varMu1:=donnee[1];genreVarMu1:=geResultat{réel ou complexe};end;
	if NbVarMu>1 then begin varMu2:=donnee[2];genreVarMu2:=ge_scalaire;end;
	if NbVarMu>2 then begin varMu3:=donnee[3];genreVarMu3:=ge_scalaire;end;
	delete(donnee,1,NbVarMu+1);
  end else NbVarMu:=0;
texteFormule:=donnee;genreResultat:=geResultat;
end;
analyseExpression(fig,form,false,codeErreur);
if codeErreur<>0 then dispose(form);end;end;
{-----------------------------------------------------------------}
procedure calculValeurDonnee(fig:PfigureGeoplan;donnee:string;
	niveauControle:byte;var valeur:real;var codeErreur:word);
var form:Pformule;blocCalcul:PblocCalcul;ch:string;i:byte;
begin with fig^ do begin valeur:=0;donnee:=retireBlanc(donnee);
initFormule(fig,donnee,niveauControle,ge_scalaire,form,codeErreur);
if codeErreur<>0 then exit;
if form^.expressionConstante then begin valeur:=form^.constantes[13];
	dispose(form);exit;end;
if (form^.nbByte=4)and(form^.NbParam=1){cas x=a} then begin
	if OC[form^.nuParam[1]].HS then codeErreur:=er_calculImpossible
	else valeur:=CR1(form^.nuParam[1]);
	dispose(form);exit;end;
initBlocCalculDeFormule(fig,form,blocCalcul);
with blocCalcul^ do if not bc_HSlocal then calculValeurBlocCalcul(fig,blocCalcul);
with blocCalcul^ do if bc_HSLocal then codeErreur:=er_calculImpossible
	else valeur:=bcc_PR[1];
dispose(blocCalcul);dispose(form);
end;end;
{-----------------------------------------------------------------}
procedure calculComplexeDonne(fig:PfigureGeoplan;donnee:string;
	niveauControle:byte;var partieReelle,partieImaginaire:real;var codeErreur:word);
var form:Pformule;blocCalcul:PblocCalcul;ch:string;i:byte;
begin with fig^ do begin partieReelle:=0;partieImaginaire:=0;
donnee:=retireBlanc(donnee);
initFormule(fig,donnee,niveauControle,ge_complexe,form,codeErreur);
if codeErreur<>0 then exit;
if form^.expressionConstante then begin partieReelle:=form^.constantes[13];
	dispose(form);exit;end;
if (form^.nbByte=4)and(form^.NbParam=1){cas x=a} then begin
	if OC[form^.nuParam[1]].HS then codeErreur:=er_calculImpossible
	else begin partieReelle:=CR1(form^.nuParam[1]);
    if OC[form^.nuParam[1]].genre=ge_complexe then partieImaginaire:=CR2(form^.nuParam[1]);
    end;
	dispose(form);exit;end;
initBlocCalculDeFormule(fig,form,blocCalcul);
with blocCalcul^ do if not bc_HSlocal then calculValeurBlocCalcul(fig,blocCalcul);
with blocCalcul^ do if bc_HSLocal then codeErreur:=er_calculImpossible
	else begin partieReelle:=bcc_PR[1];partieImaginaire:=bcc_PR[2];end;
dispose(blocCalcul);dispose(form);
end;end;
{-----------------------------------------------------------------}
procedure calculConditionDonnee(fig:PfigureGeoplan;donnee:string;
	niveauControle:byte;var valeur:boolean;var codeErreur:word);
var form:Pformule;blocCalcul:PblocCalcul;
begin with fig^ do begin
initFormule(fig,donnee,niveauControle,ge_condition,form,codeErreur);
if codeErreur<>0 then exit;
initBlocCalculDeFormule(fig,form,blocCalcul);
with blocCalcul^ do if not bc_HSlocal then calculValeurBlocCalcul(fig,blocCalcul);
with blocCalcul^ do if bc_HSLocal then codeErreur:=er_calculImpossible
	else valeur:=bcc_PR[1]=1;
dispose(blocCalcul);dispose(form);
end;end;
{-----------------------------------------------------------------}

procedure controleEquationDeDroite(fig:PfigureGeoplan;blocDonnees:PblocAnalyse);
type PvarLoc=^TvarLoc;
		 TvarLoc=record
		 equationComplete:shortString;
     membreDeGauche,membreDeDroite,
		 coefA,coefB,coefC:mot; {par rapport à la forme aX+bY=C}
		 opertyp,position:byte;
		 separateur:char;
		 valeur:real;
		 end;
var varLoc:PvarLoc;

	procedure elimineXetY(form:Pformule;pourX,pourY:char);
	var po:byte;
	begin with fig^,blocDonnees^,form^ do begin
	while pos('A',texteFormule)>0 do begin po:=pos('A',texteFormule);
		delete(texteFormule,po,1);insert('('+pourX+')',texteFormule,po);end;
	while pos('B',texteFormule)>0 do begin po:=pos('B',texteFormule);
		delete(texteFormule,po,1);insert('('+pourY+')',texteFormule,po);end;
	analyseTexte(fig,form,codeErreur);texteFormule:=' ';end;end;
{  procedure arrangeCoef(var texte:mot);
	begin retireBlancsEnbouts(texte);if texte[1]='+' then delete(texte,1,1);
	retireBlancsEnbouts(texte);
	if texte='' then texte:='1' else if texte='-' then texte:='-1';end;}
begin with fig^,blocdonnees^ do begin new(varLoc);with varLoc^ do begin
equationComplete:=isoleDonnee(donnees);retireBlancsEnBouts(equationComplete);
nomConteste:=equationComplete;
with expr[1] do begin texteFormule:=equationComplete;
	genreResultat:=ge_condition;niveauControleExp:=niveauControle;
	NbVarMu:=2;genreVarMu1:=ge_scalaire;genreVarMu2:=ge_scalaire;
	VarMu1:='X';varMu2:='Y';end;
analyseExpression(fig,@expr[1],false,codeErreur);
if codeErreur=er_relationAttendue then
	if obj.code=cm_droiteEquation then
		codeErreur:=er_equationAttendue
	else if obj.code=cm_demiPlanInequation then
		codeErreur:=er_inequationAttendue;
if codeErreur>er_lim then begin dispose(varLoc);exit;end;
delete(expr[1].texteFormule,1,2);{retirer 'XY' en tête}
if (obj.code=cm_droiteEquation)
	and(expr[1].separateurPrincipal<>'=') then begin
	codeErreur:=er_equationAttendue;exit;end;
if obj.code=cm_demiPlanInequation then with obj do
	case expr[1].separateurPrincipal of
	'<':begin recoitBooleen(rb_ferme,false);
		recoitBooleen(rb_sensPositif,false);end;
	'>':begin recoitBooleen(rb_ferme,false);
		recoitBooleen(rb_sensPositif,true);end;
	sp_infEgal:begin recoitBooleen(rb_ferme,true);
		recoitBooleen(rb_sensPositif,false);end;
	sp_supEgal:begin recoitBooleen(rb_ferme,true);
		recoitBooleen(rb_sensPositif,true);end;
	else begin codeErreur:=er_inequationAttendue;exit;end;end;
camoufleNomsDeFonction(equationComplete);
rechercheSeparateur(equationComplete,opertyp,separateur,@expr[1],position,valeur);
membreDeGauche:=copy(equationComplete,1,position-1);
retireBlancsEnBoutsMot(membreDeGauche);
membreDeDroite:=copy(equationComplete,position+1,length(equationComplete)-position);
retireBlancsEnBoutsMot(membreDeDroite);
if membreDeDroite<>'0' then membreDeGauche:=membreDeGauche+'-('+membreDeDroite+')';
with expr[2] do begin texteFormule:=membreDeGauche;genreResultat:=ge_scalaire;
	niveauControleExp:=niveauControle;
	NbVarMu:=2;genreVarMu1:=ge_scalaire;genreVarMu2:=ge_scalaire;
	VarMu1:='X';varMu2:='Y';end;
EQDRaControler:=true;
analyseExpression(fig,@expr[2],false,codeErreur);
if codeErreur=er_nombreAttendu then
	codeErreur:=er_equationdeDroiteIncorrecte;
if (codeErreur=er_equationdeDroiteIncorrecte)and
	(obj.code=cm_demiPlanInequation) then
	codeerreur:=er_inequationIncorrecte;
EQDRaControler:=false;
if codeErreur>er_lim then begin dispose(varLoc);exit;end;
delete(expr[2].texteFormule,1,2);{retirer 'XY' en tête}
camoufleNomsDeFonction(expr[2].texteFormule);
remplacePetit2(expr[2].texteFormule);
rajouteDist(expr[2].texteFormule,@expr[2]);
etoilise(fig,@expr[2],codeErreur);
expr[3]:=expr[2];expr[4]:=expr[2];
elimineXetY(@expr[2],'1','0');

elimineXetY(@expr[3],'0','1');
elimineXetY(@expr[4],'0','0');
with expr[2] do if expressionConstante then coef[5]:=constantes[13];
with expr[3] do if expressionConstante then coef[6]:=constantes[13];
with expr[4] do if expressionConstante then coef[7]:=constantes[13];
end;dispose(varLoc);
if LeDialogue<>nil then with leDialogue^ do if codeErreur>er_lim then
	ligneErronee:=ligneEtudiee else inc(ligneEtudiee);
end;end;
{-----------------------------------------------------------------}
procedure remplacePartiesVariables(fig:PfigureGeoplan;var ch:shortString;var HS:boolean);
type PvarLoc=^TvarLoc;Tvarloc= record
	chValeur,bout:mot;
	posi1,posi2,posi3,posi4,posVirgule:byte;
	profPar:integer;
	avecVirgule:boolean;
	NbDecimales:byte;
	val1,val2:real;
	codeErreur:word;
	end;
var varLoc:PvarLoc;
begin new(varLoc);with varLoc^ do begin
posi1:=pos('val(',ch);codeErreur:=0;
while posi1>0 do begin
	{recherche de la parenthèse fermante et de la virgule}
	posVirgule:=0;
	posi2:=posi1+4;{premier caractère après la parenthèse ouvrante}
	posi3:=posi2;profPar:=0;
	while (posi3<=length(ch)) do begin
		if ch[posi3]='(' then inc(profPar);
		if (ch[posi3]=',')and(profPar=0) then posVirgule:=posi3;
		if ch[posi3]=')' then if profPar=0 then break else dec(profPar);
		inc(posi3);
		end;
	if (posi3>length(ch))or(posi3=posi2) then begin dispose(varLoc);exit;end;

	{recherche du nombre de décimales}
	if (posVirgule=posi3-1)or(posVirgule=posi2) then begin dispose(varLoc);exit;end;
	if posVirgule<>0 then begin bout:=copy(ch,posVirgule+1,posi3-posVirgule-1);
		calculValeurDonnee(fig,bout,1,val1,codeErreur);
		if (codeErreur<>0)or(val1<0)or(val1>10) then begin HS:=true;dispose(varLoc);exit;end;
		NbDecimales:=round(val1);end else NbDecimales:=0;
	{recherche de la valeur et de la chaine correspondante}
  if posVirgule=0 then posVirgule:=posi3;{parenthèse fermante}
	bout:=copy(ch,posi2,posVirgule-posi2);
	calculComplexeDonne(fig,bout,1,val1,val2,codeErreur);
	if codeErreur<>0 then begin HS:=true;dispose(varLoc);exit;end
	else begin if abs(val1)<1E-10 then val1:=0;if abs(val2)<1E-10 then val2:=0;
    if (abs(val1)>1E10)or(abs(val2)>1E10) then begin HS:=true;dispose(varLoc);exit;end else
  	chValeur:=chaineArrondieComplexe(val1,val2,NbDecimales);end;
	{remplacement du bloc val(...) par cette valeur}
	delete(ch,posi1,posi3-posi1+1);
	insert(chValeur,ch,posi1);
	{recherche de l'occurence suivante}
	posi1:=pos('val(',ch);
	end;
end;dispose(varLoc);end;
{-----------------------------------------------------------------}
procedure prepareTextePourDessinRappels(fig:PfigureGeoplan;var ch:shortString);
type PvarLoc=^TvarLoc;Tvarloc= record
  bout:shortString;
	chValeur:mot;
	posi1,posi2,posi3,posi4,posVirgule:byte;
	profPar:integer;
	avecVirgule,entreAntislash:boolean;
	val1,val2:real;
	codeErreur:word;
	end;
var i:byte;varLoc:PvarLoc;
begin new(varLoc);with varLoc^ do begin
posi1:=pos('val(',ch);if posi1=0 then begin dispose(varLoc);exit;end;
{Dans les zones entre antislash, mettre val(...) entre guillemets spéciaux}
{Dans les zones hors antislash, préparer pour le dessin les expressions
	arguments de val}
while posi1>0 do begin
	{recherche de la parenthèse fermante et de la virgule}
	posVirgule:=0;
	posi2:=posi1+4;{premier caractère après la parenthèse ouvrante}
	posi3:=posi2;profPar:=0;
	while (posi3<=length(ch)) do begin
		if ch[posi3]='(' then inc(profPar);
		if (ch[posi3]=',')and(profPar=0) then posVirgule:=posi3;
		if ch[posi3]=')' then if profPar=0 then break else dec(profPar);
		inc(posi3);
		end;
	if (posi3>length(ch))or(posi3=posi2) then begin dispose(varLoc);exit;end;
	{on cherche si on est entre antislash}
	entreAntislash:=false;
	if posi1>1 then for i:=1 to posi1-1 do
		if ch[i]='\' then entreAntislash:= not entreAntislash;
	if entreAntislash then begin{on met les guillemets français}
		insert(symboleFinChaine,ch,posi3+1);
		insert(symboleDebutChaine,ch,posi1);
		end else begin {on prépare les expressions pour le dessin}
		{préparation de l'expression des décimales}
		codeErreur:=0;
		if (posVirgule=posi3-1)or(posVirgule=posi2) then begin dispose(varLoc);exit;end;
		if posVirgule<>0 then begin bout:=copy(ch,posVirgule+1,posi3-posVirgule-1);
			prepareDessinExpression(fig,bout,codeErreur);
			{virer les points virgule provisoirement ils seront remis par GPanObj}
			while pos(';',bout)>0 do bout[pos(';',bout)]:=#255;
			if codeErreur<er_lim then begin {remplacer par l'expression préparée}
				delete(ch,posVirgule+1,posi3-posVirgule-1);
				insert(bout,ch,posVirgule+1);
				end;
     end;
		{préparation de l'expression principale}
		codeErreur:=0;
		bout:=copy(ch,posi2,posVirgule-posi2);
		prepareDessinExpression(fig,bout,codeErreur);
		{virer les points virgule provisoirement  ils seront remis par GPanObj}
			while pos(';',bout)>0 do bout[pos(';',bout)]:=#255;
		if codeErreur<er_lim then begin {remplacer par l'expression préparée}
			delete(ch,posi2,posVirgule-posi2);
			insert(bout,ch,posi2);
			end;
		end;
	{recherche de l'occurence suivante}
	posi2:=posi1+2;
	posi1:=pos('val(',copy(ch,posi1+2,length(ch)-posi1-1));
	if posi1>0 then posi1:=posi1+posi2-1;
	end;
end;dispose(varLoc);end;
{-----------------------------------------------------------------}
procedure prepareTextePourDessinExpression(fig:PfigureGeoplan;var ch:shortString);
begin prepareTextePourDessinRappels(fig,ch);
while pos(#255,ch)>0 do ch[pos(#255,ch)]:=';';end;
{-----------------------------------------------------------------}

{*** IMPORT - EXPORT ***}

function GPTableDesVariablesPartagees:PtableDesVariablesPartagees;
begin result:=tableDesVariablesPartagees;end;
{-----------------------------------------------------------------}
procedure repondAdemandeDeValeurs;
var numVar,numFig,i:byte;
begin with tableDesVariablesPartagees^ do begin
if not ilyaDesFiguresImportatrices then exit;
if NbVarImport=0 then exit;
for numFig:=1 to NumeroFigMax do if TableDesFigures[numFig]<>nil then
	with tableDesFigures[numFig]^ do begin
	if (blocImportFig<>nil)and(blocImportFig^.numeroDinscription=unNumerodinscription)
		then continue;{on saute la figure demandeuse}
	for i:=1 to NbVarImport do begin
		numVar:=numOCselonNomAvecVec(varImport_nom[i]);
		if numVar=0 then continue;
		if (CR1(numVar)=varImport_valeur[i])and(OC[numVar].HS=varImport_HS[i])
			then continue;
		varImport_HS[i]:=OC[numVar].HS;
		if not OC[numVar].HS then varImport_valeur[i]:=CR1(numVar);
		tableModifiee:=true;
		end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure vaAlaPecheAuxValeurs;
{cette procedure envoie un message à une quelconque fenêtre de GP32
et GE32 si celles-ci ont fourni un handle valide à GPEimpor.
En réponse à ce message, dans chacune des DLL,
une mise à jour de la table des valeurs des variables
importees sera effectuée en balayant l'ensemble des figures exportatrices
La figure importatrice dont l'inscription a suscité la demande ne devra
pas participer à cette miseAjour
Ensuite, s'il y a eu modification,
	les valeurs sont incorporées à la figure importatrice}
begin with tableDesVariablesPartagees^ do begin
tableModifiee:=false;
repondAdemandeDeValeurs;{directement appelé pour le plan}
if fenetreMereDeGE32<>0 then
	SendMessage(fenetreMereDeGE32,Wm_user+wm_demandeDeValeurs,0,0);
if tableModifiee then previentFiguresImportatricesSaufMoi(0);
end;end;
{------------------------------------------------------------------}
procedure calculeTableDesVariablesImportees;
var nouvelle:boolean;i,j,k,numk,exNbVarImport:byte;
begin with tableDesVariablesPartagees^ do begin
exNbVarImport:=NbVarImport;NbVarImport:=0;numk:=0;
for i:=1 to NbMaxFigImport do if blocImport[i]<>nil then
	with blocImport[i]^ do begin
	for j:=1 to VarFig_NbImportees do begin
		nouvelle:=true;
		for k:=1 to NbVarImport do
			if varImport_nom[k]=varFig_nom[j] then begin
				varfig_numDansTable[j]:=k;
				Nouvelle:=false;numk:=k;break;end;
		if nouvelle then begin inc(NbVarImport);
			varImport_nom[NbVarImport]:=VarFig_nom[j];
			varImport_valeur[NbVarImport]:=varFig_valeur[j];
			varImport_HS[NbVarImport]:=varFig_HS[j];
			varfig_numDansTable[j]:=NbVarImport;
			end
		else varFig_valeur[j]:=varImport_valeur[numk];
		end;
	end;
if NbVarImport>exNbVarImport then vaAlaPecheAuxValeurs;
{il faut essayer de trouver une valeur pour les variables libres de la nouvelle
figure importatrice parmi le figures exportatrices en service}
end;end;
{-----------------------------------------------------------------}
procedure inscription(blocImportRecu:PblocImport);
var i:byte;
begin with tableDesVariablesPartagees^  do begin if blocImportRecu=nil then exit;
if blocImportRecu.varFig_NbImportees=0 then exit;
i:=0;repeat inc(i) until blocImport[i]=nil;
blocImport[i]:=blocImportrecu;
blocImportRecu.numeroDinscription:=i;
tableDesVariablesPartagees^.unNumeroDinscription:=i;
calculeTabledesVariablesImportees;
end;end;
{-----------------------------------------------------------------}
procedure desinscription(numeroDinscription:integer);
begin with tableDesVariablesPartagees^  do begin
if (numeroDinscription<1)or(numeroDinscription>NbMaxFigImport)
or (blocImport[numeroDinscription]=nil) then exit;
blocImport[numeroDinscription]:=nil;
calculeTableDesVariablesImportees;
end;end;
{-----------------------------------------------------------------}
procedure disposeBlocImport(fig:PfigureGeoplan);
begin with fig^ do begin if blocImportFig=nil then exit;
desinscription(blocImportFig^.numeroDinscription);
dispose(blocImportFig);
blocImportFig:=nil;
end;end;
{-----------------------------------------------------------------}
procedure newBlocImport(fig:PfigureGeoplan);
var i:byte;
begin with fig^ do begin
if blocImportFig<>nil then disposeBlocImport(fig);
new(blocImportFig);
with blocImportFig^ do begin
numeroDinscription:=0;
varFig_NbImportees:=0;
ensembleDesVariablesModifiees:=[];
fenetreAprevenir:=fenetreCourrier;
for i:=premOC to NbOC do if OC[i].code=cm_variableReelleLibre then begin
	inc(varFig_NbImportees);
	varFig_nom[varFig_NbImportees]:=nomOC(i);
	varFig_num[varFig_NbImportees]:=i;
	varFig_valeur[varFig_NbImportees]:=CR1(i);
	varFig_HS[varFig_NbImportees]:=false;
	varFig_numDansTable[varFig_NbImportees]:=0;
	end;
if varFig_NbImportees=0 then begin
	dispose(blocImportFig);
	blocImportFig:=nil;
	exit;
	end;
inscription(blocImportFig);
end;end;end;
{-----------------------------------------------------------------}
initialization
genreResultatAcontroler:=true;EQDRaControler:=false;
codeSuiteCtExpr:=0;
end.







