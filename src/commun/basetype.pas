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
{version delphi du 11-10-2002}
unit BaseType;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,forms,printers,graphics,clipbrd, Types, WinCompat;

const
  EnsLettres=['A'..'Z','a'..'z'];
	EnsMajuscules=['A'..'Z'];
	EnsChiffres=['0'..'9'];
	EnsPrimeIndice=['''','"','0'..'9'];
	EnsPrimeChiffres=['''','"','0'..'9'];
	EnsLettresChiffres=EnsLettres+EnsChiffres;
	EnsLettresPrimeChiffres=EnsLettres+EnsPrimeChiffres;
  EnsLettresPrimeChiffresLettresAccentuees=EnsLettresPrimeChiffres
  	+[#$80..#$FF];{portage UTF-8 : à l'origine ['é','è','ê','à','ù','ô'] (1 octet en CP1252) ;
  	  en UTF-8 une lettre accentuée fait 2 octets >= $80, tous acceptés ici}
	EnsLettresPrimeIndice=EnsLettres+EnsPrimeIndice;
	sp_Indice='_';{pour écrire des indices: variables de l'expression à une lettre seulement}
	NumeroFigMax=64;
	TailleMaxTexteFigure=65536;
	SymboleDebutChaine=#171;SymboleFinChaine=#187;
  {constantes pour la gestion commune des fenêtres annexes de GP32 et GE32}
  cf_gpdialog=1;{boite de dialogue de GP32}
  cf_gedialog=cf_gpdialog+128;{boite de dialogue de GE32}
  cf_gprapour=2;{boite liste rappel pour de GP32}
  cf_gerapour=cf_gprapour+128;{boite liste rappel pour de GE32}
  cf_gprappels=3;{boite des rappels de GP32}
  cf_gerappels=cf_gprappels+128;{boite des rappels de GP32}
  cf_gpstyle=4;{boite de style de GP32}
  cf_gestyle=cf_gpStyle+128;{boite de style de GE32}
  cf_gpTriMen=5;{boite pour le choix des menus de GP32}
  cf_geTriMen=cf_gpTrimen+128;{boite pour le choix des menus de GE32}
  cf_gpedit=6;{Editeur du texte de la figure de GP32}
  cf_geEdit=cf_gpEdit+128;{Editeur du texte de la figure de GE32}
  cf_gpExecLig=7;{boite pour l'exécution d'une ligne de GP32}
  cf_geExecLig=cf_gpExecLig+128;{boite pour l'exécution d'une ligne de GE32}
  cf_gpAffCom=8;{boite pour l'affichage des commentaires de GP32}
  cf_geAffCom=cf_gpAffCom+128;{boite pour l'affichage des commentaires de GE32}
  cf_gpTabVal=9;{boite pour l'affichage des tableaux de valeurs de GP32}
  cf_geTabVal=cf_gpTabVal+128;{boite pour l'affichage des tableaux de valeurs de GE32}
  cf_gpvalFon=10;{boite de dialogue pour les fonctions définies par valeur de GP32}
  cf_gevalFon=cf_gpvalFon+128;{boite de dialogue pour les fonctions définies par valeur de GE32}
  cf_gpEditCom=11;{boite pour l'édition des commentaires de la figure de GP32}
  cf_geEditCom=cf_gpEditCom+128;{boite pour l'édition des commentaires de la figure de GE32}
  {constantes de message pour GP32 et GE32}
  wm_importationAintegrer=1050;{pour les fenêtres courrier, c'est-à-dire la fenêtre de la figure
  	dans Geoplace et la fenêtre delpdhi interne dans le cas d'un contrôle ActiveX}
	wm_demandeDeValeurs=1051;{pour la fenêtre mère de GE32}
  wm_montreFenetreAnnexe=1052;{pour la fenêtre mère de GP32 ou GE32}
  wm_fermeFenetreAnnexe=1053;{pour la fenêtre mère de GP32 ou GE32}
  wm_cacheFenetreAnnexe=1054;{pour la fenêtre mère de GP32 ou GE32}
  wm_fenetreDLL=1055;{pour la fenêtre mère de GP32 ou GE32 va sans doute être supprimé}
  wm_fermeFenetreExpression=1056;{pour la fenetre mère de GP32 envoyé par la fenêtre expression
  	elle-même}
  wm_ActiverLaFigure=1057;{pour les fenêtre figure delphi}
  wm_appliqueLangue=1058;{pour la fenêtre mère de GE32}
  wm_desactivee=1059;{pour les fenêtres figure delphi}
  wm_fermeFenetrePreference=1060;{pour la fenêtre principale de Geoplace}
  wparamDemandeParFenetreAnnexe=1;

type
	TpointInteger=record x: Integer;y: Integer;end;{D2}
	{portage UTF-8 : 80 caractères dans l'original (CP1252, 1 octet par caractère) ; en UTF-8 un
	 accent prend 2 octets, d'où 160 octets pour garder 80 caractères accentués (textes affichés,
	 « A la place de… afficher », noms). Avec 80 octets, « trait épais » devenait « trait épa ».}
	mot=string[160];
	chaine10=string[10];
	byteSet=set of byte;
	charSet=set of char;
	R1tab=array[0..10] of real;
	array10byte=array[1..10] of byte;
	array10word=array[1..10] of word;
	array40real=array[1..40] of real;
  array250byte=array[1..250] of byte;
	array250word=array[1..290] of word;{PS dopage}
  array350word=array[1..350] of word;{PS dopage}
	array40Pt=array[1..40] of Tpoint;
	array80Pt=array[1..80] of Tpoint;
{***************************************************}
{pour l'écriture}
{***************************************************}
const
  NbCouleurStandard=16;
  BlancCR=$FFFFFF;NoirFR=$000001;GrisCR=$C0C0C0;GrisFR=$808080;
  RoseCR=$FF00FF;RoseFR=$800080;RougeCR=$0000FF;RougeFR=$000080;
  cielCR=$FFFF00;CielFR=$808000;bleuCR=$FF0000;BleuFR=$800000;
	JauneCR=$00FFFF;JauneFR=$008080;VertCR=$00FF00;VertFR=$008000;

	ExNoir=0;ExBleu=1;ExVert=2;ExCiel=3;ExRouge=4;ExRose=5;
	ExGris=6;ExGrisFonce=7;ExJauneFonce=8;
	ExVertFonce=9;ExRougeFonce=10;ExBleuFonce=11;
	ExCielFonce=12;ExRoseFonce=13;ExJaune=14;ExBlanc=15;
  {constantes de couleurs RVB}
sty_RVBMin=101;sty_RVBmax=120;
Autre_rvb_1=255+256*(255+256*192);
Autre_rvb_2=192+256*(64+256*64);
Autre_rvb_3=128+256*(128+256*255);
Autre_rvb_4=64+256*(128+256*255);
Autre_rvb_5=128+256*(192+256*192);
Autre_rvb_6=192+256*(128+256*255);
Autre_rvb_7=255+256*(128+256*255);
Autre_rvb_8=192+256*(0+256*192);
Autre_rvb_9=192+256*(255+256*192);
Autre_rvb_10=0+256*(255+256*192);
Autre_rvb_11=192+256*(255+256*128);
Autre_rvb_12=192+256*(192+256*128);
Autre_rvb_13=192+256*(192+256*0);
Autre_rvb_14=64+256*(192+256*128);
Autre_rvb_15=255+256*(128+256*0);
Autre_rvb_16=255+256*(128+256*192);
Autre_rvb_17=255+256*(0+256*128);
Autre_rvb_18=255+256*(128+256*128);
Autre_rvb_19=128+256*(0+256*255);
{Autre_rvb_19=255+256*(128+256*64);}
Autre_rvb_20=255+256*(255+256*128);
  {coulDeNum:array[0..NbCouleurStandard-1] of integer=
  (blancCR,NoirFR,grisCR,grisFR,roseCR,roseFR,rougeCR,rougeFR,
  cielCR,cielFR,BleuCR,bleuFR,jauneFR,jauneCR,VertCR,vertFR);}

	Symb='~';{pour indiquer que le car suivant est en police symbole}

type
	FontTaille=(TailleNormale,TaillePetite,TailleHaute,TailleGrande,tailleGeante,Taille12);
	FontType=(Normal,Italique,Gras,ItaliqueGras,Souligne,
								ItaliqueSouligne,GrasSouligne,Biffe,Symbol);
		{abrégé respectivement en N,i,g,J,S,I,G,B dans EmessStyle
		 Symbol est traité à part : quand on rencontre ~ dans la chaine on
		 met le caractère suivant en Symbol , est-ce à conserver comme cela ?}
		{les couleurs sont représentées par
			n noir,r rouge,k bleu,y jaune, v vert,p rose,c ciel,q gris
			R rougeFonce,K bleuFonce .....}
{***************************************************}
{pour utiliser les arbres de calcul de arbana}
{***************************************************}
const
	NbMaxFonctStandard=39;
		{nombre des fonctions de base:sin cos etc..}
	NbMaxFonct=53; {donc NbMaxFonct-NbMaxFonctStandard symboles de fonction libres}
	NbMaxVar=31;

type
{}TOperTyp=-6..9; {type nommé : CodeTools de Lazarus refuse "case Opertyp:-6..9 of"}
	Arbre=^Oper;
	Oper=record
	 Long,Top,Bas,Ligne,Colonne:real;
	 Parenthese:boolean;
	 FacteurGauche:boolean;
	 Bool:boolean;
		 case Opertyp:TOperTyp of
			{les OperTyp négatifs pour les expressions vectorielles}
		 -6:(NumVect,DenomScal:arbre);{expression vectorielle divisée par un scalaire}
		 -5:(BlocV:Arbre); {expr vectorielle entre parenthèses}
		 -4:(OperScal,OperVect:arbre); {scalaire par expression vectorielle}
		 -3:(nom:Chaine10); {vecteur "pur": variable vectorielle}
		 -2:(Signe1:char;OperG1,OperD1:Arbre); {somme ou dif d'expressions vectorielles}
		 -1:(Sigun1:char;OperUn1:Arbre); {+ ou - une expression vectorielle}
			{les OperTyp positifs ou nuls pour les scalaires}
		 0:(Signe:char;OperG,OperD:Arbre);{opération binaire entre expressions scalaires}
		 1:(Fcode:char;Operand:Arbre);{fonction scalaire}
		 2:(CodeVariable:char);{variable scalaire}
		 3:(ChaineNb:Chaine10);{constante numérique}
		 4:(Sigun:char;OperUn:Arbre);{opération unaire scalaire}
		 5:(Bloc:Arbre);{expression scalaire entre parenthèses}
		 6:(Fcode2:char;Operand1,Operand2:Arbre);{fonc. scal à 2 arguments}
		 7:(Fcode3:char;Arg1,Arg2,Arg3:Arbre);{fonc. scal à 3 arguments: sigma, pi, limite}
		 8:(Fcode4:char;BorneInf,BorneSup,Integrande,VarDinteg:Arbre);{intégrale définie}
		 9:(NomDeBipoints:Chaine10);{distance de 2 points: deux noms de points séparés par ,}
 end;

{}PArbreExt=^ArbreExt;
	ArbreExt=record
    Expression:string;
		Arb:Arbre;
		TableNomsVar:Array[0..NbMaxVar]of string;
		ValeursDesVariables:Array[0..NbMaxVar]of real;
		TableNomsFonct:Array[NbMaxFonctStandard..NbMaxFonct]of string;
    NumeroErreur:-4..200;
	end;

{pour la gestion des importations}
const NbVarImportFigMax=50;{pour une seule figure}
			NbMaxFigImport=100;{nombre de figures importatrices}
			NbMaxVarImport=250;{pour l'ensemble des figures importatrices}
				{une figure peut importer les valeurs de, au maximum, 50 variables,
qui doivent avoir été crées comme variables réelles libres}
type
	PblocImport=^TblocImport;
	TblocImport=record
		varFig_nom:array [1..NbVarImportFigMax] of string[4];
		{champ initialisé par la figure et utilisé par la DLL GP32,
		il s'agit du nom des variables réelles libres}
		varFig_num:array [1..NbVarImportFigMax] of byte;
		{champ initialisé par la figure et utilisé par la DLL GP32
		pour calculer l'ensemble des variables modifiées.
		Il s'agit du numéro dans la figure de ces variables}
		varFig_numDansTable:array [1..NbVarImportFigMax] of byte;
		{champ calculé par la DLL GP32 et utilisé par elle seule
		il s'agit du numéro de la variable dans la table des variables importees
		ce numéro est calculé par la procedure calculeTableDesVariablesImportees.
		Ce numéro peut changer à chaque création suppression ou modification
		d'une figure importatrice}
		varFig_valeur:array [1..NbVarImportFigMax] of real;
		varFig_HS:array [1..NbVarImportFigMax] of boolean;
		{champ initialisés par la figure et modifiés par la DLL GPEimport}
		ensembleDesVariablesModifiees:byteSet;
		{champ initialisé à vide par la figure et calculé par la DLL GP32
		s'il est non vide, la DLL envoie un message à la figure.
		Lorsque la figure reçoit le message, elle en tient compte
		puis elle remet l'ensemble à vide}
		fenetreAprevenir:hwnd;
		{champ initialisé par la figure et utilisé par la DLL GP32
		pour envoyer sa demande de mise à jour}
		varFig_NbImportees:byte;
		{champ initialisé par la figure et utilisé par la DLL GP32}
		numeroDinscription:byte;
		{champ initialisé à 0 par la figure et affecté par la DLL GP32
		au moment de l'inscription. La figure l'utilise seulement au moment
		de la désinscription}
		end;
{le blocImport est toujours créé ou détruit par sa figure,
 dont il est un champ.
 La DLL GP32 ne fait que le consulter et modifier éventuellement
 les valeurs des variables ou la correspondance avec ses propres numéros
 de variable.
 Si une figure a besoin de modifier son blocImport,
 soit parce qu'elle n'est plus importatrice, soit parce que
 la liste de ses variables libres a été modifiée,
 elle doit d'abord se désinscrire,détruire son blocImport,
 et ensuite, si elle est toujours importatrice,
 recréer son nouveau blocImport et se réinscrire.
 Elle le fait par l'intermédiaire des procedures
 disposeBlocImport et newBlocImport de GP(GE)ctexpr
 }
	 PtableDesVariablesPartagees=^TtableDesVariablesPartagees;
	 TtableDesVariablesPartagees=object {partagees par GP32 et GE32}
   {ici on ne déclare que le type. La variable elle-même est créée à l'initialisation
   de GP32 dans la unit FenExpr et est accessible dans GE32 par l'intermédiaire d'une fonction
   	déclarée dans GPGEImpor}
      {**** champs consacrés à l'import export ****}
			varImport_nom:array[1..NbMaxVarImport] of chaine10;
			{noms des variables importees par l'ensemble des
			figures importatrices (si 2 figures importatrices importent
			une variable de même nom, ce nom ne figure qu'une fois dans la table}
			varImport_valeur:array[1..NbMaxVarImport] of real;
			{valeurs des variables importees par l'ensemble des
			figures importatrices}
			varImport_HS:array[1..NbMaxVarImport] of boolean;
			NbVarImport:byte;
			{nombre total des variables importees par l'ensemble des
			figures importatrices}
			FenetreMereDeGE32,FenetreMereDeGP32:hwnd;{pour faciliter des envois de messages
      	entre les 2 dll}
			{Si FenetreMereDeGE32=0 cela signifie que GE32 n'est pas en service}
			UnNumeroDinscription:integer;
			{ce champ est habituellement à 0.
			Sinon il indique qu'une figure importatrice vient de s'inscrire
			et qu'elle a mis dans la table des variables des noms qui n'y
			étaient pas jusqu'à présent. Et que si des figures importatrices
			présentes dans l'une des 2 dll disposaient de valeurs
			pour ces variables elles veuillent bien les donner}
			tableModifiee:boolean;
			{utilisé par les 2 dll dans le cas où une figure importatrice
			nouvelle veut récupérer des valeurs}
      blocImport:array[1..NbMaxFigImport] of PblocImport;
      {**** champs consacrés à la gestion des fenêtres annexes ****}
      {utilisé par les deux DLL pour ne pas ouvrir plusieurs fenêtres annexes à la fois. Initialisé à false}
      handleFenetreAnnexe:Hwnd;{permet d'envoyer un message à la fenêtre annexe pour lui dire de se montrer}
      codeFenetreAnnexe:byte;{code permettent de savoir si une fenetre annexe est ouverte, si elle
      	appartient à GP32 ou GE32 et qui elle est exactement}

      handleFenetreFigure:Hwnd;{Il s'agit du handle de la fenêtre responsable de la fenêtre annexe.
      	Dans le cas d'un contrôle ActiveX, il s'agit de le fenêtre interne delphi (initialisé à 0)
      Utilisé par les deux DLL pour rendre le focus à la
      fenetre delphi ayant demandé l'ouverture de la fenêtre annexe,
      après la fermeture de celle-ci.
      Utilisé également par la fenêtre Delphi pour décider de ne pas se cacher
      Utilisé aussi en cas de click sur une fenêtre}
      boiteSecondaireOuverte,
      fenExpressionOuverte:boolean;
      fermetureParFenetreMere:boolean;{permet à la fenêtre annexe de savoir si elle accepte
      la fermeture. Seule la fenêtre mère est habilitée à la fermer proprement. Elle même,
      elle ne le fait pas.}
      InfoObjEnCours:boolean;{mis à true ou false par la unit infobj, il est utilisé
      par les fenêtres figures internes pour savoir que malgré leur désactivation
      toute provisoire, elles ne doivent pas se cacher}
      langueEnCours:word;
      languePermanente:word;{pour la remettre après passage d'une langue provisoire}
      numFigProprietaireDialogue:integer;
      fenetreAccueilGeoplace:Hwnd;
      zoneFiguresGeoplace:Hwnd;{portage : zone des figures de la fenêtre principale (zone client
        du MDI d'origine), parent des fenêtres annexes}
      ficheGeoplace:Tform;
      fondNoirDansGeoplace:boolean;
      dernierRepertoireUtilise:string;
      GrosAffichageDansGeoplace:boolean;{les figures pouvant être dans un état différent
      les unes des autres, ce booleen mémorise seulement la dernière volonté de l'utilisateur
      et l'applique aux ouvertures de figures ultérieures}
      pref_ensembleOptionsAretirer:byteSet;
      pref_autresChoix:byteSet;
      pref_dossierDeTravail:string;
      pref_langueLue:word;
      pref_texteFigureGeoplan:Pchar;
      pref_texteFigureGeospace:Pchar;
      pref_creerHS:boolean;
      versionBridee:boolean;
      onGardeUneFenetreDelphiVisible:boolean;
      fenetreDelphiVisible:Hwnd;
      dossierAideGeoplace:string;
      {pour l'impression ou la copie}
      gaucheAimprimerCopier,hautAimprimerCopier,
      LargeurAimprimerCopier,HauteurAimprimerCopier:integer;
      largeurPapierMaxEnMM,hauteurPapierMaxEnMM:integer;
      largeurImageVoulueEnMM:real;
      PixelsPerInchAimprimer:integer;
      bitMapAimprimerCopier:graphics.Tbitmap;{partie sélectionnée de la figure}
      {méthodes consacrées à la gestion des fenêtres annexes}
      function fenetreAnnexeOuverte:boolean;
      procedure demandeFermetureFenetreAnnexe(fenetreDemandeuse:hwnd);
      {cette demande peut être le fait soit d'une fenetre annexe dont l'utilisateur
      	a déclenché la fermeture, soit le fait d'une figure sur le point d'être détruite.
      Dans ce dernier cas, la demande n'est acceptée que si la fenêtre annexe est effectivement sous sa
         responsabilité.
      La fermeture est réalisée par la fenêtre mère de l'une des deux DLL à qui on envoie un message
         dans ce sens}
      procedure montreFenetreAnnexe(fenetreDemandeuse:hwnd);
      {procedure cacheFenetreAnnexe(fenetreDemandeuse:hwnd);}
      function autoriseOuvertureFenetreAnnexe(fenetreDemandeuse:Hwnd;numFig:integer):boolean;
      {méthodes consacrées à la gestion de l'import-export}
      function ilyaDesFiguresImportatrices:boolean;
      procedure previentFiguresImportatricesSaufMoi(maFenetre:Hwnd);
      procedure remplaceFenetreDelphiVisible(nouvelle:Hwnd);
      end;
{constantes et types destinées à la gestion des menus et boutons de Geoplace}
const btn_sauver=1;btn_rappels=2;btn_style=3;btn_inferieur=4;btn_superieur=5;
	btn_loupe=6;btn_repere=7;btn_limiteImage=8;btn_bis=9;btn_modifierDupliquer=10;
  btn_trace=11;btn_traceAlaDemande=12;btn_filDeFer=13;btn_pointilles=14;
  btn_vuePrecedente=15;btn_vueSuivante=16;btn_projectionOblique=17;
  btn_planDeFaceMaintenu=18;btn_planIsole=19;

type PblocMenus=^TblocMenus;
  TblocMenus=record
    modeTraceOuAlaDemande,modeHistorique:boolean;
    ensItemEnabled,ensItemChecked:byteSet;
    NbProtos:byte;
    titreProto:array [1..15] of string[50];
    tagProto:array[1..15] of integer;
    baseTagsProto:integer;
  end;
  PblocBoutons=^TblocBoutons;
  TblocBoutons=record
    modeTraceOuAlaDemande:boolean;
    ensBoutonsEnabled,ensBoutonsDown:byteSet;
  end;
{-----------------------------------------------------------------}
var infosSurDemande:string;
{portage : dossier des situations d'Interesp (renseigné par la fenêtre principale) ; les figures
 de l'espace ouvertes depuis ce dossier ont une zone des affichages tassée (voir tasseAffichages
 dans GEDesFig)}
    DossierAffichagesTasses:string;

function stySelonRVB(R,V,B:byte):byte;

implementation
function TtableDesVariablesPartagees.fenetreAnnexeOuverte:boolean;
begin result:=codeFenetreAnnexe<>0;end;
{-----------------------------------------------------------------}
procedure TtableDesVariablesPartagees.demandeFermetureFenetreAnnexe(fenetreDemandeuse:hWnd);
begin if (fenetreDemandeuse<>handleFenetreAnnexe)and(fenetreDemandeuse<>handleFenetreFigure) then exit;
if fenetreDemandeuse=handleFenetreFigure then begin {figure en cours de destruction}
	if codeFenetreAnnexe<128 then sendMessage(fenetreMereDeGP32,wm_user+wm_fermeFenetreAnnexe,0,0)
		else sendMessage(fenetreMereDeGE32,wm_user+wm_fermeFenetreAnnexe,0,0);{exécution immédiate}
end else begin {fermeture à la demande de la fenêtre annexe qui a donc le focus}
	if codeFenetreAnnexe<128 then
  postMessage(fenetreMereDeGP32,wm_user+wm_fermeFenetreAnnexe,wparamDemandeParFenetreAnnexe,0)
  else postMessage(fenetreMereDeGE32,wm_user+wm_fermeFenetreAnnexe,wparamDemandeParFenetreAnnexe,0);
  {postMessage: exécution différée
si c'est la fenêtre annexe qui demande elle-même sa fermeture, on exécute un postMessage
 et non un sendMessage pour la laisser terminer sa méthode avant de se faire détruire}
  end;
end;
{-----------------------------------------------------------------}
function TtableDesVariablesPartagees.autoriseOuvertureFenetreAnnexe(fenetreDemandeuse:hWnd;numfig:integer):boolean;
begin result:=false;
if fenetreAnnexeOuverte and(fenetreDemandeuse=handleFenetreFigure) then begin
  montreFenetreAnnexe(fenetreDemandeuse);exit;end;
if fenetreAnnexeOuverte then
  if codeFenetreAnnexe<128 then sendMessage(fenetreMereDeGP32,wm_user+wm_fermeFenetreAnnexe,0,0)
		else sendMessage(fenetreMereDeGE32,wm_user+wm_fermeFenetreAnnexe,0,0);{exécution immédiate}
handleFenetreFigure:=fenetreDemandeuse;
numFigProprietaireDialogue:=numFig;
result:=true;end;
{-----------------------------------------------------------------}
procedure TtableDesVariablesPartagees.montreFenetreAnnexe(fenetreDemandeuse:hWnd);
begin if not fenetreAnnexeOuverte or(fenetreDemandeuse<>handleFenetreFigure) then exit;
if codeFenetreAnnexe<128 then sendMessage(fenetreMereDeGP32,wm_user+wm_montreFenetreAnnexe,0,0)
		else sendMessage(fenetreMereDeGE32,wm_user+wm_montreFenetreAnnexe,0,0);{exécution immédiate}
end;
{-----------------------------------------------------------------}
procedure TtableDesVariablesPartagees.previentFiguresImportatricesSaufMoi(maFenetre:Hwnd);
var i,j:byte;
begin
for i:=1 to NbMaxFigImport do if blocImport[i]<>nil then
	with blocImport[i]^ do if fenetreAprevenir<>maFenetre then begin
	for j:=1 to varFig_NbImportees do
		if (varImport_valeur[varFig_numDansTable[j]]<>varFig_valeur[j])
		or(varImport_HS[varFig_numDansTable[j]]<>varFig_HS[j]) then
			begin varFig_HS[j]:=varImport_HS[varFig_numDansTable[j]];
			if not varFig_HS[j] then
			varFig_valeur[j]:=varImport_valeur[varFig_numDansTable[j]];
			include(ensembleDesVariablesModifiees,varFig_num[j]);end;
	if ensembleDesVariablesModifiees<>[] then
		PostMessage(fenetreAprevenir,Wm_user+wm_importationAintegrer,0,0);
{Les messages wm_importationAintegrer sont réceptionnés dans GP(GE)FenFig, ou dans
la fenetre figure de Geoplace et aussitôt exécutés par la procedure importeMouvementde GP(GE)premob}
end;end;
{-----------------------------------------------------------------}
function TtableDesVariablesPartagees.ilyaDesFiguresImportatrices:boolean;
var i:byte;
begin ilyadesFiguresimportatrices:=false;
for i:=1 to NbMaxFigImport do if blocImport[i]<>nil then
	begin ilyaDesFiguresImportatrices:=true;exit;end;
end;
{-----------------------------------------------------------------}
procedure TtableDesVariablesPartagees.remplaceFenetreDelphiVisible(nouvelle:Hwnd);
begin if not onGardeUneFenetreDelphiVisible then exit;
if fenetreDelphiVisible<>0 then postMessage(fenetreDelphiVisible,wm_user+wm_desactivee,0,0);
fenetreDelphiVisible:=nouvelle;
end;
{-----------------------------------------------------------------}

function stySelonRVB(R,V,B:byte):byte;
begin case R+256*(V+256*B) of
  Autre_RVB_1:result:=sty_RVBmin;  Autre_RVB_2:result:=sty_RVBmin+1;
  Autre_RVB_3:result:=sty_RVBmin+2;Autre_RVB_4:result:=sty_RVBmin+3;
  Autre_RVB_5:result:=sty_RVBmin+4;Autre_RVB_6:result:=sty_RVBmin+5;
  Autre_RVB_7:result:=sty_RVBmin+6;Autre_RVB_8:result:=sty_RVBmin+7;
  Autre_RVB_9:result:=sty_RVBmin+8;Autre_RVB_10:result:=sty_RVBmin+9;
  Autre_RVB_11:result:=sty_RVBmin+10;Autre_RVB_12:result:=sty_RVBmin+11;
  Autre_RVB_13:result:=sty_RVBmin+12;Autre_RVB_14:result:=sty_RVBmin+13;
  Autre_RVB_15:result:=sty_RVBmin+14;Autre_RVB_16:result:=sty_RVBmin+15;
  Autre_RVB_17:result:=sty_RVBmin+16;Autre_RVB_18:result:=sty_RVBmin+17;
  Autre_RVB_19:result:=sty_RVBmin+18;Autre_RVB_20:result:=sty_RVBmin+19;
  else result:=255;
  end;
end;
{-----------------------------------------------------------------}
initialization
infosSurDemande:='';end.





