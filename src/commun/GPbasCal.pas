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
{version delphi du 04-12-2002}
unit GPbasCal;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,math,baseType,BaseProc,gcconst, Types, WinCompat;

const {codes des caractères spéciaux (provisoire?)}
      sp_SupEgal=#242;
      sp_InfEgal=#243;
			sp_et=#244;
      sp_ou=#245;
      sp_non=#246;
			sp_NonEgal=#165;
       sp_pi=#227;
       sp_i=#228;
       sp_arcCos=#11;
			 sp_arcSin=#12;
			 sp_arcTan=#13;
			 sp_rac=#14;{racine carrée}
			 sp_min=#15;
			 sp_max=#16;
			 sp_sqrt=#17;
			 sp_abs=#18;
			 sp_cos=#19;
			 sp_sin=#20;
			 sp_tan=#21;
			 sp_exp=#22;
			 sp_int=#23;
			 sp_ln=#24;
			 sp_Anp=#25;
			 sp_Cnp=#26;
			 sp_vec=#27;{ex: vec(i)}
			 sp_norm=#28;
			 sp_dist=#29;
			 sp_bipoint=#31;{ex: vec(A,B)}
       {pour les complexes}
       sp_conj=#129;
       sp_arg=#130;
       sp_Re=#131;
       sp_Im=#132;
       sp_cosh=#133;
       sp_sinh=#134;
       sp_tanh=#135;
       sp_arcCosh=#136;
       sp_arcSinh=#137;
       sp_arcTanh=#138;

			 sp_Unmoins1=#251;{variable muette fictive utilisée pour U(n-1)
			 pour le contrôle des suites définies par récurrence}
			 sp_Unmoins2=#252;{variable muette fictive utilisée pour U(n-2)
			 pour le contrôle des suites définies par récurrence d'ordre 2}

const integerMax=32*32760{*32000};integerMin=-integerMax;maxReal=1e307;
      integerMaxLong=2000000000;integerMinLong=-integerMaxLong;
			AfCalDecimaux=1;AfCalFractions=2;AfCalPi=3;AfCalRacines=4;
      {constantes de codes d'opération à transférer dans un header ?}
 { code 1 à 25 : opérations avec 1 réel en entrée et un réel en sortie}
  {opérations unaires}
	op_opp=1;{opposé d'un réel}
  op_inv=2;{inverse d'un réel}
	op_carre=3;
	op_cube=4;
	op_fact=5;{factorielle}
  op_non=6;
  op_plusUnaire=7;
  {fonctions numériques à une variable}
  op_rac=11;{racine carrée}
  op_cos=12;
	op_sin=13;
  op_tan=14;
  op_ArcCos=15;
	op_ArcSin=16;
	op_ArcTan=17;
	op_Exp=18;{exponentielle}
  op_Ln=19;{logarithme népérien}
	op_int=20;{partie entière}
  op_abs=21;{valeur absolue}
  op_sinh=22;
  op_cosh=23;
  op_tanh=24;
  op_arcCosh=25;
  op_arcSinh=26;
  op_arcTanh=27;

  { 25< code < 50 : opérations avec 2 réels en entrée et un réel en sortie}
  {opérations binaires sur 2 réels}
  op_som=31;
  op_diff=32;
  op_mul=33;
  op_div=34;
  op_egal=35;
  op_nonEgal=36;
	op_Sup=37;
  op_Inf=38;
  op_SupEgal=39;
  op_InfEgal=40;
  op_puissE=41;{puissance entière}
  op_puiss=42;
  op_min=43;
	op_max=44;
	op_Anp=45;
	op_Cnp=46;
  op_et=47;
  op_ou=48;

  {tous les autres codes doivent aller de 51 à 200}
  {opérations concernant les complexes}
  op_somRC=51;{réel + complexe}
  op_somCR=52;{complexe + réel}
  op_somCC=53;{complexe + complexe}
  op_diffRC=54;{réel - complexe}
  op_diffCR=55;{complexe - réel}
  op_diffCC=56;{complexe - complexe}
  op_mulRC=57;{réel * complexe}
  op_mulCR=58;{complexe * réel}
  op_mulCC=59;{complexe * complexe}
  op_egalRC=60;{réel = complexe}
  op_egalCR=61;{complexe = réel}
  op_egalCC=62;{complexe = complexe}
  op_nonEgalRC=63;{réel <> complexe}
  op_nonEgalCR=64;{complexe <> réel}
  op_nonEgalCC=65;{complexe <> complexe}
  op_divRC=66;{réel / complexe}
  op_divCR=67;{complexe / réel}
  op_divCC=68;{complexe / complexe}
  op_carreC=69;{carré d'un complexe}
  op_oppC=70;{opposé d'un complexe}
  op_puissC=71;{puissance réelle d'un complexe}
  op_partieReelle=72;{partie réelle d'un complexe}
  op_partieImaginaire=73;{partie imaginaire d'un complexe}
  op_conjugue=74;{conjugué d'un complexe}
  op_module=75;{module d'un complexe}{module d'un réel : op_abs}
  op_argument=76;{argument d'un complexe}
  op_expComplexe=77;{exponentielle d'un complexe}
  op_conjugueR=78;{conjugué d'un réel}
  op_argumentR=79;{argument d'un réel}
  op_partieReelleR=80;{partie réelle d'un réel}
  op_partieImaginaireR=81;{partie imaginaire d'un réel}
  op_cosC=82;{cosinus d'un complexe}
  op_sinC=83;{sinus d'un complexe}
  op_tanC=84;{tangente d'un complexe}
  op_arccosC=85;{arccosinus d'un complexe}
  op_arcsinC=86;{arcsinus d'un complexe}
  op_arctanC=87;{arctangente d'un complexe}
  op_coshC=88;{cosinus hyperbolique d'un complexe}
  op_sinhC=89;{sinus hyperbolique d'un complexe}
  op_tanhC=90;{tangente hyperbolique d'un complexe}
  op_arccoshC=91;{arccosinus hyperbolique d'un complexe}
  op_arcsinhC=92;{arcsinus hyperbolique d'un complexe}
  op_arctanhC=93;{arctangente hyperbolique d'un complexe}
  op_reelAcomplexe=94;{transtypage x donne x+0i}
  {opérations concernant les ensembles}
  op_valeurIsolee=101;
  op_moinsInfiniOuvert=102;
  op_moinsInfiniFerme=103;
  op_plusInfiniOuvert=104;
  op_plusInfiniFerme=105;
  op_ouvert=106;
  op_ferme=107;
  op_semiOuvert0F=108;
  op_demiOuvertFO=109;

  {opérations géométriques}
 	op_norm=111;
  op_carreScal=112;
  op_scal=113;{produit scalaire de 2 vecteurs}
	op_egalV=114;{égalité de 2 vecteurs}
	op_nonEgalV=115;{non égalité de 2 vecteurs}
  op_dist=116;{distance de 2 points}
  op_oppV=117;{opposé d'un vecteur}
  op_mulV=118;{multiplication réel par vecteur}
	op_divV=119;{division d'un vecteur par un nombre}
 	op_somV=120;{somme de 2 vecteurs}
	op_diffV=121;{différence de 2 vecteurs}
	op_Bipoint=122;{2points donne un vecteur}

  {opérations dans Geospace}
	{op_somV3D=131;{somme de 2 vecteurs de l'espace}
	{op_diffV3D=132;{différence de 2 vecteurs de l'espace}
	{op_Bipoint3D=133;{2points donne un vecteur de l'espace}
	op_produitVectoriel=134;
	{op_mulV3D=135;{multiplication réel par vecteur de l'espace}
	{op_divV3D=136;{division d'un vecteur de l'espace par un nombre}
	{op_oppV3D=137;{opposé d'un vecteur de l'espace}
	{op_scal3D=138;{produit scalaire de 2 vecteurs de l'espace}
	{op_egalV3D=139;{égalité de 2 vecteurs de l'espace}
	{op_nonEgalV3D=140;{non égalité de 2 vecteurs de l'espace}
	{op_dist3D=141;{distance de 2 points de l'espace}
	{op_norm3D=142;{norme d'un vecteur de l'espace}
	{op_carreScal3D=143;{carré scalaire d'un vecteur de l'espace}


type PcercleDecoupe=^TcercleDecoupe;
	TcercleDecoupe=record
	{données fournies par l'extérieur}
		rect:Trect;{cadre fourni}
		XL,YT,XR,YB:integer;{coordonnées extrêmes du cercle}
		casAremplir{vrai pour disque ou pie},
		casArc{vrai pour arc ou pie}:boolean;
		Xdeb,Ydeb,Xfin,Yfin:integer;{fourni pour arc ou pie}

	{données renvoyées pour le dessin}
		horsCadre,{l'objet est hors du cadre: pas de dessin}
		entier:boolean;{l'objet est inclus dans le cadre: pas de clipping}
		{pour le tracé des arcs (et chords si à remplir)}
		NbArc:byte;
		X1arc,X2arc,Y1arc,Y2arc:array[1..8] of integer;
		{pour les bords du pie à tracer}
		X1B,Y1B,X2B,Y2B,X3B,Y3B,X4B,Y4B:integer;
		bord1Atracer,bord2Atracer:boolean;
		{pour le tracé du polygone à remplir}
		NbSom:byte;
		sommet:array[1..12] of Tpoint;
	{données à usage interne}
		X0,Y0,R2,rayon,demicorde:real;
		pos1,pos2:integer;
		entreeManquante:boolean;
		cadreInclus:boolean;{signifie que le cadre est inclus dans l'objet}
		entreeInitiale:byte;
		RTin,TLin,LBin,BRin:boolean;{coins du cadre dans le cercle}
		XVdeb,YVdeb:real;{vecteur du centre du cercle au début de l'arc}
		finArc:real;{mesure sur [0,360[ de l'arc non clippé}
		debBout,finBout:real;{début et fin sur  [0,360[ d'un bout d'arc
			par rapport au début de l'arc non clippé}
		nuArc,nuSom:byte;
		centre:Tpoint;
		centreIn:boolean;{centre du pie dans le cadre}
		end;

    const NbCoupuresMax=60;
      {codage des différents types d'intervalles}
      ci_valeurIsolee=1;
      ci_ouvert=2;
      ci_ferme=3;
      ci_semiOuvertFO=4;{fermé à gauche ouvert à droite}
      ci_semiOuvertOF=5;{ouvert à gauche fermé à droite}
      ci_moinsInfiniOuvert=6;{-inf à gauche ouvert à droite}
      ci_moinsInfiniFerme=7;{-inf à gauche fermé à droite}
      ci_plusInfiniOuvert=8;{ouvert à gauche +inf à droite}
      ci_plusInfiniFerme=9;{fermé à gauche +inf à droite}
      ci_R=10;
      ci_vide=11;
    type PensembleCalcule=^TensembleCalcule;
    	TensembleCalcule=object
      NbCoup:byte;{Doit être initialisé à 0 avant la construction}
      precision:real;
      reduitAlaConstruction:boolean;{si true, indique que les intervalles ou valeurs isolées
      	ajoutées n'étaient pas tous disjoints.
        Doit être initialisé à false avant la construction}
      xCoup:array[1..NbCoupuresMax] of real;
      ensPartiesIncluses:byteSet;{initialisé à vide avant la construction}
      function ensembleDesReels:boolean;
      function ensembleVide:boolean;
      function numeroPartie(x:real):byte;{donne le numéro de la partie à laquelle
        le réel appartient}
      procedure retireCoupure(numero:byte);
      {Une coupure est à retirer si elle est comprise entre deux intervalles
      qui sont dans le même état (inclus ou non inclus) qu'elle-même}
      procedure ajouteCoupure(x:real;numero:byte;incluse:boolean);
      procedure retireCoupuresSuperflues;
      function appartient(x:real):boolean;
      function appartientNumero(x:real;var numero:byte):boolean;
      {cette fonction renvoie aussi le numero de la partie à laquelle appartient x}
      procedure complementarise;
      procedure ajouteIntervalle(code:byte;x1,x2:real);
      procedure unionAvec(B:PensembleCalcule);
      procedure intersectionAvec(B:PensembleCalcule);

      (*{Les NbCoup réels partagent R en 2*NbCoup+1 parties numérotées de 0 à 2*NbCoup
      La partie 0 va de - inf à la coupure 1
      La partie 1 correspond à la première coupure
      La partie 2 à l'intervalle ouvert entrre la première coupure et la deuxième coupure
      La partie 3 à la deuxième coupure
      etc...
      La dernière partie va de la dernière coupure à + inf
      Exemple : ]- inf , -3 ] U {4}
      Il y a 2 coupures qui sont -3 et 4.
      Ce qui donne 5 parties :
      Partie 0 : ]- inf ; -3[
      Partie 1 : {-3}
      Partie 2 : ]-3 ; 4[
      Partie 3 : {4}
      Partie 4 : ]4 ; +inf[
      Ici les parties incluses seraient les parties 0, 1 et 3.
      On aurait donc : ensPartiesIncluses:=[0,1,3]
      On remarque que les parties de numéros pairs correspondent aux intervalles
      et les parties de numéros impairs correspondent aux singletons qui les séparent.
      La coupure n a pour numéro 2 n - 1
      L'intervalle qui précède la coupure n a pour numéro 2 n - 2
      L'intervalle qui suit la coupure n a pour numéro 2 n
      *)
      end;
  	TblocCalculCommun=object
      bcc_valeurUL:real;
			bcc_PR:array[1..180] of real;
			bcc_PB:array[1..200] of byte;
      bcc_NbRaEnvoyer,bcc_codOp,bcc_CpB,bcc_CpBMax,bcc_CpBinitial:byte;
      bcc_resultatFonction,bcc_resultatFonction2:real;
      bcc_r1,bcc_r2,bcc_r3:real;
      function bcc_X1:real;
			function bcc_X2:real;
      function bcc_Y1:real;
			function bcc_Y2:real;
      function bcc_Z1:real;
			function bcc_Z2:real;
      procedure bcc_aff1(X:real);
			procedure bcc_aff2(X,Y:real);
      procedure bcc_aff3(X,Y,Z:real);
      procedure bcc_initBlocCalculCommun;
      procedure bcc_calculStandard(var HS:boolean);
      end;

var {blanc,noir:longint;}
		ESC:boolean;

{procedure adapteCouleur(coulV:byte;var coul:longint);
procedure adapteCouleurV(coul:longInt;var coulV:byte); }
{procedure CouleurPourFondNoir(Oui:boolean);export;}

function anglePourArc(X,Y:real):real;
function roundSecurite(x:real):integer;
function roundSecuriteLong(x:real):integer;
{portage : exceptions de calcul comme sous Delphi, voir DebutCalcul dans l'implémentation}
type TEtatCalcul=TFPUExceptionMask;
function DebutCalcul:TEtatCalcul;
procedure FinCalcul(etat:TEtatCalcul);
function distanceEcran(X1,Y1,X2,Y2:integer):real;
procedure arrangeCouple(var r1,r2:real;var nul1,nul2,reussi:boolean;
												 var n1,n2:integer);
procedure CoordonneesV(X1,Y1,X2,Y2,Xa,Ya:real;var Xn,Yn:real;var valable:boolean);
{procedure tourneCS(cosi,sinu:real;var X,Y:real);}
procedure unitarise(var X,Y:real);
function unitariseSiPossible(var X,Y:real):boolean;
function colineaires(X1,Y1,X2,Y2:real):boolean;
procedure interDroitesEq(A1,B1,C1,A2,B2,C2:real;var X,Y:real;var HS:boolean);
procedure equaDroitePV(XP,YP,XV,YV:real;var A,B,C:real);   {AX+BY+C=0}
procedure interDroitesPV(XP1,YP1,XV1,YV1,XP2,YP2,XV2,YV2:real;var X,Y:real;var HS:boolean);
function distPtDrPV(XP,YP,XPD,YPD,XV,YV:real):real; {XV,YV unitaire}
procedure symetrieAxialeEq(A,B,C,X1,Y1:real;var X2,Y2:real); {A,B: unitaire}
procedure projectionOrthogonaleEq(A,B,C,X1,Y1:real;var X2,Y2:real);
procedure symetrieAxialePV(XPD,YPD,XV,YV,X1,Y1:real;var X2,Y2:real);
procedure projectionOrthogonalePV(XPD,YPD,XV,YV,X1,Y1:real;var X2,Y2:real);
procedure interDroiteCercleEq(A,B,C,X0,Y0,R:real;sens:integer; {sens=1 ou -1}
															var X,Y:real;var HS:boolean);
procedure interDroiteCerclePV(XPD,YPD,XV,YV,X0,Y0,R:real;sens:integer;
															var X,Y:real;var HS:boolean);
procedure operationBinaire(codOp:byte;x1,x2:real;var y:real;var HS:boolean);
procedure operationUnaire(codOp:byte;x:real;var y:real;var HS:boolean);
function NbArg(codOp:byte):byte;
 {cette fonction déduit du code d'une opération le nombre de ses arguments}
function angleExcessif(XL,YL:real;var Xdir,Ydir,XLPrec,YLPrec:real):boolean;
function egaleVecteurLongueur(X,Y,R:real):boolean;
procedure chercheGraduationsPourAxe(xMin,xMax:real;var nb:byte;var re:R1Tab);
{cette procédure cherche des réels les plus simples possibles, au moins 2
 et au plus 4 pour graduer un axe. Elle renvoie nb le nombre de ces réels et
 re tableau où ils sont rangés à partir de 1. Elle renvoie nb=0 si
 l'écriture de ces réels nécessite plus de 9 caractères}
function interLigneRectangleReel(Xmin,Xmax,Ymin,Ymax:real;
	var X1,Y1,X2,Y2:real):boolean;
{renvoie false si l'intersection est vide}
function interLigneRectangle(var X1,Y1,X2,Y2:integer;var rect:Trect):integer;
{0 si l'intersection est vide
1 si les 2 points sont dedans
2 dans les autres cas, sera diversifié en cas de besoin}
function interPolygoneRectangle(Nbpt:byte;var Ptdonnes:array40Pt;
	var PtRenvoyes:array80Pt;var nbPtRenvoyes:byte;var rect:Trect):integer;
{renvoie 0 si l'intersection est vide
1 si le polygone est inclus
2 dans les autres cas}
procedure interCercleRectangle(cercleDecoupe:PcercleDecoupe);
function IlResteDesLettres(const texte:string;var posi:byte):boolean;
function codOper(codCaractere:char;ge1,ge2,geRes:byte):byte;
procedure camoufleNomsDeFonction(var texte:shortString);
procedure RemetNomsDeFonction(var texte:shortString);
procedure remplacePetit2(var texteExpression:shortString);
procedure remplaceSp_i(var texteExpression:shortString);
procedure remplaceConjBar(var texteExpression:shortString);
procedure parentheseTermeSuite(var texteExpression:shortString);
procedure controleBinaire(ge1,ge2:byte;sep:char;var codOp,geRes:byte;var codeErreur:word);
procedure controleUnaire(ge1:byte;sep:char;var codOp,geRes:byte;var codeErreur:word);
{-----------------------------------------------------------------}
implementation

function anglePourArc(X,Y:real):real;
var a:real;
begin a:=arcCos(X)*180/pi;if Y<0 then a:=360-a;anglePourArc:=a;end;
{-----------------------------------------------------------------}
procedure CalculePuissanceEntiere(X:real;n:integer;var Y:real;var HS:boolean);
var i:integer;negatif:boolean;
begin Y:=1;if n=0 then begin HS:=X=0;exit;end;
if n<0 then begin calculePuissanceEntiere(X,-n,Y,HS);Y:=1/Y;exit;end;
negatif:=(X<0)and(n mod 2>0);X:=abs(X);
if n<30 then for i:=1 to n do Y:=Y*X else Y:=exp(n*ln(X));
if negatif then Y:=-Y;end;
{-----------------------------------------------------------------}
procedure CalculePuissanceReelleDunComplexe(X,Y:real;n:real;var X2,Y2:real;var HS:boolean);
var r,s,c:extended;
begin X2:=0;Y2:=0;r:=hypot(X,Y);{module}
if abs(r)<1E-9 then begin HS:=n<=0;exit;end;
r:=power(r,n);sincos(n*arcTan2(Y,X),s,c);X2:=r*c;Y2:=r*s;end;
{-----------------------------------------------------------------}
procedure CalculeFactorielle(X:real;var Y:real;var HS:boolean);
var i,n:integer;
begin n:=round(X);HS:=(n<0)or(n>1000)or(abs(X-n)>1E-6);if HS then exit;
Y:=1;i:=1;while i<n do begin inc(i);Y:=Y*i;end;end;
{-----------------------------------------------------------------}
procedure CalculeArrangement(Xn,Xp:real;var Y:real;var HS:boolean);
var i,n,p:integer;
begin HS:=(abs(Xn)>1000)or(abs(Xp)>1000);if HS then exit;
n:=round(Xn);p:=round(Xp);
HS:=(abs(Xn-n)>1E-6)or(abs(Xp-p)>1E-6)or(n<0)or(p<0)or(n<p);if HS then exit;
Y:=1;for i:=n-p+1 to n do Y:=Y*i;end;
{-----------------------------------------------------------------}
procedure CalculeCombinaison(Xn,Xp:real;var Y:real;var HS:boolean);
var i,n,p:integer;
begin HS:=(abs(Xn)>1000)or(abs(Xp)>1000);if HS then exit;
n:=round(Xn);p:=round(Xp);
HS:=(abs(Xn-n)>1E-6)or(abs(Xp-p)>1E-6)or(n<0)or(p<0)or(n<p);
if HS then exit;
if p>n-p then p:=n-p;if p=0 then begin Y:=1;exit;end;
Y:=n;for i:=2 to p do begin dec(n);Y:=Y/i*n;end;end;
{-----------------------------------------------------------------}
{portage : le moteur de calcul de l'original compte sur les exceptions de Delphi (division par
 zéro, opération invalide, dépassement) pour déclarer un objet hors service (try … except
 HS:=true). La LCL Qt masque toutes ces exceptions (qt62.pas) : 1/0 donnait l'infini sans
 erreur, l'objet restait valide et un NaN finissait au dessin (« Range check error » dans
 Riemann.g2w). DebutCalcul rétablit le masque de Delphi le temps d'un calcul, FinCalcul
 remet celui de la LCL ; on ne démasque pas tout le programme, le code C++ de Qt n'y résisterait
 pas. Les drapeaux en attente sont effacés avant de démasquer, sans quoi l'instruction
 suivante lèverait une exception fantôme.}
function DebutCalcul:TEtatCalcul;
begin result:=GetExceptionMask;
if result<>[exDenormalized,exUnderflow,exPrecision] then begin
	ClearExceptions(false);SetExceptionMask([exDenormalized,exUnderflow,exPrecision]);end;
end;
procedure FinCalcul(etat:TEtatCalcul);
begin if GetExceptionMask<>etat then begin ClearExceptions(false);SetExceptionMask(etat);end;end;
{-----------------------------------------------------------------}
function roundSecurite(x:real):integer;
begin if IsNan(x) then roundSecurite:=integerMax else if x>integerMax then roundSecurite:=integerMax
  else if x<integerMin then roundSecurite:=integerMin
  else roundSecurite:=round(x);end;
{-----------------------------------------------------------------}
function roundSecuriteLong(x:real):integer;
begin if IsNan(x) then result:=integerMaxLong else if x>integerMaxLong then result:=integerMaxLong
  else if x<integerMinLong then result:=integerMinLong
  else result:=round(x);end;
{-----------------------------------------------------------------}
function distanceEcran(X1,Y1,X2,Y2:integer):real;
begin if (abs(X1)>10000)or(abs(X2)>10000) then result:=10000
else result:=hypot(X2-X1,Y2-Y1);end;
{-----------------------------------------------------------------}
procedure arrangeCouple(var r1,r2:real;var nul1,nul2,reussi:boolean;
                         var n1,n2:integer);
var eps:real;
	procedure arrange2reels(r1,r2:real;var reussi:boolean;var n1,n2:integer);
		begin if abs(r1)>abs(r2)then chercheFractionSimple(r1/r2,reussi,n1,n2)
			else chercheFractionSimple(r2/r1,reussi,n2,n1);end;
begin eps:=0.0005;reussi:=false;
nul1:=abs(r1)<eps;nul2:=abs(r2)<eps;
if nul1 then r1:=0;if nul2 then r2:=0;
if (r1<0)and(r2<0) then begin r1:=-r1;r2:=-r2;end;
if nul1 then begin n1:=0;n2:=1;reussi:=true;exit;end;
if nul2 then begin n1:=1;n2:=0;reussi:=true;exit;end;
arrange2reels(r1,r2,reussi,n1,n2);end;
{-----------------------------------------------------------------}
procedure CoordonneesV(X1,Y1,X2,Y2,Xa,Ya:real;var Xn,Yn:real;var valable:boolean);
var den:real;
begin den:=X1*Y2-X2*Y1;valable:=abs(den)>1E-10;if not valable then exit;
Xn:=(Xa*Y2-X2*Ya)/den;Yn:=(X1*Ya-Xa*Y1)/den;end;
{-----------------------------------------------------------------}
procedure unitarise(var X,Y:real);
var no:real;
begin no:=hypot(X,Y);X:=X/no;Y:=Y/no;end;
{-----------------------------------------------------------------}
function unitariseSiPossible(var X,Y:real):boolean;
var no:real;
begin no:=hypot(X,Y);
if no<1E-10 then unitariseSiPossible:=false else begin X:=X/no;Y:=Y/no;
UnitariseSiPossible:=true;end;end;
{-----------------------------------------------------------------}
function colineaires(X1,Y1,X2,Y2:real):boolean;
begin colineaires:=abs(X1*Y2-X2*Y1)<1E-6;end;
{-----------------------------------------------------------------}
procedure interDroitesEq(A1,B1,C1,A2,B2,C2:real;var X,Y:real;var HS:boolean);
var det:real;                                              {AX+BY+C=0}
begin det:=A1*B2-A2*B1;HS:=abs(det)<1E-6;if HS then exit;
X:=(B1*C2-B2*C1)/det;Y:=(A2*C1-A1*C2)/det;end;
{-----------------------------------------------------------------}
procedure equaDroitePV(XP,YP,XV,YV:real;var A,B,C:real);   {AX+BY+C=0}
begin A:=YV;B:=-XV;C:=-A*XP-B*YP;end;
{-----------------------------------------------------------------}
procedure interDroitesPV(XP1,YP1,XV1,YV1,XP2,YP2,XV2,YV2:real;var X,Y:real;var HS:boolean);
var A1,B1,C1,A2,B2,C2:real;
begin equaDroitePV(XP1,YP1,XV1,YV1,A1,B1,C1);equaDroitePV(XP2,YP2,XV2,YV2,A2,B2,C2);
interdroitesEq(A1,B1,C1,A2,B2,C2,X,Y,HS);end;
{-----------------------------------------------------------------}
function distPtDrPV(XP,YP,XPD,YPD,XV,YV:real):real; {XV,YV unitaire}
var A,B,C:real;
begin equaDroitePV(XPD,YPD,XV,YV,A,B,C);distPtDrPV:=abs(A*XP+B*YP+C);end;
{-----------------------------------------------------------------}
procedure symetrieAxialeEq(A,B,C,X1,Y1:real;var X2,Y2:real); {A,B: unitaire}
var m:real;
begin m:=A*X1+B*Y1+C;X2:=X1-2*A*m;Y2:=Y1-2*B*m;end;
{-----------------------------------------------------------------}
procedure projectionOrthogonaleEq(A,B,C,X1,Y1:real;var X2,Y2:real);
var m:real;
begin m:=A*X1+B*Y1+C;X2:=X1-A*m;Y2:=Y1-B*m;end;
{-----------------------------------------------------------------}
procedure symetrieAxialePV(XPD,YPD,XV,YV,X1,Y1:real;var X2,Y2:real);
var A,B,C:real;
begin equaDroitePV(XPD,YPD,XV,YV,A,B,C);symetrieAxialeEq(A,B,C,X1,Y1,X2,Y2);end;
{-----------------------------------------------------------------}
procedure projectionOrthogonalePV(XPD,YPD,XV,YV,X1,Y1:real;var X2,Y2:real);
var A,B,C:real;
begin equaDroitePV(XPD,YPD,XV,YV,A,B,C);
projectionOrthogonaleEq(A,B,C,X1,Y1,X2,Y2);end;
{-----------------------------------------------------------------}
procedure interDroiteCercleEq(A,B,C,X0,Y0,R:real;sens:integer; {sens=1 ou -1}
                              var X,Y:real;var HS:boolean);
var m,t:real;
begin m:=A*X0+B*Y0+C;t:=R*R-m*m;HS:=t<0;
if HS and(t>-1E-6) then begin t:=0;HS:=false;end;
if HS then exit;t:=sens*sqrt(t);X:=X0-A*m-B*t;Y:=Y0-B*m+A*t;end;
{-----------------------------------------------------------------}
procedure interDroiteCerclePV(XPD,YPD,XV,YV,X0,Y0,R:real;sens:integer;
															var X,Y:real;var HS:boolean);
var A,B,C:real;
begin equaDroitePV(XPD,YPD,XV,YV,A,B,C);
interDroiteCercleEq(A,B,C,X0,Y0,R,sens,X,Y,HS);end;
{-----------------------------------------------------------------}
procedure operationBinaire(codOp:byte;x1,x2:real;var y:real;var HS:boolean);
var re:real;etat:TEtatCalcul;
begin etat:=DebutCalcul;try try case codOp of
	op_som:y:=x1+x2; op_diff:y:=x1-x2; op_mul:y:=x1*x2; op_div:y:=x1/x2;
	op_puissE:CalculePuissanceEntiere(x1,round(x2),y,HS);
	op_min:if x1<x2 then y:=x1 else y:=x2;
	op_max:if x1>x2 then y:=x1 else y:=x2;
	op_puiss:if (abs(x2)<3000)and(abs(x2-round(x2))<1E-9) then
			CalculePuissanceEntiere(x1,round(x2),y,HS) else
	  if (x1=0)and(x2>0)then y:=0 else y:=exp(x2*ln(x1));
	op_Anp:calculeArrangement(x1,x2,y,HS);
	op_Cnp:calculeCombinaison(x1,x2,y,HS);
	op_nonEgal:y:=ord(x1<>x2);
	op_egal:y:=ord(x1=x2);
	op_inf:y:=ord(x1<x2);
	op_sup:y:=ord(x1>x2);
	op_infEgal:y:=ord(x1<=x2);
	op_supEgal:y:=ord(x1>=x2);
	op_et:y:=ord((x1=1)and(x2=1));
	op_ou:y:=ord((x1=1)or(x2=1));
	end;
except HS:=true;end;finally FinCalcul(etat);end;end;
{-----------------------------------------------------------------}
procedure operationUnaire(codOp:byte;x:real;var y:real;var HS:boolean);
var r1:real;etat:TEtatCalcul;
begin etat:=DebutCalcul;try try case codOp of
	op_cos:y:=cos(x);
	op_sin:y:=sin(x);
	op_tan:y:=tan(x);
	op_arcCos:y:=arcCos(x);
  op_arcSin:y:=arcSin(x);
	op_arcTan:y:=arcTan(x);
  op_cosh:y:=cosh(x);
	op_sinh:y:=sinh(x);
	op_tanh:y:=tanh(x);
	op_arcCosh:y:=arcCosh(x);
  op_arcSinh:y:=arcSinh(x);
	op_arcTanh:y:=arcTanh(x);
	op_Exp:y:=exp(x);
  op_ln:y:=ln(x);
	op_rac:y:=sqrt(x);
	op_int:begin r1:=int(x);if (x>0)or(x=r1) then y:=r1 else y:=r1-1;
		if x-y>1-1E-9 then y:=y+1;end;
	op_abs:y:=abs(x);
	op_carre:y:=sqr(x);
	op_opp:y:=-x;
	op_cube:y:=x*sqr(x);
	op_fact:calculeFactorielle(x,y,HS);
	op_inv:y:=1/x;
	op_non:y:=1-x;
  op_partieReelleR:y:=x;{partie réelle d'un réel}
  op_partieImaginaireR:y:=0;{partie imaginaire d'un réel}
	end;
except HS:=true;end;finally FinCalcul(etat);end;end;
{-----------------------------------------------------------------}
function angleExcessif(XL,YL:real;var Xdir,Ydir,XLPrec,YLPrec:real):boolean;
var XdirPrec,YdirPrec,norm:real;
begin XdirPrec:=Xdir;YdirPrec:=Ydir;Xdir:=XL-XLPrec;Ydir:=YL-YLPrec;
XLPrec:=XL;YLPrec:=YL;norm:=hypot(Xdir,Ydir);
if norm<1E-10 then begin Xdir:=0;Ydir:=0;angleExcessif:=false;exit;end;
Xdir:=Xdir/norm;Ydir:=Ydir/norm;
if norm<1 then begin angleExcessif:=false;exit;end;
if (XdirPrec=0)and(YdirPrec=0) then begin angleExcessif:=false;exit;end;
angleExcessif:=Xdir*XdirPrec+Ydir*YdirPrec<0.3;end;
{-----------------------------------------------------------------}
function egaleVecteurLongueur(X,Y,R:real):boolean;
begin egaleVecteurLongueur:=abs(hypot(X,Y)/R-1)<1E-6;end;
{-----------------------------------------------------------------}
procedure chercheGraduationsPourAxe(xMin,xMax:real;var nb:byte;var re:R1Tab);
var x,largeur,decalage:real;ordre,intMin,intMax,mulMin,mulMax:integer;

  function chercheMultiplesDe(n:integer):boolean;
  var i,j:integer;
  begin mulMin:=intMin-(intMin mod n);
	if mulMin<intMin then inc(mulMin,n);
  {mulMin et mulMax sont les plus petits et plus grands multiples de n
	 possibles dans la tranche intMin,intMax}
	mulMax:=intMax-(intMax mod n);
	nb:=0;
	if mulMin<mulMax then nb:=(mulMax-mulMin) div n +1;
	chercheMultiplesDe:=nb>4;
	if nb<5 then begin nb:=0;exit;end;{il faut au moins 5 nombres}
	for i:=1 to nb do begin x:=(mulMin+n*(i-1)+decalage);
		if ordre>0 then for j:=1 to ordre do x:=x*10
		else if ordre<0 then for j:=1 to -ordre do x:=x/10;
		re[i]:=x;end;
	end;
begin nb:=0;largeur:=xMax-xMin;ordre:=0;
if (xMin<=-1E8)or(xMax>=1E9) then exit; {trop de chiffres}
xMin:=xMin+largeur*0.05;xMax:=xMax-largeur*0.05;
largeur:=largeur*0.95;{car ne pas écrire trop sur les bords}
while largeur>=50 do begin inc(ordre);largeur:=largeur/10;
	xMax:=xMax/10;xMin:=xMin/10;end;
while largeur<5 do begin dec(ordre);largeur:=largeur*10;
	xMax:=xMax*10;xMin:=xMin*10;end;
x:=int(xMin);if xMin<=x then xMin:=x else xMin:=x+1;
x:=int(xMax);if xMax>=x then xMax:=x else xMax:=x-1;
if (xMin<=-1E8)or(xMax>=1E9) then exit; {trop de chiffres}
decalage:=int(xMin/20);
if decalage>xMin/20 then decalage:=decalage-1;decalage:=decalage*20;
{decalage est le plus grand multiple de 20 inférieur à xMin
 il est retiré, puis sera rajouté ultèrieurement}
 xMin:=xMin-decalage;xMax:=xMax-decalage;
intMin:=round(xMin);{entier entre 10 et 19}
if intMin<xMin then inc(intMin);
intMax:=round(xMax);{entier entre 11 et 38}
if intMax>xMax then dec(intMax);
if not chercheMultiplesDe(10) then if not chercheMultiplesDe(5)
  then if not chercheMultiplesDe(4)
			then if not chercheMultiplesDe(2) then chercheMultiplesDe(1);
end;
{-----------------------------------------------------------------}
function interLigneRectangleReel(Xmin,Xmax,Ymin,Ymax:real;
	var X1,Y1,X2,Y2:real):boolean;
{renvoie false si l'intersection est vide}
var Pt1inRect,Pt2inRect,PtsEchanges:boolean;
		XV,YV,XX,YY:real;Ntrouve:byte;
		XP,YP:array[1..2] of real;
	procedure echange; var X,Y:real;
	begin X:=X1;Y:=Y1;X1:=X2;Y1:=Y2;X2:=X;Y2:=Y;ptsEchanges:=not PtsEchanges;end;
	function XYinRect(X,Y:real):boolean;
	begin XYinRect:=(X>=Xmin)and(X<=Xmax)and(Y>=Ymin)and(Y<=Ymax);end;
	function anglePositif(XS,YS:real):boolean;
	{il s'agit de l'angle (P1P2,P1S) S étant un sommet du rectangle}
	begin anglePositif:=XV*(YS-Y1)>(XS-X1)*YV;end;
	function absInter(ordonnee:real):real;
	begin absInter:=X1+XV/YV*(ordonnee-Y1);end;
	function ordInter(abscisse:real):real;
	begin ordInter:=Y1+YV/XV*(abscisse-X1);end;
	procedure enregistre;
	begin X1:=XP[1];Y1:=YP[1];X2:=XP[2];Y2:=YP[2];end;
begin interLigneRectangleReel:=true;PtsEchanges:=false;
Pt1inRect:=XYinRect(X1,Y1);
if (X1=X2)and(Y1=Y2) then begin {point}
	if not Pt1inRect then interLigneRectangleReel:=false;exit;end;
{points distincts à partir d'ici}
Pt2inRect:=XYinRect(X2,Y2);
if Pt1inRect and Pt2inRect then exit;{les 2 points sont dedans}
{au moins un point dehors à partir d'ici}
if X1=X2 then begin{verticale}
	if (X1<Xmin)or(X1>Xmax)then begin interLigneRectangleReel:=false;
		exit;end;
	if Y1<Ymin then Y1:=Ymin else if Y1>Ymax then Y1:=Ymax;
	if Y2<Ymin then Y2:=Ymin else if Y2>Ymax then Y2:=Ymax;
	if Y1=Y2 then interLigneRectangleReel:=false;
	exit;end;
if Y1=Y2 then begin{horizontale}
	if (Y1<Ymin)or(Y1>Ymax)then begin interLigneRectangleReel:=false;exit;end;
	if X1<Xmin then X1:=Xmin else if X1>Xmax then X1:=Xmax;
	if X2<Xmin then X2:=Xmin else if X2>Xmax then X2:=Xmax;
	if X1=X2 then interLigneRectangleReel:=false;
	exit;end;
{ligne oblique à partir d'ici}
if Pt1inRect or Pt2inRect then begin
	{le point 1 est dedans et le point 2 dehors après échange éventuel}
	if Pt2inRect then echange;
	XV:=X2-X1;YV:=Y2-Y1;
	if X2<Xmin then begin{Pt2 à gauche}
		if X1=Xmin then begin interLignerectangleReel:=false;exit;end;
		YY:=ordInter(Xmin);
		if YY<Ymin then begin X2:=absInter(Ymin);Y2:=Ymin;end
		else if YY>Ymax then begin X2:=absInter(Ymax);Y2:=Ymax;end
		else begin Y2:=YY;X2:=Xmin;end;
		end
	else if X2>Xmax then begin{pt2 à droite}
		if X1=Xmax then begin interLignerectangleReel:=false;exit;end;
		YY:=ordInter(Xmax);
		if YY<Ymin then begin X2:=absInter(Ymin);Y2:=Ymin;end
		else if YY>Ymax then begin X2:=absInter(Ymax);Y2:=Ymax;end
		else begin Y2:=YY;X2:=Xmax;end;
		end
	else if Y2>Ymax then begin{pt2 au-dessus}
		X2:=absInter(Ymax);Y2:=Ymax;end
	else begin {pt2 au-dessus}
		X2:=absInter(Ymin);Y2:=Ymin;end;
	if PtsEchanges then echange;
	exit;end;{fin du cas 1 point dedans et 1 dehors}
{à partir d'ici les 2 points sont dehors}
if ((Y1<Ymin)and(Y2<Ymin))or((Y1>Ymax)and(Y2>Ymax))
	or((X1<Xmin)and(X2<Xmin))or((X1>Xmax)and(X2>Xmax)) then begin
	interLigneRectangleReel:=false;exit;end;
Ntrouve:=0;
XV:=X2-X1;YV:=Y2-Y1;
XX:=absInter(Ymin);
if (XX>=Xmin)and(XX<=Xmax) then begin inc(Ntrouve);XP[1]:=XX;YP[1]:=Ymin;end;
XX:=absInter(Ymax);
if (XX>=Xmin)and(XX<=Xmax)then begin inc(Ntrouve);
	XP[Ntrouve]:=XX;YP[Ntrouve]:=Ymax;
	if Ntrouve=2 then begin enregistre;exit;end;end;
YY:=ordInter(Xmin);
if (YY>Ymin)and(YY<Ymax)then begin inc(Ntrouve);
	XP[Ntrouve]:=Xmin;YP[Ntrouve]:=YY;
	if Ntrouve=2 then begin enregistre;exit;end;end;
if Ntrouve=0 then begin interLigneRectangleReel:=false;exit;end;
YY:=ordInter(Xmax);
if (YY>Ymin)and(YY<Ymax)then begin inc(Ntrouve);
	XP[Ntrouve]:=Xmax;YP[Ntrouve]:=YY;
	if Ntrouve=2 then begin enregistre;exit;end;end;
interLigneRectangleReel:=false;
end;
{-----------------------------------------------------------------}
function interLigneRectangle1pt(X1,Y1,X2,Y2:integer;var X,Y:integer;var rect:Trect):boolean;
{cette fonction suppose le premier point dedans ou dessus et le second dehors
elle ne crée pas de point si la ligne est tangente au rectangle.
Elle renvoie craie si elle a créé un point}
var XV,YV:integer;
	procedure sectionHaut; begin Y:=rect.top;X:=round(X1+XV/YV*(Y-Y1));end;
	procedure sectionBas; begin Y:=rect.bottom;X:=round(X1+XV/YV*(Y-Y1));end;
	procedure sectionGauche;begin X:=rect.left;Y:=round(Y1+YV/XV*(X-X1));end;
	procedure sectionDroite; begin X:=rect.right;Y:=round(Y1+YV/XV*(X-X1));end;
	function passeAgaucheDe(XC,YC:real):boolean;
	begin passeAgaucheDe:=(XC-X1)*YV-(YC-Y1)*XV<0;end;{le repère est indirect}
begin with rect do begin
interLigneRectangle1pt:=false;
if ((X1=left)and(X2<=left))or((X1=right)and(X2>=right))or((Y1=top)and(Y2<=top))
	or((Y1=bottom)and(Y2>=bottom))  then exit;{pas de point rajouté}
XV:=X2-X1;YV:=Y2-Y1;
if Y2<top then begin
	if X2<left then begin
		if passeAgaucheDe(left,top) then sectionGauche else sectionHaut;
	end else if X2>right then begin
		if passeAgaucheDe(right,top) then sectionHaut else sectionDroite;
	end else sectionHaut;
end else if Y2>bottom then begin
	if X2<left then begin
		if passeAgaucheDe(left,bottom) then sectionBas else sectionGauche;
	end else if X2>right then begin
		if passeAgaucheDe(right,bottom) then sectionDroite else sectionBas;
	end else sectionBas;
end else if X2<left then sectionGauche else sectionDroite;
interLigneRectangle1pt:=true;end;end;
{-----------------------------------------------------------------}
function interLigneRectangle2pt(X1,Y1,X2,Y2:integer;var X3,Y3,X4,Y4:integer;var rect:Trect):boolean;
{les deux points sont réputés dehors}
var XV,YV:real;
	procedure sectionHaut(var X,Y:integer);
	begin Y:=rect.top;X:=round(X1+XV/YV*(Y-Y1));end;
	procedure sectionBas(var X,Y:integer);
	begin Y:=rect.bottom;X:=round(X1+XV/YV*(Y-Y1));end;
	procedure sectionGauche(var X,Y:integer);
	begin X:=rect.left;Y:=round(Y1+YV/XV*(X-X1));end;
	procedure sectionDroite(var X,Y:integer);
	begin X:=rect.right;Y:=round(Y1+YV/XV*(X-X1));end;
	function passeAgaucheDe(XC,YC:real):boolean;{le repère est indirect}
	begin passeAgaucheDe:=(XC-X1)*YV-(YC-Y1)*XV<=0;end;
	function passeADroiteDe(XC,YC:real):boolean;
	begin passeADroiteDe:=(XC-X1)*YV-(YC-Y1)*XV>=0;end;
begin with rect do begin XV:=X2/1-X1;YV:=Y2/1-Y1;interLigneRectangle2pt:=false;
if ((X1<=left)and(X2<=left))or((X1>=right)and(X2>=right))or
	((Y1<=top)and(Y2<=top))or((Y1>=bottom)and(Y2>=bottom)) then exit;
if Y2=Y1 then begin {horizontal}interLigneRectangle2pt:=true;Y3:=Y1;Y4:=Y1;
	if XV>0 then begin X3:=left;X4:=right;end else begin X3:=right;X4:=left;end;
end else if X2=X1 then begin {vertical}interLigneRectangle2pt:=true;X3:=X1;X4:=X1;
	if YV>0 then begin Y3:=top;Y4:=bottom;end else begin Y3:=bottom;Y4:=top;end;
end else if (XV>0)and(YV<0) then begin{montant vers la droite}
	if passeAgaucheDe(left,top)or passeAdroiteDe(right,bottom) then exit;
	if passeAgaucheDe(left,bottom) then sectionGauche(X3,Y3) else sectionBas(X3,Y3);
	if passeAgaucheDe(right,top) then sectionHaut(X4,Y4) else sectionDroite(X4,Y4);
end else if (XV<0)and(YV<0) then begin{montant vers la gauche}
	if passeAgaucheDe(left,bottom)or passeAdroiteDe(right,top) then exit;
	if passeAgaucheDe(right,bottom) then sectionBas(X3,Y3) else sectionDroite(X3,Y3);
	if passeAgaucheDe(left,top) then sectionGauche(X4,Y4) else sectionHaut(X4,Y4);
end else if (XV<0)and(YV>0) then begin{descendant vers la gauche}
	if passeAgaucheDe(right,bottom)or passeAdroiteDe(left,top) then exit;
	if passeAgaucheDe(right,top) then sectionDroite(X3,Y3) else sectionHaut(X3,Y3);
	if passeAgaucheDe(left,bottom) then sectionBas(X4,Y4) else sectionGauche(X4,Y4);
end else begin {descendant vers la droite}
	if passeAgaucheDe(right,top)or passeAdroiteDe(left,bottom) then exit;
	if passeAgaucheDe(left,top) then sectionHaut(X3,Y3) else sectionGauche(X3,Y3);
	if passeAgaucheDe(right,bottom) then sectionDroite(X4,Y4) else sectionBas(X4,Y4);
end;
interLigneRectangle2pt:=true;end;end;
{-----------------------------------------------------------------}
function interLigneRectangle(var X1,Y1,X2,Y2:integer;var rect:Trect):integer;
{renvoie 0 si l'intersection est vide
1 si les 2 points sont dedans
2 dans les autres cas, sera diversifié en cas de besoin}
var Pt1inRect,Pt2inRect:boolean;
	function XYinRect(X,Y:integer):boolean;
	begin with rect do XYinRect:=(X>=left)and(X<=right)and(Y>=Top)and(Y<=bottom);end;
begin with rect do begin interLigneRectangle:=1;
Pt1inRect:=XYinRect(X1,Y1);
if (X1=X2)and(Y1=Y2) then begin {point}
	if not Pt1inRect then interLigneRectangle:=0;exit;end;
{points distincts à partir d'ici}
Pt2inRect:=XYinRect(X2,Y2);
if Pt1inRect and Pt2inRect then exit;{les 2 points sont dedans}
{au moins un point dehors à partir d'ici}
interligneRectangle:=0;
if Pt1inRect then begin if interLigneRectangle1pt(X1,Y1,X2,Y2,X2,Y2,rect) then
	interligneRectangle:=2;exit;
end else if Pt2inRect then begin if interLigneRectangle1pt(X2,Y2,X1,Y1,X1,Y1,rect) then
	interligneRectangle:=2;exit;
end else begin if interLigneRectangle2pt(X1,Y1,X2,Y2,X1,Y1,X2,Y2,rect) then
	interligneRectangle:=2;exit;end;
end;end;
{-----------------------------------------------------------------}
{outils pour le calcul de la zone à hachurer interPolygoneRectangle}
function angleVec(X1,Y1,X2,Y2:real):real;
begin result:=arcTan2(X1*Y2-X2*Y1,X1*X2+Y1*Y2);end;
{-----------------------------------------------------------------}
const dans=0{point dans le rectangle};sur_g=1{point sur le bord gauche};
	sur_gb=2{point dans le coin en bas à gauche};sur_b=3{point sur le bord bas};
  sur_db=4{point dans le coin en bas à droite};sur_d=5{point sur le bord droit};
  sur_dh=6{point dans le coin en haut à droite};sur_h=7{point sur le bord haut};
  sur_gh=8{point dans le coin en haut à gauche};hors=9{point hors du rectangle};
type Tsommet=object
		XS,YS:integer;
		code:byte;
		procedure codeSommet(var rect:Trect);
		function dedansOuDessus:boolean;
	end;
	{----------}
procedure Tsommet.codeSommet;
begin with rect do begin
if (XS<left)or(XS>right)or(YS<top)or(YS>bottom) then begin code:=hors;exit;end;
if XS=left then begin
	if YS=top then code:=sur_gh else if YS=bottom then code:=sur_gb else code:=sur_g;
end else if XS=right then begin
	if YS=top then code:=sur_dh else if YS=bottom then code:=sur_db else code:=sur_d;
end else if YS=top then code:=sur_h else if YS=bottom then code:=sur_b else code:=dans;
end;end;
	{------------}
function Tsommet.dedansOuDessus:boolean;
begin dedansOuDessus:=code<9;end;
{-----------------------------------------------------------------}
function interPolygoneRectangle(Nbpt:byte;var Ptdonnes:array40Pt;
	var PtRenvoyes:array80Pt;var nbPtRenvoyes:byte;var rect:Trect):integer;
{renvoie 0 si l'intersection est vide
1 si le polygone est inclus
2 dans les autres cas}
type
	PvarLoc=^Tvarloc;
	TvarLoc=record
		s:array[1..150] of Tsommet;
		num,NbS:byte;
		tousDeDansOuDessus:boolean;
		sectionAjoutee:boolean;
		Rg:HRgn;
		onEstSorti,rectangleTraverse:boolean;
		codeEntree,codeSortie:byte;
		X3,Y3,X4,Y4:integer;
		XC,YC,XV,YV:integer;
		angle:real;
	end;
var varLoc:Pvarloc;i,j:byte;

	procedure insereSommetEn(nu:byte;X,Y:integer);
	var i:byte;
	begin with varLoc^ do begin sectionAjoutee:=true;for i:=NbS downto nu do s[i+1]:=s[i];
	with s[nu] do begin XS:=X;YS:=Y;codeSommet(rect);end;inc(NbS);end;end;

	procedure enregistre(Xdonne,Ydonne:integer);
	begin if NbPtRenvoyes=80 then exit;inc(NbPtRenvoyes);
	with PtRenvoyes[NbPtRenvoyes] do begin X:=Xdonne;Y:=Ydonne;end;end;

	procedure enregistreN(n:byte);
	begin with varloc^.s[n] do enregistre(XS,YS);end;

	procedure enregistreC(code:byte);
	begin with rect do case code of
		8,16:enregistre(left,top); 2,10:enregistre(left,bottom); 4,12:enregistre(right,bottom);
		6,14:enregistre(right,top); end;end;

	procedure ajouteIntersections(n1,n2:byte);
	begin with varLoc^,rect do begin
	if s[n1].dedansOuDessus and s[n2].dedansOuDessus then begin
		X3:=(s[n1].XS+s[n2].XS) div 2;Y3:=(s[n1].YS+s[n2].YS) div 2;
		if (X3>left)and(X3<right)and(Y3>top)and(Y3<bottom) then rectangleTraverse:=true;
		exit;end;
	if s[n1].dedansOuDessus then begin
		if interLigneRectangle1pt(s[n1].XS,s[n1].YS,s[n2].XS,s[n2].YS,X3,Y3,rect)
			then insereSommetEn(n2,X3,Y3);
	end else if s[n2].dedansOuDessus then begin
		if interLigneRectangle1pt(s[n2].XS,s[n2].YS,s[n1].XS,s[n1].YS,X3,Y3,rect)
			then insereSommetEn(n2,X3,Y3);
	end else if interLigneRectangle2pt(s[n1].XS,s[n1].YS,s[n2].XS,s[n2].YS,X3,Y3,X4,Y4,rect)
			then begin insereSommetEn(n2,X4,Y4);insereSommetEn(n2,X3,Y3);end;
	end;end;

	procedure ajouteAngle(n:byte);
	begin with varLoc^ do begin angle:=angle-{repère indirect}
		angleVec(XV,YV,s[n].XS-XC,s[n].YS-YC);XV:=s[n].XS-XC;YV:=s[n].YS-YC;end;end;

begin new(varLoc);with varLoc^,rect do begin NbPtRenvoyes:=0;interPolygoneRectangle:=0;
{première étape: on recense les sommets et on code leur position}
NbS:=NbPt;
for i:=1 to NbS do with s[i],PtDonnes[i] do begin XS:=X;YS:=Y;codeSommet(rect);end;
tousDeDansOuDessus:=true;
for i:=1 to NbS do if not s[i].dedansOuDessus then begin tousDedansOuDessus:=false;break;end;
if tousDedansOuDessus then begin interPolygoneRectangle:=1;dispose(varLoc);exit;end;
{deuxième étape: on ajoute toutes les intersections intermédiaires}
inc(NbS);s[NbS]:=s[1];{ce dernier sommet pour simplifier les boucles sera retiré plus tard}
rectangleTraverse:=false;
sectionAjoutee:=false;for i:=NbS-1 downto 1 do ajouteIntersections(i,i+1);
if not sectionAjoutee and not rectangleTraverse then begin {intersection vide ou rectangle entier}
	Rg:=CreatePolygonRgn(PtDonnes,NbPt,alternate);
	with rect do if PtinRegion(Rg,(left+right)div 2,(top+bottom)div 2) then begin
		interPolygoneRectangle:=2;{rectangle entier}
		enregistre(left,top);enregistre(left,bottom);enregistre(right,bottom);enregistre(right,top);
	end else interPolygoneRectangle:=0;{intersection vide}
	deleteObject(Rg);dispose(varLoc);exit;end;
dec(NbS);{abandon de s[1] en double avant la permutation éventuelle}
{troisième étape: on permute circulairement les sommets pour démarrer et finir dedans ou dessus}
num:=1;while not s[num].dedansOuDessus do inc(num);
if num>1 then begin for i:=1 to num-1 do s[NbS+i]:=s[i];
	for i:=1 to NbS do s[i]:=s[i+num-1];end;
{quatrième étape: on supprime les sommets externes et on rajoute les sommets du rectangle
selon le sens de rotation}
inc(NbS);s[NbS]:=s[1];{ce dernier sommet pour simplifier les boucles ne sera pas enregistré}
onEstSorti:=false;XC:=(left+right)div 2;YC:=(top+bottom)div 2;
for i:=1 to NbS do begin
	if not onEstSorti and s[i].dedansOuDessus then begin if i<NbS then enregistreN(i);continue;end;
	if not onEstSorti and not s[i].dedansOuDessus then begin onEstSorti:=true;
		codeSortie:=s[i-1].code;
		XV:=s[i-1].XS-XC;YV:=s[i-1].YS-YC;angle:=0;ajouteAngle(i);continue;end;
	if onEstSorti and not s[i].dedansOuDessus then begin ajouteAngle(i);continue;end;
	onEstSorti:=false;ajouteAngle(i);codeEntree:=s[i].code;
	if (codeSortie=codeEntree)and(abs(angle)<pi) then begin if i<NbS then enregistreN(i);continue;end;
	if angle>0 then begin{on a tourné dans le sens trigonométrique}
		if codeEntree<=codeSortie then inc(codeEntree,8);
		for j:=codeSortie+1 to codeEntree-1 do enregistreC(j);
	end else begin {on a tourné dans l'autre sens}
		if codeEntree>=codeSortie then inc(codeSortie,8);
		for j:=codeSortie+1 downto codeEntree-1 do enregistreC(j);
	end;
	if i<NbS then enregistreN(i);
	end;
interPolygoneRectangle:=2;
end;dispose(varLoc);end;
{-----------------------------------------------------------------}
procedure interCercleRectangle(cercleDecoupe:PcercleDecoupe);
var i,j:byte;
	procedure echangeSiInverse(XV,YV:real;var X1,Y1,X2,Y2:integer);
	var sto:integer;
	begin if XV*(X2-X1)+YV*(Y2-Y1)<0 then begin
		sto:=X1;X1:=X2;X2:=sto;sto:=Y1;Y1:=Y2;Y2:=sto;end;end;

	procedure corrigePolygone;
	var i:byte;
	begin with cercleDecoupe^,rect do if casAremplir then
	for i:=1 to NbSom do with sommet[i] do begin
	if X=left then X:=left+1 else if X=right then X:=right-1;
	if Y=top then Y:=top+1 else if Y=bottom then Y:=bottom-1;end;end;

	procedure enregistreSommet(XX,YY:integer);{pour disque}
	begin with cercleDecoupe^,rect do begin inc(NbSom);
	sommet[NbSom].X:=XX;sommet[NbSom].Y:=YY;end;end;
	procedure enregistreTL;
	begin with cercleDecoupe^,rect do enregistreSommet(left,top);end;
	procedure enregistreLB;
	begin with cercleDecoupe^,rect do enregistreSommet(left,bottom);end;
	procedure enregistreBR;
	begin with cercleDecoupe^,rect do enregistreSommet(right,bottom);end;
	procedure enregistreRT;
	begin with cercleDecoupe^,rect do enregistreSommet(right,top);end;

	procedure AbscisseInterCercle(ordonnee:integer);
	begin with cercleDecoupe^,rect do begin
	demiCorde:=sqrt(R2-sqr(1.5+ordonnee-Y0-1.5));
	pos1:=round(X0+demiCorde);pos2:=round(X0-demiCorde);
	end;end;

	procedure OrdonneeInterCercle(abscisse:integer);
	begin with cercleDecoupe^,rect do begin
	demiCorde:=sqrt(R2-sqr(1.5+abscisse-X0-1.5));
	pos1:=round(Y0+demiCorde);pos2:=round(Y0-demiCorde);
	end;end;

	function angle(X,Y:real):real;{X,Y sont les coordonnées du point,
		angle donne l'angle sur [0,360] par rapport au début de l'arc}
	begin with cercleDecoupe^do begin X:=X-X0;Y:=Y-Y0;unitarise(X,Y);
	angle:=anglePourArc(XVdeb*X+YVdeb*Y,YVdeb*X-XVdeb*Y);end;end;
	{moins sinus car le repère est indirect}

	function PtinCercle(X,Y:real):boolean;
	begin with cercleDecoupe^ do PtinCercle:=hypot(X-X0,Y-Y0)<=rayon;end;
	function PtInSecteur(X,Y:integer):boolean;
	begin with cercleDecoupe^do PtInSecteur:=angle(X,Y)<=FinArc;end;
	function PtInPie(X,Y:integer):boolean;
	begin  with cercleDecoupe^do PtInPie:=
	(bord1Atracer and(X=X1B)and(Y=Y1B))
	or(bord1Atracer and(X=X2B)and(Y=Y2B))
	or(bord2Atracer and(X=X3B)and(Y=Y3B))
	or(bord2Atracer and(X=X4B)and(Y=Y4B))
	or(PtinSecteur(X,Y));end;

	procedure insereAvant(Xa,Ya,Xn,Yn:integer);
	{ajoute le sommet(Xn,Yn) juste avant le sommet (Xa,Ya)}
	var i,nu:byte;
	begin with cercleDecoupe^ do begin nu:=0;
	repeat inc(nu) until (nu>NbSom)or((sommet[nu].X=Xa)and(sommet[nu].Y=Ya));
	if (nu<=NbSom)and((Xn<>Xa)or(Yn<>Ya)) then begin inc(NbSom);
		for i:=NbSom downto nu+1 do sommet[i]:=sommet[i-1];
		sommet[nu].X:=Xn;sommet[nu].Y:=Yn;end;end;end;

	procedure insereApres(Xa,Ya,Xn,Yn:integer);
	{ajoute le sommet(Xn,Yn) juste apres le sommet (Xa,Ya)}
	var i,nu:byte;
	begin with cercleDecoupe^ do begin nu:=0;
	repeat inc(nu) until (nu>NbSom)or((sommet[nu].X=Xa)and(sommet[nu].Y=Ya));
	if (nu<=NbSom)and((Xn<>Xa)or(Yn<>Ya)) then begin inc(NbSom);
		for i:=NbSom downto nu+2 do sommet[i]:=sommet[i-1];
		sommet[nu+1].X:=Xn;sommet[nu+1].Y:=Yn;end;end;end;

	procedure insereDebutAsaPlace;
	{ajoute le sommet d'intersection du rayon initial avec le bord du rectangle
	 et du polygone, de façon que celui-ci reste convexe}
	var nu:byte;trouve:boolean;
	begin with cercleDecoupe^,rect do begin nu:=0;
	{if (X2B=Xdeb)and(Y2B=Ydeb) then exit;}
	repeat inc(nu);if nu>NbSom then exit;
	with sommet[nu] do begin
		if (X=X2B)and(Y=Y2B) then exit;
		trouve:=((Y=top)and(Y2B=top)and(X<X2B))or((X=left)and(X2B=left)and(Y>Y2B))
			or((Y=bottom)and(Y2B=bottom)and(X>X2B))
			or((X=right)and(X2B=right)and(Y<Y2B));
		if trouve then begin insereAvant(X,Y,X2B,Y2B);exit;end;
	end;
	until nu=nuSom;
	end;end;

	procedure insereFinAsaPlace;
	{ajoute le sommet d'intersection du rayon final avec le bord du rectangle
	 et du polygone, de façon que celui-ci reste convexe}
	var nu:byte;trouve:boolean;
	begin with cercleDecoupe^,rect do begin nu:=0;
	{if (X4B=Xfin)and(Y4B=Yfin) then exit;}
	repeat inc(nu);if nu>NbSom then exit;
	with sommet[nu] do begin
		if (X=X4B)and(Y=Y4B) then exit;
		trouve:=((Y=top)and(Y4B=top)and(X>X4B))or((X=left)and(X4B=left)and(Y<Y4B))
			or((Y=bottom)and(Y4B=bottom)and(X<X4B))
			or((X=right)and(X4B=right)and(Y>Y4B));
		if trouve then begin insereApres(X,Y,X4B,Y4B);exit;end;
	end;
	until nu=nuSom;
	end;end;

	procedure traiteTop;
	begin with cercleDecoupe^,rect do begin
	if (RTin and TLin)or(YT>top)or(not TLin and (left>X0))
		or(not RTin and (right<X0))then exit;
	abscisseInterCercle(top);
	if not RTin then begin{sortie}
		if NbArc=0 then begin inc(NbArc);entreeManquante:=true;end;
		X2arc[NbArc]:=pos1;Y2arc[NbArc]:=top;
		if casAremplir then begin enregistreSommet(pos1,top);
			if TLin then begin enregistreTL;
				if LBin  then begin enregistreLB;
					if BRin then enregistreBR;end;end;end;
		end;
	if not TLin then begin {entree}inc(NbArc);
		X1arc[NbArc]:=pos2;Y1arc[NbArc]:=top;
		if casAremplir then enregistreSommet(pos2,top);end;
	end;end;

	procedure traiteLeft;
	begin with cercleDecoupe^,rect do begin
	if (LBin and TLin)or(XL>left)or(not TLin and (top>Y0))
		or(not LBin and (bottom<Y0))then exit;
	ordonneeInterCercle(left);
	if not TLin then begin {sortie}
		if NbArc=0 then begin inc(NbArc);entreeManquante:=true;end;
		X2arc[NbArc]:=left;Y2arc[NbArc]:=pos2;
		if casAremplir then begin enregistreSommet(left,pos2);
			if LBin then begin enregistreLB;
				if BRin  then begin enregistreBR;
					if RTin then enregistreRT;end;end;end;
		end;
	if not LBin then begin {entree}inc(NbArc);
		if casAremplir then enregistreSommet(left,pos1);
		X1arc[NbArc]:=left;Y1arc[NbArc]:=pos1;end;
	end;end;

	procedure traiteBottom;
	begin with cercleDecoupe^,rect do begin
	if (BRin and LBin)or(YB<bottom)or(not LBin and (left>X0))
		or(not BRin and (right<X0))then exit;
	abscisseInterCercle(bottom);
	if not LBin then begin{sortie}
		if NbArc=0 then begin inc(NbArc);entreeManquante:=true;end;
		X2arc[NbArc]:=pos2;Y2arc[NbArc]:=bottom;
		if casAremplir then begin enregistreSommet(pos2,bottom);
			if BRin then begin enregistreBR;
				if RTin  then begin enregistreRT;
					if TLin then enregistreTL;end;end;end;
		end;
	if not BRin then begin {entree}	inc(NbArc);
		if casAremplir then enregistreSommet(pos1,bottom);
		X1arc[NbArc]:=pos1;Y1arc[NbArc]:=bottom;end;
	end;end;

	procedure traiteRight;
	begin with cercleDecoupe^,rect do begin
	if (BRin and RTin)or(XR<right)or(not RTin and (top>Y0))
		or(not BRin and (bottom<Y0))then exit;
	ordonneeInterCercle(right);
	if not BRin then begin {sortie}
		if NbArc=0 then begin inc(NbArc);entreeManquante:=true;end;
		X2arc[NbArc]:=right;Y2arc[NbArc]:=pos1;
		if casAremplir then begin enregistreSommet(right,pos1);
			if RTin then begin enregistreRT;
				if TLin  then begin enregistreTL;
					if LBin then enregistreLB;end;end;end;
		end;
	if not RTin then begin {entree}inc(NbArc);
		if casAremplir then enregistreSommet(right,pos2);
		X1arc[NbArc]:=right;Y1arc[NbArc]:=pos2;end;
	end;end;

begin with cercleDecoupe^,rect do begin
cadreInclus:=false;entier:=false;
horsCadre:=(XR<=left)or(XL>=right)or(YB<=top)or(YT>=bottom);
if horsCadre then exit;
entier:=(XL>=left)and(XR<=right)and(YT>=top)and(YB<=bottom);
if entier then exit;
R2:=sqr(1.5+XR-XL)/4;X0:=(XL+XR)/2;Y0:=(YT+YB)/2;rayon:=sqrt(R2);
RTin:=PtinCercle(right,top);TLin:=PtinCercle(left,top);
LBin:=PtinCercle(left,bottom);BRin:=PtinCercle(right,bottom);
cadreInclus:=RTin and TLin and LBin and BRin;
horsCadre:=cadreInclus and not casAremplir;
if horsCadre then exit;
NbArc:=0;entreeManquante:=false;NbSom:=0;
if cadreInclus and casAremplir then begin enregistreTL;enregistreLB;
	enregistreBR;enregistreRT;end
else begin traiteTop;traiteLeft;traiteBottom;traiteRight;
	if entreeManquante then begin X1arc[1]:=X1arc[NbArc];
		Y1arc[1]:=Y1arc[NbArc];dec(NbArc);end;
	end;
for i:=NbArc downto 1 do if
	(abs(X1arc[i]-X2arc[i])<2)and(abs(Y1arc[i]-Y2arc[i])<2) then begin
	dec(NbArc);for j:=i to NbArc do begin
		X1arc[j]:=X1arc[j+1];X2arc[j]:=X2arc[j+1];
		Y1arc[j]:=Y1arc[j+1];Y2arc[j]:=Y2arc[j+1];end;end;
if not casArc then begin corrigePolygone;exit;end;{cercle ou disque terminé}
XVdeb:=Xdeb-X0;YVdeb:=Ydeb-Y0;unitarise(XVdeb,YVdeb);
finArc:=angle(Xfin,Yfin);
centre.X:=round(X0);centre.Y:=round(Y0);centreIn:=PtInRect(rect,centre);
if NbSom=2 then begin sommet[3]:=sommet[1];sommet[1]:=sommet[2];
				sommet[2]:=sommet[3];end;{sinon ordre inverse de l'arc}
{il faut dédoubler un éventuel angle rentrant à cause du chord}
if casAremplir and(NbArc>0) then begin
	nuArc:=1;
	while nuArc<=NbArc do begin
		if (X1arc[nuArc]-X0)*(Y2arc[nuArc]-Y0)-(X2arc[nuArc]-X0)*(Y1arc[nuArc]-Y0)>0
		then begin {on dédouble l'arc}
			for i:=NbArc downto nuArc do begin X1arc[i+1]:=X1arc[i];
				Y1arc[i+1]:=Y1arc[i];X2arc[i+1]:=X2arc[i];Y2arc[i+1]:=Y2arc[i];end;
			inc(NbArc);
			X2arc[nuArc]:=round(2*X0-X1arc[nuArc]);
			Y2arc[nuArc]:=round(2*Y0-Y1arc[nuArc]);
			X1arc[nuArc+1]:=X2arc[nuArc];Y1arc[nuArc+1]:=Y2arc[nuArc];
			{pour le polygone}
			insereAvant(X2arc[nuArc+1],Y2arc[nuArc+1],X2arc[nuArc],Y2arc[nuArc]);
			break;{il ne peut y avoir 2 angles rentrants}
			end;
		inc(nuArc);
		end;
	end;
if NbArc>0 then begin {redécoupage des arcs}
	nuArc:=1;
	while nuArc<=NbArc do begin debBout:=angle(X1arc[nuArc],Y1arc[nuArc]);
		finBout:=angle(X2Arc[nuArc],Y2Arc[nuArc]);
		if debBout<finBout then begin
			if debBout>=finArc then begin {on élimine l'arc}
				for i:=nuArc to NbArc-1 do begin X1arc[i]:=X1arc[i+1];
					Y1arc[i]:=Y1arc[i+1];X2arc[i]:=X2arc[i+1];Y2arc[i]:=Y2arc[i+1];end;
				dec(NbArc);dec(nuArc);
			end else if finBout>finArc then begin {on enlève la fin}
				insereAvant(X2arc[nuArc],Y2arc[nuArc],Xfin,Yfin);
				X2arc[nuArc]:=Xfin;Y2arc[nuArc]:=Yfin;end;
		end else if finBout>finArc then begin {l'arc est dans le bout}
			if not casAremplir or centreIn then begin entier:=true;exit;end;
			insereAvant(X2Arc[nuArc],Y2Arc[nuArc],Xfin,Yfin);
			insereAvant(Xfin,Yfin,Xdeb,Ydeb);
			NbArc:=1;X1arc[1]:=Xdeb;Y1arc[1]:=Ydeb;X2arc[1]:=Xfin;Y2arc[1]:=Yfin;
			break;{on sort du while}
		end else if debBout>finArc then begin {on enlève le début}
			insereAvant(X2Arc[nuArc],Y2Arc[nuArc],Xdeb,Ydeb);
			X1arc[nuArc]:=Xdeb;Y1arc[nuArc]:=Ydeb;
		end else begin{on dédouble l'arc}
			insereAvant(X2Arc[nuArc],Y2Arc[nuArc],Xdeb,Ydeb);
			insereAvant(Xdeb,Ydeb,Xfin,Yfin);
			for i:=NbArc downto nuArc do begin X1arc[i+1]:=X1arc[i];
			 Y1arc[i+1]:=Y1arc[i];X2arc[i+1]:=X2arc[i];Y2arc[i+1]:=Y2arc[i];end;
			inc(NbArc);
			X2arc[nuArc]:=Xfin;Y2arc[nuArc]:=Yfin;
			inc(nuArc);X1arc[nuArc]:=Xdeb;Y1arc[nuArc]:=Ydeb;
		end;
		inc(nuArc);
	end;{of while}
end;{redécoupage des arcs}
horsCadre:=not casAremplir and(NbArc=0);if horsCadre then exit;
if not casAremplir then exit;
{redécoupage du polygone et éventuellement d'un arc rentrant}
X1B:=round(X0);Y1B:=round(Y0);X2B:=Xdeb;Y2B:=Ydeb;
X3B:=X1B;Y3B:=Y1B;X4B:=Xfin;Y4B:=Yfin;
bord1Atracer:=interligneRectangle(X1B,Y1B,X2B,Y2B,rect)<>0;
if bord1Atracer then echangeSiInverse(Xdeb-X0,Ydeb-Y0,X1B,Y1B,X2B,Y2B);
bord2Atracer:=interligneRectangle(X3B,Y3B,X4B,Y4B,rect)<>0;
if bord2Atracer then echangeSiInverse(Xfin-X0,Yfin-Y0,X3B,Y3B,X4B,Y4B);
if (NbArc=0)and not bord1Atracer and not bord2Atracer then begin
	horsCadre:=not PtInPie((left+right)div 2,(top+bottom)div 2);
	corrigePolygone;exit;end;
if bord1Atracer then begin insereDebutAsaPlace;
	insereAvant(X2B,Y2B,X1B,Y1B);end;
if bord2Atracer then begin insereFinAsaPlace;
	insereApres(X4B,Y4B,X3B,Y3B);end;
{reste à retirer les sommets externes}
for i:=NbSom downto 1 do if not PtInPie(sommet[i].X,sommet[i].Y) then
	begin dec(NbSom);for j:=i to NbSom do sommet[j]:=sommet[j+1];end;
for i:=NbArc downto 1 do if
	(abs(X1arc[i]-X2arc[i])<2)and(abs(Y1arc[i]-Y2arc[i])<2) then begin
	dec(NbArc);for j:=i to NbArc do begin
		X1arc[j]:=X1arc[j+1];X2arc[j]:=X2arc[j+1];
		Y1arc[j]:=Y1arc[j+1];Y2arc[j]:=Y2arc[j+1];end;end;
corrigePolygone;end;end;
{-----------------------------------------------------------------}
{************************************}
{méthodes de l'objet TensembleCalcule}
{************************************}
function TensembleCalcule.ensembleDesReels:boolean;
begin result:=(NbCoup=0)and(0 in ensPartiesIncluses);end;
{-----------------------------------------------------------------}
function TensembleCalcule.ensembleVide:boolean;
begin result:=(ensPartiesIncluses=[])and(NbCoup=0);end;
{-----------------------------------------------------------------}
function TensembleCalcule.numeroPartie(x:real):byte;
var nu:byte;
begin
if NbCoup=0 then {ensemble vide ou R} begin
	result:=0;exit;end;
if x<xCoup[1]-precision then begin {x inférieur à la première coupure}
  result:=0;exit;end;
if x>xCoup[NbCoup]+precision then begin {x supérieur à la dernière coupure}
	result:=2*NbCoup;exit;end;
if x<=xCoup[1]+precision then begin {x égal à la première coupure}
  result:=1;exit;end;
nu:=1;
while (nu<NbCoup)and(x>=xCoup[nu]-precision) do inc(nu);dec(nu);
if x<=xcoup[nu]+precision then result:=2*nu-1
	else result:=2*nu;
end;
{-----------------------------------------------------------------}
function TensembleCalcule.appartient(x:real):boolean;
begin result:=numeroPartie(x) in ensPartiesIncluses;end;
{-----------------------------------------------------------------}
function TensembleCalcule.appartientNumero(x:real;var numero:byte):boolean;
begin numero:=numeroPartie(x);result:=numero in ensPartiesIncluses;end;
{-----------------------------------------------------------------}
procedure TensembleCalcule.complementarise;
begin ensPartiesIncluses:=[0..2*NbCoup]-ensPartiesIncluses;end;
{-----------------------------------------------------------------}
procedure TensembleCalcule.retireCoupure(numero:byte);
var nu:byte;
begin for nu:=numero+1 to NbCoup do xCoup[nu-1]:=xCoup[nu];
for nu:=2*numero+1 to 2*NbCoup do
	if nu in ensPartiesIncluses then include(ensPartiesIncluses,nu-2)
  else exclude(ensPartiesIncluses,nu-2);
exclude(ensPartiesIncluses,2*NbCoup-1);exclude(ensPartiesIncluses,2*NbCoup);
dec(NbCoup);
reduitAlaConstruction:=true;end;
{-----------------------------------------------------------------}
procedure TensembleCalcule.ajouteCoupure(x:real;numero:byte;incluse:boolean);
{numero est le demi-numéro (en tant que partie) de l'intervalle dans lequel
 doit s'insérer la coupure. Le numéro du réel (en tant que coupure) sera numero+1}
var nu:byte;intervalleInclus:boolean;
begin if NbCoup=NbCoupuresMax then exit;
intervalleInclus:=2*numero in ensPartiesIncluses;
{on décale les réels et on ajoute le nouveau}
for nu:=NbCoup downto numero+1 do xCoup[nu+1]:=xCoup[nu];
xCoup[numero+1]:=x;
{on décale les booléens et on ajoute les nouveaux}
for nu:=2*NbCoup downto 2*numero do if nu in ensPartiesIncluses then begin
	exclude(ensPartiesIncluses,nu);include(ensPartiesIncluses,nu+2);end;
if intervalleInclus then include(ensPartiesIncluses,2*numero);
if intervalleInclus or incluse then include(ensPartiesIncluses,2*numero+1);
inc(NbCoup);
end;
{-----------------------------------------------------------------}
procedure TensembleCalcule.retireCoupuresSuperflues;
var nu:byte;
begin for nu:=NbCoup downto 1 do begin
if ((2*nu-2 in ensPartiesIncluses)and(2*nu-1 in ensPartiesIncluses)
	and(2*nu in ensPartiesIncluses))
  or (not(2*nu-2 in ensPartiesIncluses)and not(2*nu-1 in ensPartiesIncluses)
    and not(2*nu in ensPartiesIncluses)) then retireCoupure(nu);
end;end;
{-----------------------------------------------------------------}
procedure TensembleCalcule.ajouteIntervalle(code:byte;x1,x2:real);
var nu,nu1,nu2:byte;x3:real;ferme1,ferme2,moinsInfini:boolean;
begin ferme1:=false;ferme2:=false;moinsInfini:=false;
if code=ci_valeurIsolee then begin {ajout d'une valeur isolée}
  nu1:=numeroPartie(x1);
  if nu1 in ensPartiesIncluses then begin reduitAlaConstruction:=true;exit;end;
  if nu1 div 2 = 1 then {x1 est une coupure existante} begin
  	reduitAlaConstruction:=true;include(ensPartiesIncluses,nu1);
    retireCoupuresSuperflues;exit;end;
  ajouteCoupure(x1,nu1 div 2,true);
  exit;end;
{cas des intervalles semi-infinis}
{la valeur de la borne finie est supposée se trouver dans x1}
if code in [ci_moinsInfiniFerme,ci_plusInfiniFerme,ci_moinsInfiniOuvert,ci_plusInfiniOuvert]
	then begin nu1:=numeroPartie(x1);
	ferme1:=code in [ci_moinsInfiniFerme,ci_plusInfiniFerme];
	moinsInfini:=code in [ci_moinsInfiniFerme,ci_moinsInfiniOuvert];
	if nu1 div 2 = 1 then {x1 est une coupure existante} begin
  	if ferme1 and(nu1 in ensPartiesIncluses) then reduitAlaConstruction:=true;
  	if moinsInfini and(0 in ensPartiesIncluses) then reduitAlaConstruction:=true;
  	if (not moinsInfini) and(2*NbCoup in ensPartiesIncluses) then reduitAlaConstruction:=true;
    if ferme1 then include(ensPartiesIncluses,nu1);
    if moinsInfini then for nu:=0 to nu1-1 do include(ensPartiesIncluses,nu)
    else for nu:=nu1+1 to 2*NbCoup do include(ensPartiesIncluses,nu);
    retireCoupuresSuperflues;exit;end;
  {cas d'une nouvelle coupure}
  ajouteCoupure(x1,nu1 div 2,ferme1);
  inc(nu1);{pour que nu1 vise la nouvelle coupure et non l'intervalle précédent}
  if moinsInfini then for nu:=0 to nu1-1 do include(ensPartiesIncluses,nu)
    else for nu:=nu1+1 to 2*NbCoup do include(ensPartiesIncluses,nu);
  retireCoupuresSuperflues;
  exit;end;
{à partir d'ici, on traite les intervalles finis de bornes x1 et x2}
if x2<x1 then begin x3:=x1;x1:=x2;x2:=x3;
  if code=ci_semiOuvertOF then code:=ci_semiOuvertFO
  else if code=ci_semiOuvertFO then code:=ci_semiOuvertOF;
	end;{x1 maintenant inférieur à x2}
if x2<=x1+precision then begin {intervalle traité comme une valeur isolee}
  if code=ci_ouvert then begin reduitAlaConstruction:=true;exit;end;
	ajouteIntervalle(ci_valeurIsolee,x1,0);exit;end;
{cas de deux bornes considérées comme distinctes}
nu1:=numeroPartie(x1);nu2:=numeroPartie(x2);
if (nu1=nu2)and(nu1 div 2=1) then {bornes qui se confondent avec la même valeur isolée}
  begin if code=ci_ouvert then begin reduitAlaConstruction:=true;exit;end;
	ajouteIntervalle(ci_valeurIsolee,x1,0);exit;end;
{les deux bornes seront maintenant traitées séparément}
ferme1:=code in [ci_ferme,ci_semiOuvertFO];
ferme2:=code in [ci_ferme,ci_semiOuvertOF];
{on commence par la borne de droite}
if nu2 div 2 = 1 {coupure existante} then begin
  if ferme2 then include(ensPartiesIncluses,nu2);
  end
	else {nouvelle coupure} begin
  ajouteCoupure(x2,nu2 div 2,ferme2);inc(nu2);
  end;
{puis la borne de gauche}
if nu1 div 2 = 1 {coupure existante} then begin
  if ferme1 then include(ensPartiesIncluses,nu1);
  end
	else {nouvelle coupure} begin
  ajouteCoupure(x1,nu1 div 2,ferme1);inc(nu1);inc(nu2,2);
  end;
{ensuite, on incorpore les parties intermédiaires}
for nu:=nu1+1 to nu2-1 do include(ensPartiesincluses,nu);
retireCoupuresSuperflues;
end;
{-----------------------------------------------------------------}
procedure TensembleCalcule.unionAvec(B:PensembleCalcule);
var nu,code:byte;
begin if ensembleDesReels or B.ensembleVide then exit;
if ensembleVide or B.ensembleDesReels then begin self:=B^;exit;end;
for nu:=0 to 2*B.NbCoup do begin
  if not(nu in B.ensPartiesIncluses) then continue;
  if (nu div 2 = 1) and((nu-1 in B.ensPartiesIncluses)or(nu+1 in B.ensPartiesIncluses))
    then continue;
  if nu div 2 = 1 then {valeur isolée}
  	ajouteIntervalle(ci_valeurIsolee,B.xCoup[(nu+1)div 2],0)
  else begin {intervalle}
    if nu=0 then begin {intervalle -inf}
      if 1 in B.ensPartiesIncluses then ajouteIntervalle(ci_moinsInfiniFerme,B.xCoup[1],0)
        else ajouteIntervalle(ci_moinsInfiniOuvert,B.xCoup[1],0);
    end else if nu=2*B.NbCoup then begin {intervalle + inf}
      if nu-1 in B.ensPartiesIncluses then ajouteIntervalle(ci_plusInfiniFerme,B.xCoup[B.NbCoup],0)
        else ajouteIntervalle(ci_plusInfiniOuvert,B.xCoup[B.NbCoup],0);
    end else begin {intervalle borné}
      if nu-1 in B.ensPartiesIncluses then begin {fermé à gauche}
        if nu+1 in B.ensPartiesIncluses then code:=ci_ferme else code:=ci_semiOuvertFO;
      end else begin {ouvert à gauche}
        if nu+1 in B.ensPartiesIncluses then code:=ci_semiOuvertOF else code:=ci_ouvert;
      	end;
      ajouteIntervalle(code,B.Xcoup[nu div 2],B.Xcoup[(nu div 2) + 1]);
      end;
  	end;
  end;
end;
{-----------------------------------------------------------------}
procedure TensembleCalcule.intersectionAvec(B:PensembleCalcule);
begin complementarise;B.complementarise;unionAvec(B);
B.complementarise;complementarise;end;
{-----------------------------------------------------------------}
function IlResteDesLettres(const texte:string;var posi:byte):boolean;
var trouve:boolean;c:char;
begin trouve:=false;
while not trouve and (posi<length(texte)) do begin inc(posi);c:=texte[posi];
	trouve:=c in ['A'..'Z','a'..'z',sp_Unmoins1,sp_Unmoins2];end;
IlResteDesLettres:=trouve;end;
{-----------------------------------------------------------------}
procedure remplaceTout(var texte:shortString;const ancien,nouveau:string);
{portage UTF-8 : remplacement d'une sous-chaîne par une autre (longueurs différentes possibles)}
var posi:integer;
begin posi:=pos(ancien,texte);
while posi>0 do begin delete(texte,posi,length(ancien));insert(nouveau,texte,posi);
	posi:=pos(ancien,texte);end;end;
{-----------------------------------------------------------------}
procedure remplaceOctetIsole(var texte:shortString;octet:char;const nouveau:string);
{portage UTF-8 : remplace l'octet seulement s'il n'est pas la suite d'un caractère UTF-8
 (ç = $C3 $A7, õ = $C3 $B5… contiennent aussi ces octets)}
var i:integer;
begin i:=length(texte);
while i>=1 do begin
	if (texte[i]=octet) and ((i=1) or (texte[i-1]<#$C0)) then begin
		delete(texte,i,1);insert(nouveau,texte,i);end;
	dec(i);end;end;
{-----------------------------------------------------------------}
procedure camoufleNomsDeFonction(var texte:shortString);
var copie:mot;
	procedure changeF(nomFonction,code:chaine10);
	var posi:byte;
	begin posi:=pos(nomFonction,copie);
	while posi>0 do begin
		if posi+length(nomFonction)>length(texte) then exit;
    if texte[posi+length(nomFonction)]<>'(' then exit;
		delete(texte,posi,length(nomFonction));
		delete(copie,posi,length(nomFonction));
		insert(code,texte,posi);insert(code,copie,posi);
		posi:=pos(nomFonction,copie);
	end;end;
	procedure change(nomFonction,code:chaine10);
	var posi:byte;
	begin posi:=pos(nomFonction,copie);
	while posi>0 do begin delete(texte,posi,length(nomFonction));
		delete(copie,posi,length(nomFonction));
		insert(code,texte,posi);insert(code,copie,posi);
		posi:=pos(nomFonction,copie);
	end;end;
begin
{portage UTF-8 : µ, § et ² sont des opérateurs codés sur 1 octet (CP1252) dans l'analyseur ;
 les textes étant en UTF-8 (2 octets), on les ramène à leur code d'origine, comme dans Delphi}
remplaceTout(texte,'µ',#$B5);remplaceTout(texte,'§',#$A7);remplaceTout(texte,'²',#$B2);
copie:=texte;minusculise(copie);
changeF('arccosh',sp_arcCosh);changeF('arcsinh',sp_arcSinh);
changeF('arctanh',sp_arcTanh);changeF('arccos',sp_arcCos);
changeF('arcsin',sp_arcSin);changeF('arctan',sp_arcTan);
changeF('min',sp_min);changeF('max',sp_max);
changeF('norm',sp_norm);changeF('dist',sp_dist);
changeF('anp',sp_anp);changeF('cnp',sp_cnp);changeF('abs',sp_abs);
changeF('cosh',sp_cosh);changeF('sinh',sp_sinh);changeF('tanh',sp_tanh);
changeF('cos',sp_cos);changeF('sin',sp_sin);changeF('tan',sp_tan);
changeF('exp',sp_exp);changeF('int',sp_int);changeF('ln',sp_ln);
changeF('conj',sp_conj);changeF('re',sp_Re);
changeF('im',sp_Im);changeF('arg',sp_arg);
change('pi',sp_pi);changeF('sqrt',sp_sqrt);changeF('vec',sp_vec);
change('et',sp_et);change('ou',sp_ou);change('non',sp_non);
change('<=',sp_infEgal);change('>=',sp_supEgal);change('<>',sp_nonEgal);
change('rac',sp_rac);{change('[','(');change(']',')');}
end;
{-----------------------------------------------------------------}
procedure RemetNomsDeFonction(var texte:shortString);
	procedure remet(nomFonction:chaine10;code:char);
	var posi:byte;
	begin posi:=pos(code,texte);while posi>0 do begin delete(texte,posi,1);
		insert(nomFonction,texte,posi);posi:=pos(code,texte);end;end;
begin remet('arccosh',sp_arcCosh);remet('arcsinh',sp_arcSinh);
remet('arctanh',sp_arcTanh);remet('arccos',sp_arcCos);
remet('arcsin',sp_arcSin);remet('arctan',sp_arcTan);
remet('min',sp_min);remet('max',sp_max);
remet('norm',sp_norm);remet('dist',sp_dist);
{portage, correction d'un défaut de l'original : 'Anp' et 'Cnp' étaient remis avec une
 majuscule, que texteExpression (gpctrl) prend ensuite pour les variables codées A et C :
 « cnp(n,1)(x1-x0) » s'enregistrait « x0np(n,1)(x1-x0) ». Les minuscules sont sans ambiguïté.}
remet('anp',sp_anp);remet('cnp',sp_cnp);remet('abs',sp_abs);
remet('cosh',sp_cosh);remet('sinh',sp_sinh);remet('tanh',sp_tanh);
remet('cos',sp_cos);remet('sin',sp_sin);remet('tan',sp_tan);
remet('exp',sp_exp);remet('int',sp_int);remet('ln',sp_ln);
remet('conj',sp_conj);
remet('arg',sp_arg);remet('re',sp_Re);remet('im',sp_Im);
remet('pi',sp_pi);remet('vec',sp_vec);remet('sqrt',sp_sqrt);
remet('et',sp_et);remet('ou',sp_ou);remet('non',sp_non);
remet('<=',sp_infEgal);remet('>=',sp_supEgal);remet('<>',sp_nonEgal);
remet('vec',sp_bipoint);remet('rac',sp_rac);
{portage UTF-8 : retour des opérateurs codés sur 1 octet vers l'UTF-8}
remplaceOctetIsole(texte,#$B5,'µ');remplaceOctetIsole(texte,#$A7,'§');remplaceOctetIsole(texte,#$B2,'²');
end;
{-----------------------------------------------------------------}
procedure remplacePetit2(var texteExpression:shortString);
var i:byte;
{portage UTF-8 : '²' arrive soit en code interne #$B2 (après camoufleNomsDeFonction),
 soit en UTF-8 sur 2 octets ; les deux sont remplacés par ^2}
begin i:=0;repeat i:=pos(#$B2,texteExpression);
	if i>0 then begin
		if (i>1) and (texteExpression[i-1]=#$C2) then begin dec(i);delete(texteExpression,i,2);end
		else delete(texteExpression,i,1);
		insert('^2',texteExpression,i);end;
	until i=0;end;
{-----------------------------------------------------------------}
procedure remplaceSp_i(var texteExpression:shortString);
var i:byte;
begin i:=0;repeat i:=pos(sp_i,texteExpression);
	if i>0 then begin delete(texteExpression,i,1);insert('i',texteExpression,i);end;
	until i=0;end;
{-----------------------------------------------------------------}
procedure remplaceConjBar(var texteExpression:shortString);
var i:byte;
begin i:=0;repeat i:=pos('conj(',texteExpression);
	if i>0 then begin delete(texteExpression,i,5);insert('bar(',texteExpression,i);end;
	until i=0;end;
{-----------------------------------------------------------------}
procedure parentheseTermeSuite(var texteExpression:shortString);
{ajoute des parenthèses autour de U(n) si suivi d'un ^ ou !}
var profPar:integer;po,po1:byte;
begin po:=1;while po<length(texteExpression) do begin inc(po);
	if not(texteExpression[po] in ['^','!']) then continue;
	if not (texteExpression[po-1]=')') then continue;
	profPar:=0;po1:=po-2;
	while (profPar<>0) or (texteExpression[po1]<>'(') do begin
		if texteExpression[po1]=')' then inc(profPar);
		if texteExpression[po1]='(' then dec(profPar);
		dec(po1);end;{on cherche la parenthèse ouvrante appariée}
		if not(texteExpression[po1-1]='_') then continue;
		insert(')',texteExpression,po);insert('(',texteExpression,po1-2);
		inc(po,2);end;
end;
{-----------------------------------------------------------------}
procedure controleBinaire(ge1,ge2:byte;sep:char;var codOp,geRes:byte;var codeErreur:word);
var stoCodeErreur:word;
{cette procédure contrôle si l'opération binaire ou la fonction à 2 variables
correspondant au caractère sep est compatibles avec les 2 arguments de genre ge1 et ge2,
 et détermine le code de l'opération et le genre du résultat}
begin stoCodeErreur:=codeErreur;geres:=ge1;
codeErreur:=er_typesIncompatiblesDansUneOperation;
case sep of
  {opération binaire sur des nombres ou des vecteurs}
	'&':begin if (ge1<>ge_vecteur)or(ge2<>ge_vecteur) then exit;
     geRes:=ge_scalaire;codOp:=op_scal;end;
  #$A7:begin if (ge1<>ge_vecteur)or(ge2<>ge_vecteur) then exit;
     geRes:=ge_vecteur;codOp:=op_produitVectoriel;end;
	'+':case ge1 of
      ge_scalaire:begin if ge2=ge_scalaire then begin geRes:=ge_scalaire;codOp:=op_som;end
      	else if ge2=ge_Complexe then begin geRes:=ge_complexe;codOp:=op_somRC;end
      	else exit;end;
      ge_complexe:begin geRes:=ge_complexe;
      	if ge2=ge_scalaire then codOp:=op_somCR else if ge2=ge_Complexe then codOp:=op_somCC
      	else exit;end;
      ge_vecteur:begin if ge2<>ge_vecteur then exit;
      	geRes:=ge_vecteur;codOp:=op_somV;end;
      else exit;end;
  '-':case ge1 of
      ge_scalaire:begin if ge2=ge_scalaire then begin geRes:=ge_scalaire;codOp:=op_diff;end
      	else if ge2=ge_Complexe then begin geRes:=ge_complexe;codOp:=op_diffRC;end
      	else exit;end;
      ge_complexe:begin  if ge2=ge_scalaire then begin geRes:=ge_complexe;codOp:=op_diffCR;end
      	else if ge2=ge_Complexe then begin geRes:=ge_complexe;codOp:=op_diffCC;end
      	else exit;end;
      ge_vecteur:begin if ge2<>ge_vecteur then exit;
      	geRes:=ge_vecteur;codOp:=op_diffV;end;
      else exit;end;
	'*':if ge1=ge_complexe then begin geRes:=ge_complexe;
      if ge2=ge_complexe then codOp:=op_mulCC
      	else if ge2=ge_scalaire then codOp:=op_mulCR else exit;
    end else if ge1=ge_scalaire then begin geRes:=ge2;
      if ge2=ge_complexe then codOp:=op_mulRC
      	else if ge2=ge_scalaire then codOp:=op_mul
        else if ge2=ge_vecteur then codOp:=op_mulV
        else exit;
    end else exit;
   '/':if ge2=ge_complexe then begin geRes:=ge_complexe;
      if ge1=ge_complexe then codOp:=op_divCC
      else if ge1=ge_scalaire then codOp:=op_divRC else exit;
    end else if ge2=ge_scalaire then begin geRes:=ge1;
      if ge1=ge_complexe then codOp:=op_divCR
      else if ge1=ge_scalaire then codOp:=op_div
      else if ge1=ge_vecteur then codOp:=op_divV else exit;
    end else exit;
  '^':begin if ge2<>ge_scalaire then exit;
    case ge1 of
      ge_scalaire:begin codOp:=op_puiss;geRes:=ge_scalaire;end;
      ge_complexe:begin codOp:=op_puissC;geRes:=ge_complexe;end;
      ge_vecteur:begin codOp:=op_puiss;geRes:=ge_scalaire;
      	{il sera contrôlé plus tard qu'il s'agit bien du carré scalaire}end;
      else exit;end;
    end;
  {opérations binaires sur des conditions}
  '=':begin geRes:=ge_condition;
    case ge1 of
      ge_scalaire:begin if ge2=ge_scalaire then codOp:=op_egal
      	else if ge2=ge_Complexe then codOp:=op_egalRC
      	else exit;end;
      ge_complexe:begin  if ge2=ge_scalaire then codOp:=op_egalCR
      	else if ge2=ge_Complexe then codOp:=op_egalCC
      	else exit;end;
      ge_vecteur:begin if ge2<>ge_vecteur then exit;
      	codOp:=op_egalV;end;
      else exit;end;
  	end;
  sp_nonEgal:begin geRes:=ge_condition;
    case ge1 of
      ge_scalaire:begin if ge2=ge_scalaire then codOp:=op_nonEgal
      	else if ge2=ge_Complexe then codOp:=op_nonEgalRC
      	else exit;end;
      ge_complexe:begin  if ge2=ge_scalaire then codOp:=op_nonEgalCR
      	else if ge2=ge_Complexe then codOp:=op_nonEgalCC
      	else exit;end;
      ge_vecteur:begin if ge2<>ge_vecteur then exit;
      	codOp:=op_nonEgalV;end;
      else exit;end;
      end;
  '<':begin if not((ge1=ge_scalaire)and(ge2=ge_scalaire)) then exit;
  	geRes:=ge_condition;codOp:=op_inf;end;
  '>':begin if not((ge1=ge_scalaire)and(ge2=ge_scalaire)) then exit;
  	geRes:=ge_condition;codOp:=op_sup;end;
  sp_infegal:begin if not((ge1=ge_scalaire)and(ge2=ge_scalaire)) then exit;
  	geRes:=ge_condition;codOp:=op_infEgal;end;
  sp_supEgal:begin if not((ge1=ge_scalaire)and(ge2=ge_scalaire)) then exit;
  	geRes:=ge_condition;codOp:=op_supEgal;end;
	sp_et:begin if not((ge1=ge_condition)and(ge2=ge_condition)) then exit;
    geRes:=ge_condition;codOp:=op_et;end;
  sp_ou:begin if not((ge1=ge_condition)and(ge2=ge_condition)) then exit;
    geRes:=ge_condition;codOp:=op_ou;end;
  {fonction à deux variables}
  sp_min:begin if not((ge1=ge_scalaire)and(ge2=ge_scalaire)) then exit;
  	codOp:=op_min;geRes:=ge_scalaire;end;
  sp_max:begin if not((ge1=ge_scalaire)and(ge2=ge_scalaire)) then exit;
  	codOp:=op_max;geRes:=ge_scalaire;end;
	sp_anp:begin if not((ge1=ge_scalaire)and(ge2=ge_scalaire)) then exit;
  	codOp:=op_anp;geRes:=ge_scalaire;end;
	sp_cnp:begin if not((ge1=ge_scalaire)and(ge2=ge_scalaire)) then exit;
  	codOp:=op_cnp;geRes:=ge_scalaire;end;
  sp_dist:begin if not((ge1=ge_point)and(ge2=ge_point)) then exit;
  	codOp:=op_dist;geRes:=ge_scalaire;end;
  sp_bipoint:begin if not((ge1=ge_point)and(ge2=ge_point)) then exit;
  	codOp:=op_bipoint;geRes:=ge_vecteur;end;
  {fonction utilisateur: A (#65) donne 201, B donne 202, ...
  	ce code sera rectifié plus loin pour les variables muettes}
  'A'..'Z':codOp:=byte(sep)+136;
  else exit;
  end;
CodeErreur:=stoCodeErreur;end;
{-----------------------------------------------------------------}
procedure controleUnaire(ge1:byte;sep:char;var codOp,geRes:byte;var codeErreur:word);
var stoCodeErreur:word;
{cette procédure contrôle si l'opération unaire ou la fonction à une variable
correspondant au caractère sep est compatible avec l'argument de genre ge1,
 et détermine le code de l'opération et le genre du résultat}
begin stoCodeErreur:=codeErreur;
codeErreur:=er_syntaxeIncorrecte;
case ge1 of
	ge_scalaire:if sep in [sp_non,sp_norm] then exit;
  ge_vecteur:if not(sep in ['+','-',#$B2,sp_norm]) then exit;
	ge_condition:if not(sep in [sp_non]) then exit;
	ge_complexe:if not(sep in ['+','-',#$B2,sp_exp,sp_abs,sp_arg,sp_Re,
    sp_Im,sp_conj,sp_cos,sp_sin,sp_tan,sp_cosh,sp_sinh,sp_tanh
    {sp_arcCos,sp_arcSin,sp_arcTan,sp_arcCosh,sp_arcSinh,sp_arcTanh}]) then exit;
  else exit;end;
geRes:=ge1;{sera corrigé si exception}
case sep of
  {opérations unaires}
  '!':codOp:=op_fact;
  '-':if ge1=ge_scalaire then codOp:=op_opp
    else if ge1=ge_complexe then codOp:=op_oppC
    else if ge1=ge_vecteur then codOp:=op_oppV;
  '+':codOp:=op_plusUnaire;{opération qui sera supprimée comme inutile}
  #$B2:if ge1=ge_vecteur then begin geRes:=ge_scalaire;codOp:=op_carreScal;end
  	else if ge1=ge_complexe then codOp:=op_carreC
    else if ge1=ge_scalaire then codOp:=op_carre;
  sp_non:codOp:=op_non;
  {fonctions à une variable}
  sp_cos:if ge1=ge_scalaire then codOp:=op_cos else codOp:=op_cosC;
  sp_sin:if ge1=ge_scalaire then codOp:=op_sin else codOp:=op_sinC;
	sp_tan:if ge1=ge_scalaire then codOp:=op_tan else codOp:=op_tanC;
	sp_arcCos:if ge1=ge_scalaire then codOp:=op_arcCos else codOp:=op_arcCosC;
	sp_arcSin:if ge1=ge_scalaire then codOp:=op_arcSin else codOp:=op_arcSinC;
	sp_arcTan:if ge1=ge_scalaire then codOp:=op_arcTan else codOp:=op_arcTanC;
  sp_cosh:if ge1=ge_scalaire then codOp:=op_cosh else codOp:=op_coshC;
  sp_sinh:if ge1=ge_scalaire then codOp:=op_sinh else codOp:=op_sinhC;
	sp_tanh:if ge1=ge_scalaire then codOp:=op_tanh else codOp:=op_tanhC;
	sp_arcCosh:if ge1=ge_scalaire then codOp:=op_arcCosh else codOp:=op_arcCoshC;
	sp_arcSinh:if ge1=ge_scalaire then codOp:=op_arcSinh else codOp:=op_arcSinhC;
	sp_arcTanh:if ge1=ge_scalaire then codOp:=op_arcTanh else codOp:=op_arcTanhC;
  sp_exp:if ge1=ge_scalaire then codOp:=op_exp else codOp:=op_expComplexe;
	sp_ln:codOp:=op_ln;
  sp_abs:if ge1=ge_scalaire then codOp:=op_abs
  	else begin geRes:=ge_scalaire;codOp:=op_module;end;
	sp_int:codOp:=op_int;
  sp_sqrt,sp_rac:codOp:=op_rac;
 	sp_norm:begin geRes:=ge_scalaire;codOp:=op_norm;end;
  sp_arg:if ge1=ge_scalaire then codOp:=op_argumentR
  	else begin geRes:=ge_scalaire;codOp:=op_argument;end;
  sp_Re:if ge1=ge_scalaire then codOp:=op_partieReelleR
  	else begin geRes:=ge_scalaire;codOp:=op_partieReelle;end;
  sp_Im:if ge1=ge_scalaire then codOp:=op_partieImaginaireR
  	else begin geRes:=ge_scalaire;codOp:=op_partieImaginaire;end;
  sp_conj:if ge1=ge_scalaire then codOp:=op_conjugueR else codOp:=op_conjugue;
  {fonction utilisateur: A (#65) donne 201, B donne 202, ...
  	ce code sera rectifié plus loin pour les variables muettes}
  'A'..'Z':codOp:=byte(sep)+136;
  else exit;
  end;
CodeErreur:=stoCodeErreur;end;
{-----------------------------------------------------------------}
function codOper(codCaractere:char;ge1,ge2,geRes:byte):byte;
{détermine le code de l'opération pour le calcul à partir du code
 caractère et dans certains cas du genre du résultat voire du genre
 du premier argument voire du second}
begin case codCaractere of
  {conservés pour la double inégalité}
	'<':codOper:=op_Inf;
	'>':codOper:=op_Sup;
	sp_infEgal:codOper:=op_infEgal;
  sp_supEgal:codOper:=op_supEgal;
  {conservés pour 3 variables}
	'A'..'Z':codOper:=byte(codCaractere)+136;
  else codoper:=0;
		{fonction utilisateur: A (#65) donne 201, B donne 202, etc...
		rectifié plus loin en cas de variables muettes}
end;end;
{-----------------------------------------------------------------}
function NbArg(codOp:byte):byte;
begin case codOp of
	1..25,op_oppV,op_norm,op_carreScal,op_carreC,op_oppC,op_partieReelle
  	,op_partieImaginaire,op_conjugue,op_module,op_argument,op_expComplexe
		:NbArg:=1;
	31..50,op_somV,op_diffV,op_mulV,op_divV,op_dist,op_biPoint,op_scal
		,op_egalV,op_nonEgalV,op_produitVectoriel,op_somRC,op_somCR,op_somCC
    ,op_diffRC,op_diffCR,op_diffCC,op_mulRC,op_mulCR,op_mulCC,op_egalRC
    ,op_egalCR,op_egalCC,op_nonEgalRC,op_nonEgalCR,op_nonEgalCC,op_divRC
    ,op_divCR,op_divCC,op_puissC
    :NbArg:=2;
	else NbArg:=0;end;end;
{-----------------------------------------------------------------}
{-------- méthodes de TblocCalculCommun---------------}
function TblocCalculCommun.bcc_X1:real; begin result:=bcc_PR[bcc_PB[bcc_CpB+1]];end;
function TblocCalculCommun.bcc_X2:real; begin result:=bcc_PR[bcc_PB[bcc_CpB+2]];end;
function TblocCalculCommun.bcc_Y1:real; begin result:=bcc_PR[bcc_PB[bcc_CpB+1]+1];end;
function TblocCalculCommun.bcc_Y2:real; begin result:=bcc_PR[bcc_PB[bcc_CpB+2]+1];end;
function TblocCalculCommun.bcc_Z1:real; begin result:=bcc_PR[bcc_PB[bcc_CpB+1]+2];end;
function TblocCalculCommun.bcc_Z2:real; begin result:=bcc_PR[bcc_PB[bcc_CpB+2]+2];end;
procedure TblocCalculCommun.bcc_aff1(X:real); begin bcc_PR[bcc_PB[bcc_CpB]]:=X;end;
procedure TblocCalculCommun.bcc_aff2(X,Y:real); begin bcc_aff1(X);bcc_PR[bcc_PB[bcc_CpB]+1]:=Y;end;
procedure TblocCalculCommun.bcc_aff3(X,Y,Z:real);
	begin bcc_aff1(X);bcc_PR[bcc_PB[bcc_CpB]+1]:=Y;bcc_PR[bcc_PB[bcc_CpB]+2]:=Z;end;
procedure TblocCalculCommun.bcc_initBlocCalculCommun;
begin bcc_PR[81]:=0;bcc_PR[82]:=1;{i imaginaire pur}end;

procedure TblocCalculCommun.bcc_calculStandard(var HS:boolean);
var r1,c1,s1,c2,s2:real;etat:TEtatCalcul;
begin etat:=DebutCalcul;try try
case bcc_codOp of
  op_cosh,op_sinh,op_tanh,op_arcCosh,op_arcSinh,op_arcTanh,
  op_cos,op_sin,op_tan,op_arcCos,op_arcSin,op_arcTan,op_Exp,op_ln,op_rac,op_int,
  op_abs,op_carre,op_opp,op_cube,op_fact,op_inv,op_non,op_partieReelleR,
  op_partieImaginaireR:
  	operationUnaire(bcc_codOp,bcc_X1,bcc_PR[bcc_PB[bcc_CpB]],HS);
  op_som,op_diff,op_mul,op_div,op_puissE,op_min,op_max,op_puiss,op_Anp,op_Cnp,
  op_nonEgal,op_egal,op_inf,op_sup,op_infEgal,op_supEgal,op_et,op_ou:
    operationBinaire(bcc_codOp,bcc_X1,bcc_X2,bcc_PR[bcc_PB[bcc_CpB]],HS);
  op_somRC:bcc_aff2(bcc_X1+bcc_X2,bcc_Y2);{réel + complexe}
  op_somCR:bcc_aff2(bcc_X1+bcc_X2,bcc_Y1);{complexe + réel}
  op_somCC:bcc_aff2(bcc_X1+bcc_X2,bcc_Y1+bcc_Y2);{complexe + complexe}
  op_diffRC:bcc_aff2(bcc_X1-bcc_X2,-bcc_Y2);{réel - complexe}
  op_diffCR:bcc_aff2(bcc_X1-bcc_X2,bcc_Y1);{complexe - réel}
  op_diffCC:bcc_aff2(bcc_X1-bcc_X2,bcc_Y1-bcc_Y2);{complexe - complexe}
  op_mulRC:bcc_aff2(bcc_X1*bcc_X2,bcc_X1*bcc_Y2);{réel * complexe}
  op_mulCR:bcc_aff2(bcc_X1*bcc_X2,bcc_Y1*bcc_X2);{complexe * réel}
  op_mulCC:bcc_aff2(bcc_X1*bcc_X2-bcc_Y1*bcc_Y2,bcc_X1*bcc_Y2+bcc_Y1*bcc_X2);{complexe * complexe}
  op_egalRC:bcc_aff1(ord((bcc_X1=bcc_X2)and(bcc_Y2=0)));{réel = complexe}
  op_egalCR:bcc_aff1(ord((bcc_X1=bcc_X2)and(bcc_Y1=0)));{complexe = réel}
  op_egalCC:bcc_aff1(ord((bcc_X1=bcc_X2)and(bcc_Y1=bcc_Y2)));{complexe = complexe}
  op_nonEgalRC:bcc_aff1(ord((bcc_X1<>bcc_X2)or(bcc_Y2<>0)));{réel <> complexe}
  op_nonEgalCR:bcc_aff1(ord((bcc_X1<>bcc_X2)or(bcc_Y1<>0)));{complexe <> réel}
  op_nonEgalCC:bcc_aff1(ord((bcc_X1<>bcc_X2)or(bcc_Y1<>bcc_Y2)));{complexe <> complexe}
  op_divRC:begin r1:=bcc_X1/(sqr(bcc_X2)+sqr(bcc_Y2));{réel / complexe}
    bcc_aff2(r1*bcc_X2,-r1*bcc_Y2);end;
  op_divCR:bcc_aff2(bcc_X1/bcc_X2,bcc_Y1/bcc_X2);{complexe / réel}
  op_divCC:begin r1:=1/(sqr(bcc_X2)+sqr(bcc_Y2));{complexe / complexe}
    bcc_aff2(r1*(bcc_X1*bcc_X2+bcc_Y1*bcc_Y2),r1*(bcc_Y1*bcc_X2-bcc_X1*bcc_Y2));end;
  op_carreC:bcc_aff2(sqr(bcc_X1)-sqr(bcc_Y1),2*bcc_X1*bcc_Y1);{carré d'un complexe}
  op_oppC:bcc_aff2(-bcc_X1,-bcc_Y1);{opposé d'un complexe}
  op_puissC:{puissance réelle d'un complexe}calculePuissanceReelleDunComplexe
    (bcc_X1,bcc_Y1,bcc_X2,bcc_PR[bcc_PB[bcc_CpB]],bcc_PR[bcc_PB[bcc_CpB]+1],HS);
  op_partieReelle:bcc_aff1(bcc_X1);{partie réelle d'un complexe}
  op_partieImaginaire:bcc_aff1(bcc_Y1);{partie imaginaire d'un complexe}
  op_conjugue:bcc_aff2(bcc_X1,-bcc_Y1);{conjugué d'un complexe}
  op_module:bcc_aff1(hypot(bcc_X1,bcc_Y1));{module d'un complexe}
  op_argument:bcc_aff1(ArcTan2(bcc_Y1,bcc_X1));{argument d'un complexe}
  op_conjugueR:bcc_aff2(bcc_X1,0);{conjugué d'un réel}
  op_argumentR:begin HS:=bcc_X1=0;{argument d'un réel}
    if not HS then if bcc_X1>0 then bcc_aff1(0) else bcc_aff1(pi);end;
  op_reelAcomplexe:bcc_aff2(bcc_X1,0);{transtypage d'un réel en complexe}  
  op_expComplexe:begin r1:=exp(bcc_X1);{exponentielle d'un complexe}
  	bcc_aff2(r1*cos(bcc_Y1),r1*sin(bcc_Y1));end;
  op_cosC:bcc_aff2(cos(bcc_X1)*cosh(bcc_Y1),-sin(bcc_X1)*sinh(bcc_Y1));
  op_sinC:bcc_aff2(sin(bcc_X1)*cosh(bcc_Y1),cos(bcc_X1)*sinh(bcc_Y1));
  op_tanC:begin c1:=cos(bcc_X1);s1:=sin(bcc_X1);c2:=cosh(bcc_Y1);s2:=sinh(bcc_Y1);
    r1:=sqr(c1)+sqr(s2);
    bcc_aff2(c1*s1*(2*sqr(c2)-1)/r1,c2*s2*(2*sqr(c1)-1)/r1);end;
  op_arcCosC:;
  op_arcSinC:;
  op_arcTanC:;
  op_coshC:bcc_aff2(cosh(bcc_X1)*cos(bcc_Y1),sinh(bcc_X1)*sin(bcc_Y1));
  op_sinhC:bcc_aff2(sinh(bcc_X1)*cos(bcc_Y1),cosh(bcc_X1)*sin(bcc_Y1));
  op_tanhC:begin c1:=cosh(bcc_X1);s1:=sinh(bcc_X1);c2:=cos(bcc_Y1);s2:=sin(bcc_Y1);
    r1:=sqr(c1)-sqr(c2);bcc_aff2(c1*s1/r1,-c2*s2/r1);end;
  op_arcCoshC:;
  op_arcSinhC:;
  op_arcTanhC:;
  end;
	except HS:=true;end;
finally FinCalcul(etat);end;
end;
{-----------------------------------------------------------------}

initialization
ESC:=false;end.









