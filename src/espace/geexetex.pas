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
{version delphi du 06-01-2003}
unit GEexeTex;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,gcconst,Geconst,
	 BaseProc,basetype,GEensCm,GEnumero,gEAtome,GEtype,GEcovex0,GEcovex2,GEpreDes,
	 GEctrl,GEcreobj,SysUtils,GEFenCom,GEsouris,GEexeCom,GEDesFig,GEctExpr,GPGEimpor,
   GEconstr,GEpremob,GEmenu,GEdetrob,GEexetes,GEmodele,GEfonction,GEanobj,GEtexFig,GEcurseur, Types, WinCompat;

procedure AjouteLigneCommentaire(fig:PfigureGeospace;Ligne:string);export;
function executeLigneFigure(fig:PfigureGeospace;ligne:string;
	niveauControle:byte):word;export;
					{renvoie 0 si réussi, sinon un code d'erreur}
					{niveauControle 1: non respect des interdictions et protections
													2: respect des interdictions et protections}
function executeLigneTexteFigure(fig:PfigureGeospace;ligne:shortString;
	Aredessiner:boolean;niveauControle:byte):word;                          
function executeLigneFigureEtRedessine(fig:PfigureGeospace;ligne:string;
	niveauControle:byte):word;export;
function executeTexteFigure(fig:PfigureGeospace;texteFigure:Pchar;
	niveauControle:byte):word;export;
{renvoie la ligne fausse}
function GEtexteExecutable(texte:Pchar):integer;
function GEInstalleTexteFigureNouvelle(nomComplet:string):boolean;export;
{renvoie la ligne fausse, ne touche pas à la figure}
procedure executeParagrapheAexecutionDifferee(numFig:integer);

const er_Commentaire=99;
      er_phraseDifferee=98;
			er_debutDe=97;
var executerPhrasesDifferees:boolean;DemandeExecutionDifferee:PfigureGeospace;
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
uses Verification,GEfrigo,geclose,GEcharge;
var phraseDiffereeCompactee:string;
    nombreDeCoefDejaDonnes:integer;{sert à mémoriser les distributions de coefs
   aux commandes de position où Vue mémorisée. Initialisé à 0}

procedure AjouteLigneCommentaire(fig:PfigureGeospace;Ligne:string);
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
procedure executeLigneAlias(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var i,n1:byte;nu2,nu,j:integer;bout:mot;
begin with fig^,ligneEpluchee^ do begin
controlePointExistant(fig,donneesEnOrdre[1],niveauControleLigne,n1,codeErreurLigne);
if (codeErreurLigne=0)and(n1<premOC) then codeErreurLigne:=er_nomIncorrect;
if codeErreurLigne>0 then begin nomConteste:=donneesEnOrdre[1];
	 afficheMessageErreurN(codeErreurLigne);exit;end;
{on remet la chaine d'origine endommagée par la procédure d'épluchage}
donneesEnOrdre[2]:=copy(ligneComplete,pos(':',ligneComplete)+2,
	length(ligneComplete)-pos(':',ligneComplete)-1);
{if NbTX+length(donneesEnOrdre[2])+1>NbTXMax then begin codeErreurLigne:=er_structureSaturee;
	nomConteste:=donneesEnOrdre[2];afficheMessageErreurN(codeErreurLigne);exit;end;}
bout:=nomOC(n1);
if bout<>donneesEnOrdre[2] then bout:=bout+' '+donneesEnOrdre[2];
{retrait du texte appartenant à l'objet}
with OC[n1] do begin nu:=NoTX;nu2:=NuTX;end;
if nu>0 then begin
	for i:=premOC to NbOC do with OC[i] do if (NoTX>0)and(nuTX>nu2) then dec(nuTX,nu);
  delete(TX,nu2,nu);
	{dec(NbTX,nu);for j:=nu2 to NbTX do TX[j]:=TX[j+nu];}end;
{installation du nouveau texte}
with OC[n1] do begin noTX:=length(bout);nuTX:=NbTX+1;
  TX:=TX+bout;
	{inc(NbTX,noTX);for i:=1 to noTX do TX[nuTX+i-1]:=bout[i];}
	with GD do if (numeroPhrase=phrGrosAlias) then
		donneesGroupees:=donneesGroupees or $2000{1 en 14}
		else donneesGroupees:=donneesGroupees and $DFFF;{0 en 14}
	end;
if AredessinerLigne then redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneOrientationRoxy(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
begin with fig^,ligneEpluchee^ do begin
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,rotVerticale,codeErreurLigne);
	if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
calculValeurDonnee(fig,donneesEnOrdre[2],niveauControleLigne,rotHorizontale,codeErreurLigne);
	if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
calculValeurDonnee(fig,donneesEnOrdre[3],niveauControleLigne,rotFrontale,codeErreurLigne);
	if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
rotVerticale:=rotVerticale*pi/180;
rotHorizontale:=rotHorizontale*pi/180;
rotFrontale:=rotFrontale*pi/180;
initialisationCoefficientsPourDessin(fig);
if AredessinerLigne then appliqueOrientation(fig,rotverticale,rothorizontale,rotfrontale);
end;end;
{-----------------------------------------------------------------}
procedure executeLignePositionRoxy(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
begin with fig^,ligneEpluchee^ do begin
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,XorigRel,codeErreurLigne);
	if (codeErreurLigne<er_lim)and((XorigRel<0)or(XorigRel>1)) then
		codeErreurLigne:=er_valeurIncorrecte;
	if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
calculValeurDonnee(fig,donneesEnOrdre[2],niveauControleLigne,YorigRel,codeErreurLigne);
	if (codeErreurLigne<er_lim)and((YorigRel<0)or(YorigRel>1)) then
		codeErreurLigne:=er_valeurIncorrecte;
	if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
initialisationCoefficientsPourDessin(fig);
if AredessinerLigne then redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneProjectionOblique(fig:PfigureGeospace;
ligneEpluchee:PligneEpluchee;ouiOuNon:boolean);
begin with fig^,ligneEpluchee^ do begin projectionOblique:=ouiOuNon;
initialisationCoefficientsPourDessin(fig);
ActualiseMenuFigure(fig);
if AredessinerLigne then tourneFigure(fig,1,0,0,0);end;end;
{-----------------------------------------------------------------}
procedure executeLignePlanIsoleParDefaut(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var n1,n2,n3:byte;
begin with fig^,ligneEpluchee^ do begin controlePlanPossible(fig,donneesEnOrdre[1],
	niveauControleLigne,n1,n2,n3,codeErreurLigne);
if codeErreurLigne>er_lim then begin nomConteste:=donneesEnOrdre[1];
	afficheMessageErreurN(codeErreurLigne);exit;end;
n1PI:=n1;n2PI:=n2;n3PI:=n3;end;end;
{-----------------------------------------------------------------}
procedure executeLignePlanIsole(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var n1,n2,n3:byte;
begin with fig^,ligneEpluchee^ do begin controlePlanPossible(fig,donneesEnOrdre[1],
	niveauControleLigne,n1,n2,n3,codeErreurLigne);
if codeErreurLigne>er_lim then begin nomConteste:=donneesEnOrdre[1];
	afficheMessageErreurN(codeErreurLigne);exit;end;
n1PI:=n1;n2PI:=n2;n3PI:=n3;
planIsoleHS:=false;equaPlanN(n1PI,n2PI,n3PI,aPI,bPI,cPI,dPI,planIsoleHS);
vuePlanIsole:=true;NbObjetsCachants:=0;
dPIT:=dPI*coefReelsEntiers;
planIsoleModifie:=false;
ActualiseMenuFigure(fig);
if AredessinerLigne then begin metAjourGeneralDansPlanIsole(fig);
	preparedessinEcran(fig);miseAjourFenetre(fig);
	end;
end;end;
{-----------------------------------------------------------------}
procedure executeLigneNePlusIsolerUnPlan(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
begin with fig^,ligneEpluchee^ do begin
vuePlanIsole:=false;prepareObjetsCachants(fig);
prepareDessinEcran(fig);miseAjourFenetre(fig);
ActualiseMenuFigure(fig);
end;end;
{-----------------------------------------------------------------}
procedure executeLignePlanDeFaceParDefaut(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var n1,n2,n3:byte;x:real;
begin with fig^,ligneEpluchee^ do begin controlePlanPossible(fig,donneesEnOrdre[1],
	niveauControleLigne,n1,n2,n3,codeErreurLigne);
if codeErreurLigne>er_lim then begin nomConteste:=donneesEnOrdre[1];
	afficheMessageErreurN(codeErreurLigne);exit;end;
calculValeurDonnee(fig,donneesEnOrdre[2],niveauControleLigne,x,codeErreurLigne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
if x<1 then x:=1 else if x>50 then x:=50;netaPF:=round(x);
n1PF:=n1;n2PF:=n2;n3PF:=n3;end;end;
{-----------------------------------------------------------------}
procedure executeLigneParametresProjection(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
begin with fig^,ligneEpluchee^ do begin
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,abscisseProjete,codeErreurLigne);
	if (codeErreurLigne<er_lim)and(abs(abscisseProjete)>2) then
		codeErreurLigne:=er_valeurIncorrecte;
	if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
calculValeurDonnee(fig,donneesEnOrdre[2],niveauControleLigne,ordonneeProjete,codeErreurLigne);
	if (codeErreurLigne<er_lim)and(abs(ordonneeProjete)>2) then
		codeErreurLigne:=er_valeurIncorrecte;
	if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
initialisationCoefficientsPourDessin(fig);
if AredessinerLigne then tourneFigure(fig,1,0,0,0);end;end;
{-----------------------------------------------------------------}
procedure executeLigneUxyzParRapportAFenetre(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
begin with fig^,ligneEpluchee^ do begin
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,
	UxyzParrapportAfenetre,codeErreurLigne);
	if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
initialisationCoefficientsPourDessin(fig);ConstruitObjetsLiesAuZoom(fig);
if AredessinerLigne then redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneSupprimerAntecedents(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var numFonc:byte;
begin with fig^,ligneEpluchee^ do begin
controleObjetExistant(fig,ge_fonction,donneesEnOrdre[1],niveauControleLigne,numFonc,codeErreurLigne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
if OC[numFonc].code<>cm_fonctionDefinieParValeurs then begin nomConteste:=donneesEnOrdre[1];
  codeErreurLigne:=er_fonctionNonParValeurs;afficheMessageErreurN(codeErreurLigne);exit;end;
include(ensFonctionsDefiniesParValeurModifiees,numFonc);
retireAntecedents(fig,OC[numFonc].nuFonction,donneesEnOrdre[2],codeErreurligne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
{if AredessinerLigne then redessineBrutal(fig);}
end;end;
{-----------------------------------------------------------------}
procedure executeLigneValeursPour(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var numFonc:byte;
begin with fig^,ligneEpluchee^ do begin
controleObjetExistant(fig,ge_fonction,donneesEnOrdre[1],niveauControleLigne,numFonc,codeErreurLigne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
if OC[numFonc].code<>cm_fonctionDefinieParValeurs then begin nomConteste:=donneesEnOrdre[1];
  codeErreurLigne:=er_fonctionNonParValeurs;afficheMessageErreurN(codeErreurLigne);exit;end;
if numFonc<NbOC then include(ensFonctionsDefiniesParValeurModifiees,numFonc);
ajouteValeurs(fig,OC[numFonc].nuFonction,donneesEnOrdre[2],codeErreurligne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
if AredessinerLigne then redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneLibre(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var numObj:byte;coef:array40real;affImpossible:boolean;
begin with fig^,ligneEpluchee^ do begin nomObj:=donneesEnOrdre[1];
controleLibre(fig,nomObj,niveauControleLigne,numObj,codeErreurLigne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
include(ensLibresParametresDansPrototype,numObj);{pour écriture dans prototype}
with OC[numObj] do begin
	calculValeurDonnee(fig,donneesEnOrdre[2],niveauControleLigne,coef[1],codeErreurLigne);
	if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
	if NbDonnees>2 then
		calculValeurDonnee(fig,donneesEnOrdre[3],niveauControleLigne,coef[2],codeErreurLigne);
	if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
	if NbDonnees>3 then
		calculValeurDonnee(fig,donneesEnOrdre[4],niveauControleLigne,coef[3],codeErreurLigne);
	if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
	case code of
		cm_PointMobileSurSegment,cm_PointMobileSurArc:
			affImpossible:=Hors01(coef[1]);
		cm_VariableReelle,cm_VariableEntiere:begin
			controleAffectation(fig,numObj,coef[1],coef[2],coef[3],coef[1],coef[2],coef[3],codeErreurLigne);
		affImpossible:=codeErreurLigne>er_lim;
    if affImpossible then begin codeErreurLigne:=0;exit;end;
    if (codeErreurLigne<>0)and(codeErreurLigne<er_lim) then begin codeErreurLigne:=0;
      	exit;end;
      end;
		cm_PointMobileSurDemiDroite:affImpossible:=(coef[1]<0);
		cm_pointAabscisseEntiere:affImpossible:=(coef[1]<>round(coef[1]));
		cm_pointAcoordonneesEntieres:
			affImpossible:=(coef[1]<>round(coef[1]))or(coef[2]<>round(coef[2]))
				or(coef[3]<>round(coef[3]));
		cm_variableEntiereLibre:affImpossible:=coef[1]<>round(coef[1]);
		cm_pointLibreSurSphere:affImpossible:=(coef[2]>90)or(coef[2]<-90)
			or(coef[1]>180)or(coef[1]<=-180);
		else affImpossible:=false;
		end;
	if affImpossible then begin codeErreurLigne:=er_affectationImpossible;
		afficheMessageErreurN(codeErreurLigne);exit;end;
	agite(fig,[numObj],coef,AredessinerLigne);
end;end;end;
{-----------------------------------------------------------------}
procedure executeLigneLibreActif(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var numObj:byte;
begin with fig^,ligneEpluchee^ do begin nomObj:=donneesEnOrdre[1];
controleLibre(fig,nomObj,niveauControleLigne,numObj,codeErreurLigne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
if OC[numObj].bloque then begin codeErreurLigne:=er_objetBloque;nomConteste:=nomObj;
		afficheMessageErreurN(codeErreurLigne);exit;end;
NlibreActif:=numObj;stockNlibreActif:=NlibreActif;recalculeMobilite(fig);end;end;
{-----------------------------------------------------------------}
procedure executeLigneSupprimer(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var ens:byteSet;
begin with fig^,ligneEpluchee^ do begin nomObj:=donneesEnOrdre[1];
controleEnsembleExistantsOuNon(fig,donneesEnOrdre[1],ens);
if codeErreurLigne>er_lim then begin codeErreurLigne:=0;exit;end;
detruitSelectionParProgramme(fig,ens);
if AredessinerLigne then redessineBrutal(fig);{@@@@ à revoir}
end;end;
{-----------------------------------------------------------------}
procedure executeLigneAutoriserAcces(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var i:byte;ens:byteSet;
begin with fig^,ligneEpluchee^ do begin nomObj:=donneesEnOrdre[1];
controleEnsembleExistantsOuNon(fig,donneesEnOrdre[1],ens);
for i:=1 to nbOC do if i in ens	then OC[i].recoitBooleen(rb_accesInterdit,false);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneDeproteger(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var i:byte;ens:byteSet;
begin with fig^,ligneEpluchee^ do begin nomObj:=donneesEnOrdre[1];
controleEnsembleExistantsOuNon(fig,donneesEnOrdre[1],ens);
for i:=1 to nbOC do if i in ens	then OC[i].recoitBooleen(rb_protege,false);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneProtegerSaufRedefinition(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var i:byte;ens:byteSet;
begin with fig^,ligneEpluchee^ do begin nomObj:=donneesEnOrdre[1];
controleEnsembleExistantsOuNon(fig,donneesEnOrdre[1],ens);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
for i:=1 to nbOC do if i in ens	then begin OC[i].recoitBooleen(rb_protege,true);
	OC[i].recoitBooleen(rb_protegeSaufRedefinition,true);end;
end;end;
{-----------------------------------------------------------------}
procedure executeLigneSelectionTrace(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var i:byte;NbObj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin ensSelectionTrace:=[];
controleListe(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
for i:=1 to NbObj do if OC[liste[i]].dessinable then include(ensSelectionTrace,liste[i]);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneSuiteSelectionTrace(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var i:byte;NbObj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin
controleListe(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
for i:=1 to NbObj do if OC[liste[i]].dessinable then include(ensSelectionTrace,liste[i]);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneAffecterVariableNumerique(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
begin with ligneEpluchee^ do begin AffecteVariableNumeriqueParTexte
	(fig,donneesEnOrdre[1],donneesEnOrdre[2],niveauControleLigne,AredessinerLigne,codeErreurLigne);
if codeErreurLigne>0 then afficheMessageErreurN(codeErreurLigne);end;end;
{-----------------------------------------------------------------}
procedure executeLigneAffecterPointSurPoint(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
begin with ligneEpluchee^ do begin AffectePointSurPointParTexte
	(fig,donneesEnOrdre[1],donneesEnOrdre[2],niveauControleLigne,AredessinerLigne,codeErreurLigne);
if codeErreurLigne>0 then afficheMessageErreurN(codeErreurLigne);end;end;
{-----------------------------------------------------------------}
procedure executeLigneRenommer(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
begin with ligneEpluchee^ do begin
codeErreurLigne:=RenommeGP(fig,niveaucontroleLigne,
	donneesEnOrdre[1]+';'+donneesEnOrdre[2]);
if AredessinerLigne and(codeErreurLigne=0) then redessineBrutal(fig);
{@@@@@@@@@ à revoir}end;end;
{-----------------------------------------------------------------}
procedure executeDessinNum(fig:PfigureGeospace;numObj:byte;ligneEpluchee:PligneEpluchee;Ainitialiser:boolean);
var i,po,po2:byte;numMot:word;bout,motLu:mot;netaitPasDessine:boolean;
  xx:real;correct:boolean;
begin with fig^,ligneEpluchee^,OC[numObj],GD do begin nomObj:=nomOC(numObj);
if numObj=NbOC then dernierObjetAvecLigneDessin:=true;
netaitpasdessine:=not adessiner; {pour actualiser si courbe pas dessinée auparavant}
if Ainitialiser then begin donneesGroupees:=0;
	typeCourbe:=genre in[ge_courbe,ge_cercle,ge_arc,ge_sphere,ge_maillage];
	if numObj in [numo,numox,numoy,numoz] then recoitCouleurStandard(ExRouge);
	if genre=ge_point then inc(donneesGroupees,cd_Amarquer);
	if typeCourbe then inc(donneesGroupees,cd_pointsLies);
  end;
  {recherche et gestion d'une couleur RVB}
if pos(PhraseDeNumero(MotSuppCouleurRVB),donneesEnOrdre[2])>0 then begin
	po:=pos(PhraseDeNumero(MotSuppCouleurRVB),donneesEnOrdre[2]);
  po2:=po+10;
  repeat inc(po2)until (donneesEnOrdre[2][po2]=')')or(po2>length(donneesEnOrdre[2]));
  if po2>length(donneesEnOrdre[2]) then begin codeErreurLigne:=er_couleurRVB;
    afficheMessageErreurN(codeErreurLigne);exit;end;
  MotLu:=copy(donneesEnOrdre[2],po,po2-po+1);
  delete(donneesEnOrdre[2],po,po2-po+1);
  while donneesEnOrdre[2][1] in [',',' '] do delete(donneesEnOrdre[2],1,1);
  while donneesEnOrdre[2][length(donneesEnOrdre[2])] in [',',' '] do
    delete(donneesEnOrdre[2],length(donneesEnOrdre[2]),1);
  delete(motLu,1,length(PhraseDeNumero(MotSuppCouleurRVB)));delete(motLu,length(MotLu),1);
  {recherche du rouge}
  po:=pos(',',motLu);
  if po=0 then begin codeErreurLigne:=er_couleurRVB;
    afficheMessageErreurN(codeErreurLigne);exit;end;
  bout:=copy(MotLu,1,po-1);delete(MotLu,1,po);
  retireBlancsEnBouts(bout);
  if bout[1] in ['0'..'9'] then begin numRouge:=0;
    calculValeurDonnee(fig,bout,niveauControleLigne,xx,codeErreurLigne);
    if codeErreurLigne>0 then begin
      afficheMessageErreurN(codeErreurLigne);exit;end;
    if (xx<0)or(xx>255) then begin codeErreurLigne:=er_couleurRVB;
    	afficheMessageErreurN(codeErreurLigne);exit;end;
    RVBrouge:=round(xx);
  end else begin controleObjetExistant(
    fig,ge_scalaire,bout,niveauControleLigne,numRouge,codeErreurLigne);
  	if codeErreurLigne>er_lim then begin
      afficheMessageErreurN(codeErreurLigne);exit;end;
    end;
  {recherche du vert}
  po:=pos(',',motLu);
  if po=0 then begin codeErreurLigne:=er_couleurRVB;
    afficheMessageErreurN(codeErreurLigne);exit;end;
  bout:=copy(MotLu,1,po-1);delete(MotLu,1,po);
  retireBlancsEnBouts(bout);
  if bout[1] in ['0'..'9'] then begin numVert:=0;
    calculValeurDonnee(fig,bout,niveauControleLigne,xx,codeErreurLigne);
    if codeErreurLigne>0 then begin
      afficheMessageErreurN(codeErreurLigne);exit;end;
    if (xx<0)or(xx>255) then begin codeErreurLigne:=er_couleurRVB;
    	afficheMessageErreurN(codeErreurLigne);exit;end;
    RVBvert:=round(xx);
  end else begin controleObjetExistant(
    fig,ge_scalaire,bout,niveauControleLigne,numVert,codeErreurLigne);
  	if codeErreurLigne>er_lim then begin
      afficheMessageErreurN(codeErreurLigne);exit;end;
    end;
  {recherche du bleu}
  bout:=MotLu;
  retireBlancsEnBouts(bout);
  if bout[1] in ['0'..'9'] then begin numBleu:=0;
    calculValeurDonnee(fig,bout,niveauControleLigne,xx,codeErreurLigne);
    if codeErreurLigne>er_lim then begin
      afficheMessageErreurN(codeErreurLigne);exit;end;
    if (xx<0)or(xx>255) then begin codeErreurLigne:=er_couleurRVB;
    	afficheMessageErreurN(codeErreurLigne);exit;end;
    RVBbleu:=round(xx);
  end else begin controleObjetExistant(
    fig,ge_scalaire,bout,niveauControleLigne,numBleu,codeErreurLigne);
  	if codeErreurLigne>er_lim then begin
      afficheMessageErreurN(codeErreurLigne);exit;end;
    end;
  if donneesEnOrdre[2]='' then begin if AredessinerLigne then redessineBrutal(fig);
  	exit;end;
  end;
{fin de la recherche et de la gestion d'une couleur RVB}
	repeat isoleMot(donneesEnOrdre[2],motLu,numMot);
		if numMot=0 then begin nomconteste:=motLu;
			codeErreurLigne:=er_motNonReconnu;
			afficheMessageErreurN(codeErreurLigne);exit;end;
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
			MotOpaque:recoitStyle(sty_opaque);
			MothHorizontal:recoitStyle(sty_hHorizontal);
			MothVertical:recoitStyle(sty_hVertical);
			MothDiagonal:recoitStyle(sty_hDiagonal);
			MothDiagonalInverse:recoitStyle(sty_hDiagonalInverse);
			MotNonDessine:recoitStyle(sty_nonDessine);
			MotDessine:recoitStyle(sty_Dessine);
			MotPointsLies:donneesGroupees:=donneesGroupees or $0800;{1 en 12}
      MotPointLiePilote1:donneesGroupees:=donneesGroupees or $0810;{1 en 5,12}
      MotPointLiePilote2:donneesGroupees:=donneesGroupees or $0820;{1 en 6,12}
			MotPointsNonLies:donneesGroupees:=donneesGroupees and $F7FF;{0 en 12}
			MotPointsFins:donneesGroupees:=donneesGroupees and $FDFF;{0 en 10}
			motNomAuDessus:donneesGroupees:=donneesGroupees or $0010;{1 en 5}
			motNomAuDessous:donneesGroupees:=donneesGroupees or $0020;{1 en 6}
			motNomAdroite:donneesGroupees:=donneesGroupees or $0080;{1 en 8}
			motNomAgauche:donneesGroupees:=donneesGroupees or $0040;{1 en 7}
			end;
	until donneesEnOrdre[2]='';
	if typecourbe then
  	if (netaitpasdessine and adessiner)or((code=cm_courbeLieu)and not pointsNonLies)
  		then construitobjet(fig,numobj);
	{les courbes ne sont actualisées que quand on les dessine}
end;end;
{-----------------------------------------------------------------}
procedure executeLigneDessin(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee;Ainitialiser:boolean);
var i,po,po2,numObj:byte;
begin with fig^,ligneEpluchee^ do begin nomObj:=donneesEnOrdre[1];
controleObjetExistantSansGenre(fig,nomObj,niveauControleLigne,numObj,codeErreurLigne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);exit;end;
with OC[numObj],GD do begin
	if not dessinable then begin nomConteste:=nomObj;codeErreurLigne:=er_objetNondessinable;
		afficheMessageErreurN(codeErreurLigne);exit;end;
retireBlancsEnBouts(donneesEnOrdre[2]);
executeDessinNum(fig,numObj,ligneEpluchee,Ainitialiser);
if AredessinerLigne and(codeErreurLigne<er_lim) then redessineBrutal(fig);
end;end;end;
{-----------------------------------------------------------------}
procedure executeLigneChangerDessin(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var i,nbobj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin
controleListeDessinablesNonProteges(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
for i:=1 to NbObj do begin executeDessinNum(fig,liste[i],ligneEpluchee,false);
	if codeErreurLigne>er_lim then exit;end;
if AredessinerLigne then redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneDessinLimite(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var i,num,nbobj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin
controleObjetExistantSansGenre(fig,donneesEnOrdre[1],niveauControleLigne,
	num,codeErreurLigne);
if codeErreurLigne<er_lim then with OC[num] do if not (code in ensCmOpacifiables)
	then codeErreurLigne:=er_objetNonConvexe;
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
controleListeDessinablesNonProteges(fig,donneesEnOrdre[2],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
if codeErreurLigne=0 then for i:=1 to NbObj do with OC[liste[i]] do
	begin if dessinable then nuCdr:=num;
	if genre=ge_courbe then construitObjet(fig,liste[i]);end;

if AredessinerLigne and(codeErreurLigne=0) then redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneCreation(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var bool:boolean;
begin with fig^,ligneEpluchee^ do begin
codeDeLoption:=codeObjetDePhrRap(numeroPhrase);
if codeDeLoption=cm_affichageTexte then
	{on remet la chaine d'origine endommagée par la procédure d'épluchage}
	donneesEnOrdre[1]:=copy(ligneComplete,pos(':',ligneComplete)+2,
	length(ligneComplete)-pos(':',ligneComplete)-1);
regroupeDonnees;
bool:=CreeObjetParTexte
	(fig,donneesRegroupees,niveauControleLigne,codeDeLoption,nomObj,objHS,objRedef);
if not bool then codeErreurLigne:=er_syntaxeIncorrecte;{er_creationImpossible}
if AredessinerLigne and bool then redessineBrutal(fig);
dernierObjetAvecLigneDessin:=false;
end;end;
{-----------------------------------------------------------------}
procedure executeLignePilotageEnBoucle(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var i:byte;NbObj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin
controleListe(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne=0 then for i:=1 to NbObj do with OC[liste[i]] do
	if pilotableEnBoucle then recoitBooleen(rb_enBoucle,true)
	else begin codeErreurLigne:=er_nomIncorrect;{@@@@@@@@@@@@er_objetHorsSujet}
		nomConteste:=nomOCavecVec(liste[i]);break;end;
if codeErreurLigne<>0 then afficheMessageErreurN(codeErreurLigne);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneObjetsLibresBloques(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var i:byte;NbObj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin
controleListe(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne=0 then for i:=1 to NbObj do with OC[liste[i]] do
	if libre then begin recoitBooleen(rb_bloque,true);
		if NlibreActif=liste[i] then NlibreActif:=0;end
	else begin codeErreurLigne:=er_objetNonLibre;
		nomConteste:=nomOCavecVec(liste[i]);break;end;
if codeErreurLigne<>0 then afficheMessageErreurN(codeErreurLigne);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneDeBloquer(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var i:byte;NbObj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin
controleListe(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne=0 then for i:=1 to NbObj do with OC[liste[i]] do
	if libre then recoitBooleen(rb_bloque,false)
	else begin codeErreurLigne:=er_objetNonLibre;
		nomConteste:=nomOCavecVec(liste[i]);break;end;
if codeErreurLigne<>0 then afficheMessageErreurN(codeErreurLigne);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneObjetsAccesInterdit(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var i:byte;NbObj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin
controleListe(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne=0 then for i:=1 to NbObj do with OC[liste[i]] do
	recoitBooleen(rb_accesInterdit,true)
else afficheMessageErreurN(codeErreurLigne);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneObjetsProteges(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var i:byte;NbObj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin
controleListe(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne=0 then for i:=1 to NbObj do with OC[liste[i]] do
	recoitBooleen(rb_protege,true) else afficheMessageErreurN(codeErreurLigne);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneRappelsLimites(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee;ouiOuNon:boolean);
var i:byte;NbObj:byte;liste:array250byte;
begin with fig^,ligneEpluchee^ do begin
controleListe(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne=0 then begin
	if ouiOuNon then for i:=1 to NbObj do with OC[liste[i]] do begin
	recoitBooleen(rb_protege,true);recoitBooleen(rb_rappelLimite,true);
	end else for i:=1 to NbObj do with OC[liste[i]] do recoitBooleen(rb_rappelLimite,false);
end else afficheMessageErreurN(codeErreurLigne);
end;end;
{-----------------------------------------------------------------}

procedure executeLignePasDePilotage(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var blocDonnees:PblocAnalyse;numMot:word;motLu:mot;
begin with fig^,ligneEpluchee^ do begin new(blocDonnees);
with blocDonnees^ do begin
nomObj:=donneesEnOrdre[1];
niveauControle:=niveauControleLigne;
controleLibre(fig,nomObj,niveauControleLigne,numObj,codeErreurLigne);
if codeErreurLigne>er_lim then begin afficheMessageErreurN(codeErreurLigne);
	dispose(blocDonnees);exit;end;
donneesRegroupees:=donneesEnOrdre[2]+';';{pas}
with OC[numObj] do begin obj.code:=code;
codeOption:=cm_modifierParametresPilotage;
repeat isoleMot(donneesEnOrdre[3],motLu,numMot);
		if numMot=0 then begin nomconteste:=motLu;
			codeErreurLigne:=er_motNonReconnu;
			afficheMessageErreurN(codeErreurLigne);dispose(blocDonnees);exit;end;
		case numMot of
		motModifiable:donneesRegroupees:='1;'+donneesRegroupees;
		motNonModifiable:donneesRegroupees:='0;'+donneesRegroupees;
		motRelatifArc,motRelatifCercle,motRelatifSegment:
			donneesRegroupees:=donneesRegroupees+'0';{par défaut, inversé dans GEcreobj}
		motRelatifRepereDemiDroite,motRelatifRepereDroite,motEnBoucle:
			donneesRegroupees:=donneesRegroupees+'0';{non par défaut}
		motRelatifUxyz:donneesRegroupees:=donneesRegroupees+'1'{défaut sauf cercle,sg,arc}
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
procedure executeLigneHauteurZoneAffichage(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var hau:real;
begin with fig^,ligneEpluchee^ do begin hau:=20;
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,hau,codeErreurLigne);
if hau<4 then hau:=4;if hau>hautCadre-10 then hau:=hautCadre-10;
if codeErreurLigne<>0 then afficheMessageErreurN(codeErreurLigne)
else begin yCloison:=round(hau);yCloisonRef:=yCloison;end;
if AredessinerLigne and(codeErreurLigne=0) then redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
procedure executeLignePasDeRotationAuClavier(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var pas:real;
begin with fig^,ligneEpluchee^ do begin pas:=5;
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,pas,codeErreurLigne);
if pas<0.05 then pas:=0.05;if pas>90 then pas:=90;
if codeErreurLigne<>0 then afficheMessageErreurN(codeErreurLigne)
else pasRotClavier:=pas;
end;end;
{-----------------------------------------------------------------}
procedure executeLigneLimiteImage(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var V:array[1..4] of real;
	 i:byte;
begin with fig^,CadreImpressionCopie,ligneEpluchee^ do begin
for i:=1 to 4 do begin
	calculValeurDonnee(fig,donneesEnOrdre[i],niveauControleLigne,V[i],codeErreurLigne);
	if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
	if V[i]<0.01 then V[i]:=0.01;if V[i]>0.99 then V[i]:=0.99;
	V[i]:=round(100*V[i])/100;{on ne garde que deux décimales}
end;
if (abs(V[3]-V[1])*largCadre<20) or (abs(V[4]-V[2])*hautCadre<20) then begin
	codeErreurLigne:=er_valeurIncorrecte;
	afficheMessageErreurN(codeErreurLigne);exit;
end;
if V[1]<V[3] then begin XG:=V[1];XD:=V[3];end else begin XG:=V[3];XD:=V[1];end;
if V[2]<V[4] then begin YG:=V[2];YD:=V[4];end else begin YG:=V[4];YD:=V[2];end;
if AredessinerLigne then redessineBrutal(fig);
ActualiseMenuFigure(fig);end;end;
{-----------------------------------------------------------------}
procedure executeLigneLargeurParDefaut(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var xx:real;
begin with fig^,ligneEpluchee^ do begin
{on contrôle la valeur de l'unité de référence}
calculValeurDonnee(fig,donneesEnOrdre[2],niveauControleLigne,xx,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
if (xx<1)or(xx>900)or(xx<>round(xx)) then codeErreurLigne:=er_valeurIncorrecte;
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
copieImpressionMMdefaut:=round(xx);
copieImpressionLargeurImageDefaut:=(DonneesEnOrdre[1]=phraseDeNumero(MotLargeurImage));
end;end;
{-----------------------------------------------------------------}
procedure executeLigneTypeDeCopieParDefaut(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
begin with fig^,ligneEpluchee^ do begin
if DonneesEnOrdre[1]=phraseDeNumero(MotVectoriseCouleur) then
	typeDeCopieParDefaut:=typCopie_VectoriseeCouleur
else if DonneesEnOrdre[1]=phraseDeNumero(MotVectoriseNoirEtBlanc) then
	typeDeCopieParDefaut:=typCopie_VectoriseeNoirEtBlanc
else  typeDeCopieParDefaut:=typCopie_BitmapCouleurAjustee;
end;end;
{-----------------------------------------------------------------}
procedure executeLigneCopieAjustee(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var xx:real;
begin with fig^,ligneEpluchee^ do begin
{on contrôle la valeur de l'unité de référence}
calculValeurDonnee(fig,donneesEnOrdre[3],niveauControleLigne,xx,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
if (xx<1)or(xx>500)or(xx<>round(xx)) then codeErreurLigne:=er_valeurIncorrecte;
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
copieImpressionMMdefaut:=round(xx);
copieImpressionNBDefaut:=not(DonneesEnOrdre[1]=phraseDeNumero(MotCouleur));
copieImpressionLargeurImageDefaut:=
	(DonneesEnOrdre[2]=phraseDeNumero(MotLargeurImage));
end;end;
{-----------------------------------------------------------------}
procedure executeLignePositionDeLaffichage(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var num:byte;xx,yy:real;
begin with fig^,ligneEpluchee^ do begin
controleObjetExistant(fig,ge_affichage,donneesEnOrdre[1],niveauControleLigne,
	num,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
calculValeurDonnee(fig,donneesEnOrdre[2],niveauControleLigne,xx,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
calculValeurDonnee(fig,donneesEnOrdre[3],niveauControleLigne,yy,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
if (xx<0)or(xx>30000)or(xx<>round(xx))or(yy<0)or(yy>30000)or(yy<>round(yy)) then
	codeErreurLigne:=er_valeurIncorrecte;
if xx>largCadre-20 then xx:=largCadre-20;
if yy>hautCadre-20 then yy:=hautCadre-20;
if xx<2 then xx:=2;if yy<1 then yy:=1;
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
with OC[num] do begin CR[nuCR]:=xx;CR[nuCR+1]:=yy;end;
if AredessinerLigne and(codeErreurLigne=0) then redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneCurseur(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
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
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
with OC[num] do begin avecCurseur:=true;xCurseur:=round(xx);yCurseur:=round(yy);pasCurseur:=pas;
	longueurCurseur:=longueurCurseurRetenue(round(longueur));end;
if yCloison=0 then begin yCloison:=round(max(30,yy+22));yCloisonRef:=yCloison;end;
if AredessinerLigne then redessineBrutal(fig);end;end;
{-----------------------------------------------------------------}
procedure executeLigneDelaiDeMiseAlheure(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var xx:real;
begin with fig^,ligneEpluchee^ do begin
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,xx,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
if (xx<delaiTempsMin)or(xx>60000)or(xx<>round(xx)) then
	codeErreurLigne:=er_valeurIncorrecte;
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
delaiTempsModifie:=true;delaiTemps:=round(xx);end;end;
{-----------------------------------------------------------------}

procedure executeLigneParametresComPosition(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var i,num,nbRe:byte;coef:array40real;
begin with fig^,ligneEpluchee^ do begin
controleObjetExistant(fig,ge_commande,donneesEnOrdre[1],niveauControleLigne,
	num,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
with OC[num] do begin
	if not(code in [cm_comPosition,cm_comVueMemorisee]) then begin
		codeErreurLigne:=er_NomIncorrect;nomConteste:=donneesEnOrdre[1];
		afficheMessageErreurN(codeErreurLigne);exit;end;
	controleListeReels(fig,donneesEnOrdre[2],niveauControleLigne,coef,nbRe,codeErreurLigne);
	if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
  if nombreDeCoefDejaDonnes=0 then for i:=1 to noCR do CR[nuCR+i-1]:=0;
	if NbRe+nombreDeCoefDejaDonnes>noCR then begin
    codeErreurLigne:=er_ligneNonExecutable;afficheMessageErreurN(codeErreurLigne);exit;end;
	for i:=nombreDeCoefDejaDonnes+1 to nombreDeCoefDejaDonnes+nbRe do CR[nuCR+i-1]:=coef[i-nombreDeCoefDejaDonnes];
  inc(nombreDeCoefDejaDonnes,NbRe);
  if nombreDeCoefDejaDonnes=noCR then nombreDeCoefDejaDonnes:=0;
end;end;end;
{-----------------------------------------------------------------}
procedure executeLigneAffecterPointParCoordonnees(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
begin with ligneEpluchee^ do begin AffectePointParCoordonneesParTexte
	(fig,donneesEnOrdre[1],donneesEnOrdre[5],donneesEnOrdre[2],
	donneesEnOrdre[3],donneesEnOrdre[4],
	niveauControleLigne,AredessinerLigne,codeErreurLigne);
if codeErreurLigne>0 then afficheMessageErreurN(codeErreurLigne);end;end;
{-----------------------------------------------------------------}
procedure executeLigneDessiner(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var i,nbobj:byte;liste:array250byte;dessinAmettreAjour:boolean;
begin with fig^,ligneEpluchee^ do begin dessinAmettreAjour:=false;
controleListeDessinablesNonProteges(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
for i:=1 to NbObj do with OC[liste[i]],GD do
	if not Adessiner then begin recoitStyle(sty_Dessine);dessinAmettreAjour:=true;
		if genre=ge_courbe then construitObjet(fig,liste[i]);end;
if AredessinerLigne and dessinAmettreAjour then begin
	for i:=1 to NbObj do prepareDessinOC(fig,liste[i]);
	miseAjourFenetre(fig);end;
end;end;
{-----------------------------------------------------------------}
procedure executeLigneGommer(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var i,nbobj:byte;liste:array250byte;dessinAmettreAjour:boolean;
begin with fig^,ligneEpluchee^ do begin dessinAmettreAjour:=false;
controleListeDessinablesNonProteges(fig,donneesEnOrdre[1],niveauControleLigne,liste,NbObj,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
for i:=1 to NbObj do with OC[liste[i]],GD do
	if Adessiner then begin recoitStyle(sty_NonDessine);dessinAmettreAjour:=true;end;
if AredessinerLigne and dessinAmettreAjour then begin
	for i:=1 to NbObj do prepareDessinOC(fig,liste[i]);
	miseAjourFenetre(fig);end;
end;end;
{-----------------------------------------------------------------}
procedure executeLigneCouleurDeFond(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var xx:real;po,RVBrouge,RVBbleu,RVBvert:byte;motLu,bout:mot;
begin with fig^,ligneEpluchee^ do begin MotLu:=donneesEnOrdre[1];
retireBlancsEnBoutsMot(motLu);nomConteste:=motLu;
{recherche et gestion d'une couleur RVB}
if pos(PhraseDeNumero(MotSuppCouleurRVB),MotLu)=1 then begin
  delete(motLu,1,length(PhraseDeNumero(MotSuppCouleurRVB)));delete(motLu,length(MotLu),1);
  {recherche du rouge}
  po:=pos(',',motLu);
  if po=0 then begin codeErreurLigne:=er_couleurRVB;
    afficheMessageErreurN(codeErreurLigne);exit;end;
  bout:=copy(MotLu,1,po-1);delete(MotLu,1,po);
  retireBlancsEnBoutsMot(bout);
  calculValeurDonnee(fig,bout,niveauControleLigne,xx,codeErreurLigne);
  if codeErreurLigne>0 then begin
    afficheMessageErreurN(codeErreurLigne);exit;end;
  if (xx<0)or(xx>255) then begin codeErreurLigne:=er_couleurRVB;
    afficheMessageErreurN(codeErreurLigne);exit;end;
  RVBrouge:=round(xx);
  {recherche du vert}
  po:=pos(',',motLu);
  if po=0 then begin codeErreurLigne:=er_couleurRVB;
    afficheMessageErreurN(codeErreurLigne);exit;end;
  bout:=copy(MotLu,1,po-1);delete(MotLu,1,po);
  retireBlancsEnBoutsMot(bout);
  calculValeurDonnee(fig,bout,niveauControleLigne,xx,codeErreurLigne);
  if codeErreurLigne>0 then begin
    afficheMessageErreurN(codeErreurLigne);exit;end;
  if (xx<0)or(xx>255) then begin codeErreurLigne:=er_couleurRVB;
  	afficheMessageErreurN(codeErreurLigne);exit;end;
  RVBvert:=round(xx);
  {recherche du bleu}
  bout:=MotLu;
  retireBlancsEnBoutsMot(bout);
  calculValeurDonnee(fig,bout,niveauControleLigne,xx,codeErreurLigne);
  if codeErreurLigne>er_lim then begin
    afficheMessageErreurN(codeErreurLigne);exit;end;
  if (xx<0)or(xx>255) then begin codeErreurLigne:=er_couleurRVB;
  	afficheMessageErreurN(codeErreurLigne);exit;end;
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
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
couleurFondParTexte:=round(xx);chaineCouleurFond:=donneesEnOrdre[1];
end;end;
{-----------------------------------------------------------------}
procedure executeLigneExecuterCommande(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var xx:real;i,NbFois:integer;codeTouche:char;
begin with fig^,ligneEpluchee^ do begin
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,xx,codeErreurLigne);
if (codeErreurLigne=0)and((xx<1)or(xx>32000)or(xx<>round(xx))) then
	codeErreurLigne:=er_valeurIncorrecte;
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
NbFois:=round(xx);
controleNomTouche(donneesEnOrdre[2],codeTouche,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
if codeErreurLigne=0 then for i:=1 to NbFois do
	executeCommandesFigure(fig,codeTouche);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneDemarrerExecuterCommande(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var xx:real;i,NbFois:integer;codeTouche:char;
begin with fig^,ligneEpluchee^ do begin
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,xx,codeErreurLigne);
if (codeErreurLigne=0)and((xx<1)or(xx>32000)or(xx<>round(xx))) then
	codeErreurLigne:=er_nomIncorrect;{@@@@@@@@@@@@er_valeurIncorrecte}
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
NbFois:=round(xx);
controleNomTouche(donneesEnOrdre[2],codeTouche,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
if not executerPhrasesDifferees then codeErreurLigne:=er_phraseDifferee
	else for i:=1 to NbFois do executeCommandesFigure(fig,codeTouche);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneExecuterCommandeNom(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var xx:real;i,NbFois:integer;j:byte;liste:array250byte;NbObj:byte;
begin with fig^,ligneEpluchee^ do begin
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,xx,codeErreurLigne);
if (codeErreurLigne=0)and((xx<1)or(xx>32000)or(xx<>round(xx))) then
	codeErreurLigne:=er_valeurIncorrecte;
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
NbFois:=round(xx);
controleListeCommandes(fig,donneesEnOrdre[2],niveauControleLigne,
	liste,NbObj,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
for i:=1 to NbFois do for j:=1 to NbObj do executeCommande(fig,liste[j]);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneDemarrerExecuterCommandeNom(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var xx:real;i,NbFois:integer;j:byte;liste:array250byte;NbObj:byte;
begin with fig^,ligneEpluchee^ do begin
calculValeurDonnee(fig,donneesEnOrdre[1],niveauControleLigne,xx,codeErreurLigne);
if (codeErreurLigne=0)and((xx<1)or(xx>32000)or(xx<>round(xx))) then
	codeErreurLigne:=er_nomIncorrect;{@@@@@@@@@@@@er_valeurIncorrecte}
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
NbFois:=round(xx);
controleListeCommandes(fig,donneesEnOrdre[2],niveauControleLigne,
	liste,NbObj,codeErreurLigne);
if codeErreurLigne<>0 then begin afficheMessageErreurN(codeErreurLigne);exit;end;
if not executerPhrasesDifferees then codeErreurLigne:=er_phraseDifferee
	else for i:=1 to NbFois do for j:=1 to NbObj do executeCommande(fig,liste[j]);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneRepereParDefaut(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
begin with fig^,ligneEpluchee^ do begin controleObjetExistant
	(fig,ge_repere,donneesEnOrdre[1],niveauControleLigne,repereEnCours,codeErreurLigne);
if codeErreurLigne>er_lim then afficheMessageErreurN(codeErreurLigne);
end;end;
{-----------------------------------------------------------------}
procedure executeLigneUniteDeLongueurParDefaut(fig:PfigureGeospace;
	ligneEpluchee:PligneEpluchee);
begin with fig^,ligneEpluchee^ do begin
controleObjetExistant (fig,ge_uniteDeLongueur,donneesEnOrdre[1],
	niveauControleLigne,uniteDeLongueurEnCours,codeErreurLigne);
if codeErreurLigne>er_lim then afficheMessageErreurN(codeErreurLigne);
end;end;
{-----------------------------------------------------------------}

procedure isoleBoutParVirgule(var liste:shortString;var bout:mot);
var po:byte;
begin po:=pos(',',liste);
if po>0 then begin bout:=copy(liste,1,po-1);delete(liste,1,po);end
else begin bout:=liste;liste:='';end;
retireBlancsEnBouts(bout);end;
{-----------------------------------------------------------------}
procedure executeLigneOptionsInterdites(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var bout:mot;
begin with fig^,ligneEpluchee^ do while donneesEnOrdre[1]>'' do begin
GEdetruitMenuFigure(numeroFigure);
isoleBoutParVirgule(donneesEnOrdre[1],bout);
InterditcmDeNomRationnel(bout,ensembleOptions,codeErreurLigne);
if codeErreurLigne>0 then begin nomConteste:=bout;
	afficheMessageErreurN(codeErreurLigne);
	exit;end;
end;end;
{-----------------------------------------------------------------}
procedure executeLignePointLibreColle(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var n1,n2:byte;
begin with fig^,ligneEpluchee^ do begin
controleLibre(fig,donneesEnOrdre[1],niveauControleLigne,n1,codeErreurLigne);
if (codeErreurLigne=0) and (OC[n1].code<>cm_pointLibre) then
   {provisoire}codeErreurLigne:=er_objetNonLibre;
if codeErreurLigne>0 then begin nomConteste:=donneesEnOrdre[1];
   afficheMessageErreurN(codeErreurLigne);exit;end;
controlePointExistant(fig,donneesEnOrdre[2],niveauControleLigne,n2,codeErreurLigne);
if codeErreurLigne>0 then begin nomConteste:=donneesEnOrdre[2];
   afficheMessageErreurN(codeErreurLigne);exit;end;
OC[n1].numeroAimant:=n2;
end;end;
{-----------------------------------------------------------------}
procedure executeLigneAutoriserOptions(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var bout:mot;
begin with fig^,ligneEpluchee^ do while donneesEnOrdre[1]>'' do begin
isoleBoutParVirgule(donneesEnOrdre[1],bout);
GEdetruitMenuFigure(numeroFigure);
AutorisecmDeNomRationnel(bout,ensembleOptions,codeErreurLigne);
if codeErreurLigne>0 then begin nomConteste:=bout;
	afficheMessageErreurN(codeErreurLigne);
	exit;end;
end;end;
{-----------------------------------------------------------------}
procedure executeLigneLigneCreation(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var numeroObjet:byte;
begin with fig^,ligneEpluchee^ do begin
numeroObjet:=numOCselonNomAvecVec(donneesEnOrdre[1]);
if numeroObjet=0 then begin codeErreurLigne:=er_nomInconnu;nomConteste:=donneesEnOrdre[1];
   afficheMessageErreurN(codeErreurLigne);exit;end;
StrPCopy(PcharPourFournitureDeTexte,ligneCreation(fig,numeroObjet));
end;end;
{-----------------------------------------------------------------}
procedure executeLigneLigneCreationAuDelaDe(fig:PfigureGeospace;ligneEpluchee:PligneEpluchee);
var i,numeroObjet:byte;var boutPchar:array[0..255] of char;
begin with fig^,ligneEpluchee^ do begin
numeroObjet:=numOCselonNomAvecVec(donneesEnOrdre[1]);
if numeroObjet=0 then begin codeErreurLigne:=er_nomInconnu;nomConteste:=donneesEnOrdre[1];
   afficheMessageErreurN(codeErreurLigne);exit;end;
if numeroObjet<NbOCpredef then numeroObjet:=NbOCpredef;   
if numeroObjet<NbOC then begin strPcopy(boutPchar,ligneCreationSansSaut(fig,numeroObjet+1));
  strcat(PcharPourFournitureDeTexte,boutPchar);
	end;
for i:=numeroObjet+2 to NbOC do begin strPcopy(boutPchar,ligneCreation(fig,i));
  strcat(PcharPourFournitureDeTexte,boutPchar);
	end;
end;end;
{-----------------------------------------------------------------}
function executeLigneTexteFigure(fig:PfigureGeospace;ligne:shortString;
	Aredessiner:boolean;niveauControle:byte):word;
var ligneEpluchee:PligneEpluchee;
begin new(ligneEpluchee);
with fig^,ligneEpluchee^ do begin executeLigneTexteFigure:=0;
niveauControleLigne:=niveauControle;
AredessinerLigne:=Aredessiner;
if ligne[1] in['''','"'] then begin delete(ligne,1,1);
	if ligne[length(ligne)] in ['''','"'] then delete(ligne,length(ligne),1);end;
remplace(ligne,'''''','"');
ligneComplete:=ligne;
prepareEplucheLigne;
if figureMere^.blocModeles<>nil then {la phrase est peut-être celle d'une macro}
	if phraseTrouveeDansModele(fig,ligneEpluchee) then begin
		result:=codeErreurLigne;dispose(ligneEpluchee);exit;end;
eplucheLigne;
if codeErreurLigne<>0 then begin executeLigneTexteFigure:=codeErreurLigne;
	dispose(ligneEpluchee);exit;end;
if fournitureDeTexteEnCours then begin result:=1;
  case numeroPhrase of
  	phrTexteFigure:begin remplitTexteFigure(fig,PcharPourFournitureDeTexte);
      result:=0;dispose(ligneEpluchee);exit;end;
    phrLigneCreation:executeLigneLigneCreation(fig,ligneEpluchee);
    phrLigneCreationAuDelaDe:executeLigneLigneCreationAuDelaDe(fig,ligneEpluchee);
    phrDernierLibreBouge:StrPCopy(PcharPourFournitureDeTexte,NomOc(DernierLibreBouge));
    phrNomPilotableAuClavier:StrPCopy(PcharPourFournitureDeTexte,NomOc(NLibreActif));
    else begin dispose(ligneEpluchee);exit;end;
    end;
  result:=0;dispose(ligneEpluchee);exit;end;
case numeroPhrase of
  phraseDeTestMin..phraseDeTestMax:begin dispose(ligneEpluchee);
		ligne:=ligne+#0;
		GEtestParTexte(numeroFigure,@ligne[1]);
		executeLigneTexteFigure:=0;
		exit;end;
	phrRapAffichageTexte,phrRapPoint..numPhraseCreationMax,
  numPhraseRapObjetDonneMin..numPhraseRapObjetDonneMax:
		executeLigneCreation(fig,ligneEpluchee);
	phrObjetLibre1param,phrObjetLibre2param,phrObjetLibre3param:
		executeLigneLibre(fig,ligneEpluchee);
	phrBisObjetDessinable,phrObjetDessinable:executeLigneDessin(fig,ligneEpluchee,true);
phrBisSphere:begin numeroPhrase:=phrRapSphereCentreRayon;
	 executeLigneCreation(fig,ligneEpluchee);end;
phrOrientationRxyz:executeLigneOrientationRoxy(fig,ligneEpluchee);
phrPositionRxyz:executeLignePositionRoxy(fig,ligneEpluchee);
phrUxyzParRapportAFenetre:executeLigneUxyzParRapportAFenetre(fig,ligneEpluchee);
phrRepereRxyzAffiche:begin if AredessinerLigne then optionDessinRoxy(fig)
	else OC[numRxyz].GD.recoitStyle(Sty_Dessine);
	ActualiseMenuFigure(fig);end;
phrRepereRxyzNonAffiche:begin if AredessinerLigne then optionDessinRoxy(fig)
	else OC[numRxyz].GD.recoitStyle(Sty_NonDessine);
	ActualiseMenuFigure(fig);end;
phrNumeroVersion:;
phrValeursPour:executeLigneValeursPour(fig,ligneEpluchee);
phrTitre:;
phrLibreActif:executeLigneLibreActif(fig,ligneEpluchee);
phrHauteurZoneAffichage:executeLigneHauteurZoneAffichage(fig,ligneEpluchee);
phrObjetsLibresBloques:executeLigneObjetsLibresBloques(fig,ligneEpluchee);
phrDebloquer:executeLigneDebloquer(fig,ligneEpluchee);
phrPilotageEnBoucle:executeLignePilotageEnBoucle(fig,ligneEpluchee);
phrObjetsAccesInterdit:executeLigneObjetsAccesInterdit(fig,ligneEpluchee);
phrObjetsProteges:executeLigneObjetsProteges(fig,ligneEpluchee);
phrDessinLimite:executeLigneDessinLimite(fig,ligneEpluchee);
phrCommentaire:CodeErreurLigne:=er_Commentaire;
phrDescriptionInterface:CodeErreurLigne:=er_DescriptionInterface;
phrDebutDe:CodeErreurLigne:=er_DebutDe;
phrPasDePilotage:executeLignePasDePilotage(fig,ligneEpluchee);
phrAffichageEnGrosCaracteres:if fenetreCourrier<>0 then
	PostMessage(fenetreCourrier,Wm_First+Wm_Command,cm_modeDeLoin,0);
phrAnglesEnDegresParDefaut:DegresEnCours:=true;
phrFilDeFer:begin filDeFer:=true;
	if AredessinerLigne then tourneFigure(fig,1,0,0,0);
	ActualiseMenuFigure(fig);end;
phrModeOpaque:begin filDeFer:=false;partiesCacheesEnPointille:=false;{D2}
	if AredessinerLigne then tourneFigure(fig,1,0,0,0);
	ActualiseMenuFigure(fig);end;
phrLimiteImage:executeLigneLimiteImage(fig,ligneEpluchee);
phrParametresImpression:;{abandonnée et non exécutée}
phrParametresCopieAjustee:executeLigneCopieAjustee(fig,ligneEpluchee);{abandonnée}
phrPrefCopieImpression:;{non reconnue par GeospacW, avec les 2 suivantes}
phrLargeurParDefaut:executeLigneLargeurParDefaut(fig,ligneepluchee);
phrTypeDeCopieParDefaut:executeLigneTypeDeCopieParDefaut(fig,ligneepluchee);
phrPartiesCacheesEnPointille:begin partiesCacheesEnPointille:=true;
	if AredessinerLigne then tourneFigure(fig,1,0,0,0);
	ActualiseMenuFigure(fig);end;
phrRepereParDefaut:executeLigneRepereParDefaut(fig,ligneEpluchee);
phrUniteDeLongueurParDefaut:executeLigneUniteDeLongueurParDefaut(fig,ligneEpluchee);
phrNomDesPointsNonAffiches:if OkLettres then begin OkLettres:=false;
		if AredessinerLigne then redessineBrutal(fig);
		ActualiseMenuFigure(fig);
		{@@@@ à revoir}end;
phrPositionDeLAffichage:executeLignePositionDeLaffichage(fig,ligneEpluchee);
phrCurseur,phrCurseurAvecPas,phrCurseurAvecLongueur,phrCurseurAvecPasLongueur:executeLigneCurseur(fig,ligneEpluchee);
phrParametresComPosition:executeLigneParametresComPosition(fig,ligneEpluchee);
phrOptionsInterdites:executeLigneOptionsInterdites(fig,ligneEpluchee);
phrImportationActive:begin if import then begin dispose(ligneEpluchee);exit;end;
	import:=true;newBlocImport(fig);ActualiseMenuFigure(fig);end;
phrDelaiDeMiseAlheure:executeLigneDelaiDeMiseAlheure(fig,ligneEpluchee);
phrParametresProjection:executeLigneParametresProjection(fig,ligneEpluchee);
phrProjectionOblique:executeLigneProjectionOblique(fig,ligneEpluchee,true);
phrProjectionOrthogonale:executeLigneProjectionOblique(fig,ligneEpluchee,false);
phrPlanDeFaceMaintenu:begin planDeFaceMaintenu:=true;
	ActualiseMenuFigure(fig);;end;
phrSelectionTrace:executeLigneSelectionTrace(fig,ligneEpluchee);
phrSuiteSelectionTrace:executeLigneSuiteSelectionTrace(fig,ligneEpluchee);
phrPlanDeFaceParDefaut:executeLignePlanDefaceParDefaut(fig,ligneEpluchee);
phrPlanIsoleParDefaut:executeLignePlanIsoleParDefaut(fig,ligneEpluchee);
phrPlanIsole:executeLignePlanIsole(fig,ligneEpluchee);
phrPasDeRotationClavier:executeLignePasDeRotationAuClavier(fig,ligneEpluchee);
{phrases programmeur réalisées dans GeospacW}
phrObjetsArappelLimite:executeLigneRappelsLimites(fig,ligneEpluchee,true);
phrProtegerSaufRedefinition:executeLigneProtegerSaufRedefinition(fig,ligneEpluchee);
phrInterdireCreationDesHS:begin creerHS:=false;creationObjetsHSHorsCFG:=true;end;
phrAutoriserCreationDesHS:begin creerHS:=true;creationObjetsHSHorsCFG:=true;end;
phrPointLibreColle:executeLignePointLibreColle(fig,ligneepluchee);
phrAlias,phrGrosAlias:executeLigneAlias(fig,ligneepluchee);
phrExportationInterdite:exportationAutorisee:=false;
PhrChangementDeVueInterdit:changementDeVueAutorise:=false;
phrChangementDeCadrageInterdit:changementDeCadrageInterdit:=true;
phrImportationRotationsActive:ImporterRotations:=true;
phrExportationRotationsActive:ExporterRotations:=true;
phrCouleurDeFond:executeLigneCouleurDeFond(fig,ligneEpluchee);
phrDemarrerAffichageEnGrosCaracteres:begin AvoirDeLoin:=true;
		DemarrerAffichageEnGrosCaractere:=true;end;
phrDemarrerModeTrace:begin
	if not executerPhrasesDifferees then codeErreurLigne:=er_phraseDifferee
		else if not(modeTrace or modeTraceAlaDemande) then begin PrepareTraces(fig);
		actualiseMenuFigure(fig);end;end;
phrDemarrerModeTraceAlaDemande:begin if not executerPhrasesDifferees then
		codeErreurLigne:=er_phraseDifferee
		else if not(modeTrace or modeTraceAlaDemande) then begin PrepareTracesAlaDemande(fig);
		actualiseMenuFigure(fig);end;end;
PhrDemarrerTempsActif:if not executerPhrasesDifferees then codeErreurLigne:=er_phraseDifferee
		else if not tempsActif and (fenetre<>0) then begin
		SetTimer(fenetrecourrier, Timer_Id,delaiTemps,nil);tempsActif:=true;
    actualiseMenuFigure(fig);end;
phrDemarrerenAffichantLeCommentaire:{à revoir pour delphi}
		if not executerPhrasesDifferees then codeErreurLigne:=er_phraseDifferee
		else GEafficheCommentaire(numeroFigure);
phrDemarrerExecuterCommande:executeLigneDemarrerExecuterCommande(fig,ligneEpluchee);
phrDemarrerExecuterCommandeNom:executeLigneDemarrerExecuterCommandeNom(fig,ligneEpluchee);
{phrases programmeur hors GeospacW}
phrAutoriserPiloter:executeLigneDebloquer(fig,ligneEpluchee);
phrAutoriserOptions:if executerPhrasesDifferees then executeLigneAutoriserOptions(fig,ligneEpluchee);
phrSupprimer:executeLigneSupprimer(fig,ligneEpluchee);
phrRenommer:executeLigneRenommer(fig,ligneEpluchee);
phrAffecterVariableNumerique:executeLigneAffecterVariableNumerique(fig,ligneEpluchee);
phrAffecterPointSurPoint:executeLigneAffecterPointSurPoint(fig,ligneEpluchee);
phrAffecterPointParCoordonnees:executeLigneAffecterPointParCoordonnees(fig,ligneEpluchee);
phrHistorique:if fenetre<>0 then
	PostMessage(fenetreCourrier,Wm_First+Wm_Command,cm_historique,0);
phrModeTrace:begin PrepareTraces(fig);ActualiseMenuFigure(fig);end;
phrModeTraceAlaDemande:begin PrepareTracesAlaDemande(fig);
	ActualiseMenuFigure(fig);end;
phrSortirModeTrace:begin if not(modeTrace or modeTraceAlaDemande) then
		begin dispose(ligneEpluchee);exit;end;
	QuitteModeTrace(fig);ActualiseMenuFigure(fig);end;
phrAutoriserAcces:executeLigneAutoriserAcces(fig,ligneEpluchee);
phrDeproteger:executeLigneDeproteger(fig,ligneEpluchee);
phrChangementDeCadrageAutorise:changementDeCadrageInterdit:=false;
phrExecuterCommande:executeLigneExecuterCommande(fig,ligneEpluchee);
phrExecuterCommandeNom:executeLigneExecuterCommandeNom(fig,ligneEpluchee);
phrImportationInactive:begin if not import then begin dispose(ligneEpluchee);exit;end;
	import:=false;disposeBlocImport(fig);ActualiseMenuFigure(fig);end;
phrImportationRotationsInactive:ImporterRotations:=false;
phrExportationRotationsInactive:ExporterRotations:=false;
phrDessiner:executeLigneDessiner(fig,ligneEpluchee);
phrGommer:executeLigneGommer(fig,ligneEpluchee);
phrNePlusIsolerUnPlan:executeLigneNePlusIsolerUnPlan(fig,ligneEpluchee);
PhrPlanDeFaceNonMaintenuDeFace:begin planDeFaceMaintenu:=false;
	ActualiseMenuFigure(fig);end;
PhrModeOpaqueAvecPointille:begin filDeFer:=false;partiesCacheesEnPointille:=true;
	if AredessinerLigne then tourneFigure(fig,1,0,0,0);
	ActualiseMenuFigure(fig);end;
PhrNomDesPointsAffiches:if executerPhrasesDifferees then if not OkLettres then begin OkLettres:=true;
		if AredessinerLigne then redessineBrutal(fig);
		actualiseMenuFigure(fig);end;
PhrExportationAutorisee:if executerPhrasesDifferees then exportationAutorisee:=true;
PhrTempsActif:if executerPhrasesDifferees then if not tempsActif and (fenetre<>0) then begin
		SetTimer(fenetreCourrier, Timer_Id,delaiTemps,nil);tempsActif:=true;
		actualiseMenuFigure(fig);end;
PhrTempsInactif:if executerPhrasesDifferees then if tempsActif and (fenetreCourrier<>0) then begin
		KillTimer(fenetreCourrier,Timer_Id);tempsActif:=false;
		actualiseMenuFigure(fig);end;
PhrChangementDeVueAutorise:changementDeVueAutorise:=true;
phrSupprimerAntecedents:executeLigneSupprimerAntecedents(fig,ligneEpluchee);
phrChangerDessin:executeLigneChangerDessin(fig,ligneEpluchee);
phrPrototypePriveDeMenu:figurePrototypeInterditAuMenu:=true;
end;
if codeErreurLigne=er_phraseDifferee then phraseDiffereeCompactee:=phraseCompactee;
executeLigneTexteFigure:=codeErreurLigne;
end;dispose(LigneEpluchee);end;
{-----------------------------------------------------------------}
function executeLigneFigure(fig:PfigureGeospace;ligne:string;niveauControle:byte):word;
var resul:word;
begin resul:=executeLigneTexteFigure(fig,ligne,false,niveauControle);
if (resul<>0)and(resul<>er_commentaire)and(resul<>er_DescriptionInterface) then
	info(ligne,phraseDeNumero(er_phraseIncorrecte));
executeLigneFigure:=resul;end;
{-----------------------------------------------------------------}
function executeLigneFigureEtRedessine(fig:PfigureGeospace;ligne:string;niveauControle:byte):word;
var resul:word;
begin resul:=executeLigneTexteFigure(fig,ligne,true,niveauControle);
if (resul<>0)and(resul<>er_commentaire)and(resul<>er_DescriptionInterface) then
	info(ligne,phraseDeNumero(er_phraseIncorrecte));
executeLigneFigureEtRedessine:=resul;end;
{-----------------------------------------------------------------}
function executeTexteFigure(fig:PfigureGeospace;texteFigure:Pchar;niveauControle:byte):word;
var posPrecedent,posDansTexte:Pchar;codeErreur:word;ligne:string;numeroLigne:integer;
	nouveau:boolean;phrFin:mot;cFinTexte:char;finTexte:Pchar;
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
	
begin with fig^ do begin
executionDiffereeEnAttente:=false;
getmem(PAED,20000);PAEDVide:=true;strCopy(PAED,'');
posDansTexte:=texteFigure;codeErreur:=0;numeroLigne:=1;
{s'inquiéter ici de la langue}
if fig=figureMere then installeLangueProvisoire(GElangueTexteFigure(texteFigure));
phrFin:=phraseDeNumero(phrFinDeLaFigure)+#0;
finTexte:=strPos(posDansTexte,@phrFin[1]);cfinTexte:=' ';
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
			 freeMem(PAED,20000);desinstalleLangueProvisoire;
			exit;end;
		inc(posDansTexte);end;
  posPrecedent:=posDansTexte;
	ligne:=isoleLigne(posDansTexte);
	DerniereLigne:=ligne;{portage : citée par une vérification en cas d'erreur du programme}
	if ligne<>'' then codeErreur:=executeLigneTexteFigure(fig,ligne,false,niveauControle);
	if codeErreur=er_debutDe then {texte de modèle}begin
		nouveau:=blocModeles=nil;
		if nouveau then newBlocModeles(fig);
		with PblocModeles(figureMere^.blocModeles)^ do begin
			posDansTexte:=posPrecedent;
			if installeModelePartexte(fig,posDansTexte,numeroLigne)=0 then begin
				{il y a une erreur et numeroLigne contient le numéro de la ligne d'erreur}
				codeErreur:=er_syntaxeIncorrecte;{voir ce qu'il faut mettre ici}
				if nouveau then disposeBlocModeles(fig);
			end else codeErreur:=0;
		end;
	end{if codeErreur=er_debut}
	else if (codeErreur=er_Commentaire) or (codeErreur=er_DescriptionInterface)then
	{fin du programme, début du commentaire}
	 begin {while posDansTexte^ in [#13,#10] do inc(PosDansTexte);}
     {PS 04-11-99}inc(posDansTexte);if posDansTexte^=#10 then inc(posDansTexte);
		{sauter la fin de ligne}
		Commentaire:=StrNew(PosdansTexte);
		{recopier la fin du texte dans le champ Commentaire de fig}
   end else if codeErreur=er_phraseDifferee then begin
		deposeLigneDansPAED(phraseDiffereeCompactee);codeErreur:=0;
	 end else if codeErreur<>0 then
		info(ligne,phraseDeNumero(er_phraseIncorrecte));
		{infoAvecParent(fig^.fenetre,ligne,phraseDeNumero(er_phraseIncorrecte));}
until codeErreur<>0;
if (codeErreur=er_Commentaire) or (codeErreur=er_DescriptionInterface) then CodeErreur:=0;
if (codeErreur=0)and not PAEDVide then fig^.ParagrapheAexecutionDifferee:=strNew(PAED);
freeMem(PAED,20000);
if figureMere=fig then desinstalleLangueProvisoire;
{les figures de prototype ne doivent toucher à rien}
{ne pas tenir compte du commentaire}
if codeErreur=0 then numeroLigne:=0;
executeTexteFigure:=numeroLigne;
if finTexte<>nil then finTexte^:=cFinTexte;
{rotVerticaleInit:=rotVerticale;
rotHorizontaleInit:=rotHorizontale;
rotFrontaleInit:=rotFrontale;nuisibles ici à cause de annuler}
end;end;
{-----------------------------------------------------------------}
procedure executeParagrapheAexecutionDifferee(numFig:integer);
var posPrecedent,posDansTexte:Pchar;codeErreur:word;ligne:string;
		nouveau:boolean;NumeroLigne:integer;
	function isoleLigne(var posDansTexte:Pchar):string;
	{à la sortie, posDansTexte pointe sur la fin de la ligne
		et non le début de la ligne suivante}
	var finLigne:pchar;c:char;ligneL:shortString;
	begin repeat
		while posDansTexte^ in [#13,#10,#9,#0,' '] do begin
			if posDanstexte^=#0 then begin isoleLigne:='';exit;end;
			inc(posDansTexte);end;
		finLigne:=posDansTexte;
		repeat inc(finLigne) until finLigne^ in [#13,#10,#0];
		dec(finLigne);while finLigne^=' ' do dec(finLigne);inc(finLigne);
		c:=finLigne^;finLigne^:=#0;
		if finLigne=posDansTexte then LigneL:='' else LigneL:=strpas(posdansTexte);
		finLigne^:=c;posDansTexte:=finLigne;
		if ligneL[1]='%' then inc(numeroLigne);
	until ligneL[1]<>'%';
	if pos('%',ligneL)>0 then begin ligneL:=copy(ligneL,1,pos('%',ligneL)-1);
		while ligneL[length(ligneL)] in [#9,' '] do dec(ligneL[0]);end;
	isoleLigne:=ligneL;end;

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
function GEtexteExecutable(texte:Pchar):integer;
var fig:PfigureGeospace;stoInfosSuspendues:boolean;
begin stoInfosSuspendues:=infosSuspendues;infosSuspendues:=true;
new(fig);fig^.numeroFigure:=0;initFigure(fig);executerPhrasesDifferees:=false;
result:=executeTexteFigure(fig,texte,1);executerPhrasesDifferees:=true;
detruitfigure(fig);infosSuspendues:=stoInfosSuspendues;end;
{-----------------------------------------------------------------}
function GEInstalleTexteFigureNouvelle(nomComplet:string):boolean;
var texte:Pchar;valide:boolean;
begin with GPtableDesVariablesPartagees^ do begin
getmem(texte,tailleMaxTexteFigure+1);
valide:=chargeTexte(nomComplet,texte,tailleMaxTexteFigure)=0;
valide:=valide and (GEtexteExecutable(texte)=0);
if valide then GPInstalleTexteFigureNouvelleEspace(texte);
{pref_texteFigureGeospace:=strnew(texte);}
result:=valide;
freemem(texte,tailleMaxTexteFigure+1);
end;end;
{-----------------------------------------------------------------}
initialization
dernierObjetAvecLigneDessin:=false;phraseDiffereeCompactee:='';
nombreDeCoefDejaDonnes:=0;end.

