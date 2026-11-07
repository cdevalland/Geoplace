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
unit GPmodele;
interface
uses windows,SysUtils,Messages,GCconst,GPconst,baseType,baseProc,GPbasCal,GPensCm,
	GPnumero,GPtype,GPatome;

const
	NbModelesMax=50;
	tailleMaxTexteModele=5000;

type
	Pmodele=^Tmodele;
	Tmodele=object
		phrTitre:mot;
		phrInvite:array[1..10] of mot;
		texteAide:Pchar;
		phraseModele,phraseModeleDorigine:string;
		phraseModeleEclatee:TphraseEclatee;
		NbPseudosAntecedents:byte;
    {les variables qui suivent ne sont utilisées que pour les fonctions définies
    par prototype, à ne pas confondre avec les prototypes dont le résultat est une fonction}
    ProtoNbVariablesMuettes:byte;{cette variable non nulle permet de reconnaître que le
    prototype est utilisé comme définissant une fonction dont chaque appel
    provoquera une reconstruction d'une copie de sa figure}
    ProtonumVarMu:array [1..3] of byte;{numéros des variables muettes}
    ProtonumCR1VarMu:array [1..3] of word;{numéros des CR auxquels on doit affecter les valeurs
    des variables muettes à l'appel de la fonction définie par un prototype}
    ensDes,ensAnte:byteSet;{variables utilisées localement}
    ProtoEnsAreconstruirePourFonction:byteset;{il s'agit des objets à reconstruire à l'appel
    de la fonction pour un calcul d'image, et non à la construction de la fonction
    par exemple, des objets dépendants des paramètres mais non des variables muettes seront
    reconstruits à la construction de la fonction mais non  à l'appel de la fonction
    Les variables muettes elles-même ne font pas partie de cet ensemble}
    protoEnsPourHS:byteSet;{il s'agit d'objets utilisés pour la création du résultat,
    dépendants des paramètres  mais non des variables muettes et qui rendraient alors HS
    tout calcul d'image. Dans ce cas, la fonction doit être considérée HS}
    protoPremierAcalculerPourImage:byte;{premier élément de l'ensemble précédent}
		codeResultat,genreResultat,noCRresultat:byte;
		numCRresultat:word;{pour le retour des reels ou de l'objetFonction}
		resultatLibre:boolean;
    modeleEnConstruction:boolean;
    figureMereDuModele:PfigureGeoplan;
		genreAntecedent:array[1..10] of byte;
		numRel:array[1..9] of byte;{numéro relatif d'antécédent ou d'expression dans
			l'objet de la figure demandeuse}
		premierAconstruire:byte;
    ensNumDonnesResultat:byteSet;
		numCR:array[1..9] of word;{pour l'envoi des réels ou de l'objet fonction}
		repartition:mot;
		{exemple: "C tel que ABC soit équilatéral"  donnera
			repartition:='3;123'  et phraseModele:='#1 tel que #2 soit équilatéral}
		figureDuModele:PfigureGeoplan;
		texteModele:array[0..tailleMaxTexteModele+1] of char;
    dessinFixeParPrototype,prototypeCouleurVariable:boolean;
    ensDonnesAreperer:byteSet;{inialisé à vide, il contient la liste des numéros
    dans la figure du prototype des droites données qui doivent être repérées
    pour l'utilisation qui en est faite}
    casVarMuComplexe:boolean;

		procedure autoInstalle(var texte:Pchar;var codeErreur:word;
					var numeroLigneErreur,NumeroLigneTexte:integer;var AvecMessage:boolean);
		procedure completeTexteFigure(fig:PfigureGeoplan;texteFigure:Pchar);
		end;

	PblocModeles=^TblocModeles;
	TblocModeles=object
	modele:array [1..NbModelesMax] of Pmodele;
	procedure disposeModele(numero:byte);
	function installeModeleParTexte(figureDemandeuse:PfigureGeoplan;
		var texte:Pchar;var NumeroLigne:integer):byte;
(*	function installeModele(figureDemandeuse:PfigureGeoplan;
		nomFichierModele:string):byte;
		{renvoie le numéro du modèle et 0 en cas d'échec}
*)	end;

procedure disposeBlocModeles(fig:PfigureGeoplan);
procedure newBlocModeles(fig:PfigureGeoplan);
function phraseTrouveeDansModele(fig:Pfiguregeoplan;ligneEpluchee:Pligneepluchee):boolean;
function creePrototypeDapresDialogue(fig:PfigureGeoplan):boolean;
{-----------------------------------------------------------------}
implementation

uses GPconstr,GPctExpr,GPctrl,GPclose,GPfrigo,GPexeTex,GPcreobj,GPdesfig,GPanObj,GPtexFig
	,GPmenu;


procedure inserePchar(dest:Pchar;bout:string;po:integer);
var copie,fin:Pchar;c:char;
begin copie:=strnew(dest);bout:=bout+#0;
c:=copie[po];copie[po]:=#0;
strcopy(dest,copie);strcat(dest,@bout[1]);
copie[po]:=c;
fin:=copie;inc(fin,po-1);strcat(dest,fin);
strdispose(copie);
end;

function completeNomFichier(figureDemandeuse:PfigureGeoplan;var nomFichierModele:string):word;
{cette fonction doit renvoyer 0 en cas de succés}
{Si le nom du fichier ne comporte pas le chemin d'accès, cette procédure doit
effectuer une recherche d'un chemin d'accès possible entre le chemin d'accès de la
figure demandeuse et le chemin d'accès du répertoire des modeles
Dans tous les cas, la fonction devra comporter un contrôle de l'existence du fichier
Cette fonction devra assurer l'envoi d'un message d'erreur}
begin nomFichierModele:=majuscule(nomFichierModele);
completeNomFichier:=0;{à faire}
end;
{-----------------------------------------------------------------}
function isoleLigne(var posDansTexte:Pchar;var codeerreur:word):string;
	{à la sortie, posDansTexte pointe sur la fin de la ligne
		et non le début de la ligne suivante}
	var finLigne:pchar;c:char;ligne:shortString;
	begin repeat
		while posDansTexte^ in [#13,#10,#0,#9,' '] do begin
			if posDanstexte^=#0 then begin isoleLigne:='';exit;end;
			inc(posDansTexte);end;
		finLigne:=posDansTexte;
		repeat inc(finLigne) until finLigne^ in [#13,#10,#0];
		dec(finLigne);while finLigne^ in [#9,' '] do dec(finLigne);inc(finLigne);
		if finLigne>posDansTexte+250 then begin codeErreur:=er_syntaxeIncorrecte;exit;end;
		c:=finLigne^;finLigne^:=#0;
		if finLigne=posDansTexte then Ligne:='' else Ligne:=strpas(posdansTexte);
		finLigne^:=c;posDansTexte:=finLigne;
	until ligne[1]<>'%';
	if pos('%',ligne)>0 then begin ligne:=copy(ligne,1,pos('%',ligne)-1);
		while ligne[length(ligne)] in [' ',#9] do dec(ligne[0]);end;
	isoleLigne:=ligne;end;
{-----------------------------------------------------------------}
{********  METHODES DE TMACRO ********}
{-----------------------------------------------------------------}
procedure Tmodele.autoInstalle(var texte:Pchar;var codeErreur:word;
									 var numeroLigneErreur,NumeroLigneTexte:integer;var AvecMessage:boolean);
{on suppose que texte pointe sur le début du texte du modèle
et à la sortie, il pointe sur le premier caractère suivant la fin du texte du
modèle.
Le champ nomFichierModeleComplet est déjà rempli
la fonction renvoie un code d'erreur, un numéro de ligne d'erreur si erreur il y a et actualise
le numéro de la ligne : à l'entrée NumeroLigneTexte est le numéro de la ligne où on a trouvé Début de
à la sortie NumeroLigneTexte est le numéro de la ligne suivant la ligne où on trouve FinDe}
var i,po,po2,num:byte;
		posDansTexte,finTexte:pchar;
		S:string;
		ensnumDon:byteSet;
		bout,bout2:mot;
		precedentDieze:boolean;
		c:char;
		NbPt:byte;
		nuPt:array250byte;
		NbLignes:word;
    pol:integer;
    copie:Pchar;
begin codeErreur:=0;posDansTexte:=texte;figureDuModele:=nil;
			NumeroLigneErreur:=NumeroLigneTexte;AvecMessage:=true;
      modeleEnConstruction:=true;ensDonnesAreperer:=[];
{lecture et contrôle des crochets du titre du modèle}
phrTitre:=isoleLigne(posDansTexte,codeErreur);
if codeerreur<>0 then exit;{ne sert à rien car la ligne comporte déjà moins de 250 caractères}
po:=pos('[',phrTitre);
if po=0 then begin codeErreur:=er_ProtoTitreEntreCrochets;exit;end;
if po>1 then delete(phrTitre,1,po-1);
po:=pos(']',phrTitre);
if po=0 then begin codeErreur:=er_ProtoTitreEntreCrochets;exit;{ce cas ne se produit pas actuellement
car l'erreur de parenthésage est identifiée avant et donne le message phrase incorrecte}
end;
if po<length(phrTitre) then delete(phrTitre,po+1,length(phrTitre)-po);
{recherche de la fin du texte et recopie du texte}
phrTitre:=phrTitre+#0;
finTexte:=strpos(posDansTexte,@phrTitre[1]);
if finTexte=nil then begin codeErreur:=er_protoPasDeLigneDeFin;exit;end;
NbLignes:=NombreDoccurrencesEntrePchar(#13,Texte,FinTexte);
{if strpos(finTexte,#13)<>nil then inc(NbLignes);}
repeat inc(finTexte) until finTexte^=']';inc(finTexte);
c:=finTexte^;finTexte^:=#0;
if strlen(texte)>tailleMaxTexteModele-1 then begin
	finTexte^:=c;codeErreur:=er_protoTexteTropLong;exit;
end;
strlcopy(texteModele,texte,tailleMaxTexteModele);
finTexte^:=c;{on remet texte en état}
delete(phrTitre,1,1);
delete(phrTitre,length(phrTitre)-1,1);
S:=PhraseDeNumero(phrDescriptionInterface)+#0;
if strPos(TexteModele,@S[1])=nil then begin
{il n'y a pas de partie Commentaire}
	codeErreur:=er_protoAbsenceInterface;exit;
end;
{on va travailler maintenant sur la copie}
{contrôle des #13#10}

{copie:=strnew(texteModele)
pol:=1;
while TexteModele[pol]<>#0 do begin
      if TexteModele[pol]=#13 then begin
         if TexteModele[pol+1]<>#10 then inserePchar(TexteModele,#10,pol+1);
         inc(pol);end
      else begin if TexteModele[pol]=#10 then inserePchar(TexteModele,#13,pol-1);
           inc(pol);end;
      inc(pol);
      end;
strdispose(copie);}
posDansTexte:=texteModele;
phraseModele:=isoleLigne(posDansTexte,codeErreur);{on saute le titre}
{création et initialisation de la figure}
new(figureDuModele);
with figureDuModele^,phraseModeleEclatee do begin
LargCadre:=491;HautCadre:=263;InitFigureSansBlocDessin(figureDuModele);
figureMere:=figureMereDuModele;
{lecture du texte de la figure du modèle}
dernierObjetAvecLigneDessin:=false;
codeErreur:=executeTexteFigure(figureDuModele,posDansTexte,1);{codeErreur donne le numéro ligne erronée relative}
dessinFixeParPrototype:=dernierObjetAvecLigneDessin;
dernierObjetAvecLigneDessin:=false;
if dessinFixeParPrototype then with OC[NbOC].GD do
	prototypeCouleurVariable:=(numRouge>0)or(numBleu>0)or(numVert>0) else
  prototypeCouleurVariable:=false;
if codeErreur<>0 then begin
	NumeroLigneErreur:=NumeroLigneTexte+CodeErreur-1;
	AvecMessage:=false;{les messages ont déjà été affichés par executeTexteFigure et
	CodeErreur correspond au numéro de ligne d'erreur...}
	exit;
end;
{analyse des objets donnés de la figure et du résultat (dernier objet)}
NbPseudosAntecedents:=0;i:=NbOCpreDef+1;
while (i<NbOC)and(OC[i].code in ensCmObjetsDonnes) do with OC[i] do begin {HS:=true;}
	inc(NbPseudosAntecedents);genreAntecedent[NbPseudosAntecedents]:=genre;
  if genre in [ge_suite,ge_fonction,ge_fonctionA2variables,ge_fonctionA3variables,
  ge_fonctionDeCdansC] then
  numCR[NbPseudosAntecedents]:=nuFonction
	else numCR[NbPseudosAntecedents]:=nuCR;
  inc(i);end;
for i:=NbOCpreDef+NbPseudosAntecedents+1 to NbOC do
	if OC[i].code in ensCmObjetsDonnes then begin codeErreur:=er_protoObjetsDonnesEnTete;exit;end;
if NbOC<NbOCpreDef+NbPseudosAntecedents+1 then begin codeErreur:=er_protoNeFabriqueRien;exit;end;
premierAconstruire:=NbOCpreDef+NbPseudosAntecedents+1;{à améliorer}
{recherche de variables muettes}
ProtoNbVariablesmuettes:=0;casVarMuComplexe:=false;
for i:=NbOCpreDef+NbPseudosAntecedents+1 to NbOC-1 do
  if OC[i].code in[cm_variablemuette,cm_variableComplexeMuette] then begin
    if ProtoNbVariablesmuettes=3 then begin codeErreur:=er_protoTropDeVariablesmuettes;exit;end;
    if casVarMuComplexe then begin codeErreur:=er_protoTropDeVariablesmuettes;exit;end;
    if (ProtoNbVariablesmuettes>0)and(OC[i].code=cm_variableComplexeMuette)
      then begin codeErreur:=er_protoTropDeVariablesmuettes;exit;end;
    if (ProtoNbVariablesmuettes=0)and(OC[i].code=cm_variableComplexeMuette)
      then casVarMuComplexe:=true;
    inc(ProtoNbVariablesmuettes);
    protoNumVarMu[ProtoNbVariablesmuettes]:=i;
    protoNumCR1VarMu[ProtoNbVariablesmuettes]:=OC[i].nuCR;
    end;
if (ProtoNbVariablesmuettes>1)and(OC[protoNumVarMu[1]].code=cm_variableComplexeMuette)
  then begin codeErreur:=er_protoTropDeVariablesmuettes;exit;end;
{recherche de l'objet créé}
with OC[NbOC] do begin
	if not(code in ensCmResultatPossibleModele) then begin
		nomconteste:=nomOCAvecVecEtCrochets(NbOC);
		codeErreur:=er_protoObjetPasDuBonCode;exit;
	end;
	genreResultat:=genre;codeResultat:=code;
	if genreResultat in [ge_suite,ge_fonction,ge_fonctionA2variables,
    ge_fonctionDeCdansC,ge_fonctionA3variables]
  	then numCRResultat:=nuFonction else numCRresultat:=nuCR;
	genreAntecedent[NbPseudosAntecedents+1]:=genre;
	case genreResultat of
		ge_uniteDeLongueur,ge_scalaire:noCRresultat:=1;
    ge_polygone:if codeResultat=cm_polygoneParSommets then noCRresultat:=0
    	else noCRresultat:=1;
		ge_point,ge_vecteur,ge_complexe,ge_courbe:begin noCRresultat:=2;
			if code in ensCmPointsLibresSurLigne then noCRresultat:=4;
			end;
		ge_cercle:noCRresultat:=3;
		ge_droite,ge_demiplan,ge_rectangle,ge_cadre,ge_demiDroite,ge_segment:noCRresultat:=4;
		ge_arc:noCRresultat:=9;
		ge_transformation:noCRresultat:=6;
		ge_repere:noCRresultat:=12;
    ge_fonction,ge_suite,ge_fonctionA2variables,ge_fonctionA3variables,
      ge_fonctionDeCdansC:noCRresultat:=0;
	end;
	resultatLibre:=libre;
end;
ensDonnesAreperer:=ensDonnesReperes;
{corrections pour une fonction définie par prototype avec variables muettes}
if protoNbVariablesMuettes>0 then begin noCRresultat:=0;
  case protoNbVariablesMuettes of
  	1:if casVarMuComplexe then
      begin codeResultat:=cm_fonctionDeCdansCParPrototype;genreResultat:=ge_fonctionDeCdansC;end
      else begin codeResultat:=cm_fonction1variableParPrototype;genreResultat:=ge_fonction;end;
    2:begin codeResultat:=cm_fonction2variablesParPrototype;genreResultat:=ge_fonctionA2variables;end;
    3:begin codeResultat:=cm_fonction3variablesParPrototype;genreResultat:=ge_fonctionA3variables;end;
    end;
	{calcul de ProtoEnsAreconstruirePourFonction: il s'agit des objets à reconstruire à l'appel
    de la fonction pour un calcul d'image, et non à la construction de la fonction
    par exemple, des objets dépendants des paramètres mais non des variables muettes seront
    reconstruits à la construction de la fonction mais non  à l'appel de la fonction
    Les variables muettes elles-même ne font pas partie de cet ensemble}
 	ensDes:=[];
  for i:=1 to protoNbVariablesMuettes do include(ensDes,ProtonumVarMu[i]);
	ProtoEnsAreconstruirePourFonction:=[NbOC];
	for i:=NbOC downto premierAconstruire do if i in ProtoEnsAreconstruirePourFonction then begin
		ensembleAntecedents(figureDuModele,i,ensAnte);
    ProtoEnsAreconstruirePourFonction:=ProtoEnsAreconstruirePourFonction+ensAnte;end;
	for i:=premierAconstruire to NbOC do begin ensembleAntecedents(figureDuModele,i,ensAnte);
		if ensDes*ensAnte<>[] then include(ensDes,i);end;
  {ensDes est l'ensemble des descendants des variables muettes}
  for i:=1 to protoNbVariablesMuettes do exclude(ProtoEnsAreconstruirePourFonction,ProtonumVarMu[i]);
  protoEnsPourHS:=ProtoEnsAreconstruirePourFonction;{tous les antécédents de l'image réel final
  	desquels on vient de retirer les variables muettes elles-même}
	ProtoEnsAreconstruirePourFonction:=ProtoEnsAreconstruirePourFonction*ensDes;{on ne retient
  	que ceux qui dépendent des variables muettes}
  protoEnsPourHS:=protoEnSPourHS-ProtoEnsAreconstruirePourFonction;{on retire ceux qui dépendent
   des variables muettes}
  protoPremierAcalculerPourImage:=premierAconstruire;
  while (protoPremierAcalculerPourImage<=NbOC)
  	and not(protoPremierAcalculerPourImage in ProtoEnsAreconstruirePourFonction) do
    inc(protoPremierAcalculerPourImage);
	end;{if protoNbVariablesMuettes>0}
{recherche de la phrase modèle}
if commentaire=nil then begin
	codeErreur:=er_protoAbsenceInterface;exit;
end;
posdansTexte:=commentaire;
S:=PhraseDeNumero(phrDescriptionInterface)+#0;
NumeroLigneErreur:=NumeroLigneTexte+NombreDoccurrencesEntrePchar(#13,Texte,strPos(Texte,@S[1]));
phraseModele:=isoleLigne(posDansTexte,codeerreur);
if phraseModele='' then begin	CodeErreur:=er_protoPhraseModeleAbsente;exit;end;
phraseModeleDorigine:=phraseModele;
inc(NumeroLigneErreur);
{analyse de la phrase modèle en remplaçant les nomDeLobjet par #1,...}
ensNumDonnesResultat:=[NbOCpreDef+1..NbOCpreDef+NbPseudosAntecedents,NbOC];
{retirer NbOC si le prototype est lui-même considéré comme la fonction}
if protoNbVariablesMuettes>0 then exclude(ensNumDonnesResultat,NbOC);
{on recherche d'abord les 'vec(u)'}
while pos('VEC(',majuscule(phraseModele))<>0 do begin
	po:=pos('VEC(',majuscule(phraseModele));
	i:=po;repeat inc(i) until (phraseModele[i]=')')or(i>length(phraseModele));
	if i>length(phraseModele) then begin codeErreur:=er_protoErreurDansVec;exit;end;
	bout:=copy(phraseModele,po,i-po+1);
	num:=numOCSelonNomAvecVec(bout);
	if not (num in ensNumDonnesResultat) then begin
		codeErreur:=er_protoNomInconnu;nomConteste:=bout;exit;
	end;
	delete(phraseModele,po+1,length(bout)-1);
	if num<NbOC then phraseModele[po]:=char(num-NbOCpreDef)
	else phraseModele[po]:=char(NbPseudosAntecedents+1);
	end;
{on recherche ensuite les autres}
po:=1;
while (po<=length(phraseModele)) do begin
	while (po<=length(phraseModele))and not (phraseModele[po] in ensLettres) do inc(po);
	if po>length(phraseModele) then break;
	po2:=po+1;
	while (po2<=length(phraseModele))and(phraseModele[po2] in EnsLettresPrimeChiffresLettresAccentuees)
		do inc(po2);
	bout:=copy(phraseModele,po,po2-po);
	num:=numOCSelonNomAvecVec(bout);
  {cas du prototype définissant lui-même la fonction: le premier mot est le nom de la fonction}
  if (po=1)and(protoNbVariablesMuettes>0) then begin
    delete(phraseModele,po+1,length(bout)-1);
		phraseModele[po]:=char(NbPseudosAntecedents+1);
		inc(po);continue;end
  {fin de ce cas particulier}
	else if  num in ensNumDonnesResultat then begin
		delete(phraseModele,po+1,length(bout)-1);
			if num<NbOC then phraseModele[po]:=char(num-NbOCpreDef)
			else phraseModele[po]:=char(NbPseudosAntecedents+1);
			inc(po);continue;end;
	controleListePoints(figureDuModele,bout,1,NbPt,nuPt,codeErreur);
  if codeErreur<er_lim then codeErreur:=0;
	if codeErreur>0 then begin po:=po2;codeErreur:=0;continue;end;
	bout2:='';
	for i:=1 to NbPt do begin num:=nuPt[i];
		if not(num in ensNumDonnesResultat)	then begin
			codeErreur:=er_lim;{ce n'est pas vraiment une erreur}break;
		end;{il y avait ici er_lim-maintenant il faut sûrement faire exit
			 si on veut qu'elle soit prise en compte}
		if num<NbOC then bout2:=bout2+char(num-NbOCpreDef)
		else bout2:=bout2+char(NbPseudosAntecedents+1);
	end;
	if codeErreur<>0 then begin codeErreur:=0;po:=po2;continue;end;
	delete(phrasemodele,po,length(bout));
	insert(bout2,phraseModele,po);
	inc(po,length(bout2));
end;
if phrasemodele[1]<>char(NbPseudosAntecedents+1) then begin
	codeErreur:=er_protoPasDeNomEnTetePhraseModele;exit;
end;
{calcul de la chaine repartition}
repartition:=phraseModele[1];i:=1;precedentDieze:=true;
while i<length(phraseModele) do begin inc(i);c:=phraseModele[i];
	if c=' ' then continue;
	if c in [#1..#9] then begin
		if not precedentDieze then begin repartition:=repartition+';'+c;
			precedentDieze:=true;end
		else if length(repartition)=1 then begin
			codeErreur:=er_protoPasDeNomEnTetePhraseModele;exit;end
		else begin if (genreAntecedent[byte(c)]<>ge_point)or
				 (genreAntecedent[byte(repartition[length(repartition)])]<>ge_point)
				then begin codeErreur:=er_protoDeuxNomsCollesIncompatibles;exit;end;
			repartition:=repartition+c;end;
	end else precedentDieze:=false;
end;
{on contrôle que tous les objets donnés sont dans la phrase modèle}
for i:=1 to NbPseudosAntecedents do if pos(char(i),repartition)=0 then begin
	codeErreur:=er_protoManqueObjetsDonnesDansPhraseModele;exit;end;
{on remplace #1,#2,... par le caractère #1}
for i:=1 to length(phraseModele) do
	if phraseModele[i] in [#2..#9] then phraseModele[i]:=#1;
while pos(#1#1,phraseModele)<>0 do begin po:=pos(#1#1,phraseModele);
	delete(phrasemodele,po,1);end;
{on remplace les caractères #1 successivement par '#1', '#2', ...}
i:=0;
while pos(#1,phraseModele)<>0 do begin po:=pos(#1,phraseModele);
	phraseModele[po]:='#';inc(i);inc(po);
	insert(chaine(i),phraseModele,po);
	end;
{on éclate la phrase en prévision des lectures ultérieures}
textePartieFixe:=phraseModele;
eclatePhrase(@phraseModeleEclatee);
{lecture des phrases d'invite}
for i:=1 to NbPseudosAntecedents +1 do begin phrInvite[i]:=isoleLigne(posdansTexte,codeErreur);
  if (phrInvite[i]='')or(pos('Fin de [',phrInvite[i])>0) then begin
  	codeErreur:=er_protoInviteManquante;exit;end;
  end;
if isoleLigne(posDansTexte,codeErreur)='' then texteAide:=nil
else begin texteAide:=posDansTexte;
	repeat dec(texteAide) until (texteAide^=#13)or(texteAide^=#10);
	while texteAide^ in [#13,#10] do inc(texteAide);end;
posDansTexte:=strRScan(TexteAide,#13);
if posDansTexte<>nil then PosDansTexte^:=#0 else begin posDansTexte:=strRScan(TexteAide,#10);
    if posDansTexte<>nil then PosDansTexte^:=#0 else TexteAide:=nil;end;
{les 3 lignes précédentes pour supprimer Fin De [... du texte de l'aide}
texte:=finTexte;{on actualise l'avancement du pChar du texte de la figure}
NumeroLigneTexte:=NumeroLigneTexte+NbLignes;
modeleEnConstruction:=false;
end;end;
{-----------------------------------------------------------------}
procedure Tmodele.completeTexteFigure(fig:PfigureGeoplan;texteFigure:Pchar);
var i:byte;bout:string;
  procedure aj(phrase:string);
	begin phrase:=phrase+#0;strcat(texteFigure,@phrase[1]);end;
  procedure ajLN(phrase:string);	begin aj(phrase+#13#10);end;
  procedure ajPhrRemplie(numero:word;donnees:string);
	begin ajLN(phraseRemplie(numero,donnees,0));end;
begin {strcat(texteFigure,texteModele);strcat(texteFigure,#13#10#13#10);exit;{}
ajPhrRemplie(phrDebutDe,'['+copy(phrTitre,1,length(phrTitre)-1)+']');
{phraseTitre se termine par un #0 génant ici}
with figureDumodele^ do begin
  for i:=premOC to NbOC do begin if i in ensLibresParametresDansPrototype then
  	begin aj(ligneCreationSansSaut(figureDuModele,i));
    	ajLN(ligneValeurLibre(figureDuModele,i));end
    else ajLN(ligneCreationSansSaut(figureDuModele,i));
    end;
  if dessinFixeParPrototype then begin bout:=ligneDessin(figureDuModele,NbOC);
  	bout:=copy(bout,3,length(bout)-2);{pour enlever un saut de ligne superflu}
    ajLN(bout);end;
  if figurePrototypeInterditAuMenu then
  	ajLN(phraseDeNumero(phrPrototypePriveDeMenu));
  if paragrapheAexecutionDifferee<>nil then {commentaires précédés de %}
    StrCat(TexteFigure,paragrapheAexecutionDifferee);
	end;
ajLN(phraseDeNumero(phrDescriptionInterface));
ajLn(phraseModeleDorigine);
for i:=1 to NbPseudosAntecedents do ajLN(phrInvite[i]);
aj(phrInvite[NbPseudosAntecedents+1]);
if texteAide<>nil then begin aj(#13#10);StrCat(TexteFigure,texteAide);end;
ajPhrRemplie(phrFinDe,'['+copy(phrTitre,1,length(phrTitre)-1)+']');
end;
{-----------------------------------------------------------------}

{********  METHODES DE TBlocModeles ********}
{-----------------------------------------------------------------}
procedure TblocModeles.disposeModele(numero:byte);
begin if modele[numero]=nil then exit;
with modele[numero]^ do if figureDuModele<>nil then detruitFigure(figureDuModele);
dispose(modele[numero]);modele[numero]:=nil;end;
{-----------------------------------------------------------------}
function TblocModeles.installeModeleParTexte(figureDemandeuse:PfigureGeoplan;
	var texte:Pchar;var NumeroLigne:integer):byte;
var numodele:byte;codeErreur:word;ligneErreur:integer;
		AvecMessage:boolean;
	procedure libereMemoire;{en cas d'échec et avant exit}
	begin if AvecMessage then afficheMessageErreurN(figureDemandeuse^.fenetre,codeErreur);
	disposeModele(numodele);end;
begin installeModeleParTexte:=0;
{recherche d'un numéro libre pour installer le nouveau modèle}
numodele:=0;repeat inc(numodele) until (numodele>NbModelesMax)or(modele[numodele]=nil);
if numodele>NbModelesMax then begin
	afficheMessageErreurN(figureDemandeuse^.fenetre,er_structureSaturee);exit;end;
new(modele[numodele]);
with modele[numodele]^ do begin figureMereDuModele:=figureDemandeuse;
autoInstalle(texte,codeErreur,ligneErreur,NumeroLigne,AvecMessage);
if codeErreur<>0 then begin libereMemoire;NumeroLigne:=LigneErreur;exit;end;
installeModeleParTexte:=numodele;
end;end;
{-----------------------------------------------------------------}
procedure disposeBlocModeles(fig:PfigureGeoplan);
var i:byte;
begin with fig^ do begin if blocModeles=nil then exit;
with PblocModeles(blocModeles)^ do begin
for i:=1 to NbModelesMax do if modele[i]<>nil then disposeModele(i);
end;
dispose(PblocModeles(blocModeles));blocModeles:=nil;end;end;
{-----------------------------------------------------------------}
procedure newBlocModeles(fig:PfigureGeoplan);
var i:byte;
begin with fig^ do begin if blocModeles<>nil then disposeBlocModeles(fig);
blocModeles:=new(PblocModeles);with PblocModeles(blocModeles)^ do begin
for i:=1 to NbModelesMax do modele[i]:=nil;
end;end;end;
{-----------------------------------------------------------------}
function phraseTrouveeDansModele(fig:Pfiguregeoplan;ligneEpluchee:Pligneepluchee):boolean;
var i,j,numodele:byte;bout:string;bool:boolean;
begin with fig^ do begin if figureMere^.blocModeles=nil then begin phraseTrouveeDansModele:=false;
	exit;end;
with PblocModeles(figureMere^.blocModeles)^,ligneEpluchee^ do begin
for numodele:=1 to NbModelesMax do if modele[numodele]<>nil then with modele[numodele]^ do
if not modeleEnConstruction and phraseEclateePossible(@phraseModeleEclatee) then begin
	phraseTrouveeDansModele:=true;
	regroupeDonnees;
	NbDonnees:=NbPseudosAntecedents+1;
	for i:=1 to 9 do donneesEnOrdre[i]:='';
	for i:=1 to length(repartition) do if repartition[i] in [#1..#9] then begin
		j:=byte(repartition[i]);
		if (i=length(repartition))or(repartition[i+1]=';') then
			bout:=isoleDonnee(donneesRegroupees) else bout:=isolPt(donneesRegroupees);
		if (bout='')or((donneesEnOrdre[j]<>'')and(donneesEnOrdre[j]<>bout)) then begin
		codeErreurLigne:=er_syntaxeIncorrecte{données contradictoires};exit;end;
		donneesEnOrdre[j]:=bout;
		end;
	regroupeDonnees;
	codeDeloption:=codeResultat+256*numodele;
	bool:=CreeObjetParTexte
	(fig,donneesRegroupees,niveauControleLigne,codeDeLoption,nomObj,objHS,objRedef);
	if not bool then codeErreurLigne:=er_syntaxeIncorrecte;{er_creationImpossible}
	if AredessinerLigne and bool then redessineBrutal(fig);
	exit;end;
phraseTrouveeDansModele:=false;
end;end;end;
{-----------------------------------------------------------------}
procedure rechercheAutresObjetsAemporter(fig:PfigureGeoplan;numResultant:byte;
	var ensDonnes,ensAsc:byteSet;var objetDonneInutilise:byte);
{EnsAsc contient les antécédents directs ou indirects de numResultant
en bloquant la remontée lorsque l'on a affaire à de futurs objets donnes
On en retire ensuite les objets donnes et les objets prédéfinis}
var ensAnte:byteSet;i:byte;
begin ensAsc:=[numResultant];
for i:=numResultant downto premOC do if (i in ensAsc)and not(i in ensDonnes) then
	begin ensembleAntecedents(fig,i,ensAnte);ensAsc:=ensAsc+ensAnte;end;
for i:=premOC to numResultant-1 do if (i in ensDonnes)and not(i in ensAsc)
 then begin objetDonneInutilise:=i;exit;end;
ensAsc:=ensAsc-ensDonnes-[1..NbOCpreDef];
objetDonneInutilise:=0;end;
{----------------------------------------------------------------}
function creePrototypeDapresDialogue(fig:PfigureGeoplan):boolean;
type PvarLoc=^TvarLoc;
	TvarLoc=record
		numodele:byte;
		nouveau:boolean;
		codeerreur:word;
		ensembleObjetsdonnes,ensAutresAnte:byteSet;
		listeObjetsDonnes:array250byte;
		numResultant:byte;
		objetDonneInutilise:byte;
		texte:array[0..tailleMaxTexteModele] of char;
		donnees:string;
		Ptexte:Pchar;
		ligneErreur:integer;
		numeroligne:integer;
		AvecMessage:boolean;
	end;
var varLoc:PvarLoc;i:byte;

	procedure abandon;
	begin with fig^,varLoc^ do begin
		afficheMessageErreurN(fenetre,codeErreur);
		if numodele<>0 then with PblocModeles(blocModeles)^ do
			disposeModele(numodele);
		if nouveau then disposeBlocModeles(fig);
		dispose(varLoc);
	creePrototypeDapresDialogue:=false;end;end;

	procedure aj(phrase:string);
	begin with varLoc^ do begin phrase:=phrase+#0;strcat(texte,@phrase[1]);end;end;
	procedure ajPhrN(numero:word); begin aj(#13#10+phraseDeNumero(numero));end;
	procedure ajPhrNSansSaut(numero:word); begin aj(phraseDeNumero(numero));end;
	procedure ajPhrRemplie(numero:word);
	begin with varLoc^ do begin aj(phraseRemplie(numero,donnees,0));donnees:='';end;end;

begin new(varLoc);with fig^,LeDialogue^,varLoc^ do begin numodele:=0;
nouveau:=blocModeles=nil;if nouveau then newBlocModeles(fig);
with PblocModeles(blocModeles)^ do begin
numodele:=0;repeat inc(numodele) until (numodele>NbModelesMax)or(modele[numodele]=nil);
if numodele>NbModelesMax then begin numodele:=0;codeerreur:=er_structureSaturee;
	abandon;exit;end;
new(modele[numodele]);with modele[numodele]^ do begin figureDuModele:=nil;
figureMereDuModele:=fig;
{contrôle du titre}
ligneErronee:=1;codeErreur:=0;
retireBlancsEnBoutsMot(Ldlg[1].reponse);
retireCaracteresMot(Ldlg[1].reponse,[#9]);
if length(Ldlg[1].reponse)=0 then begin codeErreur:=er_donneeManquante;
	abandon;exit;end;
if (pos(']',Ldlg[1].reponse)>0)or(pos('[',Ldlg[1].reponse)>0)
	or(pos('%',Ldlg[1].reponse)>0) then begin codeErreur:=er_protoTitreIncorrect;
	abandon;exit;end;
{contrôle des antécédents}
ligneErronee:=2;
retireBlancsEnBoutsMot(Ldlg[2].reponse);
if Ldlg[2].reponse='' then NbPseudosAntecedents:=0
else begin controleListe
	(fig,Ldlg[2].reponse,4,listeObjetsdonnes,NbPseudosAntecedents,codeErreur);
	if codeErreur>er_lim then begin abandon;exit;end;
	end;
for i:=1 to NbPseudosantecedents do with OC[listeObjetsDonnes[i]] do
	if (listeObjetsDonnes[i]<premOC)or not(code in ensCmdonnesPossibles) then
	begin nomConteste:=nomOCAvecVec(listeObjetsDonnes[i]);
  codeErreur:=er_protoAntecedentMauvaisGenre;abandon;exit;end;
ensembleObjetsDonnes:=[];
for i:=1 to NbpseudosAntecedents do include(ensembleObjetsDonnes,listeObjetsDonnes[i]);
{contrôle de l'objet résultant}
ligneErronee:=3;
retireBlancsEnBoutsMot(Ldlg[3].reponse);
controleObjetExistantSansGenre(fig,Ldlg[3].reponse,4,numResultant,codeErreur);
if codeErreur>er_lim then begin abandon;exit;end;
if numResultant in ensembleObjetsDonnes then begin
		codeErreur:=er_protoObjetResultatDonne;abandon;exit;end;
with OC[numResultant] do if not(code in ensCmResultatPossibleModele) then begin
		codeErreur:=er_protoObjetPasDuBonCode;abandon;exit;end;
{contrôle de cohérence}
rechercheAutresObjetsAemporter(fig,numResultant,ensembleObjetsDonnes,
	ensAutresAnte,objetDonneInutilise);
if objetDonneInutilise<>0 then begin nomConteste:=nomOCAvecVec(objetDonneInutilise);
	nomConteste2:=nomOCavecVec(numResultant);codeErreur:=er_protoObjetDonneInutilise;
	abandon;exit;end;
{contrôle du fait qu'un autre proto n'est pas intermédiaire}
{for i:=premOC to numResultant do if i in ensAutresAnte then if OC[i].nuModele<>0 then begin
	codeErreur:=er_protoUtiliseProto;abandon;exit;end;
{contrôle de la phrase modèle fait plus tard}
ligneErronee:=4;
{fabrication du texte}
strPcopy(texte,'');
donnees:='['+Ldlg[1].reponse+']';ajPhrRemplie(phrDebutDe);
for i:=1 to NbPseudosAntecedents do begin
	donnees:=nomOCavecVec(listeObjetsDonnes[i]);
	case OC[listeObjetsDonnes[i]].genre of
		ge_point:ajPhrRemplie(PhrRapPointDonne);
		ge_droite:ajPhrRemplie(PhrRapDroiteDonnee);
    ge_demiDroite:ajPhrRemplie(PhrRapDemiDroiteDonnee);
    ge_segment:ajPhrRemplie(PhrRapSegmentDonne);
		ge_scalaire:ajPhrRemplie(PhrRapReelDonne);
    ge_complexe:ajPhrRemplie(PhrRapComplexeDonne);
		ge_vecteur:ajPhrRemplie(PhrRapVecteurDonne);
		ge_cercle:ajPhrRemplie(PhrRapCercleDonne);
    ge_arc:ajPhrRemplie(PhrRapArcDonne);
		ge_repere:ajPhrRemplie(PhrRapRepereDonne);
		ge_uniteDeLongueur:ajPhrRemplie(PhrRapUniteDeLongueurDonnee);
		ge_transformation:ajPhrRemplie(PhrRapTransformationDonnee);
    ge_fonction:ajPhrRemplie(PhrRapFonctionDonnee);
    ge_fonctionA2variables:ajPhrRemplie(PhrRapFonction2variablesDonnee);
    ge_fonctionA3variables:ajPhrRemplie(PhrRapFonction3variablesDonnee);
    ge_suite:ajPhrRemplie(PhrRapSuiteDonnee);
    ge_fonctionDeCdansC:ajPhrRemplie(PhrRapFonctionDeCdansCDonnee);
		end;
	end;
for i:=premOC to numResultant do if i in ensAutresAnte then begin
	aj(ligneCreation(fig,i));end;
ajPhrN(phrDescriptionInterface);
aj(#13#10+Ldlg[4].reponse);
for i:=1 to NbPseudosAntecedents do with OC[listeObjetsDonnes[i]] do
	aj(#13#10+phraseDeNumero(phrInviteDefaut)
		+' '+chaine(i)+' ('+phraseDeNumero(numeroMotGenre(genre))+'):');
aj(#13#10+phraseDeNumero(phrInviteResultatDefaut)
		+' ('+phraseDeNumero(numeroMotGenre(OC[numResultant].genre))+'):');
ajPhrN(phrAideDefaut);
donnees:='['+Ldlg[1].reponse+']';ajPhrRemplie(phrFinDe);
Ptexte:=texte;
{fabrication du prototype}
ligneErreur:=1;numeroLigne:=1;
autoInstalle(Ptexte,codeErreur,ligneErreur,numeroLigne,avecMessage);
if codeErreur>er_lim then begin abandon;exit;end;
dispose(varLoc);creePrototypeDapresDialogue:=true;
ActualiseMenuFigure(fig);
end;end;end;end;
{-----------------------------------------------------------------}
begin end.