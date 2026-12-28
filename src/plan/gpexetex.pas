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
{version delphi du 06-01-2002}
unit GPexeTex;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,GCconst,GPconst,BaseProc,BaseType,Gpenscm,GPnumero,gpAtome,GPType,
	GPctrl,GPcreObj,SysUtils,GPexeCom,GPpreDes,GPDesFig,GPctExpr,GPconstr,GPpremob,fenExpr,
	GPmenu,Gpdetrob,GPmodele,GPFenCom,GPfonction,GPsouris,GPtexFig,GPAnobj,GPcurseur,Partiesr, Types, WinCompat;

procedure test(fig:PfigureGeoplan);
procedure AjouteLigneCommentaire(fig:PfigureGeoplan;Ligne:string);export;
function executeLigneFigure(fig:PfigureGeoplan;ligne:string;
	niveauControle:byte):word;export;
	{renvoie 0 si réussi, sinon un code d'erreur}
	{niveauControle 1: non respect des interdictions et protections
				2: respect des interdictions et protections}
function executeLigneFigureEtRedessine(fig:PfigureGeoplan;ligne:string;
	niveauControle:byte):word;export;
function executeTexteFigure(fig:PfigureGeoplan;texteFigure:Pchar;
	niveauControle:byte):word;export;
function executeLigneTexteFigure(fig:PfigureGeoplan;ligne:shortString;
	Aredessiner:boolean;niveauControle:byte):word;{renvoie la ligne fausse}
function GPtexteExecutable(texte:Pchar):integer;
{renvoie la ligne fausse sans toucher à la figure}
function GPInstalleTexteFigureNouvelle(nomComplet:string):boolean;export;
procedure GPInstalleTexteFigureNouvelleEspace(texte:Pchar);export;
procedure executeParagrapheAexecutionDifferee(numFig:integer);export;
const er_Commentaire=99;
			er_phraseDifferee=98;
			er_debutDe=97;
var executerPhrasesDifferees:boolean;DemandeExecutionDifferee:PfigureGeoplan;
    dernierObjetAvecLigneDessin:boolean;{ce booléen, habituellement à false,
    est mis à false à chaque ligne d'exécution d'une phrase de construction
    et à true à chaque ligne de dessin d'un objet.
    A la fin de l'exécution du texte de la figure, il est donc à true si le
    dernier objet créé est accompagné d'une ligne de dessin. GPmodele utilise
    cette valeur pour mémoriser ce fait, dont la conséquence est que les objets
    créés selon ce prototype hériteront à la création, des caractéristiques de
    dessin, et à l'exécution, des couleurs RVB si elles sont variables.}
{-----------------------------------------------------------------}
implementation
uses Verification,GPexetes,GPcharge,GPclose;
var phraseDiffereeCompactee:string;
  nombreDeCoefDejaDonnes:integer;{sert à mémoriser les distributions de coefs
   aux commandes de position où Vue mémorisée. Initialisé à 0}

procedure AjouteLigneCommentaire(fig:PfigureGeoplan;Ligne:string);
var P,Q:Pchar;Comment:array[0..255]of char;
 begin
  StrPcopy(Comment,PhraseDeNumero(phrCommentaire)+#13#10);
	if fig^.commentaire=NIL then fig^.commentaire:=StrNew(Comment);
	Ligne:=Ligne+#13#10;
	GetMem(Q,+length(Ligne)+1);
	StrPCopy(Q,Ligne);
	GetMem(P,strlen(fig^.Commentaire)+Strlen(Q)+1);
	StrCopy(P,fig^.Commentaire);
	P:=StrCat(P,Q);
	StrDispose(fig^.Commentaire);
	Fig^.Commentaire:=StrNew(P);
	StrDispose(P);StrDispose(Q);
 end;
{-----------------------------------------------------------------}
procedure executeLigneAlias(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i,n1:byte;nu,nu2,j:integer;bout:mot;
begin with fig^,ligneEpluchee^ do begin
controlePointExistant(fig,donneesEnOrdre[1],niveauControleLigne,n1,codeErreurLigne);
if (codeErreurLigne=0)and(n1<premOC) then codeErreurLigne:=er_nomIncorrect;
if codeErreurLigne>0 then begin nomConteste:=donneesEnOrdre[1];
	 afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
{on remet la chaine d'origine endommagée par la procédure d'épluchage}
donneesEnOrdre[2]:=copy(ligneComplete,pos(':',ligneComplete)+2,
	length(ligneComplete)-pos(':',ligneComplete)-1);
{if NbTX+length(donneesEnOrdre[2])+1>NbTXMax then begin codeErreurLigne:=er_structureSaturee;
	nomConteste:=donneesEnOrdre[2];afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;}
bout:=nomOC(n1);
if bout<>donneesEnOrdre[2] then bout:=bout+' '+donneesEnOrdre[2];
{retrait du texte appartenant à l'objet}
with OC[n1] do begin nu:=NoTX;nu2:=NuTX;end;
if nu>0 then begin
	for i:=premOC to NbOC do with OC[i] do if (NoTX>0)and(nuTX>nu2) then dec(nuTX,nu);
  delete(TX,nu2,nu);
	{dec(NbTX,nu);for j:=nu2 to NbTX do TX[j]:=TX[j+nu];}end;
{installation du nouveau texte}
with OC[n1] do begin noTX:=length(bout);nuTX:=NbTX+1;TX:=TX+bout;
	{inc(NbTX,noTX);for i:=1 to noTX do TX[nuTX+i-1]:=bout[i];}
	with GD do if (numeroPhrase=phrGrosAlias) then
		donneesGroupees:=donneesGroupees or $2000{1 en 14}
		else donneesGroupees:=donneesGroupees and $DFFF;{0 en 14}
	end;
if AredessinerLigne then redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
procedure executeLignePositionRoxy(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var Xmin,Xmax,Ymax:real;
begin with fig^,ligneEpluchee^ do begin
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,Xmin,codeErreurLigne);
	if codeErreurLigne>er_lim then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
calculValeurDonnee(fig,donneesEnOrdre[2],niveauControleLigne,Xmax,codeErreurLigne);
	if codeErreurLigne>er_lim then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
calculValeurDonnee(fig,donneesEnOrdre[3],niveauControleLigne,Ymax,codeErreurLigne);
	if codeErreurLigne>er_lim then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
if Xmax<=Xmin then begin codeErreurLigne:=er_nombreIncorrect;
	afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
if largCadre>hautCadre then ratX:=hautCadre/200 else ratX:=largCadre/200;
uX:=200/(Xmax-Xmin);Xorig:=-(Xmin+Xmax)/2*uX;
Yorig:=(2*Ymax-Xmax+Xmin)/2*uX;
uXinit:=uX;XorigInit:=Xorig;YorigInit:=Yorig;
calculeNouveaurepere(fig);construitObjetsLiesAfenetre(fig);
if AredessinerLigne then redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneSupprimerAntecedents(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var numFonc:byte;
begin with fig^,ligneEpluchee^ do begin
controleObjetExistant(fig,ge_fonction,donneesEnOrdre[1],niveauControleLigne,numFonc,codeErreurLigne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
if OC[numFonc].code<>cm_fonctionDefinieParValeurs then begin nomConteste:=donneesEnOrdre[1];
  codeErreurLigne:=er_fonctionNonParValeurs;afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
include(ensFonctionsDefiniesParValeurModifiees,numFonc);
retireAntecedents(fig,OC[numFonc].nuFonction,donneesEnOrdre[2],codeErreurligne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
{if AredessinerLigne then redessineBrutal(fig);}
end;end;
{-----------------------------------------------------------------}
procedure executeLigneValeursPour(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var numFonc:byte;
begin with fig^,ligneEpluchee^ do begin
controleObjetExistant(fig,ge_fonction,donneesEnOrdre[1],niveauControleLigne,numFonc,codeErreurLigne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
if OC[numFonc].code<>cm_fonctionDefinieParValeurs then begin nomConteste:=donneesEnOrdre[1];
  codeErreurLigne:=er_fonctionNonParValeurs;afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
if numFonc<NbOC then include(ensFonctionsDefiniesParValeurModifiees,numFonc);
ajouteValeurs(fig,OC[numFonc].nuFonction,donneesEnOrdre[2],codeErreurligne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
if AredessinerLigne then redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneLibre(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var numObj:byte;coef:array40real;affImpossible:boolean;
begin with fig^,ligneEpluchee^ do begin nomObj:=donneesEnOrdre[1];
controleLibre(fig,nomObj,niveauControleLigne,numObj,codeErreurLigne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
include(ensLibresParametresDansPrototype,numObj);{pour écriture dans prototype}
with OC[numObj] do begin
	calculValeurDonnee(fig,donneesEnOrdre[2],niveauControleLigne,coef[1],codeErreurLigne);
	if codeErreurLigne>er_lim then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
	if NbDonnees>2 then
		calculValeurDonnee(fig,donneesEnOrdre[3],niveauControleLigne,coef[2],codeErreurLigne);
	if codeErreurLigne>er_lim then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
	case code of
		cm_PointMobileSurSegment,cm_PointMobileSurArc:
			affImpossible:=Hors01(coef[1]);
		cm_VariableReelle,cm_VariableEntiere:begin
			controleAffectation(fig,numObj,coef[1],coef[2],coef[1],coef[2],codeErreurLigne);
			affImpossible:=codeErreurLigne>er_lim;
      if affImpossible then begin codeErreurLigne:=0;exit;end;
      if (codeErreurLigne<>0)and(codeErreurLigne<er_lim) then begin codeErreurLigne:=0;
      	exit;end;
      end;
		cm_PointMobileSurDemiDroite:affImpossible:=(coef[1]<0);
		cm_PointDansCadre:affImpossible:=Hors01(coef[1]) or Hors01(coef[2]);
		cm_pointAabscisseEntiere:affImpossible:=(coef[1]<>round(coef[1]));
		cm_pointAcoordonneesEntieres:
			affImpossible:=(coef[1]<>round(coef[1]))or(coef[2]<>round(coef[2]));
		cm_variableEntiereLibre:affImpossible:=coef[1]<>round(coef[1]);
		else affImpossible:=false;
		end;
	if affImpossible then begin codeErreurLigne:=er_affectationImpossible;
		afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
	agite(fig,[numObj],coef,AredessinerLigne);
end;end;end;
{-----------------------------------------------------------------}
procedure executeLigneLibreActif(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var numObj:byte;coef:array40real;
begin with fig^,ligneEpluchee^ do begin nomObj:=donneesEnOrdre[1];
controleLibre(fig,nomObj,niveauControleLigne,numObj,codeErreurLigne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
if OC[numObj].bloque then begin codeErreurLigne:=er_objetBloque;nomConteste:=nomObj;
		afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
NlibreActif:=numObj;stockNlibreActif:=NlibreActif;recalculeMobilite(fig);end;end;
{-----------------------------------------------------------------}
procedure executeLigneSupprimer(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i:byte;ens:byteSet;
begin with fig^,ligneEpluchee^ do begin nomObj:=donneesEnOrdre[1];
controleEnsembleExistantsOuNon(fig,donneesEnOrdre[1],ens);
if codeErreurLigne>er_lim then begin codeErreurLigne:=0;exit;end;
detruitSelectionParProgramme(fig,ens);
if AredessinerLigne then redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneAutoriserAcces(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i:byte;ens:byteSet;
begin with fig^,ligneEpluchee^ do begin nomObj:=donneesEnOrdre[1];
controleEnsembleExistantsOuNon(fig,donneesEnOrdre[1],ens);
for i:=1 to nbOC do if i in ens	then OC[i].recoitBooleen(rb_accesInterdit,false);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneDeproteger(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i:byte;ens:byteSet;
begin with fig^,ligneEpluchee^ do begin nomObj:=donneesEnOrdre[1];
controleEnsembleExistantsOuNon(fig,donneesEnOrdre[1],ens);
for i:=1 to nbOC do if i in ens	then OC[i].recoitBooleen(rb_protege,false);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneProtegerSaufRedefinition(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i:byte;ens:byteSet;
begin with fig^,ligneEpluchee^ do begin nomObj:=donneesEnOrdre[1];
controleEnsembleExistantsOuNon(fig,donneesEnOrdre[1],ens);
for i:=1 to nbOC do if i in ens	then begin OC[i].recoitBooleen(rb_protege,true);
	OC[i].recoitBooleen(rb_protegeSaufRedefinition,true);end;
end;end;
{-----------------------------------------------------------------}
procedure executeLigneSelectionTrace(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i:byte;NbObj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin ensSelectionTrace:=[];
controleListe(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
for i:=1 to NbObj do if OC[liste[i]].dessinable then include(ensSelectionTrace,liste[i]);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneSuiteSelectionTrace(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i:byte;NbObj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin
controleListe(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
for i:=1 to NbObj do if OC[liste[i]].dessinable then include(ensSelectionTrace,liste[i]);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneAffecterVariableNumerique(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
begin with ligneEpluchee^ do
if not executerPhrasesDifferees then codeErreurLigne:=er_phraseDifferee
	else begin
AffecteVariableNumeriqueParTexte
	(fig,donneesEnOrdre[1],donneesEnOrdre[2],niveauControleLigne,AredessinerLigne,codeErreurLigne);
if codeErreurLigne>0 then afficheMessageErreurN(fig^.fenetre,codeErreurLigne);end;end;
{-----------------------------------------------------------------}
procedure executeLigneAffecterPointSurPoint(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
begin with ligneEpluchee^ do begin AffectePointSurPointParTexte
	(fig,donneesEnOrdre[1],donneesEnOrdre[2],niveauControleLigne,AredessinerLigne,codeErreurLigne);
if codeErreurLigne>0 then afficheMessageErreurN(fig^.fenetre,codeErreurLigne);end;end;
{-----------------------------------------------------------------}
procedure executeLigneAffecterPointParCoordonnees(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
begin with ligneEpluchee^ do begin AffectePointParCoordonneesParTexte
	(fig,donneesEnOrdre[1],donneesEnOrdre[4],donneesEnOrdre[2],donneesEnOrdre[3],
	niveauControleLigne,AredessinerLigne,codeErreurLigne);
if codeErreurLigne>0 then afficheMessageErreurN(fig^.fenetre,codeErreurLigne);end;end;
{-----------------------------------------------------------------}
procedure executeLigneRenommer(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
begin with ligneEpluchee^ do begin codeErreurLigne:=RenommeGP(fig,niveaucontroleLigne,
	donneesEnOrdre[1]+';'+donneesEnOrdre[2]);
if AredessinerLigne and(codeErreurLigne=0) then redessineBrutal(fig);end;end;
{-----------------------------------------------------------------}
procedure executeDessinNum(fig:PfigureGeoplan;numObj:byte;ligneEpluchee:PligneEpluchee;Ainitialiser:boolean);
var i,po,po2:byte;nomObj:chaine10;numMot:word;bout,motLu:mot;
	xx:real;correct:boolean;netaitPasDessine:boolean;
begin with fig^,ligneEpluchee^,OC[numObj],GD do begin nomObj:=nomOC(numObj);
if numObj=NbOC then dernierObjetAvecLigneDessin:=true;
netaitpasdessine:=not adessiner; {pour actualiser si courbe pas dessinée auparavant}
if Ainitialiser then begin 	donneesGroupees:=0;RVBrouge:=0;RVBbleu:=0;RVBvert:=0;
  recoitStyle(0);
	typeCourbe:=genre=ge_courbe;
	if genre=ge_point then inc(donneesGroupees,cd_Amarquer);
	if (genre=ge_courbe)and(code<>cm_grapheSuite) then
		inc(donneesGroupees,cd_pointsLies);
	if code=cm_grapheSuite then inc(donneesGroupees,cd_epais);
  end;
{recherche et gestion d'une couleur RVB}
if pos(PhraseDeNumero(MotSuppCouleurRVB),donneesEnOrdre[2])>0 then begin
	po:=pos(PhraseDeNumero(MotSuppCouleurRVB),donneesEnOrdre[2]);
  po2:=po+10;
  repeat inc(po2)until (donneesEnOrdre[2][po2]=')')or(po2>length(donneesEnOrdre[2]));
  if po2>length(donneesEnOrdre[2]) then begin codeErreurLigne:=er_couleurRVB;
    afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
  MotLu:=copy(donneesEnOrdre[2],po,po2-po+1);
  delete(donneesEnOrdre[2],po,po2-po+1);
  while donneesEnOrdre[2][1] in [',',' '] do delete(donneesEnOrdre[2],1,1);
  while donneesEnOrdre[2][length(donneesEnOrdre[2])] in [',',' '] do
    delete(donneesEnOrdre[2],length(donneesEnOrdre[2]),1);
  delete(motLu,1,length(PhraseDeNumero(MotSuppCouleurRVB)));delete(motLu,length(MotLu),1);
  {recherche du rouge}
  po:=pos(',',motLu);
  if po=0 then begin codeErreurLigne:=er_couleurRVB;
    afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
  bout:=copy(MotLu,1,po-1);delete(MotLu,1,po);
  retireBlancsEnBoutsMot(bout);
  if bout[1] in ['0'..'9'] then begin numRouge:=0;
    calculValeurDonnee(fig,bout,niveauControleLigne,xx,codeErreurLigne);
    if codeErreurLigne>0 then begin
      afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
    if (xx<0)or(xx>255) then begin codeErreurLigne:=er_couleurRVB;
    	afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
    RVBrouge:=round(xx);
  end else begin controleObjetExistant(
    fig,ge_scalaire,bout,niveauControleLigne,numRouge,codeErreurLigne);
  	if codeErreurLigne>er_lim then begin
      afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
    end;
  {recherche du vert}
  po:=pos(',',motLu);
  if po=0 then begin codeErreurLigne:=er_couleurRVB;
    afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
  bout:=copy(MotLu,1,po-1);delete(MotLu,1,po);
  retireBlancsEnBoutsMot(bout);
  if bout[1] in ['0'..'9'] then begin numVert:=0;
    calculValeurDonnee(fig,bout,niveauControleLigne,xx,codeErreurLigne);
    if codeErreurLigne>0 then begin
      afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
    if (xx<0)or(xx>255) then begin codeErreurLigne:=er_couleurRVB;
    	afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
    RVBvert:=round(xx);
  end else begin controleObjetExistant(
    fig,ge_scalaire,bout,niveauControleLigne,numVert,codeErreurLigne);
  	if codeErreurLigne>er_lim then begin
      afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
    end;
  {recherche du bleu}
  bout:=MotLu;
  retireBlancsEnBoutsMot(bout);
  if bout[1] in ['0'..'9'] then begin numBleu:=0;
    calculValeurDonnee(fig,bout,niveauControleLigne,xx,codeErreurLigne);
    if codeErreurLigne>er_lim then begin
      afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
    if (xx<0)or(xx>255) then begin codeErreurLigne:=er_couleurRVB;
    	afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
    RVBbleu:=round(xx);
  end else begin controleObjetExistant(
    fig,ge_scalaire,bout,niveauControleLigne,numBleu,codeErreurLigne);
  	if codeErreurLigne>er_lim then begin
      afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
    end;
  if donneesEnOrdre[2]='' then begin if AredessinerLigne then redessineBrutal(fig);
  	exit;end;
  end;
{fin de la recherche et de la gestion d'une couleur RVB}
	repeat isoleMot(donneesEnOrdre[2],motLu,numMot);
		if numMot=0 then begin nomconteste:=motLu;
			codeErreurLigne:=er_motNonReconnu;
			afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
		case numMot of
      MotNoir:recoitCouleurStandard(exNoir);
			MotGris:recoitCouleurStandard(exGris);
			MotGrisFonce:recoitCouleurStandard(exGrisFonce);
			MotRose:recoitCouleurStandard(exRose);
			MotRoseFonce:recoitCouleurStandard(exRoseFonce);
			MotRouge:recoitCouleurStandard(exRouge);
			MotRougeFonce:recoitCouleurStandard(exRougeFonce);
			MotCiel:recoitCouleurStandard(exCiel);
			MotCielFonce:recoitCouleurStandard(exCielFonce);
			MotBleu:recoitCouleurStandard(exBleu);
			MotBleuFonce:recoitCouleurStandard(exBleuFonce);
			MotJaune:recoitCouleurStandard(exJaune);
			MotJauneFonce:recoitCouleurStandard(exJauneFonce);
			MotVert:recoitCouleurStandard(exVert);
		  MotVertFonce:recoitCouleurStandard(exVertFonce);
			MotBlanc,MotCouleurDuFond:recoitCouleurStandard(15);
			MotMarqueNonDessinee:donneesGroupees:=donneesGroupees and $F9FF;{0 en 10 et 11}
			MotMarqueFine:donneesGroupees:=(donneesGroupees and $FBFF) or $0200;{0 en 11 et 1 en 10}
			MotMarqueEpaisse:donneesGroupees:=donneesGroupees or $0600;{1 en 10 et en 11}
			MotNomNonDessine:donneesGroupees:=donneesGroupees or $0800;{1 en 12}
			MotTirete:donneesGroupees:=donneesGroupees or $0100;{1 en 9}
			MotTraitEpais:donneesGroupees:=donneesGroupees or $0200;{1 en 10}
			MotNonGradue:donneesGroupees:=donneesGroupees or $0400;{1 en 11}
			MotChiffre:donneesGroupees:=donneesGroupees or $2000;
			MotQuadrille:recoitStyle(sty_quadrille);
			MotPlein:recoitStyle(sty_plein);
			MothHorizontal:recoitStyle(sty_hHorizontal);
			MothVertical:recoitStyle(sty_hVertical);
			MothDiagonal:recoitStyle(sty_hDiagonal);
			MothDiagonalInverse:recoitStyle(sty_hDiagonalInverse);
			MotCroise:recoitStyle(sty_croise);
			MotCroiseDiagonal:recoitStyle(sty_croiseDiagonal);
			MotNonDessine:begin recoitStyle(sty_nonDessine);
				if (numObj=4){Roxy}then for i:=1 to 3 do
					OC[i].GD.recoitStyle(sty_nonDessine);end;
			MotDessine:begin recoitStyle(sty_Dessine);
				if (numObj=4){Roxy}then for i:=1 to 3 do
					OC[i].GD.recoitStyle(sty_Dessine);end;
			MotRempliCouleurFond:recoitStyle(sty_couleurFond);
			MotPointsLies:donneesGroupees:=donneesGroupees or $0800;{1 en 12}
			MotPointsNonLies:donneesGroupees:=donneesGroupees and $F7FF;{0 en 12}
			MotPointsFins:donneesGroupees:=donneesGroupees and $FDFF;{0 en 10}
			motNomAuDessus:donneesGroupees:=donneesGroupees or $0010;{1 en 5}
			motNomAuDessous:donneesGroupees:=donneesGroupees or $0020;{1 en 6}
			motNomAdroite:donneesGroupees:=donneesGroupees or $0080;{1 en 8}
			motNomAgauche:donneesGroupees:=donneesGroupees or $0040;{1 en 7}
			end;
	until donneesEnOrdre[2]='';
	if typecourbe then if (netaitpasdessine and adessiner)
  	or ((code=cm_courbeLieu)and not pointsNonLies) then construitobjet(fig,numobj);
	{les courbes ne sont actualisées que quand on les dessine}
end;end;
{-----------------------------------------------------------------}
procedure executeLigneDessin(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee;Ainitialiser:boolean);
var i,po,po2,numObj:byte;
begin with fig^,ligneEpluchee^ do begin nomObj:=donneesEnOrdre[1];
controleObjetExistantSansGenre(fig,nomObj,niveauControleLigne,numObj,codeErreurLigne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
with OC[numObj],GD do begin
	if not dessinable then begin nomConteste:=nomObj;codeErreurLigne:=er_objetNondessinable;
		afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
retireBlancsEnBouts(donneesEnOrdre[2]);
executeDessinNum(fig,numObj,ligneEpluchee,Ainitialiser);
if AredessinerLigne and(codeErreurLigne<er_lim) then redessineBrutal(fig);
end;end;end;
{-----------------------------------------------------------------}
procedure executeLigneChangerDessin(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i,nbobj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin
controleListeDessinablesNonProteges(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
for i:=1 to NbObj do begin executeDessinNum(fig,liste[i],ligneEpluchee,false);
	if codeErreurLigne>er_lim then exit;end;
if AredessinerLigne then redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneCreation(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var bool:boolean;
begin with fig^,ligneEpluchee^ do begin
if (numeroPhrase=phrRapCourbeGrapheSansDecoupage)or(numeroPhrase=phrRapCourbeGrapheULSansDecoupage) then
	begin {on rajoute les 300 points par défaut en donnée numéro 4 et on corrige le numéro de phrase}
  dec(numeroPhrase,2);donneesEnOrdre[6]:=donneesEnOrdre[5];donneesEnOrdre[5]:=donneesEnOrdre[4];
  donneesEnOrdre[4]:='300';inc(NbDonnees);regroupeDonnees;end;
codeDeLoption:=codeObjetDePhrRap(numeroPhrase);
if codeDeLoption=cm_affichageTexte then begin
	{on remet la chaine d'origine endommagée par la procédure d'épluchage}
	donneesEnOrdre[1]:=copy(ligneComplete,pos(':',ligneComplete)+2,
	length(ligneComplete)-pos(':',ligneComplete)-1);
  regroupeDonnees;end;
bool:=CreeObjetParTexte
	(fig,donneesRegroupees,niveauControleLigne,codeDeLoption,nomObj,objHS,objRedef);
if not bool then codeErreurLigne:=er_syntaxeIncorrecte;{er_creationImpossible}
if AredessinerLigne and bool then redessineBrutal(fig);
dernierObjetAvecLigneDessin:=false;
end;end;
{-----------------------------------------------------------------}
procedure executeLignePilotageEnBoucle(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i:byte;bool:boolean;NbObj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin
controleListe(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne=0 then for i:=1 to NbObj do with OC[liste[i]] do
	if pilotableEnBoucle then recoitBooleen(rb_enBoucle,true)
	else begin codeErreurLigne:=er_nomIncorrect;{@@@@@@@@@@@@er_objetHorsSujet}
		nomConteste:=nomOCavecVec(liste[i]);break;end;
if codeErreurLigne<>0 then afficheMessageErreurN(fenetre,codeErreurLigne);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneObjetsLibresBloques(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i:byte;bool:boolean;NbObj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin
controleListe(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne=0 then for i:=1 to NbObj do with OC[liste[i]] do
	if libre then begin recoitBooleen(rb_bloque,true);
		if NlibreActif=liste[i] then NlibreActif:=0;end
	else begin codeErreurLigne:=er_objetNonLibre;
		nomConteste:=nomOCavecVec(liste[i]);break;end;
if codeErreurLigne<>0 then afficheMessageErreurN(fenetre,codeErreurLigne);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneDeBloquer(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i:byte;bool:boolean;NbObj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin
controleListe(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne=0 then for i:=1 to NbObj do with OC[liste[i]] do
	if libre then recoitBooleen(rb_bloque,false)
	else begin codeErreurLigne:=er_objetNonLibre;
		nomConteste:=nomOCavecVec(liste[i]);break;end;
if codeErreurLigne<>0 then afficheMessageErreurN(fenetre,codeErreurLigne);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneObjetsAccesInterdit(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i:byte;bool:boolean;NbObj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin
controleListe(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne=0 then for i:=1 to NbObj do with OC[liste[i]] do
	recoitBooleen(rb_accesInterdit,true)
  else afficheMessageErreurN(fenetre,codeErreurLigne);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneObjetsProteges(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i:byte;bool:boolean;NbObj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin
controleListe(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne=0 then for i:=1 to NbObj do with OC[liste[i]] do
	recoitBooleen(rb_protege,true) else afficheMessageErreurN(fenetre,codeErreurLigne);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneRappelsLimites(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i:byte;bool:boolean;NbObj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin
controleListe(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne=0 then for i:=1 to NbObj do with OC[liste[i]] do begin
	recoitBooleen(rb_protege,true);recoitBooleen(rb_rappelLimite,true);
	end else afficheMessageErreurN(fenetre,codeErreurLigne);
end;end;
{-----------------------------------------------------------------}
procedure executeLignePasDePilotage(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var nomObj:chaine10;
		blocDonnees:PblocAnalyse;
		numMot:word;motLu:mot;
begin with fig^,ligneEpluchee^ do begin new(blocDonnees);
with blocDonnees^ do begin
nomObj:=donneesEnOrdre[1];
niveauControle:=niveauControleLigne;
controleLibre(fig,nomObj,niveauControleLigne,numObj,codeErreurLigne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(fenetre,codeErreurLigne);
	dispose(blocDonnees);exit;end;
donneesRegroupees:=donneesEnOrdre[2]+';';{pas}
with OC[numObj] do begin obj.code:=code;
codeOption:=cm_modifierParametresPilotage;
repeat isoleMot(donneesEnOrdre[3],motLu,numMot);
		if numMot=0 then begin nomconteste:=motLu;
			codeErreurLigne:=er_motNonReconnu;
			afficheMessageErreurN(fenetre,codeErreurLigne);dispose(blocDonnees);exit;end;
		case numMot of
		motModifiable:donneesRegroupees:='1;'+donneesRegroupees;
		motNonModifiable:donneesRegroupees:='0;'+donneesRegroupees;
		motRelatifArc,motRelatifCercle,motRelatifSegment:
			donneesRegroupees:=donneesRegroupees+'0';{par défaut}
		motRelatifRepereDemiDroite,motRelatifRepereDroite,motEnBoucle,motRelatifRoxy:
			donneesRegroupees:=donneesRegroupees+'0';{non par défaut}
		motRelatifFenetre:if code in [cm_pointLibre,cm_pointDansCadre,
			cm_PointMobileSurDroite,cm_PointMobileSurDemiDroite] then
			donneesRegroupees:=donneesRegroupees+'1'{par défaut}
			else if code in [cm_PointMobileSurSegment,cm_pointMobileSurCercle,
				cm_PointMobileSurArc] then donneesRegroupees:=donneesRegroupees+'1';{non par défaut}
		end;
	until donneesEnOrdre[3]='';
if donneesRegroupees[length(donneesRegroupees)]=';' then
	donneesRegroupees:=donneesRegroupees+'1';
donnees:=donneesRegroupees;
codeErreur:=0;
modifieParametresPilotage(fig,blocDonnees);
codeErreurLigne:=codeErreur;
end;end;dispose(blocDonnees);end;end;
{-----------------------------------------------------------------}
procedure executeLigneHauteurZoneAffichage(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var hau:real;
begin with fig^,ligneEpluchee^ do begin hau:=50;
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,hau,codeErreurLigne);
if hau<4 then hau:=4;if hau>hautCadre-10 then hau:=hautCadre-10;
if codeErreurLigne<>0 then afficheMessageErreurN(fenetre,codeErreurLigne)
else yCloison:=round(hau);
if AredessinerLigne and(codeErreurLigne=0) then redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneLimiteImage(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var V:array[1..4] of real;
	 i:byte;
begin with fig^,CadreImpressionCopie,ligneEpluchee^ do begin
for i:=1 to 4 do begin
	calculValeurDonnee(fig,donneesEnOrdre[i],niveauControleLigne,V[i],codeErreurLigne);
	if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
	if V[i]<0.01 then V[i]:=0.01;if V[i]>0.99 then V[i]:=0.99;
	V[i]:=round(1000*V[i])/1000;{on ne garde que trois décimales}
end;
if (abs(V[3]-V[1])*largCadre<5) or (abs(V[4]-V[2])*hautCadre<5) then begin
	codeErreurLigne:=er_valeurIncorrecte;
	afficheMessageErreurN(fenetre,codeErreurLigne);exit;
end;
if V[1]<V[3] then begin XG:=V[1];XD:=V[3];end else begin XG:=V[3];XD:=V[1];end;
if V[2]<V[4] then begin YG:=V[2];YD:=V[4];end else begin YG:=V[4];YD:=V[2];end;
if AredessinerLigne then redessineBrutal(fig);
actualiseMenuFigure(fig);
end;end;
{-----------------------------------------------------------------}
procedure executeLignePositionDeLaffichage(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var num:byte;xx,yy:real;
begin with fig^,ligneEpluchee^ do begin
controleObjetExistant(fig,ge_affichage,donneesEnOrdre[1],niveauControleLigne,
	num,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
calculValeurDonnee(fig,donneesEnOrdre[2],niveauControleLigne,xx,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
calculValeurDonnee(fig,donneesEnOrdre[3],niveauControleLigne,yy,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
if (xx<0)or(xx>30000)or(xx<>round(xx))or(yy<0)or(yy>30000)or(yy<>round(yy)) then
	codeErreurLigne:=er_valeurIncorrecte;
if xx>largCadre-20 then xx:=largCadre-20;
if yy>hautCadre-20 then yy:=hautCadre-20;
if xx<2 then xx:=2;if yy<1 then yy:=1;
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
with OC[num] do begin CR[nuCR]:=xx;CR[nuCR+1]:=yy;end;
if AredessinerLigne and(codeErreurLigne=0) then redessineBrutal(fig);end;end;
{-----------------------------------------------------------------}
procedure executeLigneCurseur(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
{portage : « Curseur de k: (10,2) », suivi ou non de « , pas 0.1 » et de « , longueur 200 »}
var num:byte;xx,yy,pas,longueur:real;rang:byte;
begin with fig^,ligneEpluchee^ do begin pas:=0;longueur:=0;
controleObjetExistant(fig,ge_scalaire,donneesEnOrdre[1],niveauControleLigne,num,codeErreurLigne);
if (codeErreurLigne=0)and not OC[num].curseurPossible then begin
	nomConteste:=donneesEnOrdre[1];codeErreurLigne:=er_objetNonLibre;end;
if codeErreurLigne=0 then
	calculValeurDonnee(fig,donneesEnOrdre[2],niveauControleLigne,xx,codeErreurLigne);
if codeErreurLigne=0 then
	calculValeurDonnee(fig,donneesEnOrdre[3],niveauControleLigne,yy,codeErreurLigne);
if (codeErreurLigne=0)and((numeroPhrase=phrCurseurAvecPas)or(numeroPhrase=phrCurseurAvecPasLongueur)) then
	calculValeurDonnee(fig,donneesEnOrdre[4],niveauControleLigne,pas,codeErreurLigne);
if (codeErreurLigne=0)and((numeroPhrase=phrCurseurAvecLongueur)or(numeroPhrase=phrCurseurAvecPasLongueur)) then begin
	if numeroPhrase=phrCurseurAvecLongueur then rang:=4 else rang:=5;
	calculValeurDonnee(fig,donneesEnOrdre[rang],niveauControleLigne,longueur,codeErreurLigne);
	if (codeErreurLigne=0)and((longueur<longueurCurseurMin)or(longueur>30000)or(longueur<>round(longueur)))
		then codeErreurLigne:=er_valeurIncorrecte;end;
if (codeErreurLigne=0)and((xx<0)or(xx>30000)or(xx<>round(xx))or(yy<0)or(yy>30000)or(yy<>round(yy))
	or(pas<0)) then codeErreurLigne:=er_valeurIncorrecte;
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
with OC[num] do begin avecCurseur:=true;xCurseur:=round(xx);yCurseur:=round(yy);pasCurseur:=pas;
	longueurCurseur:=longueurCurseurRetenue(round(longueur));end;
if yCloison=0 then yCloison:=round(max(30,yy+22));
if AredessinerLigne then redessineBrutal(fig);end;end;
{-----------------------------------------------------------------}
procedure executeLigneDelaiDeMiseAlheure(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var xx:real;
begin with fig^,ligneEpluchee^ do begin
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,xx,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
if (xx<delaiTempsMin)or(xx>60000)or(xx<>round(xx)) then
	codeErreurLigne:=er_valeurIncorrecte;
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
delaiTempsModifie:=true;delaiTemps:=round(xx);end;end;
{-----------------------------------------------------------------}
procedure executeLigneParametresComPosition(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i,num,nbRe:byte;coef:array40real;
begin with fig^,ligneEpluchee^ do begin
controleObjetExistant(fig,ge_commande,donneesEnOrdre[1],niveauControleLigne,
	num,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
with OC[num] do begin
	if code<>cm_comPosition then begin codeErreurLigne:=er_NomIncorrect;
		nomConteste:=donneesEnOrdre[1];
		afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
	controleListeReels(fig,donneesEnOrdre[2],niveauControleLigne,coef,nbRe,codeErreurLigne);
	if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
  if nombreDeCoefDejaDonnes=0 then for i:=1 to noCR do CR[nuCR+i-1]:=0;
	if NbRe+nombreDeCoefDejaDonnes>noCR then begin
    codeErreurLigne:=er_ligneNonExecutable;afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
	for i:=nombreDeCoefDejaDonnes+1 to nombreDeCoefDejaDonnes+nbRe do CR[nuCR+i-1]:=coef[i-nombreDeCoefDejaDonnes];
  inc(nombreDeCoefDejaDonnes,NbRe);
  if nombreDeCoefDejaDonnes=noCR then nombreDeCoefDejaDonnes:=0;
end;end;end;
{-----------------------------------------------------------------}
procedure executeLigneDessinLimite(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i,num,nbobj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin
controleObjetExistant(fig,ge_cadre,donneesEnOrdre[1],niveauControleLigne,
	num,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
controleListeDessinablesNonProteges(fig,donneesEnOrdre[2],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
if codeErreurLigne=0 then for i:=1 to NbObj do with OC[liste[i]] do
	if dessinable then nuCdr:=num;
if AredessinerLigne and(codeErreurLigne=0) then redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneLargeurParDefaut(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var xx:real;
begin with fig^,ligneEpluchee^ do begin
{on contrôle la valeur de l'unité de référence}
calculValeurDonnee(fig,donneesEnOrdre[2],niveauControleLigne,xx,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
if (xx<1)or(xx>900)or(xx<>round(xx)) then codeErreurLigne:=er_valeurIncorrecte;
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
copieImpressionMMdefaut:=round(xx);
copieImpressionLargeurImageDefaut:=(DonneesEnOrdre[1]=phraseDeNumero(MotLargeurImage));
end;end;
{-----------------------------------------------------------------}
procedure executeLigneCadreParDefaut(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var num:byte;
begin with fig^,ligneEpluchee^ do begin
{code pour limitation à un cadre défini par l'utilisateur}exit;
controleObjetExistant(fig,ge_cadre,donneesEnOrdre[1],niveauControleLigne,num,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
copieImpressionCadreDefaut:=num;
end;end;
{-----------------------------------------------------------------}
procedure executeLigneTypeDeCopieParDefaut(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
begin with fig^,ligneEpluchee^ do begin
if DonneesEnOrdre[1]=phraseDeNumero(MotVectoriseCouleur) then
	typeDeCopieParDefaut:=typCopie_VectoriseeCouleur
else if DonneesEnOrdre[1]=phraseDeNumero(MotVectoriseNoirEtBlanc) then
	typeDeCopieParDefaut:=typCopie_VectoriseeNoirEtBlanc
else  typeDeCopieParDefaut:=typCopie_BitmapCouleurAjustee;
end;end;
{-----------------------------------------------------------------}
procedure executeLigneCopieAjustee(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var xx:real;num:byte;
begin with fig^,ligneEpluchee^ do begin
if donneesEnOrdre[4]<>phrasedeNumero(MotFenetre) then begin{limitée à un cadre}
	controleObjetExistant(fig,ge_cadre,donneesEnOrdre[4],niveauControleLigne,
		num,codeErreurLigne);
	if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
end else num:=0;
{on contrôle la valeur de l'unité de référence}
calculValeurDonnee(fig,donneesEnOrdre[3],niveauControleLigne,xx,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
if (xx<1)or(xx>500)or(xx<>round(xx)) then codeErreurLigne:=er_valeurIncorrecte;
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
copieImpressionCadreDefaut:=num;
copieImpressionMMdefaut:=round(xx);
copieImpressionLargeurImageDefaut:=(DonneesEnOrdre[2]=phraseDeNumero(MotLargeurImage));
end;end;
{-----------------------------------------------------------------}
procedure executeLigneParametresLimiteImage(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var xx:real;num:byte;
begin with fig^,ligneEpluchee^ do begin
{on contrôle la valeur de l'unité de référence}
calculValeurDonnee(fig,donneesEnOrdre[3],niveauControleLigne,xx,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
if (xx<1)or(xx>500)or(xx<>round(xx)) then codeErreurLigne:=er_valeurIncorrecte;
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
copieImpressionMMdefaut:=round(xx);
copieImpressionLargeurImageDefaut:=(DonneesEnOrdre[2]=phraseDeNumero(MotLargeurImage));
end;end;
{-----------------------------------------------------------------}
procedure executeLigneDessiner(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i,nbobj:byte;liste:array250byte;dessinAmettreAjour:boolean;
begin with fig^,ligneEpluchee^ do begin dessinAmettreAjour:=false;
controleListeDessinablesNonProteges(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
for i:=1 to NbObj do with OC[liste[i]],GD do
	if not Adessiner then begin recoitStyle(sty_Dessine);dessinAmettreAjour:=true;
		if genre=ge_courbe then construitObjet(fig,liste[i]);end;
if AredessinerLigne and dessinAmettreAjour then begin  for i:=1 to NbObj do prepareDessinOC(fig,liste[i]);
  metAjourFenetre(fig);end;
end;end;
{-----------------------------------------------------------------}
procedure executeLigneGommer(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i,nbobj:byte;liste:array250byte;dessinAmettreAjour:boolean;
begin with fig^,ligneEpluchee^ do begin dessinAmettreAjour:=false;
controleListeDessinablesNonProteges(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
for i:=1 to NbObj do with OC[liste[i]],GD do
	if Adessiner then begin recoitStyle(sty_NonDessine);dessinAmettreAjour:=true;end;
if AredessinerLigne and dessinAmettreAjour then begin  for i:=1 to NbObj do prepareDessinOC(fig,liste[i]);
  metAjourFenetre(fig);end;
end;end;
{-----------------------------------------------------------------}
procedure executeLigneCouleurDeFond(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var xx:real;po,RVBrouge,RVBbleu,RVBvert:byte;motLu,bout:mot;
begin with fig^,ligneEpluchee^ do begin MotLu:=donneesEnOrdre[1];
retireBlancsEnBoutsMot(motLu);nomConteste:=motLu;
{recherche et gestion d'une couleur RVB}
if pos(PhraseDeNumero(MotSuppCouleurRVB),MotLu)=1 then begin
  delete(motLu,1,length(PhraseDeNumero(MotSuppCouleurRVB)));delete(motLu,length(MotLu),1);
  {recherche du rouge}
  po:=pos(',',motLu);
  if po=0 then begin codeErreurLigne:=er_couleurRVB;
    afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
  bout:=copy(MotLu,1,po-1);delete(MotLu,1,po);
  retireBlancsEnBoutsMot(bout);
  calculValeurDonnee(fig,bout,niveauControleLigne,xx,codeErreurLigne);
  if codeErreurLigne>0 then begin
    afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
  if (xx<0)or(xx>255) then begin codeErreurLigne:=er_couleurRVB;
    afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
  RVBrouge:=round(xx);
  {recherche du vert}
  po:=pos(',',motLu);
  if po=0 then begin codeErreurLigne:=er_couleurRVB;
    afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
  bout:=copy(MotLu,1,po-1);delete(MotLu,1,po);
  retireBlancsEnBoutsMot(bout);
  calculValeurDonnee(fig,bout,niveauControleLigne,xx,codeErreurLigne);
  if codeErreurLigne>0 then begin
    afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
  if (xx<0)or(xx>255) then begin codeErreurLigne:=er_couleurRVB;
  	afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
  RVBvert:=round(xx);
  {recherche du bleu}
  bout:=MotLu;
  retireBlancsEnBoutsMot(bout);
  calculValeurDonnee(fig,bout,niveauControleLigne,xx,codeErreurLigne);
  if codeErreurLigne>er_lim then begin
    afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
  if (xx<0)or(xx>255) then begin codeErreurLigne:=er_couleurRVB;
  	afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
  RVBbleu:=round(xx);
  chaineCouleurFond:=donneesEnOrdre[1];{provisoire}
  couleurFondParTexte:=RVBrouge+256*(RVBvert+256*RVBbleu);
  if AredessinerLigne then redessineBrutal(fig);
  exit;
  end;
{fin de la recherche et de la gestion d'une couleur RVB}
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,xx,codeErreurLigne);
if (codeErreurLigne=0)and((xx<0)or(xx<>round(xx))) then
	codeErreurLigne:=er_nomIncorrect;{@@@@@@@@@@@@er_valeurIncorrecte}
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
couleurFondParTexte:=round(xx);chaineCouleurFond:=donneesEnOrdre[1];
end;end;
{-----------------------------------------------------------------}
procedure executeLigneExecuterCommande(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var xx:real;i,NbFois:integer;codeTouche:char;
begin with fig^,ligneEpluchee^ do begin
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,xx,codeErreurLigne);
if (codeErreurLigne=0)and((xx<1)or(xx>32000)or(xx<>round(xx))) then
	codeErreurLigne:=er_nomIncorrect;{@@@@@@@@@@@@er_valeurIncorrecte}
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
NbFois:=round(xx);
controleNomTouche(donneesEnOrdre[2],codeTouche,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
for i:=1 to NbFois do executeCommandesFigure(fig,codeTouche);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneDemarrerExecuterCommande(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var xx:real;i,NbFois:integer;codeTouche:char;
begin with fig^,ligneEpluchee^ do begin
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,xx,codeErreurLigne);
if (codeErreurLigne=0)and((xx<1)or(xx>32000)or(xx<>round(xx))) then
	codeErreurLigne:=er_nomIncorrect;{@@@@@@@@@@@@er_valeurIncorrecte}
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
NbFois:=round(xx);
controleNomTouche(donneesEnOrdre[2],codeTouche,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
if not executerPhrasesDifferees then codeErreurLigne:=er_phraseDifferee
	else for i:=1 to NbFois do executeCommandesFigure(fig,codeTouche);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneExecuterCommandeNom(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var xx:real;i,NbFois:integer;j:byte;liste:array250byte;NbObj:byte;
begin with fig^,ligneEpluchee^ do begin
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,xx,codeErreurLigne);
if (codeErreurLigne=0)and((xx<1)or(xx>32000)or(xx<>round(xx))) then
	codeErreurLigne:=er_nomIncorrect;{@@@@@@@@@@@@er_valeurIncorrecte}
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
NbFois:=round(xx);
controleListeCommandes(fig,donneesEnOrdre[2],niveauControleLigne,
	liste,NbObj,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
for i:=1 to NbFois do for j:=1 to NbObj do executeCommande(fig,liste[j]);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneDemarrerExecuterCommandeNom(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var xx:real;i,NbFois:integer;j:byte;liste:array250byte;NbObj:byte;
begin with fig^,ligneEpluchee^ do begin
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,xx,codeErreurLigne);
if (codeErreurLigne=0)and((xx<1)or(xx>32000)or(xx<>round(xx))) then
	codeErreurLigne:=er_nomIncorrect;{@@@@@@@@@@@@er_valeurIncorrecte}
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
NbFois:=round(xx);
controleListeCommandes(fig,donneesEnOrdre[2],niveauControleLigne,
	liste,NbObj,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
if not executerPhrasesDifferees then codeErreurLigne:=er_phraseDifferee
	else for i:=1 to NbFois do for j:=1 to NbObj do executeCommande(fig,liste[j]);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneRepereParDefaut(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
begin with fig^,ligneEpluchee^ do begin controleObjetExistant
	(fig,ge_repere,donneesEnOrdre[1],niveauControleLigne,repereEnCours,codeErreurLigne);
if codeErreurLigne>er_lim then afficheMessageErreurN(fenetre,codeErreurLigne);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneUniteDeLongueurParDefaut(fig:PfigureGeoplan;
	ligneEpluchee:PligneEpluchee);
begin with fig^,ligneEpluchee^ do begin
controleObjetExistant (fig,ge_uniteDeLongueur,donneesEnOrdre[1],
	niveauControleLigne,uniteDeLongueurEnCours,codeErreurLigne);
if codeErreurLigne>er_lim then afficheMessageErreurN(fenetre,codeErreurLigne);
end;end;
{-----------------------------------------------------------------}
procedure isoleBoutParVirgule(var liste:shortString;var bout:mot);
var po:byte;
begin po:=pos(',',liste);
if po>0 then begin bout:=copy(liste,1,po-1);delete(liste,1,po);end
else begin bout:=liste;liste:='';end;
retireBlancsEnBoutsMot(bout);end;
{-----------------------------------------------------------------}
procedure executeLigneOptionsInterdites(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var bout:mot;
begin with fig^,ligneEpluchee^ do while donneesEnOrdre[1]>'' do begin
GPdetruitMenuFigure(numeroFigure);
isoleBoutParVirgule(donneesEnOrdre[1],bout);
InterditcmDeNomRationnel(bout,ensembleOptions,codeErreurLigne);
if codeErreurLigne>0 then begin nomConteste:=bout;
	afficheMessageErreurN(fenetre,codeErreurLigne);
	exit;end;
end;end;
{-----------------------------------------------------------------}
procedure executeLignePointLibreColle(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var n1,n2:byte;
begin with fig^,ligneEpluchee^ do begin
controleLibre(fig,donneesEnOrdre[1],niveauControleLigne,n1,codeErreurLigne);
if (codeErreurLigne=0) and (OC[n1].code<>cm_pointLibre) then
   {provisoire}codeErreurLigne:=er_objetNonLibre;
if codeErreurLigne>0 then begin nomConteste:=donneesEnOrdre[1];
   afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
controlePointExistant(fig,donneesEnOrdre[2],niveauControleLigne,n2,codeErreurLigne);
if codeErreurLigne>0 then begin nomConteste:=donneesEnOrdre[2];
   afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
OC[n1].numeroAimant:=n2;
end;end;
{-----------------------------------------------------------------}
procedure executeLigneAutoriserOptions(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var bout:mot;
begin with fig^,ligneEpluchee^ do while donneesEnOrdre[1]>'' do begin
GPdetruitMenuFigure(numeroFigure);
isoleBoutParVirgule(donneesEnOrdre[1],bout);
AutorisecmDeNomRationnel(bout,ensembleOptions,codeErreurLigne);
if codeErreurLigne>0 then begin nomConteste:=bout;
	afficheMessageErreurN(fenetre,codeErreurLigne);
	exit;end;
end;end;
{-----------------------------------------------------------------}
procedure executeLigneLigneCreation(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var numeroObjet:byte;
begin with fig^,ligneEpluchee^ do begin
numeroObjet:=numOCselonNomAvecVec(donneesEnOrdre[1]);
if numeroObjet=0 then begin codeErreurLigne:=er_nomInconnu;nomConteste:=donneesEnOrdre[1];
   afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
StrPCopy(PcharPourFournitureDeTexte,ligneCreationSansSaut(fig,numeroObjet));
end;end;
{-----------------------------------------------------------------}
procedure executeLigneLigneCreationAuDelaDe(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i,numeroObjet:byte;var boutPchar:array[0..255] of char;
begin with fig^,ligneEpluchee^ do begin
numeroObjet:=numOCselonNomAvecVec(donneesEnOrdre[1]);
if numeroObjet=0 then begin codeErreurLigne:=er_nomInconnu;nomConteste:=donneesEnOrdre[1];
   afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
if numeroObjet<NbOCpredef then numeroObjet:=NbOCpredef;   
if numeroObjet<NbOC then begin strPcopy(boutPchar,ligneCreationSansSaut(fig,numeroObjet+1));
  strcat(PcharPourFournitureDeTexte,boutPchar);
	end;
for i:=numeroObjet+2 to NbOC do begin strPcopy(boutPchar,ligneCreation(fig,i));
  strcat(PcharPourFournitureDeTexte,boutPchar);
	end;
end;end;
{-----------------------------------------------------------------}
procedure executeLigneLigneRappel(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var numeroObjet:byte;
begin with fig^,ligneEpluchee^ do begin
numeroObjet:=numOCselonNomAvecVec(donneesEnOrdre[1]);
if numeroObjet=0 then begin codeErreurLigne:=er_nomInconnu;nomConteste:=donneesEnOrdre[1];
   afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
StrPCopy(PcharPourFournitureDeTexte,phraseObjet(fig,numeroObjet));
end;end;
{-----------------------------------------------------------------}
procedure executeLigneLigneRappelAuDelaDe(fig:PfigureGeoplan;ligneEpluchee:PligneEpluchee);
var i,numeroObjet:byte;var boutPchar:array[0..255] of char;
begin with fig^,ligneEpluchee^ do begin
numeroObjet:=numOCselonNomAvecVec(donneesEnOrdre[1]);
if numeroObjet=0 then begin codeErreurLigne:=er_nomInconnu;nomConteste:=donneesEnOrdre[1];
   afficheMessageErreurN(fenetre,codeErreurLigne);exit;end;
if numeroObjet<NbOC then begin strPcopy(boutPchar,phraseObjet(fig,numeroObjet+1));
  strcat(PcharPourFournitureDeTexte,boutPchar);
	end;
for i:=numeroObjet+2 to NbOC do begin strPcopy(boutPchar,#13#10+phraseObjet(fig,i));
  strcat(PcharPourFournitureDeTexte,boutPchar);
	end;
end;end;
{-----------------------------------------------------------------}
procedure test(fig:PfigureGeoplan);
begin with fig^ do begin getMem(PcharPourFournitureDeTexte,tailleMaxTexteFigure);
StrCopy(PcharPourFournitureDeTexte,'');fournitureDeTexteEnCours:=true;
executeLigneFigure(fig,'Ecriture simplifiée de l''ensemble ]-inf,7[inter{6,11,13}',1);
freeMem(PcharPourFournitureDeTexte,tailleMaxTexteFigure);
fournitureDeTexteEnCours:=false;
end;end;
{------------------------------------------------------------------}
function executeLigneTexteFigure(fig:PfigureGeoplan;ligne:shortString;
	Aredessiner:boolean;niveauControle:byte):word;
var ligneEpluchee:PligneEpluchee;
begin executeLigneTexteFigure:=0;if ligne[1]='%' then exit;
new(ligneEpluchee);
with fig^,ligneEpluchee^ do begin
niveauControleLigne:=niveauControle;
AredessinerLigne:=Aredessiner;
if ligne[1] in['''','"'] then begin delete(ligne,1,1);
	if ligne[length(ligne)] in ['''','"'] then delete(ligne,length(ligne),1);end;
remplace(ligne,'''''','"');
ligneComplete:=ligne;prepareEplucheLigne;
if figureMere^.blocModeles<>nil then {la phrase est peut-être celle d'une macro}
  begin
  if phraseTrouveeDansModele(fig,ligneEpluchee) then begin
		result:=codeErreurLigne;dispose(ligneEpluchee);exit;end;
  end;
eplucheLigne;
if codeErreurLigne<>0 then begin executeLigneTexteFigure:=codeErreurLigne;
	dispose(ligneEpluchee);exit;end;
if fournitureDeTexteEnCours then begin result:=1;
  case numeroPhrase of
  	phrTexteFigure:remplitTexteFigure(fig,PcharPourFournitureDeTexte);
    phrLigneConditionAppartenance:StrPCopy(PcharPourFournitureDeTexte,
    	conditionAppartenance(donneesEnOrdre[1],donneesEnOrdre[2]));
    phrLigneCreation:executeLigneLigneCreation(fig,ligneEpluchee);
    phrLigneCreationAuDelaDe:executeLigneLigneCreationAuDelaDe(fig,ligneEpluchee);
    phrLigneRappel:executeLigneLigneRappel(fig,ligneEpluchee);
    phrLigneRappelAuDelaDe:executeLigneLigneRappelAuDelaDe(fig,ligneEpluchee);
    phrDernierLibreBouge:StrPCopy(PcharPourFournitureDeTexte,NomOc(DernierLibreBouge));
    phrNomPilotableAuClavier:StrPCopy(PcharPourFournitureDeTexte,NomOc(NLibreActif));
    phrEnsembleReduit:begin donneesReGroupees:=ensembleReduitDe(donneesEnOrdre[1]);
      if donneesReGroupees='' then donneesRegroupees:='???';
    	StrPCopy(PcharPourFournitureDeTexte,donneesReGroupees);end
    else begin dispose(ligneEpluchee);exit;end;
    end;
  result:=0;dispose(ligneEpluchee);exit;end;
case numeroPhrase of
  phrPourTexteMin..phrPourTexteMax:begin dispose(ligneEpluchee);
    result:=1;exit;end;
	phraseDeTestMin..phraseDeTestMax:begin dispose(ligneEpluchee);
		ligne:=ligne+#0;
		GPtestParTexte(numeroFigure,@ligne[1]);
		executeLigneTexteFigure:=0;
		exit;end;
  PhrBisObjetDessine,phrObjetDessinable:executeLigneDessin(fig,ligneEpluchee,true);
	phrObjetLibre1param,phrObjetLibre2param:executeLigneLibre(fig,ligneEpluchee);
	phrRapPoint..numPhraseCreationMax,phrRapAffichageTexte,
		numPhraseVarianteCreationMin..numPhraseVarianteCreationMax,
		numPhraseRapObjetDonneMin..numPhraseRapObjetDonneMax:
		executeLigneCreation(fig,ligneEpluchee);
	phrPositionRoxy:executeLignePositionRoxy(fig,ligneEpluchee);
  phrValeursPour:executeLigneValeursPour(fig,ligneEpluchee);
	phrNumeroVersion:;
	phrLibreActif:executeLigneLibreActif(fig,ligneEpluchee);
	phrHauteurZoneAffichage:executeLigneHauteurZoneAffichage(fig,ligneEpluchee);
	phrObjetsLibresBloques:executeLigneObjetsLibresBloques(fig,ligneEpluchee);
	phrPilotageEnBoucle:executeLignePilotageEnBoucle(fig,ligneEpluchee);
	phrObjetsAccesInterdit:executeLigneObjetsAccesInterdit(fig,ligneEpluchee);
	phrObjetsProteges:executeLigneObjetsProteges(fig,ligneEpluchee);
	phrDessinLimite:executeLigneDessinLimite(fig,ligneEpluchee);
	phrCommentaire:CodeErreurLigne:=er_Commentaire;
	phrDescriptionInterface:CodeErreurLigne:=er_DescriptionInterface;
	phrDebutDe:CodeErreurLigne:=er_DebutDe;
	phrPasDePilotage:executeLignePasDePilotage(fig,ligneEpluchee);
  phrAnglesEnDegresParDefaut:DegresEnCours:=true;
	phrRepereParDefaut:executeLigneRepereParDefaut(fig,ligneEpluchee);
	phrUniteDeLongueurParDefaut:executeLigneUniteDeLongueurParDefaut(fig,ligneEpluchee);
	phrNomDesPointsNonAffiches:if OkLettres then begin OkLettres:=false;
		if AredessinerLigne then redessineBrutal(fig);actualiseMenuFigure(fig);end;
	phrPositionDeLAffichage:executeLignePositionDeLaffichage(fig,ligneEpluchee);
	phrCurseur,phrCurseurAvecPas,phrCurseurAvecLongueur,phrCurseurAvecPasLongueur:executeLigneCurseur(fig,ligneEpluchee);
	phrParametresComPosition:executeLigneParametresComPosition(fig,ligneEpluchee);
	phrOptionsInterdites:executeLigneOptionsInterdites(fig,ligneEpluchee);
	phrImportationActive:begin if import then begin dispose(ligneEpluchee);exit;end;
		import:=true;newBlocImport(fig);actualiseMenuFigure(fig);end;
  phrDelaiDeMiseAlheure:executeLigneDelaiDeMiseAlheure(fig,ligneEpluchee);
  phrParametresImpression:;{abandonnée et non exécutée}
  phrParametresLimiteImage:executeLigneParametresLimiteImage(fig,ligneEpluchee);{abandonnée}
	phrParametresCopieAjustee:executeLigneCopieAjustee(fig,ligneEpluchee);{abandonnée}
	phrLimiteImage:executeLigneLimiteImage(fig,ligneEpluchee);
  phrPrefCopieImpression:;{non reconnue par GeoplanW, avec les 3 suivantes}
  phrLargeurParDefaut:executeLigneLargeurParDefaut(fig,ligneepluchee);
  phrCadreParDefaut:executeLigneCadreParDefaut(fig,ligneepluchee);
  phrTypeDeCopieParDefaut:executeLigneTypeDeCopieParDefaut(fig,ligneepluchee);
  phrSelectionTrace:executeLigneSelectionTrace(fig,ligneEpluchee);
	phrSuiteSelectionTrace:executeLigneSuiteSelectionTrace(fig,ligneEpluchee);
  {phrases programmeur réalisées dans GeoplanW}
  phrObjetsArappelLimite:executeLigneRappelsLimites(fig,ligneEpluchee);
  phrProtegerSaufRedefinition:executeLigneProtegerSaufRedefinition(fig,ligneEpluchee);
	phrInterdireCreationDesHS:begin creerHS:=false;creationObjetsHSHorsCFG:=true;end;
	phrAutoriserCreationDesHS:begin creerHS:=true;creationObjetsHSHorsCFG:=true;end;
	phrPointLibreColle:executeLignePointLibreColle(fig,ligneepluchee);
  phrAlias,phrGrosAlias:executeLigneAlias(fig,ligneepluchee);
  phrExportationInterdite:exportAutorise:=false;
  phrCouleurDeFond:executeLigneCouleurDeFond(fig,ligneEpluchee);
	phrChangementDeCadrageInterdit:changementDeCadrageInterdit:=true;
  phrDemarrerAffichageEnGrosCaracteres:begin AvoirDeLoin:=true;
		DemarrerAffichageEnGrosCaractere:=true;end;
	phrDemarrerModeTrace:begin if not executerPhrasesDifferees then codeErreurLigne:=er_phraseDifferee
		else if not(modeTrace or modeTraceAlaDemande) then begin PrepareTraces(fig);
		actualiseMenuFigure(fig);end;end;
	phrDemarrerModeTraceAlaDemande:begin if not executerPhrasesDifferees then
		codeErreurLigne:=er_phraseDifferee
		else if not(modeTrace or modeTraceAlaDemande) then begin PrepareTracesAlaDemande(fig);
		actualiseMenuFigure(fig);end;end;
	PhrDemarrerTempsActif:if not executerPhrasesDifferees then codeErreurLigne:=er_phraseDifferee
		else if not tempsActif and (fenetre<>0) then begin
		SetTimer(fenetreCourrier, Timer_Id,delaiTemps,nil);tempsActif:=true;
    actualiseMenuFigure(fig);end;
	phrDemarrerenAffichantLeCommentaire:{à revoir pour delphi}
		if not executerPhrasesDifferees then codeErreurLigne:=er_phraseDifferee
		else GPafficheCommentaire(numeroFigure);
	phrDemarrerExecuterCommande:executeLigneDemarrerExecuterCommande(fig,ligneEpluchee);
	phrDemarrerExecuterCommandeNom:executeLigneDemarrerExecuterCommandeNom(fig,ligneEpluchee);
  phrPrototypePriveDeMenu:figurePrototypeInterditAuMenu:=true;
  {phrases programmeur hors GeoplanW}
  phrDebloquer,phrAutoriserPiloter:executeLigneDebloquer(fig,ligneEpluchee);
  phrAutoriserOptions:if executerPhrasesDifferees then executeLigneAutoriserOptions(fig,ligneEpluchee);
	phrSupprimer:if executerPhrasesDifferees then executeLigneSupprimer(fig,ligneEpluchee);
	phrRenommer:begin if executerPhrasesDifferees then executeLigneRenommer(fig,ligneEpluchee);end;
	phrAffecterVariableNumerique:if executerPhrasesDifferees then
  	executeLigneAffecterVariableNumerique(fig,ligneEpluchee);
	phrAffecterPointSurPoint:if executerPhrasesDifferees then
  	executeLigneAffecterPointSurPoint(fig,ligneEpluchee);
	phrAffecterPointParCoordonnees:if executerPhrasesDifferees then
  	executeLigneAffecterPointParCoordonnees(fig,ligneEpluchee);
	phrHistorique:if executerPhrasesDifferees then if fenetre<>0 then
		SendMessage(fenetreCourrier,Wm_First+Wm_Command,cm_historique,0);
	phrModeTrace:if executerPhrasesDifferees then begin PrepareTraces(fig);actualiseMenuFigure(fig);end;
	phrModeTraceAlaDemande:if executerPhrasesDifferees then begin PrepareTracesAlaDemande(fig);
		actualiseMenuFigure(fig);end;
	phrSortirModeTrace:if executerPhrasesDifferees then begin if not(modeTrace or modeTraceAlaDemande) then
		begin dispose(ligneEpluchee);exit;end;
		QuitteModeTrace(fig);actualiseMenuFigure(fig);end;
	phrAutoriserAcces:if executerPhrasesDifferees then executeLigneAutoriserAcces(fig,ligneEpluchee);
	phrDeproteger:if executerPhrasesDifferees then executeLigneDeproteger(fig,ligneEpluchee);
	phrChangementDeCadrageAutorise:if executerPhrasesDifferees then changementDeCadrageInterdit:=false;
	phrExecuterCommande:if executerPhrasesDifferees then executeLigneExecuterCommande(fig,ligneEpluchee);
	phrExecuterCommandeNom:if executerPhrasesDifferees then executeLigneExecuterCommandeNom(fig,ligneEpluchee);
	phrImportationInactive:if executerPhrasesDifferees then begin if not import then begin dispose(ligneEpluchee);exit;end;
		import:=false;disposeBlocImport(fig);actualiseMenuFigure(fig);end;
	phrDessiner:if executerPhrasesDifferees then executeLigneDessiner(fig,ligneEpluchee);
	phrGommer:if executerPhrasesDifferees then executeLigneGommer(fig,ligneEpluchee);
	PhrNomDesPointsAffiches:if executerPhrasesDifferees then if not OkLettres then begin OkLettres:=true;
		if AredessinerLigne then redessineBrutal(fig);
		actualiseMenuFigure(fig);end;
	PhrExportationAutorisee:if executerPhrasesDifferees then exportAutorise:=true;
	PhrTempsActif:if executerPhrasesDifferees then if not tempsActif and (fenetre<>0) then begin
		SetTimer(fenetreCourrier, Timer_Id,delaiTemps,nil);tempsActif:=true;
		actualiseMenuFigure(fig);end;
	PhrTempsInactif:if executerPhrasesDifferees then if tempsActif and (fenetre<>0) then begin
		KillTimer(fenetreCourrier,Timer_Id);tempsActif:=false;
		actualiseMenuFigure(fig);end;
  phrSupprimerAntecedents:executeLigneSupprimerAntecedents(fig,ligneEpluchee);
  phrChangerDessin:executeLigneChangerDessin(fig,ligneEpluchee);
  end;
if codeErreurLigne=er_phraseDifferee then phraseDiffereeCompactee:=phraseCompactee;
executeLigneTexteFigure:=codeErreurLigne;
end;dispose(LigneEpluchee);end;
{-----------------------------------------------------------------}
function executeLigneFigure(fig:PfigureGeoplan;ligne:string;niveauControle:byte):word;
var resul:word;
begin resul:=executeLigneTexteFigure(fig,ligne,false,niveauControle);
if (resul<>0)and(resul<>er_commentaire)and(resul<>er_DescriptionInterface)then
	info(ligne,phraseDeNumero(er_phraseIncorrecte));
executeLigneFigure:=resul;end;
{-----------------------------------------------------------------}
function executeLigneFigureEtRedessine(fig:PfigureGeoplan;ligne:string;niveauControle:byte):word;
var resul:word;
begin resul:=executeLigneTexteFigure(fig,ligne,true,niveauControle);
if (resul<>0)and(resul<>er_commentaire)and(resul<>er_DescriptionInterface) then
	info(ligne,phraseDeNumero(er_phraseIncorrecte));
executeLigneFigureEtRedessine:=resul;end;
{-----------------------------------------------------------------}
function executeTexteFigure(fig:PfigureGeoplan;texteFigure:Pchar;niveauControle:byte):word;
var posPrecedent,posDansTexte:Pchar;codeErreur:word;ligne:string;
	nouveau:boolean;NumeroLigne:integer;lang:integer;
	phrFin:mot;cFinTexte:char;finTexte:Pchar;
  PAED:Pchar;
	PAEDVide:boolean;
	procedure deposeLigneDansPAED(ligne:string);
	var boutPchar:array[0..255] of char;
	begin ligne:=#13#10+ligne;strPcopy(boutPchar,ligne);strcat(PAED,boutPchar);PAEDVide:=false;end;

	function isoleLigne(var posDansTexte:Pchar):string;
	{à la sortie, posDansTexte pointe sur la fin de la ligne
		et non le début de la ligne suivante}
	var finLigne:pchar;c:char;ligne:string;
	begin repeat
		while posDansTexte^ in [#13,#10,#9,#0,' '] do begin
			if posDanstexte^=#0 then begin isoleLigne:='';exit;end;
			inc(posDansTexte);end;
		finLigne:=posDansTexte;
		repeat inc(finLigne) until finLigne^ in [#13,#10,#0];
		dec(finLigne);while finLigne^=' ' do dec(finLigne);inc(finLigne);
		if finLigne>posDansTexte+250 then begin codeErreur:=er_syntaxeIncorrecte;
			isoleLigne:='';{portage : résultat non initialisé, la ligne précédente était exécutée sans fin}
			if VerificationActive then NoteMessage('Ligne trop longue (250 octets au plus)',
				copy(ansistring(posDansTexte),1,finLigne-posDansTexte));
			exit;end;
		c:=finLigne^;finLigne^:=#0;
		if finLigne=posDansTexte then Ligne:='' else Ligne:=strpas(posdansTexte);
		finLigne^:=c;posDansTexte:=finLigne;
    if ligne[1]='%' then begin deposeLigneDansPAED(ligne);inc(numeroLigne);end;
	until ligne[1]<>'%';
	isoleLigne:=ligne;end;

begin with fig^ do begin cfintexte:=' ';
executionDiffereeEnAttente:=false;
getmem(PAED,20000);PAEDVide:=true;strCopy(PAED,'');
posDansTexte:=texteFigure;codeErreur:=0;numeroLigne:=1;
{s'inquiéter ici de la langue}
if fig=figureMere then installeLangueProvisoire(GPlangueTexteFigure(texteFigure));
phrFin:=phraseDeNumero(phrFinDeLaFigure)+#0;
finTexte:=strPos(posDansTexte,@phrFin[1]);
if finTexte<>nil then begin
	 dec(finTexte);
	 while finTexte^ in [#13,#10,' '] do dec(finTexte);
	 inc(finTexte);
	 {on cherche "Commentaire" suivi de rien}
	 phrFin:=phraseDeNumero(phrCommentaire)+#0;
	 posPrecedent:=strpos(posDansTexte,@phrFin[1]);
	 if posPrecedent<>nil then begin {"Commentaire" est présent}
		inc(posPrecedent,length(phrFin)-1);{on pointe juste après le mot Commentaire}
		if posPrecedent=finTexte then begin{il n'y a rien derrière}
			finTexte:=strpos(posDansTexte,@phrFin[1]);{on revient au "C" de Commentaire}
			dec(finTexte);
			while finTexte^ in [#13,#10,' '] do dec(finTexte);
			inc(finTexte);
			end;
		end;
	 {fin du cas "Commentaire suivi de rien}
	 cFinTexte:=finTexte^;finTexte^:=#0;
	 end;
repeat
	while posDansTexte^ in [#13,#10,#0,' '] do begin
		if posDansTexte^=#13 then inc(numeroLigne);
		if posDanstexte^=#0 then begin
			 if codeErreur=0 then numeroLigne:=0;
			 executeTexteFigure:=numeroLigne;
			 if finTexte<>nil then finTexte^:=cFinTexte;
       if not PAEDVide then begin ParagrapheAexecutionDifferee:=strNew(PAED);
       	executionDiffereeEnAttente:=true;
       	end;
			 freeMem(PAED,20000);desinstalleLangueProvisoire;exit;
		end;
		inc(posDansTexte);
	end;
	posPrecedent:=posDansTexte;
	ligne:=isoleLigne(posDansTexte);
	DerniereLigne:=ligne;{portage : citée par une vérification en cas d'erreur du programme}
	if ligne<>'' then codeErreur:=executeLigneTexteFigure(fig,ligne,false,niveauControle);
	if codeErreur=er_debutDe then {texte de modèle}begin
		nouveau:=blocModeles=nil;
		if nouveau then newBlocModeles(fig);
		with PblocModeles(blocModeles)^ do begin
			posDansTexte:=posPrecedent;
			if installeModelePartexte(fig,posDansTexte,numeroLigne)=0 then begin
				{il y a une erreur et numeroLigne contient le numéro de la ligne d'erreur}
				codeErreur:=er_syntaxeIncorrecte;{voir ce qu'il faut mettre ici}
				if nouveau then disposeBlocModeles(fig);
			end else codeErreur:=0;
		end;
	end{if codeErreur=er_debut}
	else if (codeErreur=er_Commentaire) or (codeErreur=er_DescriptionInterface) then begin
																								{fin du programme, début du commentaire}
		{while posDansTexte^ in [#13,#10] do inc(PosDansTexte);{sauter la fin de ligne}
		{PS 31-05-99}inc(posDansTexte);if posDansTexte^=#10 then inc(posDansTexte); 
		Commentaire:=StrNew(PosdansTexte);
		{recopier la fin du texte dans le champ Commentaire de fig}
	end
  else if codeErreur=er_phraseDifferee then begin
    deposeLigneDansPAED(phraseDiffereeCompactee);codeErreur:=0;end
  else if codeErreur<>0 then begin
  	info(ligne,phraseDeNumero(er_phraseIncorrecte));
    end;
until codeErreur<>0;
if (codeErreur=er_Commentaire) or (codeErreur=er_DescriptionInterface) then CodeErreur:=0;
{ne pas tenir compte du commentaire}
if codeErreur=0 then numeroLigne:=0;
executeTexteFigure:=numeroLigne;
if finTexte<>nil then finTexte^:=cFinTexte;
if (codeErreur=0)and not PAEDVide then begin ParagrapheAexecutionDifferee:=strNew(PAED);
	executionDiffereeEnAttente:=true;
  end;
freeMem(PAED,20000);
if figureMere=fig then desinstalleLangueProvisoire;
{les figures de prototype ne doivent toucher à rien}
end;end;
{-----------------------------------------------------------------}
procedure executeParagrapheAexecutionDifferee(numFig:integer);
var posPrecedent,posDansTexte:Pchar;codeErreur:word;ligne:string;
		nouveau:boolean;NumeroLigne:integer;
	function isoleLigne(var posDansTexte:Pchar):string;
	{à la sortie, posDansTexte pointe sur la fin de la ligne
		et non le début de la ligne suivante}
	var finLigne:pchar;c:char;ligne:shortString;
	begin repeat
		while posDansTexte^ in [#13,#10,#9,#0,' '] do begin
			if posDanstexte^=#0 then begin isoleLigne:='';exit;end;
			inc(posDansTexte);end;
		finLigne:=posDansTexte;
		repeat inc(finLigne) until finLigne^ in [#13,#10,#0];
		dec(finLigne);while finLigne^=' ' do dec(finLigne);inc(finLigne);
		c:=finLigne^;finLigne^:=#0;
		if finLigne=posDansTexte then Ligne:='' else Ligne:=strpas(posdansTexte);
		finLigne^:=c;posDansTexte:=finLigne;
		if ligne[1]='%' then inc(numeroLigne);
	until ligne[1]<>'%';
	if pos('%',ligne)>0 then begin ligne:=copy(ligne,1,pos('%',ligne)-1);
		while ligne[length(ligne)] in [#9,' '] do dec(ligne[0]);end;
	isoleLigne:=ligne;end;

begin if TableDesFigures[numFig]=nil then exit;
with TableDesFigures[numFig]^ do begin if paragrapheAexecutionDifferee=nil then exit;
posDansTexte:=paragrapheAexecutionDifferee;codeErreur:=0;numeroLigne:=1;
repeat
	while posDansTexte^ in [#13,#10,#0,' '] do begin
		if posDansTexte^=#13 then inc(numeroLigne);
		if posDanstexte^=#0 then begin
			if codeErreur=0 then numeroLigne:=0;
			executionDiffereeEnAttente:=false;
			exit;
		end;
		inc(posDansTexte);
	end;
	posPrecedent:=posDansTexte;
	ligne:=isoleLigne(posDansTexte);
	if ligne<>'' then codeErreur:=executeLigneTexteFigure(TableDesFigures[numFig],ligne,false,1);
	if codeErreur<>0 then info(ligne,phraseDeNumero(er_phraseIncorrecte));
until codeErreur<>0;
if codeErreur=0 then numeroLigne:=0;
executionDiffereeEnAttente:=false;
end;end;
{-----------------------------------------------------------------}
function GPtexteExecutable(texte:Pchar):integer;
var fig:PfigureGeoplan;stoInfosSuspendues:boolean;copie:Pchar;
begin stoInfosSuspendues:=infosSuspendues;infosSuspendues:=true;
new(fig);fig^.numeroFigure:=0;initFigure(fig);executerPhrasesDifferees:=false;
getmem(copie,tailleMaxTexteFigure+1);strcopy(copie,texte);
result:=executeTexteFigure(fig,copie,1);executerPhrasesDifferees:=true;
freemem(copie,tailleMaxTexteFigure+1);
detruitfigure(fig);infosSuspendues:=stoInfosSuspendues;end;
{-----------------------------------------------------------------}
function GPInstalleTexteFigureNouvelle(nomComplet:string):boolean;
var texte:Pchar;valide:boolean;
begin with tableDesVariablesPartagees^ do begin
getmem(texte,tailleMaxTexteFigure+1);
valide:=chargeTexte(nomComplet,texte,tailleMaxTexteFigure)=0;
valide:=valide and (GPtexteExecutable(texte)=0);
if valide then pref_texteFigureGeoplan:=strnew(texte);
result:=valide;
freemem(texte,tailleMaxTexteFigure+1);
end;end;
{-----------------------------------------------------------------}
procedure GPInstalleTexteFigureNouvelleEspace(texte:Pchar);
begin tableDesVariablesPartagees^.pref_texteFigureGeospace:=strnew(texte);end;
{-----------------------------------------------------------------}
initialization
executerPhrasesDifferees:=true;dernierObjetAvecLigneDessin:=false;
phraseDiffereeCompactee:='';nombreDeCoefDejaDonnes:=0;
end.
