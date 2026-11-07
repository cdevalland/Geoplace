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
unit GPcreObj; {06-04-2004}
interface
uses Windows,SysUtils,Printers,GCconst,GPconst,
	baseType,baseProc,GPatome,GPensCm,GPnumero,GPtype,GPbasCal,GPmodele,
	GPconstr,GPpreDes,GPdesFig,GPctExpr,GPctrl,GpAnobj,GPpremob,GPtexfig,
  GPfonction,fenexpr,messages;

var frigoProvisoire:PfigureGeoplan;
    signalerProblemes:boolean;

procedure detruitFrigo;
procedure frigoFigure(fig:PfigureGeoplan);
procedure dupliqueFigurePourFonctionDefinieParPrototype(source:PfigureGeoplan;var dest:PfigureGeoplan);
procedure recupereFrigoLocal(fig:PfigureGeoplan);
function traiteDialogue(fig:PfigureGeoplan):boolean; export;
function renommeGP(fig:pFigureGeoplan;niveaucontrole:byte;donnees:string):word; export;
procedure limiteAcadreGP(fig:pFigureGeoplan;donnees:string); export;
function CreeObjetParTexte(fig:PfigureGeoplan;donneesDialogue:string;
	niveauControleVoulu:byte;codeDeloption:word;var nomObj:chaine10;
	var objHS,objRedef:boolean):boolean;
procedure modifieParametresPilotage(fig:PfigureGeoplan;
	blocDonnees:PblocAnalyse);
procedure AffecteVariableNumeriqueParTexte(fig:PfigureGeoplan;nomLibre:chaine10;
	chaineValeur:mot;niveauControle:byte;Aredessiner:boolean;var codeErreur:word);
procedure AffectePointSurPointParTexte(fig:PfigureGeoplan;nomLibre,nomCible:chaine10;
	niveauControle:byte;Aredessiner:boolean;var codeErreur:word);
procedure AffectePointParCoordonneesParTexte(fig:PfigureGeoplan;nomLibre,nomRep:chaine10;
	chAbsi,chOrdo:mot;niveauControle:byte;Aredessiner:boolean;var codeErreur:word);
procedure InitObjetNonRVB(fig:PfigureGeoplan;col:byte;var obj:TobjetConstruit);
{-----------------------------------------------------------------}
implementation

uses GPfrigo,GPclose;

var GDfourni,booleensGroupesFourni:word;{pour objetsCrees par programmeur}
		nuCdrFourni,numesp:byte;
		premierPoint:boolean;{pour les intersections doubles}
		pointsLiesParDefaut:boolean;{pour changer d'avis facilement}

procedure signaleProbleme(fenetre:Hwnd;var codeErreur:word;nomObj:mot;creationHSPossible:boolean);
var titre,texte:string;po:byte;stockFocus:Hwnd;
begin if not signalerProblemes then exit;
	if codeErreur=0 then exit;
	if codeErreur>er_lim then begin
		if codeErreur<>er_creationAbandonnee then afficheMessageErreurN(fenetre,codeErreur);
		exit;
	end;
	titre:=phraseDeNumero(er_creationInvalide);po:=pos('#1',titre);
	if po>0 then begin delete(titre,po,2);insert(nomObj,titre,po);end;
	stockFocus:=getFocus;
	if creationHSPossible then begin
		texte:=phraseDeNumero(codeErreur)+#13#10#13#10
			+phraseDeNumero(phrQuestionAcreerQuandMeme)+#0;
		titre:=titre+#0;messageBoxAppele:=true;
		if messageBox(0,@texte[1],@titre[1],mb_taskModal or mb_yesNo)=id_yes then
			codeErreur:=0 else codeErreur:=er_creationAbandonnee;
      messageBoxAppele:=false;
	end else begin
    texte:=titre+#13#10#13#10+phraseDeNumero(codeErreur);
		titre:=phrasedeNumero(er_OptionImpossibleDeCreer);
		infoIcon(texte,titre,mb_IconStop);codeErreur:=er_creationAbandonnee;
	end;
	setFocus(stockFocus);
end;
{-----------------------------------------------------------------}
procedure installeElementsExternes(fig:PfigureGeoplan;BlocDonnees:PblocAnalyse);
var i,k:byte;j:word;
begin with fig^ do with blocDonnees^ do with obj do begin
if noCR>0 then begin nuCR:=NbCR+1;
	if NbCR+NoCR>NbCRMax then begin codeErreur:=er_structureSaturee;exit;end;
	inc(NbCR,noCR);for i:=1 to noCR do CR[nuCR+i-1]:=coef[i];end;
if noAN>0 then begin nuAN:=NbAN+1;
	if NbAN+noAN>NbANMax then begin codeErreur:=er_structureSaturee;exit;end;
	inc(NbAN,noAN);for i:=1 to noAN do AN[nuAN+i-1]:=ante[i];end;
if codeOption=cm_affichageTexte then frigoAlias:=texteAffichage;
if codeOption in ensCmLignesDefiniesParDeuxPoints then frigoAlias:='' else
if frigoAlias='' then frigoAlias:=texteObj else frigoAlias:=texteObj+' '+frigoAlias;
noTX:=length(frigoAlias);
if noTX>0 then begin nuTX:=NbTX+1;
	{if NbTX+noTX>NbTXMax then begin codeErreur:=er_structureSaturee;exit;end;}
  TX:=TX+frigoAlias;
	{inc(NbTX,noTX);for i:=1 to noTX do TX[nuTX+i-1]:=frigoAlias[i];}end;
if genre in [ge_suite,ge_fonction,ge_fonctionA2variables,ge_fonctionA3variables,
  ge_fonctionDeCdansC] then begin
	nuFonction:=ajouteObjetFonction(fig,code);
	if nuFonction=0 then begin codeErreur:=er_structureSaturee;exit;end;
  if code=cm_fonctionDefinieParValeurs then with PblocFonction(blocFonctions)^,
  	PobjetFonctionDefinieParValeurs(objetFonction[nuFonction])^
    do avecInterpolation:=not sansInterpolation;
  end;
if noPC>0 then begin nuPC:=NbPC+1;
	if NbPC+noPC>NbPCMax then begin codeErreur:=er_structureSaturee;exit;end;
	inc(NbPC,noPC);end;
if noEX>0 then begin nuEX:=NbEX+1;
	if NbEX+noEX>NbEXMax then begin codeErreur:=er_structureSaturee;end;
	inc(NbEX,noEX);
	for i:=1 to NoEX do with EX[nuEX+i-1] do with expr[i] do begin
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
		end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure controleAnteIm(var ligneErreur:byte;var codeErreur:word;
	var anteIm:mot);
{reçoit par exemple ABC;A1B1C1 et renvoie A;A1,B;B1,C;C1, }
var ante,Im:mot;i:byte;bou1,bou2:chaine10;
begin i:=pos(';',anteIm);ante:=copy(anteIm,1,i-1);
Im:=copy(anteIm,i+1,length(anteIm)-i);
retireCaracteresMot(ante,[' ',',']);retireCaracteresMot(Im,[' ',',']);
anteIm:='';
while (codeErreur<er_lim)and((ante>'')or(Im>'')) do begin
	bou1:=isolPtMot(ante);bou2:=isolPtMot(Im);
	if bou1='' then begin codeErreur:=er_listesIncompatibles;ligneErreur:=1;exit;end;
	if bou2='' then begin codeErreur:=er_listesIncompatibles;ligneErreur:=2;exit;end;
	anteIm:=anteIm+bou1+';'+bou2+',';end;
end;
{-----------------------------------------------------------------}
procedure controleLieuxCommandes
	(fig:PfigureGeoplan;numObj:byte;var codeErreur:word);
var j,nb1:byte;ensAnte,ensListe:byteSet;i:word;
		ch:string;k:byte;
begin with fig^ do begin if codeErreur>er_lim then exit;
for j:=premOC to NbOC do with OC[j] do case code of
	cm_CourbeLieu:if (nuModele=0)and(AN2(j)=numObj)and not OC[numObj].pilotePossible
		then begin nomconteste:=nomOC(numObj);
		codeErreur:=er_incompatibleAvecUnLieu;exit;end;
	cm_ComAleatoire,cm_comPosition:begin ensembleAntecedents(fig,j,ensAnte);
		if (numObj in ensAnte)and not OC[numObj].libre then begin
			nomconteste:=nomOC(numObj);
			codeErreur:=er_doitResterLibrePourCommande;exit;end;end;
	cm_comAffectation:begin ensAnte:=[];
		for i:=nuAN to nuAN-1+(noAN+noEX)div 2 do include(ensAnte,AN[i]);
		if (numObj in ensAnte)and not OC[numObj].libre then begin
			nomconteste:=nomOC(numObj);
			codeErreur:=er_doitResterLibrePourCommande;exit;end;end;
	cm_comSelection:if (numObj=AN1(j))and not OC[numObj].libre then
		begin nomconteste:=nomOC(numObj);
		codeErreur:=er_doitResterLibrePourCommande;exit;end;
	{cm_comRepetition:begin ensembleAntecedents(fig,j,ensAnte);
  		if (numObj in ensAnte)and not OC[numObj].libre then begin  ??????????
			nomconteste:=nomOC(numObj);nomConteste2:=nomOC(j);
			codeErreur:=er_RedefinitionIncompatibleAvecUneCommande;exit;end;end;}
	cm_comCreationIterative:begin nb1:=(noAN-nuPC)div 2;ensListe:=[];
		for i:=nuAN to nuAN-1+nuPC+nb1 do include(ensListe,AN[i]);{L1+L2}
		for i:=nuAN to nuAN-1+nuPC do begin {on balaye L1}
			ensembleAntecedents(fig,AN[i],ensAnte);
			if ensAnte*ensListe=[] then begin	nomConteste2:=nomOC(j);
				nomconteste:=nomOCAvecVec(numObj);
				codeErreur:=er_redefinitionIncompatibleAvecUneCommande;exit;end;
			end;
		ensListe:=[];
		for i:=nuAN to nuAN-1+nuPC do begin ensembleAntecedents(fig,AN[i],ensAnte);
			ensListe:=ensListe+ensAnte;end;{ensemble des antécédents de L1}
		for i:=nuAN+nuPC to nuAN-1+nuPC+nb1 do if not(AN[i] in ensListe) then
			begin nomConteste:=nomOC(j);
				codeErreur:=er_redefinitionIncompatibleAvecUneCommande;exit;end;
		end;
end;end;end;
{-----------------------------------------------------------------}
procedure controleDroiteGraduee
	(fig:PfigureGeoplan;numObj,codObj:byte;var codeErreur:word);
var j,i:byte;
begin with fig^ do for j:=numObj+1 to NbOC do with OC[j] do
	if numodele<>0 then with PblocModeles(figureMere^.blocModeles)^,modele[numodele]^
  	do if ensDonnesAreperer<>[] then {il faut vérifier que le prototype
  	ne nécessite pas que l'objet numObj soit une droite graduee}
    for i:=1 to NbPseudosAntecedents do if (genreAntecedent[i]=ge_droite)
     and((NbOCpredef+i)in ensDonnesAreperer)and(AN[nuAN+numRel[i]-1]=numObj) then begin
           nomConteste:=nomOC(numObj);nomConteste2:=nomOC(j);
           codeerreur:=er_droiteDoitResterGraduee;exit;end
  else case code of
		cm_pointRepereSurDroite,cm_pointAabscisseEntiere:if AN1(j)=numObj
			then begin nomConteste:=nomOC(numObj);nomConteste2:=nomOC(j);
			codeerreur:=er_droiteDoitResterGraduee;exit;end;
		cm_calAbscissePointSurDroite:if AN2(j)=numObj then begin
			nomConteste:=nomOC(numObj);nomConteste2:=nomOC(j);
			codeerreur:=er_droiteDoitResterGraduee;exit;end;
end;end;
{-----------------------------------------------------------------}
procedure installeStyleDemiPlan(fig:PfigureGeoplan;var GDL:TgroupeDessin);
var ensStyle:byteSet;i,style:byte;
begin with fig^ do begin ensStyle:=[sty_hHorizontal..sty_croiseDiagonal];
for i:=1 to NbOC do with OC[i],GD do
	case (donneesGroupees and $00F0) div $10 of
	1:exclude(ensStyle,sty_hDiagonal); {/}
	2:exclude(ensStyle,sty_croise);    {+}
	3:exclude(ensStyle,sty_croiseDiagonal); {x}
	4:exclude(ensStyle,sty_hDiagonalInverse); {\}
	5:exclude(ensStyle,sty_hHorizontal);{-}
	6:exclude(ensStyle,sty_hVertical);  {|}
	end;
if ensStyle=[] then style:=sty_hHorizontal else begin
	style:=sty_hHorizontal-1;repeat inc(style) until style in ensStyle;end;
GDL.recoitStyle(style);end;end;
{-----------------------------------------------------------------}
procedure InitObjetNonRVB(fig:PfigureGeoplan;col:byte;var obj:TobjetConstruit);
var phrRap:word;
begin with obj do begin
nuCdr:=0;nuUL:=0;GD.donneesGroupees:=0;booleensGroupes:=0;numesp:=0;
infosSelonCode(code,noAN,noCR,noEX,genre,phrRap);
noPC:=0;nuPC:=0;NumCauseHS:=0;numeroAimant:=0;nuFonction:=0;
{inutile d'initialiser noTX car fait dans InstalleElementsExternes};
if dessinable then with GD do begin
	typeCourbe:=(genre=ge_courbe);
	donneesGroupees:=0;{couleurParDefaut de la figure};
	if code=cm_grapheSuite then inc(donneesGroupees,cd_epais);
	case genre of
		ge_point:inc(donneesGroupees,cd_Amarquer);
		ge_courbe:if pointsLiesParDefaut and not(code in [cm_grapheSuite,cm_courbeLieu]) then
			inc(donneesGroupees,cd_pointsLies);
		ge_demiPlan:installeStyleDemiPlan(fig,GD);
		end;
end;
if col<15 then GD.recoitCouleurStandard(col);
{HS calculé au moment de la construction de l'objet}
end;end;
{-----------------------------------------------------------------}
procedure creeObjet(fig:PfigureGeoplan;blocDonnees:PblocAnalyse);
var i:byte;
begin with fig^ do with blocDonnees^ do begin frigoAlias:='';
{le code est supposé déjà attribué et obj initialisé}
with obj do if code in [cm_Segments,cm_Droites2pts,cm_DemiDroites] then begin
	texteObj:='';
	for i:=1 to NbAnte do begin installeElementsExternes(fig,blocDonnees);
		if codeErreur>er_lim then exit;
		AN[nuAN]:=ante[2*i-1];AN[nuAN+1]:=ante[2*i];
		{controleSaturation(146,codeErreur);}if codeErreur>er_lim then exit;
		inc(NbOC);OC[NbOC]:=obj;construitObjet(fig,NbOC);
		if numOCSelonNomAvecVec(nomOCavecVecEtCrochets(NbOC))<>NbOC then begin
			nomConteste:=nomOCavecVecEtCrochets(NbOC);
			codeerreur:=er_ligneDejaCreee;exit;
		end;
	end;
	exit;
end;
if numObj<=NbOC then with OC[numObj] do begin {il s'agit d'une redéfinition}
	if (code=obj.code)and libre then begin {simple modif d'un objet libre}
		if enBoucle then obj.recoitBooleen(rb_enBoucle,true);
		if bloque then obj.recoitBooleen(rb_bloque,true);
		{@@@ récupérer les caractéristiques de pilotage ?}
	end;
  if OC[numObj].genre=ge_point then frigoAlias:=alias(numObj);
	retireElementsObjet(fig,numObj);numesp:=numobj;
	if protegeSaufRedefinition then begin obj.recoitBooleen(rb_protege,true);
		obj.recoitBooleen(rb_protegeSaufRedefinition,true);end;
	if dessinable then begin obj.GD:=GD;obj.nuCdr:=nuCdr;end;
end;
with obj do if (numodele=0)and(code in [cm_PolygoneParSommets,cm_ComDessin,
	cm_ComDessinParEtapes,cm_ComAleatoire,cm_ComTrace,cm_ComPosition,
	cm_ComTraceAlaDemande,cm_ComCreationIterative,cm_ComAffectation,cm_comRepetition])
	then noAN:=NbAnte;
with obj do if (numodele=0)and(code=cm_PolygoneParSommets) then noPC:=NbAnte;
installeElementsExternes(fig,blocDonnees);
if codeErreur>er_lim then exit;
if numObj>NbOCmax then begin codeErreur:=er_structureSaturee;exit;end;
if (numObj>NbOC)and(obj.numodele<>0)and(obj.dessinable) then
	with PblocModeles(figureMere^.blocModeles)^,modele[obj.numodele]^,figureDuModele^ do
  if dessinFixeParPrototype then
  begin obj.GD:=OC[NbOC].GD;obj.GD.numRouge:=0;obj.GD.numVert:=0;obj.GD.numBleu:=0;end;
if numObj>NbOC then inc(NbOC);OC[numObj]:=obj;
end;end;
{-----------------------------------------------------------------}
procedure creeUnObjetSipossible(fig:PfigureGeoplan;blocDonnees:PblocAnalyse);
var i:byte;nouveau:boolean;
begin with fig^ do with blocDonnees^ do with obj do begin
if niveauControle=0 then begin {creation par programmeur}
	booleensGroupes:=booleensGroupesFourni;
	if dessinable then begin GD.donneesGroupees:=GDfourni;nuCdr:=nuCdrFourni;
		GD.typeCourbe:=(genre=ge_courbe);end;
	end;
ULnecessaire:=false;ULdejaFournie:=false;nouveau:=true;
controleEnsembleDeDonnees(fig,blocDonnees);
if codeErreur<er_lim then nouveau:=numObj>NbOC;
if (NlibreActif=numObj)and not obj.libre then NlibreActif:=0;
if codeErreur<er_lim then creeObjet(fig,blocDonnees);
if not nouveau and(codeErreur<er_lim)
	then controleLieuxCommandes(fig,numObj,codeErreur);
if not nouveau and(codeErreur<er_lim)	and (OC[numObj].genre=ge_droite)
	and(obj.code<>cm_droiteAvecRepere) then
	controleDroiteGraduee(fig,numObj,obj.code,codeErreur);
if (codeErreur<er_lim)and (not nouveau) and classementIrreparable(fig,codeErreur) then;
if codeErreur<er_lim then numObj:=numOCSelonGenre(texteObj,genre);{peut avoir changé}
if (codeErreur<er_lim)and (OC[numObj].code in [cm_InterDC2pts,cm_InterCC2pts])
	and premierPoint then OC[numObj].recoitBooleen(rb_sensPositif,true);
if codeErreur<er_lim then if nouveau then construitObjet(fig,NbOC)
	else for i:=premOC to NbOC do construitObjet(fig,i);
if (codeErreur=0)and(OC[numObj].HS) then begin
	if OC[numObj].numCauseHS=0 then codeErreur:=er_motifNonPrecise else codeErreur:=OC[NumObj].numCauseHS;
	nomConteste:=nomOCavecVecEtCrochets(numObj);
end;
if (codeErreur>0)and((niveauControle=4)or(codeErreur>er_lim)) then
	signaleProbleme(fenetre,codeErreur,nomOCavecVecEtCrochets(numObj),creerHS);
if (codeErreur>0)and(codeErreur<er_lim)and(niveauControle>1) then
	petitProblemeHS:=true;
if codeErreur<er_lim then codeErreur:=0;
end;end;
{-----------------------------------------------------------------}
procedure creeTransformesSipossible(fig:PfigureGeoplan;
	blocDonnees:PblocAnalyse);
var base,anteIm:mot;i,j,ligneErreur:byte;ULenRab:boolean;
	texULenRab:chaine10;
	procedure testeEtRetireULenRab;
	var copie:string;nbDonnees:byte;
	begin with fig^,blocDonnees^ do begin
	copie:=donnees;nbDonnees:=1;
	while pos(';',copie)>0 do begin inc(nbDonnees);delete(copie,pos(';',copie),1);end;
	case obj.code of
	cm_ParTranslation:ULenRab:=nbDonnees=4;
	cm_ParHomRapport:ULenRab:=nbDonnees=5;
	cm_ParRotAngleNum:ULenRab:=nbDonnees=6;
	cm_ParSimilitudeCentreAngleRapport:ULenRab:=nbDonnees=7;
	else ULenRab:=false;end;
	if not ULenRab then exit;
	i:=length(donnees)+1;
	repeat dec(i) until donnees[i]=';';
	texULenRab:=copy(donnees,i,length(donnees)-i+1);
	delete(donnees,i,length(texULenRab));
	end;end;
begin with fig^,blocDonnees^ do begin
testeEtRetireULenRab;
i:=length(donnees)+1;
for j:=1 to 2 do repeat dec(i) until donnees[i]=';';
base:=copy(donnees,1,i);anteIm:=copy(donnees,i+1,length(donnees)-i);
codeErreur:=0;ligneErreur:=0;controleAnteIm(ligneErreur,codeErreur,anteIm);
if (codeErreur>er_lim) then begin signaleProbleme(fenetre,codeErreur,nomConteste,creerHS);
	if LeDialogue<>nil then with leDialogue^ do
		ligneErronee:=NbLignes-2+ligneErreur;
	exit;end;
if (codeErreur>0)and(codeErreur<er_lim)and(niveauControle>1) then
	petitProblemeHS:=true;
if codeErreur<er_lim then codeErreur:=0;
{if codeErreur>0 then begin signaleProbleme(codeErreur,0);
	for j:=1 to length(base) do if base[i]=';' then inc(ligneErreur);
	exit;end;}
while (codeErreur<er_lim)and(anteIm>'')do begin j:=pos(',',anteIm);
	donnees:=base+copy(anteIm,1,j-1);
	if ULenRab then donnees:=donnees+texULenRab;
	creeUnObjetSipossible(fig,blocDonnees);
	if codeErreur>er_lim then exit;
	delete(anteIm,1,j);end;
end;end;
{-----------------------------------------------------------------}
procedure creePointsLibresDansLePlan(fig:PfigureGeoplan;blocDonnees:Pblocanalyse);
var nomPoints:mot;
begin with blocDonnees^ do begin nomPoints:=donnees;
repeat donnees:=isolPtMot(nomPoints);creeUnObjetSipossible(fig,blocDonnees);
until (codeErreur>0)or(nomPoints='');end;end;
{-----------------------------------------------------------------}
procedure creeIntersectionDouble(fig:PfigureGeoplan;blocDonnees:Pblocanalyse);
var base,nomPoints:mot;i:byte;
begin with blocDonnees^ do
if donnees[1]='1' then begin premierPoint:=true;delete(donnees,1,2);
creeUnObjetSipossible(fig,blocDonnees);end
else if donnees[1]='2' then begin premierPoint:=false;delete(donnees,1,2);
creeUnObjetSipossible(fig,blocDonnees);end
else begin
i:=length(donnees)+1;repeat dec(i) until donnees[i]=';';
base:=copy(donnees,1,i);nomPoints:=copy(donnees,i+1,length(donnees)-i);
donnees:=base+isolPtMot(nomPoints);premierPoint:=true;
creeUnObjetSipossible(fig,blocDonnees);
if codeErreur>0 then exit;if nomPoints='' then exit;
donnees:=base+isolPtMot(nomPoints);premierPoint:=false;
creeUnObjetSipossible(fig,blocDonnees);
end;end;
{-----------------------------------------------------------------}
procedure modifieParametresPilotage(fig:PfigureGeoplan;blocDonnees:PblocAnalyse);
var choixNonModifiable,choixNonParDefaut:boolean;
		texte:mot;numeroExpression:word;i:byte;
begin with fig^,blocDonnees^ do begin obj.numodele:=0;
choixNonModifiable:=donnees[1]='0';delete(donnees,1,2);
with OC[numObj] do begin
if pos(';',donnees)>0 then begin
	choixNonParDefaut:=donnees[length(donnees)]='0';{non largeur fenetre ou boucle}
	if code in [cm_pointMobileSurSegment,cm_PointMobileSurCercle,cm_pointMobileSurArc]
		then choixNonParDefaut:=not choixNonParDefaut;{choixNonParDefaut = largeurFenetre}
	delete(donnees,pos(';',donnees),2);
	end else choixNonParDefaut:=false;
if code in [cm_VariableReelle,cm_VariableEntiere] then numeroExpression:=3
	else numeroExpression:=1;{numéro relatif}
numeroExpression:=nuEx+numeroExpression-1;{numéro absolu}
texte:='';
with EX[numeroExpression] do for i:=1 to EXnoCH do texte:=texte+CHEX[EXnuCH+i-1];
texte:=donnees;
controleEnsembleDeDonnees(fig,blocDonnees);
if (codeErreur<er_lim)and not choixNonModifiable and not expr[1].expressionConstante
	then codeErreur:=er_choixPas;
if (codeErreur<er_lim) then begin
	changeExpression(fig,numeroExpression,blocDonnees);
	CR[nuCR+noCR-1]:=coef[1];{dernier coefficient réel de l'objet}
	{if not code in ensCmPilotablesEnBoucles then}
		recoitBooleen(rb_pilotageNonParDefaut,choixNonParDefaut);
	recoitBooleen(rb_pasNonModifiable,choixNonModifiable);
	end;
end;{with OC[NlibreActif] qui peut être modifié par le reclassement}
texteObj:=nomOC(numObj);
if (codeErreur<er_lim)and classementIrreparable(fig,codeErreur) then;
if codeErreur<er_lim then construitObjet(fig,numOCSelonNomAvecVec(texteObj))
	else begin nomConteste:=donnees;afficheMessageErreurN(fenetre,codeErreur);end;
end;end;
{-----------------------------------------------------------------}
procedure creeObjetSipossible(fig:PfigureGeoplan;blocDonnees:PblocAnalyse);
begin with fig^,blocDonnees^,obj do begin
if niveauControle=4 then initObjetNonRVB(fig,couleurParDefautNonRVB,obj)
	else initObjetNonRVB(fig,exNoir,obj);
if numodele<>0 then creeUnObjetSiPossible(fig,blocDonnees)
else case codeOption of
	cm_pointLibre:creePointsLibresDansLePlan(fig,blocDonnees);
	cm_ParTranslation,cm_ParSymetrieAxiale,cm_ParSymetrieCentrale,cm_ParHomRapport,
		cm_ParHomImage,cm_ParProjection,cm_ParRotAngleNum,cm_ParRotAngle3pt,
		cm_ParPredefinie,cm_ParSimilitudeCentreAngleRapport,
		cm_ParSimilitudeCentrePointImage,cm_parTranslationPointImage,
    cm_ParProjectionSurDroiteParallelementADroite:
		creeTransformesSipossible(fig,blocDonnees);
	cm_InterDC2pts,cm_InterCC2pts:creeIntersectionDouble(fig,blocDonnees);
	cm_ModifierParametresPilotage:modifieParametresPilotage(fig,blocDonnees);
	else creeUnObjetSipossible(fig,blocDonnees);
end;end;end;
{-----------------------------------------------------------------}
procedure detruitfrigo;
begin if frigoProvisoire<>nil then with frigoProvisoire^ do begin
if blocPC<>nil then dispose(blocPC);
if blocFonctions<>nil then disposeBlocFonction(frigoProvisoire^.blocFonctions);
if commentaire<>nil then strdispose(commentaire);
if paragrapheAexecutionDifferee<>nil then strdispose(paragrapheAexecutionDifferee);
dispose(frigoProvisoire);frigoProvisoire:=nil;end;end;
{-----------------------------------------------------------------}
procedure frigoFigure(fig:PfigureGeoplan);
begin if frigoProvisoire<>nil then detruitfrigo;
{attention: le blocModele n'est pas dédoublé. seul le pointeur est copié.
il faut donc que à cette occasion le pointeur soit mis à nil dans la figure
fig dans le cas de la procedure recreeFigureEnTexte de GPcharge qui repart à zéro ou
dans le cas de la procedure recreeFigureDapresTexte de GPEdit}
disposeBlocImport(fig);{on saborde au moins provisoirement les importations}
new(frigoProvisoire);frigoProvisoire^:=fig^;new(frigoProvisoire^.blocPC);
frigoProvisoire^.blocFonctions:=nil;
copieBlocFonction(PblocFonction(fig^.blocFonctions),frigoProvisoire^.blocFonctions);
frigoProvisoire^.blocPC^:=fig^.blocPC^;
if fig^.commentaire<>nil then
	frigoProvisoire^.commentaire:=strnew(fig^.commentaire);
if fig^.paragrapheAexecutionDifferee<>nil then
	frigoProvisoire^.paragrapheAexecutionDifferee:=strnew(fig^.paragrapheAexecutionDifferee);
end;
{-----------------------------------------------------------------}
procedure dupliqueFigurePourFonctionDefinieParPrototype(source:PfigureGeoplan;var dest:PfigureGeoplan);
begin if dest<>nil then detruitFigure(dest);
new(dest);dest^:=source^;dest^.blocPC:=nil;dest^.commentaire:=nil;
dest^.paragrapheAexecutionDifferee:=nil;dest^.blocFonctions:=nil;
if source^.blocFonctions<>nil then
	copieBlocFonction(PblocFonction(source^.blocFonctions),dest^.blocFonctions);
end;
{-----------------------------------------------------------------}
procedure recuperefrigoLocal(fig:PfigureGeoplan);
var adresseCommentaire,adressePAED:pointer;adresse:PblocPC;
begin
if frigoProvisoire<>nil then begin adresse:=fig^.blocPC;
adresseCommentaire:=fig^.commentaire;
adressePAED:=fig^.paragrapheAexecutionDifferee;
disposeBlocImport(fig);
if fig^.blocFonctions<>nil then disposeBlocFonction(fig^.blocFonctions);
fig^:=frigoProvisoire^;fig^.blocPC:=adresse;
frigoProvisoire^.blocFonctions:=nil;
{le blocFonction devient la propriété de fig et ne doit pas être détruit avec le frigoProvisoire}
fig^.blocPC^:=frigoProvisoire^.blocPC^;frigoProvisoire^.blocModeles:=nil;
if adresseCommentaire<>nil then strdispose(adresseCommentaire);
if adressePAED<>nil then strdispose(adressePAED);
if frigoProvisoire^.commentaire<>nil then
	fig^.commentaire:=strnew(frigoProvisoire^.commentaire);
if frigoProvisoire^.paragrapheAexecutionDifferee<>nil then
	fig^.paragrapheAexecutionDifferee:=strnew(frigoProvisoire^.paragrapheAexecutionDifferee);
detruitfrigo;
if fig^.import and (fig^.blocImportFig=nil) then newBlocImport(fig);
{on remet en état les importations si nécessaire}
end;end;
{-----------------------------------------------------------------}
function NomsValables(fig:PfigureGeoplan):word;
var i,j:byte;nom:chaine10;copie:mot;codeErreur:word;
		NbAnte:byte;listeAnte:array40byte;nomAnte:chaine10;varMu:char;
		ensVarMu:charSet;
begin with fig^ do begin codeErreur:=0;
for i:=premOC to NbOC do with OC[i] do
	if not(code in ensCmLignesDefiniesParDeuxPoints) then begin
	nom:=nomOCavecVec(i);copie:=nom;
	if genre=ge_vecteur then controleEtRetireVec(copie,codeErreur);
	if codeErreur<>0 then begin nomconteste:=nom;break;end;
	controleNomObjet(OC[i].genre,copie,codeErreur);
	if codeErreur<>0 then break;
	if genre=ge_suite then for j:=premOC to NbOC do if j<>i then begin
		nomConteste2:=nomOC(j);
		if (nomconteste2[1]=nom[1])and(length(nomConteste2)>1) then begin
		nomConteste:=nom;codeErreur:=er_confusionAvecNomDuneSuite;break;end;
		end;
	if codeErreur<>0 then break;
	if code in [cm_DroiteEquation,cm_grapheFonction,cm_courbeParametree,
    cm_fonctionExpression2var,cm_fonctionExpression3var,cm_fonctionDeCdansC,
		cm_demiPlanInequation,cm_polaire,cm_fonctionNumerique] then
		begin listeAntecedents(fig,i,NbAnte,listeAnte);
		inc(NbAnte);listeAnte[NbAnte]:=i;ensVarMu:=[];
		if nuModele=0 then case code of
			cm_droiteEquation,cm_demiPlanInequation,cm_grapheFonction:
				ensVarMu:=['X','Y'];
			cm_fonctionNumerique,cm_fonctionDeCdansC:ensVarMu:=[CHEX[EX[nuEX].EXnuCH]];
      cm_fonctionExpression2var:
      	ensVarMu:=[CHEX[EX[nuEX].EXnuCH],CHEX[EX[nuEX].EXnuCH+1]];
      cm_fonctionExpression3var:
      	ensVarMu:=[CHEX[EX[nuEX].EXnuCH],CHEX[EX[nuEX].EXnuCH+1],CHEX[EX[nuEX].EXnuCH+2]];
			cm_courbeParametree:begin VarMu:=CHEX[EX[nuEX+3].EXnuCH];
				ensVarMu:=['X','Y',varMu];
				if varMu in ['X','Y'] then begin nomConteste:=varMu;nomConteste2:=nom;
				codeErreur:=er_NomGenantPourLobjet;break;end;end;
			cm_polaire:ensVarMu:=[CHEX[EX[nuEX+3].EXnuCH]];
			end;
		for j:=1 to NbAnte do begin nomAnte:=nomOCavecVec(listeAnte[j]);
			if (length(nomAnte)=1)and(nomAnte[1] in ensVarMu) then begin
				nomConteste:=nomAnte;nomConteste2:=nom;
				codeErreur:=er_NomGenantPourLobjet;break;end;
			end;
		end;
	if codeErreur<>0 then break;
		for j:=1 to i-1 do
			if not(OC[j].code in ensCmLignesDefiniesParDeuxPoints)
			and(nom=nomOCavecVec(j)) then
		begin nomConteste:=nom;codeErreur:=er_nomDejaUtilise;break;end;
	if codeErreur<>0 then break;
	end;
if codeErreur<>0 then afficheMessageErreurN(fenetre,codeErreur);
nomsValables:=codeErreur;end;end;
{-----------------------------------------------------------------}
function CreeObjetParDialogueOk(fig:PfigureGeoplan;donneesDialogue:string):
				 boolean;
var bool:boolean;blocDonnees:PblocAnalyse;
		i:byte;
begin with fig^,leDialogue^ do begin new(blocDonnees);
with blocDonnees^ do begin
	donnees:=donneesDialogue;codeErreur:=0;NiveauControle:=4;
	ULNecessaire:=false;CreationParTexte:=false;
	if boitePerso then begin obj.numodele:=numeroPerso;
		with PblocModeles(figureMere^.blocModeles)^,modele[obj.numodele]^ do obj.code:=CodeResultat;
		codeOption:=obj.code;
	end	else begin obj.numodele:=0;codeOption:=commandeEnCours;obj.code:=codeOption;end;
	if codeOption=cm_modifierParametresPilotage then begin
		obj.code:=OC[NlibreActif].code;numObj:=NlibreActif;end;
	creeObjetSipossible(fig,blocDonnees);
	bool:=(codeErreur=0)and(nomsValables(fig)=0);
	if not bool and(ligneErronee=0) then ligneErronee:=ligneEtudiee;
	if bool then begin
		if (yCloison=0)and ilyaDesAffichages(fig) then yCloison:=30;
		if (NlibreActif=0)and(OC[numObj].code in ensCmScalairesLibres) then
			NlibreActif:=numObj;
		if NlibreActif>0 then recalculeMobilite(fig);
	end else with LeDialogue^ do begin
{pour le pb des UL dans les expressions}
		if codeErreur=er_ULaPreciser then ULaDemander:=true;
	end;
	dispose(blocDonnees);
	CreeObjetParDialogueOk:=bool;
end;end;end;
{-----------------------------------------------------------------}
function CreeObjetParTexte(fig:PfigureGeoplan;donneesDialogue:string;
	niveauControleVoulu:byte;codeDeloption:word;var nomObj:chaine10;
	var objHS,objRedef:boolean):boolean;
var bool:boolean;blocDonnees:PblocAnalyse;
		i:byte;
begin new(blocDonnees);with fig^,blocDonnees^ do begin
niveauControle:=niveauControleVoulu;
donnees:=donneesDialogue;codeErreur:=0;
petitProblemeHS:=false;petitProblemeRedef:=false;
ULNecessaire:=false;creationParTexte:=true;
obj.numodele:=hibyte(codeDeLoption);
codeOption:=lobyte(codeDeLoption);
obj.code:=codeOption;
creeObjetSipossible(fig,blocDonnees);
bool:=(codeErreur=0){and(nomsValables(fig)=0)};
if bool then begin
	if (yCloison=0)and ilyaDesAffichages(fig) then yCloison:=20;
	if NlibreActif>0 then recalculeMobilite(fig);
	end;
objHS:=petitProblemeHS;
objRedef:=petitProblemeRedef;
nomObj:=texteObj;
CreeObjetParTexte:=bool;
dispose(blocDonnees);end;end;
{-----------------------------------------------------------------}
function renomme(fig:pFigureGeoplan;niveauControle:byte;donnees:string):word;
var nouveauxNoms:array[1..100] of chaine10;
		i,j,nu,po,nbobj:byte;
		liste:array250byte;
		k,nu2,codeErreur:word;
    frigoAlias:mot;
begin with fig^ do begin codeErreur:=0;po:=pos(';',donnees);
controleListeNonProteges(fig,copy(donnees,1,po-1),niveauControle,liste,nbObj,codeErreur);
if codeErreur<>0 then begin afficheMessageErreurN(fenetre,codeErreur);
	if LeDialogue<>nil then leDialogue^.ligneErronee:=1;renomme:=codeErreur;exit;end;
{récolte des nouveaux Noms}
delete(donnees,1,po);i:=0;
while pos('  ',donnees)>0 do delete(donnees,pos('  ',donnees),1);
if donnees[length(donnees)]<>' ' then donnees:=donnees+' ';
if donnees[1]=' ' then delete(donnees,1,1);
while donnees<>'' do begin po:=pos(' ',donnees);
	inc(i);nouveauxNoms[i]:=copy(donnees,1,po-1);
	delete(donnees,1,po);end;
if i<>Nbobj then begin afficheMessageErreurN(fenetre,er_listesIncompatibles);
	if LeDialogue<>nil then leDialogue^.ligneErronee:=2;
	renomme:=er_listesIncompatibles;exit;end;
for i:=1 to nbObj do begin
	{retrait de l'ancien nom}
	with OC[liste[i]] do begin nu:=NoTX;nu2:=NuTX;end;
  frigoAlias:=alias(liste[i]);
	if nu>0 then begin for j:=premOC to NbOC do with OC[j] do
		if (NoTX>0)and(nuTX>nu2) then dec(nuTX,nu);
  delete(TX,nu2,nu);
  {dec(NbTX,nu);for k:=nu2 to NbTX do TX[k]:=TX[k+nu];}end;
  {installation du nouveauNom}
  if frigoAlias='' then frigoAlias:=nouveauxNoms[i]
		else frigoAlias:=nouveauxNoms[i]+' '+frigoAlias;
	with OC[liste[i]] do begin noTX:=length(frigoalias);nuTX:=NbTX+1;
		{if NbTX+noTX>NbTXMax then begin nomConteste:='';
			if LeDialogue<>nil then leDialogue^.ligneErronee:=2;
			afficheMessageErreurN(fenetre,er_structureSaturee);
			renomme:=er_structureSaturee;exit;end;}
		if code=cm_droites2pts then code:=cm_DroiteNommeeDeuxPoints;
    if code=cm_demidroites then code:=cm_demiDroiteNommee;
    if code=cm_segments then code:=cm_segmentNomme;
    TX:=TX+frigoAlias;
		{inc(NbTX,noTX);for j:=1 to noTX do TX[nuTX+j-1]:=frigoAlias[j];}end;
	end;
renomme:=nomsValables(fig);end;end;
{-----------------------------------------------------------------}
function renommeGP(fig:pFigureGeoplan;niveauControle:byte;donnees:string):word;
var codeErreur:word;
begin with fig^ do begin frigoFigure(fig);
codeErreur:=renomme(fig,niveauControle,donnees);renommeGP:=codeErreur;
if codeErreur=0 then begin Detruitfrigo;figureModifiee:=true;
  if fig^.import and (blocImportFig=nil) then newBlocImport(fig);
		end else recuperefrigoLocal(fig);end;end;
{-----------------------------------------------------------------}
function limiteAcadre(fig:pFigureGeoplan;donnees:string):boolean;
var i,po:byte;nomCadre:chaine10;numcadre:byte;
		codeErreur:word;liste:array250byte;nbObj:byte;
begin with fig^ do begin po:=pos(';',donnees);
codeErreur:=0;
nomCadre:=copy(donnees,1,po-1);delete(donnees,1,po);
controleObjetExistant(fig,ge_cadre,nomCadre,1,numCadre,codeErreur);
if (codeErreur>er_lim)and(LeDialogue<>nil) then leDialogue^.ligneErronee:=1;
if codeErreur<er_lim then begin
	controleListeDessinablesNonProteges(fig,donnees,1,liste,nbObj,codeErreur);
	if (codeErreur>er_lim)and(LeDialogue<>nil) then leDialogue^.ligneErronee:=2;
	end;
if codeErreur<er_lim then begin for i:=1 to NbObj do if OC[i].genre=ge_affichage
	then begin nomConteste:=nomOC(i);codeErreur:=er_cadrerAffichage;break;end;
	if (codeErreur>er_lim)and(LeDialogue<>nil) then leDialogue^.ligneErronee:=2;
	end;
if codeErreur>er_lim then begin afficheMessageErreurN(fenetre,codeErreur);
	limiteAcadre:=false;exit;end;
for i:=1 to NbObj do OC[liste[i]].nuCdr:=numCadre;
limiteAcadre:=codeErreur<er_lim;end;end;
{-----------------------------------------------------------------}
procedure limiteAcadreGP(fig:pFigureGeoplan;donnees:string);
begin with fig^ do begin frigoFigure(fig);
if limiteAcadre(fig,donnees) then begin Detruitfrigo;figureModifiee:=true;
  if fig^.import and (blocImportFig=nil) then newBlocImport(fig);
		end else recuperefrigoLocal(fig);end;end;
{-----------------------------------------------------------------}
function placeMobile(fig:PfigureGeoplan;donnees:shortString;niveauControle:byte):boolean;
var LigErreur,numLibre,numCible,numRep:byte;codeErreur:word;donnee:mot;
		X1,X2,Y1,Y2:real;coef:array40real;reussi:boolean;numExporteMouvement:byte;
	procedure signaleErreur;
	begin nomConteste:=donnee;afficheMessageErreurN(fig^.fenetre,codeErreur);
	with fig^ do if LeDialogue<>nil then
		LeDialogue^.ligneErronee:=LigErreur;placeMobile:=false;end;
begin with fig^ do begin LigErreur:=1;codeErreur:=0;Y1:=0;numExporteMouvement:=0;
case commandeEnCours of
	cm_AffecterVariableNumerique:begin donnee:=isoleDonnee(donnees);
		controleObjetExistant(fig,ge_scalaire,donnee,niveauControle,numLibre,codeErreur);
		if (codeErreur<er_lim) and not OC[numLibre].libre then
			codeErreur:=er_objetNonLibre;
		if (codeErreur<er_lim) and OC[numLibre].bloque then
			codeErreur:=er_objetBloque;
		if codeErreur>er_lim then begin signaleErreur;exit;end;
		donnee:=isoleDonnee(donnees);inc(LigErreur);
		calculValeurDonnee(fig,donnee,niveauControle,X1,codeErreur);Y1:=0;
		if codeErreur>er_lim then begin signaleErreur;exit;end;
		numExporteMouvement:=6;
		end;
	cm_affecterPointSurPoint:begin donnee:=isoleDonnee(donnees);
		controleObjetExistant(fig,ge_point,donnee,niveauControle,numLibre,codeErreur);
		if (codeErreur<er_lim) and not OC[numLibre].libre then
			codeErreur:=er_objetNonLibre;
		if (codeErreur<er_lim) and OC[numLibre].bloque then
			codeErreur:=er_objetBloque;
		if codeErreur>er_lim then begin signaleErreur;exit;end;
		donnee:=isoleDonnee(donnees);inc(LigErreur);
		controleObjetExistant(fig,ge_point,donnee,niveauControle,numCible,codeErreur);
		if codeErreur>er_lim then begin signaleErreur;exit;end;
		X1:=CR1(numCible);Y1:=CR2(numCible);
		numExporteMouvement:=7;
		end;
	cm_affecterPointParCoordonnees:begin donnee:=isoleDonnee(donnees);
		controleObjetExistant(fig,ge_repere,donnee,niveauControle,numRep,codeErreur);
		if codeErreur>er_lim then begin signaleErreur;exit;end;
		donnee:=isoleDonnee(donnees);
		controleObjetExistant(fig,ge_point,donnee,niveauControle,numLibre,codeErreur);
		if (codeErreur<er_lim) and not OC[numLibre].libre then
			codeErreur:=er_objetNonLibre;
		if (codeErreur<er_lim) and OC[numLibre].bloque then
			codeErreur:=er_objetBloque;
		if codeErreur>er_lim then begin signaleErreur;exit;end;
		donnee:=isoleDonnee(donnees);inc(LigErreur);
		calculValeurDonnee(fig,donnee,niveauControle,X2,codeErreur);
		if codeErreur>er_lim then begin signaleErreur;exit;end;
		donnee:=isoleDonnee(donnees);inc(LigErreur);
		calculValeurDonnee(fig,donnee,niveauControle,Y2,codeErreur);
		if codeErreur>er_lim then begin signaleErreur;exit;end;
		X1:=CR1(numRep)+X2*CR3(numRep)+Y2*CR5(numRep);
		Y1:=CR2(numRep)+X2*CR4(numRep)+Y2*CR6(numRep);
		numExporteMouvement:=8;
		end;
	end;
controleAffectation(fig,numLibre,X1,Y1,coef[1],coef[2],codeErreur);
if codeErreur>er_lim then signaleErreur else begin placeMobile:=true;
	agite(fig,[numLibre],coef,true);DernierLibreBouge:=numLibre;figureModifiee:=true;ExporteMouvement(fig,numExporteMouvement);end;
end;end;
{-----------------------------------------------------------------}
procedure AffecteVariableNumeriqueParTexte(fig:PfigureGeoplan;nomLibre:chaine10;
	chaineValeur:mot;niveauControle:byte;Aredessiner:boolean;var codeErreur:word);
var numLibre:byte;valeur:real;coef:array40real;
begin with fig^ do begin
controleObjetExistant(fig,ge_scalaire,nomLibre,niveauControle,numLibre,codeErreur);
if (codeErreur<er_lim) and not OC[numLibre].libre then begin nomConteste:=nomOC(numLibre);
	codeErreur:=er_objetNonLibre;end;
if codeErreur<er_lim then calculValeurDonnee(fig,chaineValeur,niveauControle,valeur,codeErreur);
if codeErreur<er_lim then controleAffectation(fig,numLibre,valeur,0,coef[1],coef[2],codeErreur);
if codeErreur<er_lim then agite(fig,[numLibre],coef,Aredessiner);
end;end;
{-----------------------------------------------------------------}
procedure AffectePointSurPointParTexte(fig:PfigureGeoplan;nomLibre,nomCible:chaine10;
	niveauControle:byte;Aredessiner:boolean;var codeErreur:word);
var numLibre,numCible:byte;coef:array40real;
begin with fig^ do begin
controleObjetExistant(fig,ge_point,nomLibre,niveauControle,numLibre,codeErreur);
if (codeErreur<er_lim) and not OC[numLibre].libre then begin nomConteste:=nomOC(numLibre);
	codeErreur:=er_objetNonLibre;end;
if codeErreur<er_lim then
	controleObjetExistant(fig,ge_point,nomCible,niveauControle,numCible,codeErreur);
if codeErreur<er_lim then controleAffectation
	(fig,numLibre,CR1(numCible),CR2(numCible),coef[1],coef[2],codeErreur);
if codeErreur<er_lim then agite(fig,[numLibre],coef,Aredessiner);
end;end;
{-----------------------------------------------------------------}
procedure AffectePointParCoordonneesParTexte(fig:PfigureGeoplan;nomLibre,nomRep:chaine10;
	chAbsi,chOrdo:mot;niveauControle:byte;Aredessiner:boolean;var codeErreur:word);
var numLibre,numRep:byte;X1,Y1,X2,Y2:real;coef:array40real;
begin with fig^ do begin
controleObjetExistant(fig,ge_point,nomLibre,niveauControle,numLibre,codeErreur);
if (codeErreur<er_lim) and not OC[numLibre].libre then begin nomConteste:=nomOC(numLibre);
	codeErreur:=er_objetNonLibre;end;
if codeErreur<er_lim then
	controleObjetExistant(fig,ge_repere,nomRep,niveauControle,numRep,codeErreur);
if codeErreur<er_lim then calculValeurDonnee(fig,chAbsi,niveauControle,X2,codeErreur);
if codeErreur<er_lim then calculValeurDonnee(fig,chOrdo,niveauControle,Y2,codeErreur);
if codeErreur<er_lim then begin
	X1:=CR1(numRep)+X2*CR3(numRep)+Y2*CR5(numRep);
	Y1:=CR2(numRep)+X2*CR4(numRep)+Y2*CR6(numRep);
	controleAffectation(fig,numLibre,X1,Y1,coef[1],coef[2],codeErreur);
	end;
if codeErreur<er_lim then agite(fig,[numLibre],coef,Aredessiner);
end;end;
{-----------------------------------------------------------------}
procedure controleCadreImpressionCopie(fig:PfigureGeoplan;var codeErreur:word);
var numCadre:byte;
begin with fig^,Ledialogue^ do begin
{code pour limitation à un cadre défini par l'utilisateur}exit;
nomConteste:=LdLG[2].reponse;
if majuscule(nomConteste)=majuscule(phraseDeNumero(phrAucun)) then begin
 copieImpressionCadreDefaut:=0;exit;end;
controleObjetExistant(fig,ge_cadre,LDlg[2].reponse,4,numCadre,codeErreur);
if codeErreur>er_lim then begin
	ligneErronee:=2;afficheMessageErreurN(fenetre,codeErreur);exit;end;
if OC[numCadre].HS then begin codeErreur:=er_cadreHS;
	ligneErronee:=2;afficheMessageErreurN(fenetre,er_cadreHS);exit;end;
if (Xecra(CR1(numCadre))>=largCadre)or(Yecra(CR2(numCadre))<=0)
	or(Xecra(CR3(numCadre))<=0)or(Yecra(CR4(numCadre))>=hautCadre)	then begin
	codeErreur:=er_cadreHorsEcran;
	ligneErronee:=2;afficheMessageErreurN(fenetre,er_cadreHorsEcran);exit;end;
figureModifiee:=figureModifiee or (copieImpressionCadreDefaut<>numCadre);
copieImpressionCadreDefaut :=numCadre;
numCadreCopieImpressionEnCours:=numCadre;
end;end;
{-----------------------------------------------------------------}
function FigureDansLaPage(fig:PfigureGeoplan):boolean;
begin with fig^,tableDesVariablesPartagees^ do begin result:=false;
if copieImpressionLargeurImageDefaut then largeurImageVoulueEnMM:=copieImpressionMMdefaut
   else largeurImageVoulueEnMM:=copieImpressionMMdefaut*largCadreImpressionCopie/uxEcr;
if largeurImageVoulueEnMM>largeurPapierMaxEnMM then begin {trop large}
	info(phraseRemplieSimple(er_ProblemeLargeurImpression,chaine(largeurPapierMaxEnMM))
				 ,phraseDeNumero(er_Impression));
	exit;end;
if largeurImageVoulueEnMM*hautCadreImpressionCopie/largCadreImpressionCopie>
	HauteurPapierMaxEnMM then begin {trop haut}
			info(phraseRemplieSimple(er_ProblemeHauteurImpression,chaine(HauteurPapierMaxEnMM))
				 ,phraseDeNumero(er_Impression));
	exit;end;
result:=true;
gaucheAimprimerCopier:=coinGaucheImpressionCopie;{en pixel écran}
HautAimprimerCopier:=coinHautImpressionCopie; {en pixel écran}
LargeurAimprimerCopier:=largCadreImpressionCopie; {en pixel écran}
HauteurAimprimerCopier:=hautCadreImpressionCopie; {en pixel écran}
PixelsPerInchAimprimer:=round(largeurAimprimerCopier/(largeurImageVoulueEnMM/25.4));
{pixels écrans par pouces papier}
end;end;
{-----------------------------------------------------------------}
function traiteDialogue(fig:PfigureGeoplan):boolean;
var donnees,bout:shortString;i,exTypeCopie,numCadre:byte;reussi:boolean;niveauControle:byte;xx:real;
		codeErreurLocal:word;exCopieImpressionMMdefaut:integer;
		texte:string;excopieImpressionLargeurImageDefaut:boolean;
begin with fig^,Ledialogue^ do begin
{cas modifierDupliquer}
if commandeEnCours=cm_modifierDupliquer then begin nomConteste:=Ldlg[1].reponse;
	NumObjetAModifier:=NumOCselonNomAvecVec(nomConteste);
	reussi:=numObjetAModifier>NbOCpreDef;
	if not reussi then if numObjetAModifier>0 then
		afficheMessageErreurN(fenetre,Er_ObjetNonModifiable)
		else afficheMessageErreurN(fenetre,Er_NomInconnu);
	if reussi and OC[numObjetAmodifier].accesInterdit then begin
		reussi:=false;afficheMessageErreurN(fenetre,Er_ObjetNonAccessible);end;
	if reussi and OC[numObjetAmodifier].rappelLimite then begin
		reussi:=false;afficheMessageErreurN(fenetre,Er_ObjetRappelLimite);end;
  if reussi and(OC[numObjetAmodifier].code=cm_fonctionDefinieParValeurs) then
  	fonctionParValeursAmodifier:=numObjetAmodifier;  
	traiteDialogue:=reussi;
	exit;end;
{fin du cas modifierDupliquer}
niveauControle:=4;donnees:='';
if (commandeEnCours<>cm_imprimer)and(commandeEnCours<>cm_copierAjuster)
	then frigoFigure(fig);
if DlgAvec=dlg_avecRien then numeroPremiereLigne:=1	else numeroPremiereLigne:=0;
ligneEtudiee:=numeroPremiereLigne;ligneErronee:=0;
if (DlgAvec<>Dlg_AvecRien) and (LDlg[0].reponse='') then
	case DlgAvec of Dlg_AvecRepere:donnees:='Roxy;';
		Dlg_AvecUniteLongueur:donnees:='Uoxy;';
		{Dlg_AvecUniteAngle:donnees:=phraseDeNumero(motDegre);}
		Dlg_AvecVariable:donnees:='1;';{1 signifie que c'est modifiable par ±}
	end;
if (DlgAvec=Dlg_AvecVariable) then begin
	if LDlg[0].reponse=phraseDeNumero(phrOUI) then donnees:='1;' else donnees:='0;';
	LDlg[0].LongRep:=0;
end;
{regroupement de toutes les réponses fournies dans les
lignes de dialogue de la fenêtre de saisie dans donnees}
for i:=0 to Nblignes do if LDlg[i].LongRep>0 then	begin
	bout:=LDlg[i].reponse;metDieze255PourPointVirgule(bout);
	donnees:=donnees+bout+';';
end;
{prise en compte éventuelle du deuxième ComboBox}
if DlgUL and ULaDemander then if (DlgAvec=Dlg_AvecVariable) and (LDlg[NbLignes+1].LongRep>0) then begin
	if (LDlg[NbLignes+1].reponse=phraseDeNumero(phrLargeurFenetre))
		or (LDlg[NbLignes+1].reponse=phrasedeNumero(phrPilotageNonBoucle))
	then donnees:=donnees+'1;' else donnees:=donnees+'0;';
end else donnees:=donnees+Ldlg[NbLignes+1].reponse+';';
delete(donnees,length(donnees),1);{effacer le dernier ';'}
case commandeEnCours of
	cm_delaiDeMiseAlheure:begin
		codeErreurLocal:=0;
		calculValeurDonnee(fig,donnees,niveauControle,xx,codeErreurLocal);
		if (codeErreurLocal=0)and((xx<delaiTempsMin)or(xx>60000)or(xx<>round(xx))) then
			codeErreurLocal:=er_valeurIncorrecte;
		reussi:=codeErreurLocal=0;
		if not reussi then begin ligneErronee:=1;afficheMessageErreurN(fenetre,codeErreurLocal);end
		else if (delaiTemps<>round(xx))then begin
			delaiTemps:=round(xx);
			if tempsActif then begin killTimer(fenetreCourrier,timer_Id);
        setTimer(fenetreCourrier,timer_Id,delaiTemps,nil);end;
		end;
	end;
	cm_AffecterVariableNumerique,cm_AffecterPointSurPoint,
	cm_AffecterPointParCoordonnees:reussi:=placeMobile(fig,donnees,niveauControle);
	cm_renommer:begin
		reussi:=renomme(fig,niveauControle,donnees)=0;
		if reussi then redessine(fig);figureModifiee:=true;
	end;
	cm_limiteCadre:begin
		reussi:=limiteAcadre(fig,donnees);
		if reussi then redessineBrutal(fig);figureModifiee:=true;
	end;
	cm_imprimer:begin codeErreurLocal:=0;
		calculValeurDonnee(fig,LDlg[1].Reponse,niveauControle,xx,codeErreurLocal);
		if (codeErreurLocal=0)and((xx<1)or(xx>500)or(xx<>round(xx))) then
			codeErreurLocal:=er_valeurIncorrecte;
		reussi:=codeErreurLocal=0;
		if not reussi then begin
			ligneErronee:=1;afficheMessageErreurN(fenetre,codeErreurLocal);end;
    if reussi then if not CadreImpressionCopieAffiche then begin
			controleCadreImpressionCopie(fig,codeErreurLocal);
			reussi:=codeErreurLocal=0;
			end else copieImpressionCadreDefaut:=0;
		if reussi then begin calculeCadreImpressionCopie(fig);
      exCopieImpressionLargeurImageDefaut:=copieImpressionLargeurImageDefaut;
				if LDlg[0].reponse=phraseDeNumero(phrLargeurFenetre) then
					copieImpressionLargeurImageDefaut:=true
          else copieImpressionLargeurImageDefaut:=false;
      exCopieImpressionMMdefaut:=copieImpressionMMdefaut;
				copieImpressionMMdefaut:=round(xx);
			Reussi:=FigureDansLaPage(fig);{juste ci-dessus}
			if not reussi then begin NumLigne:=1;
        CopieImpressionMMdefaut:=excopieImpressionMMdefaut;
        CopieImpressionLargeurImageDefaut:=excopieImpressionLargeurImageDefaut;
      end else begin
        FigureModifiee:=figureModifiee or
      	  (exCopieImpressionLargeurImageDefaut<>copieImpressionLargeurImageDefaut);
        FigureModifiee:=figureModifiee or(exCopieImpressionMMdefaut<>copieImpressionMMdefaut);
        if reussi then remplitBitmapImpressionCopie
      	(PblocDessin(blocAdessiner)^.bitmapAdessiner);
      end;
		end;
	end;{cm_imprimer}
	cm_copierAjuster:begin
		codeErreurLocal:=0;
		calculValeurDonnee(fig,LDlg[1].Reponse,niveauControle,xx,codeErreurLocal);
		if (codeErreurLocal=0)and((xx<1)or(xx>500)or(xx<>round(xx))) then
			codeErreurLocal:=er_valeurIncorrecte;
		reussi:=codeErreurLocal=0;
		if not reussi then begin
			ligneErronee:=1;afficheMessageErreurN(fenetre,codeErreurLocal);end;
		if reussi then if not CadreImpressionCopieAffiche then begin
			controleCadreImpressionCopie(fig,codeErreurLocal);
			reussi:=codeErreurLocal=0;
			end else copieImpressionCadreDefaut:=0;
		if reussi then begin
      {le type de copie}
      exTypeCopie:=typeDeCopieParDefaut;
			if lDlg[0].Reponse=phraseDeNumero(phrComboVectoriseCouleur) then
        typeDeCopieParDefaut:=typCopie_VectoriseeCouleur
      else if lDlg[0].Reponse=phraseDeNumero(phrComboVectoriseNoirEtBlanc) then
        typeDeCopieParDefaut:=typCopie_VectoriseeNoirEtBlanc
      else typeDeCopieParDefaut:=typCopie_BitmapCouleurAjustee;
      FigureModifiee:=figureModifiee or (exTypeCopie<>typeDeCopieParDefaut);
      {largeur image ou repère}
      exCopieImpressionLargeurImageDefaut:=copieImpressionLargeurImageDefaut;
			copieImpressionLargeurImageDefaut:=
       	(LDlg[NbLignes+1].reponse=phraseDeNumero(phrLargeurFenetre));
      FigureModifiee:=figureModifiee or
      	(exCopieImpressionLargeurImageDefaut<>copieImpressionLargeurImageDefaut);
      {la valeur numérique}
      exCopieImpressionMMdefaut:=copieImpressionMMdefaut;
			copieImpressionMMdefaut:=round(xx);
      FigureModifiee:=figureModifiee or(exCopieImpressionMMdefaut<>copieImpressionMMdefaut);
			end;
	end;{cm_copierAjuster}
	cm_creerPrototype:reussi:=creePrototypeDapresDialogue(fig);
	else reussi:=creeObjetParDialogueOk(fig,donnees);
end;{case CommandeEnCours}
if reussi and(commandeEnCours<>cm_imprimer)and(commandeEnCours<>cm_copierAjuster) then
 metAuFrigo(fig,frigoProvisoire);
{mise au congélateur pour annulation ultérieure}
if reussi then begin Detruitfrigo;
  if fig^.import and (blocImportFig=nil) then newBlocImport(fig);
	end else recuperefrigoLocal(fig);
if not reussi and(ligneErronee>0)and(ligneErronee<=NbLignes) then
		numLigne:=ligneErronee;
traiteDialogue:=reussi;
if reussi then exportePosition(fig);
end;end;
{-----------------------------------------------------------------}
initialization
frigoProvisoire:=nil;pointsLiesParDefaut:=true;signalerProblemes:=true;end.






