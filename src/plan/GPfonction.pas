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
{version delphi du 19-01-2002}
unit GPfonction;
{principe des copies, créations et suppressions des objets fonctions
Lorsqu'un objet fonction est utilisé par un autre objet fonction comme antécédent:
la fonction utilisateur demande une copie de la fonction utilisée
elle indique dans cette demande si elle veut être propriétaire du pointeur,
c'est-à dire si elle veut une copie intégrale de la fonction (sa "valeur").
Elle réclame cette propriété lorsque elle est résultat d'un prototype avec antécédents.
Sinon elle ne la réclame pas.
Exemple: un prototype fournit une fonction g définie par une expression qui
dépend d'une fonction f intérieure au prototype qui dépend elle-même des antécédents
du prototype. Supposons que deux fonctions h1 et h2 soient définies avec ce prototype
pour des antécédents différents.
Les valeurs de f et donc de g seront différentes pour chacune.
g doit donc à sa construction demander une copie qui lui donnera en fait la valeur
de f à ce moment là et h, à sa création doit récupérer la valeur de g et non pas
simplement un pointeur sur la fonction g.
On obtient alors une copie indépendante de la fonction utilisée propriété de la
fonction utilisateur.
Quand la fonction demande une copie "propriétaire", c'est qu'elle juge que la valeur  de la
fonction antécédent peut être modifiée pour une autre fonction utilisatrice qu'elle-même.
Remarque: si la fonction à copier est le résultat d'un prototype, dans le cas où c'est
le prototype lui-même qui constitue le corps de la fonction, la copie propriétaire provoque
une copie intégrale de la figure geoplan attachée au prototype.
Ce pourquoi il ne faut faire de copie-propriétaire qu'en cas de nécessité.
A sa destruction, une fonction utilisateur détruit les fonctions utilisées dont
elle est propriétaire, sinon elle n'y touche pas.
La copie et la destruction sont récursives, mais toujours conditionnées
par la propriété ou non du pointeur utilisé.
C'est-à dire que si une fonction reçoit une demande de copie-propriété de la part d'une
fonction descendante, elle se retourne d'abord vers ses propres fonctions antécédents
pour leur demander des copies-propriétaire d'elles-mêmes.
Et si une fonction reçoit l'ordre de se détruire, elle détruit d'abord les fonctions
antécédents pour lesquelles elle a reçu une copie-propriété...
C'est tout simple...}
interface
uses math,GCconst,GPconst,basetype,baseproc,gptype,gpnumero,gpBasCal;

const typFct_parExpression=1;
      typFct_suiteNonRecurrente=2;
      typFct_suiteRecurrente=3;
      typFct_fonctionDefinieParValeurs=4;
      typFct_fonctionOuSuiteDonnee=5;
      typFct_fonctionDefinieParPrototype=6;
      NbFonctionMax=100;
      NbFonctionAntecedentMax=26;
      NbValeursMax=500;{pour une fonction définie par valeurs}
type
	PblocCalculCommunPlan=^TblocCalculCommunPlan;
	TblocCalculCommunPlan=object(TblocCalculCommun)
      bccPlan_fig:PfigureGeoplan;
      procedure bcc_calculStandardPlan(var HS:boolean);
      procedure bcc_boucleCalculExpression(var HS:boolean);
      end;

  PobjetFonction=^TobjetFonction;{toujours transtypé sauf recherche du type ou indice initial}
	TobjetFonction=object(TblocCalculCommunPlan)
			typeFonction:byte;
      indiceInitial:integer;
      ensembleRestrictif:TensembleCalcule;
      fonctionAntecedent:array[1..NbFonctionAntecedentMax] of PobjetFonction;
      proprietaireAntecedent:array[1..NbFonctionAntecedentMax] of boolean;
      f_yy,f_yy2:real;
      f_AvaleurComplexe:boolean;
      {f_yy2 partie imaginaire du résultat pour une fonction ou suite à valeur complexe}
      procedure f_boucleCalculFonction(var HS:boolean);
      end;
  PobjetFonctionParExpression=^TobjetFonctionParExpression;
	TobjetFonctionParExpression=object(TobjetFonction)
      fonctionConstante:boolean;
      fonctionIdentique,fonctionIdentique2,fonctionIdentique3:boolean;
      {f(x,y,z)=x ou f(x,y,z)=y ou f(x,y,z)=z}
      valeurConstante:real;
      NbParamC,NbVar:byte;
      procedure calculeImage(x,x22,x33:real;var HS:boolean;var y,y2:real);
      end;
  PobjetFonctionSuiteNonRecurrente=^TobjetFonctionSuiteNonRecurrente;
	TobjetFonctionSuiteNonRecurrente=object(TobjetFonction)
      indiceAcalculer:integer;
      suiteConstante:boolean;{Un=3 ou Un=a ou Un=Un-1}
      suiteAlternee:boolean;{Un=Un-2}
      suiteIdentique:boolean;{Un=n}
      valeurConstante:real;
      NbParamC,NbVar:byte;
      procedure calculeImage(x,x22,x33:real;var HS:boolean;var y,y2:real);
      procedure calculeIndicePremierNul(var HS:boolean;var nPremier:integer);
      end;
  PobjetFonctionSuiteRecurrente=^TobjetFonctionSuiteRecurrente;
	TobjetFonctionSuiteRecurrente=object(TobjetFonction)
      indiceAcalculer:integer;
      suiteConstante:boolean;{Un=3 ou Un=a ou Un=Un-1}
      suiteAlternee:boolean;{Un=Un-2}
      suiteIdentique:boolean;{Un=n}
      ordre2:boolean;
      premierTerme,secondTerme:real;
      indiceDuDernierTermeCalcule:integer;
      valeurDuDernierTermeCalcule:real;
      valeurDeLavantDernierTermeCalcule:real;
      indiceDuPremierTermeHS:integer;{0 si aucun}
      valeurConstante:real;
      NbParamC,NbVar:byte;
      procedure calculeImage(x,x22,x33:real;var HS:boolean;var y,y2:real);
      procedure calculeIndicePremierNul(var HS:boolean;var nPremier:integer);
      end;
  PobjetFonctionDefinieParValeurs=^TobjetFonctionDefinieParValeurs;
	TobjetFonctionDefinieParValeurs=object(TobjetFonction)
      borneInf,borneSup:real;
      AvecInterpolation:boolean;
      NombreDeValeursDefinies:word;
      image,antecedent:array[1..NbValeursMax] of real;
      procedure calculeImage(x,x22,x33:real;var HS:boolean;var y:real);{override;}
      function ajouteValeur(x,y:real):boolean;
      procedure retireValeurs(xx1,xx2:real);{de x1 à x2, mettre x1,x1 pour une valeur unique}
      end;
  PobjetFonctionDefinieParPrototype=^TobjetFonctionDefinieParPrototype;
	TobjetFonctionDefinieParPrototype=object(TobjetFonction)
      FoncNbVariablesMuettes:byte;
    	FoncnumCR1VarMu:array [1..3] of word;{numéros des CR auxquels on doit affecter les valeurs
    des variables muettes à l'appel de la fonction}
    	FoncEnsAreconstruirePourFonction:byteset;{il s'agit des objets à reconstruire à l'appel
    de la fonction pour un calcul d'image, et non à la construction de la fonction
    par exemple, des objets dépendants des paramètres mais non des variables muettes seront
    reconstruits à la construction de la fonction mais non  à l'appel de la fonction
    Les variables muettes elles-même ne font pas partie de cet ensemble}
      FoncNuCRresultat:word;{il s'agit du numero du réel qui contient la valeur de l'image}
      FoncFigure:PfigureGeoplan;
      foncPremierAcalculerPourImage:byte;
      procedure calculeImage(x,x22,x33:real;var HS:boolean;var y,y2:real);
      end;
  PblocFonction=^TblocFonction;
  TblocFonction=object
    objetFonction:array[1..NbFonctionMax] of PobjetFonction;
    proprietaireFonction:array[1..NbFonctionMax] of boolean;
    function numeroLibre:byte;
    function nombreDeNumerosLibres:byte;
  	end;

procedure disposeFonction(var P:PobjetFonction);
procedure retireFonction(fig:PfigureGeoplan;numOC:byte);
function ajouteObjetFonction(fig:PfigureGeoplan;code:byte):byte;
procedure NewBlocFonction(var P:pointer);
procedure DisposeBlocFonction(var P:pointer);
procedure copieBlocFonction(source:PblocFonction;var dest:pointer);
procedure calculImage(P:PobjetFonction;x,x22,x33:real;var HS:boolean;var y,y2:real);
function indiceDuPremierTerme(fig:PfigureGeoplan;numSuite:byte):integer;
procedure calculeImageFonction(fig:PfigureGeoplan;numFonc:byte;x,x22,x33:real;
	var HS:boolean;var y,y2:real);{fonction ou suite y2 utilisé si valeur complexe, nul sinon}
procedure construitFonctionParExpression(fig:PfigureGeoplan;numOC:byte);
procedure construitFonctionSuiteNonRecurrente(fig:PfigureGeoplan;numOC:byte);
procedure construitFonctionSuiteRecurrente(fig:PfigureGeoplan;numOC:byte);
procedure copieObjetFonction(source:PobjetFonction;var dest:PobjetFonction);
procedure ajouteValeurs(fig:PfigureGeoplan;numFonc:byte;donnee:string;var codeErreur:word);
procedure retireAntecedents(fig:PfigureGeoplan;numFonc:byte;donnee:shortString;codeErreur:word);
procedure calculIndicePremierNul(fig:PfigureGeoplan;numSuite:byte;var HS:boolean;var nPremier:integer);

implementation

uses gpctexpr,gpconstr,gpclose,gpcreobj;

			{méthodes de TblocCalculCommunPlan}
procedure TblocCalculCommunPlan.bcc_calculStandardPlan(var HS:boolean);
begin
case bcc_codOp of
		op_norm:bcc_aff1(hypot(bcc_X1,bcc_Y1)/bcc_valeurUL);
		op_carreScal:bcc_aff1((sqr(bcc_X1)+sqr(bcc_Y1))/sqr(bcc_valeurUL));
		op_somV:bcc_aff2(bcc_X1+bcc_X2,bcc_Y1+bcc_Y2);
		op_diffV:bcc_aff2(bcc_X1-bcc_X2,bcc_Y1-bcc_Y2);
		op_scal:bcc_aff1((bcc_X1*bcc_X2+bcc_Y1*bcc_Y2)/sqr(bcc_valeurUL));
		op_dist:bcc_aff1(hypot(bcc_X2-bcc_X1,bcc_Y2-bcc_Y1)/bcc_valeurUL);
		op_oppV:bcc_aff2(-bcc_X1,-bcc_Y1);
		op_mulV:bcc_aff2(bcc_X1*bcc_X2,bcc_X1*bcc_Y2); {X1 V2}
		op_divV:begin HS:=abs(bcc_X2)<1E-10;
			if not HS then bcc_aff2(bcc_X1/bcc_X2,bcc_Y1/bcc_X2);end; {V1/X2}
		op_biPoint:bcc_aff2(bcc_X2-bcc_X1,bcc_Y2-bcc_Y1);
    else bcc_calculStandard(HS);
  end;
end;
{-----------------------------------------------------------------}
procedure TblocCalculCommunPlan.bcc_boucleCalculExpression(var HS:boolean);
begin bcc_CpB:=bcc_CpBinitial;
while not HS and(bcc_CpB<bcc_CpBmax) do begin bcc_codOp:=bcc_PB[bcc_CpB];inc(bcc_CpB);
	case bcc_codOp of
		201..226:{fonction ou suite antécédent}begin {201 donne PB[4] soit AN1}
      	bcc_NbRaEnvoyer:=bcc_PB[bcc_CpB+1];{récolte des valeurs à envoyer}
      if bcc_NbRaEnvoyer=1 then
      CalculeImageFonction(bccPlan_fig,bcc_PB[bcc_codOp-197],
      	bcc_PR[bcc_PB[bcc_CpB+2]],0,0,HS,bcc_resultatFonction,bcc_resultatFonction2)
      else if bcc_NbRaEnvoyer=2 then
      	CalculeImageFonction(bccPlan_fig,bcc_PB[bcc_codOp-197],bcc_PR[bcc_PB[bcc_CpB+2]],
        	bcc_PR[bcc_PB[bcc_CpB+3]],0,HS,bcc_resultatFonction,bcc_resultatFonction2)
        else CalculeImageFonction(bccPlan_fig,bcc_PB[bcc_codOp-197],bcc_PR[bcc_PB[bcc_CpB+2]],
        bcc_PR[bcc_PB[bcc_CpB+3]],bcc_PR[bcc_PB[bcc_CpB+4]],HS,bcc_resultatFonction,bcc_resultatFonction2);
			if not HS then bcc_aff2(bcc_resultatFonction,bcc_resultatFonction2);end;
    else bcc_calculStandardPlan(HS);
	end;{case codOp}
	if bcc_codOp<=200 then inc(bcc_CpB,NbArg(bcc_codOp)+1) else inc(bcc_CpB,bcc_NbRaEnvoyer+2);
end;{of while}
end;
{-----------------------------------------------------------------}

      {méthodes de TobjetFonction}
procedure TobjetFonction.f_boucleCalculFonction(var HS:boolean);
begin bcc_CpB:=bcc_CpBinitial;
while not HS and(bcc_CpB<bcc_CpBmax) do begin bcc_codOp:=bcc_PB[bcc_CpB];inc(bcc_CpB);
	case bcc_codOp of
		201..226:{fonction ou suite antécédent}begin
    	bcc_NbRaEnvoyer:=bcc_PB[bcc_CpB+1];{récolte des valeurs à envoyer}
      if bcc_NbRaEnvoyer=1 then
      	calculImage(fonctionAntecedent[bcc_codOp-200],bcc_PR[bcc_PB[bcc_CpB+2]],0,0,HS,f_yy,f_yy2)
      else if bcc_NbRaEnvoyer=2 then
      	calculImage(fonctionAntecedent[bcc_codOp-200],bcc_PR[bcc_PB[bcc_CpB+2]],bcc_PR[bcc_PB[bcc_CpB+3]],0,HS,f_yy,f_yy2)
        else calculImage(fonctionAntecedent[bcc_codOp-200],bcc_PR[bcc_PB[bcc_CpB+2]],bcc_PR[bcc_PB[bcc_CpB+3]],bcc_PR[bcc_PB[bcc_CpB+4]],HS,f_yy,f_yy2);
			if not HS then bcc_aff2(f_yy,f_yy2);end;
    else bcc_calculStandardPlan(HS);
	end;{case codOp}
	if bcc_codOp<=200 then inc(bcc_CpB,NbArg(bcc_codOp)+1) else inc(bcc_CpB,bcc_NbRaEnvoyer+2);
end;{of while}
end;
{-----------------------------------------------------------------}

      {méthodes de TobjetFonctionParExpression}
procedure TobjetFonctionParExpression.calculeImage(x,x22,x33:real;var HS:boolean;var y,y2:real);
begin
if fonctionConstante then begin y:=valeurConstante;exit;end;
if fonctionIdentique then begin y:=x;exit;end;
if fonctionIdentique2 then begin y:=x22;exit;end;
if fonctionIdentique3 then begin y:=x33;exit;end;
bcc_PR[4]:=x;bcc_PR[5]:=x22;bcc_PR[6]:=x33;
f_boucleCalculFonction(HS);
if not HS then begin y:=bcc_PR[1];if f_AvaleurComplexe then y2:=bcc_PR[2];end;
end;

      {méthodes de TobjetFonctionSuiteNonRecurrente}
procedure TobjetFonctionSuiteNonRecurrente.calculeIndicePremierNul(var HS:boolean;var nPremier:integer);
var nn:integer;
begin
if suiteConstante then begin HS:=valeurConstante<>0;if not HS then nPremier:=indiceInitial;exit;end;
if suiteIdentique then begin HS:=indiceInitial>0;if not HS then nPremier:=0;exit;end;
for nn:=indiceInitial to integerMax do begin
	bcc_PR[4]:=nn;
	f_boucleCalculFonction(HS);
	if HS then exit;
	if abs(bcc_PR[1])<1E-10 then begin nPremier:=nn;exit;end;
	end;{boucle for}
HS:=true;
end;

procedure TobjetFonctionSuiteNonRecurrente.calculeImage(x,x22,x33:real;var HS:boolean;var y,y2:real);
begin y2:=0;
indiceAcalculer:=roundSecuriteLong(x);
if(abs(x-indiceAcalculer)>1E-6)or(indiceAcalculer<indiceInitial) then begin HS:=true;exit;end;
if suiteConstante then begin y:=valeurConstante;exit;end;
if suiteIdentique then begin y:=x;exit;end;
bcc_PR[4]:=indiceAcalculer;
f_boucleCalculFonction(HS);
if not HS then begin y:=bcc_PR[1];if f_AvaleurComplexe then y2:=bcc_PR[2];end;
end;
			{méthodes de TobjetFonctionSuiteRecurrente}
procedure TobjetFonctionSuiteRecurrente.calculeIndicePremierNul(var HS:boolean;var nPremier:integer);
var indice:integer;
begin
if abs(premierTerme)<1E-10 then begin nPremier:=indiceInitial;exit;end;
if ordre2 and (abs(secondTerme)<1E-10) then begin nPremier:=indiceInitial+1;exit;end;
indiceAcalculer:=integerMax;
if suiteConstante or suiteIdentique or suiteAlternee then begin HS:=true;exit;end;
if (indiceDuPremierTermeHS>0)and(indiceAcalculer>=indiceDuPremierTermeHS) then begin
	HS:=true;exit;end;
{il faut reprendre la	récurrence au départ}
if ordre2 then indiceDuDernierTermeCalcule:=indiceInitial+1
	else indiceDuDernierTermeCalcule:=indiceInitial;
if ordre2 then valeurDuDernierTermeCalcule:=secondTerme
	else valeurDuDernierTermeCalcule:=premierTerme;
if ordre2 then valeurDeLavantDernierTermeCalcule:=premierTerme;
bcc_PR[5]:=valeurDuDernierTermeCalcule;
if ordre2 then bcc_PR[6]:=valeurDeLavantDernierTermeCalcule;
{boucle de récurrence}
for indice:=indiceDuDernierTermeCalcule+1 to indiceAcalculer do begin
	bcc_PR[4]:=indice;
	f_boucleCalculFonction(HS);
	if HS then begin indiceDuPremierTermeHS:=indice;exit;end;
  if ordre2 then bcc_PR[6]:=bcc_PR[5];{avantDernier:=dernier}
  bcc_PR[5]:=bcc_PR[1];{dernier:=nouveau}
  if abs(bcc_PR[1])<1E-10 then begin
    indiceDuDernierTermeCalcule:=indice;valeurDuDernierTermeCalcule:=bcc_PR[1];
    if ordre2 then valeurDeLavantDernierTermeCalcule:=bcc_PR[6];
    nPremier:=indice;exit;end;
  end;{boucle de recurrence}
indiceDuDernierTermeCalcule:=indiceAcalculer;
valeurDuDernierTermeCalcule:=bcc_PR[1];
if ordre2 then valeurDeLavantDernierTermeCalcule:=bcc_PR[6];
HS:=true;
end;

procedure TobjetFonctionSuiteRecurrente.calculeImage(x,x22,x33:real;var HS:boolean;var y,y2:real);
var indice:integer;
begin
indiceAcalculer:=roundSecuriteLong(x);
if(abs(x-indiceAcalculer)>1E-6)or(indiceAcalculer<indiceInitial) then begin HS:=true;exit;end;
if indiceAcalculer=indiceInitial then begin y:=premierTerme;exit;end;
if ordre2 and(indiceAcalculer=indiceInitial+1) then  begin y:=secondTerme;exit;end;
if suiteConstante then begin y:=valeurConstante;exit;end;
if suiteIdentique then begin y:=x;exit;end;
if suiteAlternee then begin{Un=Un-2}
  if ((indiceAcalculer-indiceInitial) mod 2)=0{n=indice initial modulo 2}
					then y:=premierTerme else y:=secondTerme;
	exit;end;
if (indiceDuPremierTermeHS>0)and(indiceAcalculer>=indiceDuPremierTermeHS) then begin
	HS:=true;exit;end;
if indiceAcalculer=indiceDuDernierTermeCalcule then begin y:=valeurDuDernierTermeCalcule;exit;end;
if ordre2 and(indiceAcalculer=indiceDuDernierTermeCalcule-1) then begin
	y:=valeurDeLavantDernierTermeCalcule;exit;end;
if indiceAcalculer<indiceDuDernierTermeCalcule then begin {il faut reprendre la	récurrence au départ}
  if ordre2 then indiceDuDernierTermeCalcule:=indiceInitial+1
		else indiceDuDernierTermeCalcule:=indiceInitial;
	if ordre2 then valeurDuDernierTermeCalcule:=secondTerme
		else valeurDuDernierTermeCalcule:=premierTerme;
	if ordre2 then valeurDeLavantDernierTermeCalcule:=premierTerme;
	end;
bcc_PR[4]:=indiceAcalculer;
bcc_PR[5]:=valeurDuDernierTermeCalcule;
if ordre2 then bcc_PR[6]:=valeurDeLavantDernierTermeCalcule;
{boucle de récurrence}
for indice:=indiceDuDernierTermeCalcule+1 to indiceAcalculer do begin
	bcc_PR[4]:=indice;
	f_boucleCalculFonction(HS);
	if HS then begin indiceDuPremierTermeHS:=indice;exit;end;
  if ordre2 then bcc_PR[6]:=bcc_PR[5];{avantDernier:=dernier}
  bcc_PR[5]:=bcc_PR[1];{dernier:=nouveau}
  end;{boucle de recurrence}
y:=bcc_PR[1];
indiceDuDernierTermeCalcule:=indiceAcalculer;
valeurDuDernierTermeCalcule:=bcc_PR[1];
if ordre2 then valeurDeLavantDernierTermeCalcule:=bcc_PR[6];
end;

			{méthodes de TobjetFonctionDefinieParValeurs}
procedure TobjetFonctionDefinieParValeurs.calculeImage(x,x22,x33:real;var HS:boolean;var y:real);
var numVal:integer;
begin y:=0;
if (nombreDeValeursDefinies=0)or(x<borneInf-1E-6)or(x>borneSup+1E-6) then begin HS:=true;exit;end;
if x<=borneInf then begin y:=image[1];exit;end;
if x>=borneSup then begin y:=image[nombreDeValeursDefinies];exit;end;
numVal:=1;while antecedent[numVal]<x do inc(numVal);
{x est donc compris entre antecedent[numVal-1] et antecedent[numVal]}
if avecInterpolation then
	y:=image[numVal-1]
  +(image[numVal]-image[numVal-1])*(x-antecedent[numVal-1])/(antecedent[numVal]-antecedent[numVal-1])
else if x<antecedent[numVal-1]+1E-6 then y:=image[numVal-1]
else if x>antecedent[numVal]-1E-6 then y:=image[numVal]
else HS:=true;end;
{-----------------------------------------------------------------}
function TobjetFonctionDefinieParValeurs.ajouteValeur(x,y:real):boolean;
var i,numVal:integer;
begin result:=true;
if nombreDeValeursDefinies=0 then begin nombreDeValeursDefinies:=1;
  borneInf:=x;borneSup:=x;antecedent[1]:=x;image[1]:=y;exit;end;
if x>borneSup+1E-6 then begin {cas courant où les valeurs sont ajoutées par ordre d'antécédent croissant}
  if nombreDeValeursDefinies=NbValeursMax then begin result:=false;exit;end;
  inc(nombreDeValeursDefinies);borneSup:=x;antecedent[nombreDeValeursDefinies]:=x;
  image[nombreDeValeursDefinies]:=y;exit;end;
if x<borneInf-1E-6 then begin {cas où les valeurs sont ajoutées par ordre d'antécédent décroissant}
  if nombreDeValeursDefinies=NbValeursMax then begin result:=false;exit;end;
  inc(nombreDeValeursDefinies);borneInf:=x;
  for i:=nombreDeValeursDefinies downto 2 do begin antecedent[i]:=antecedent[i-1];image[i]:=image[i-1];end;
  antecedent[1]:=x;image[1]:=y;exit;end;
if x>borneSup-1E-6 then begin image[nombreDeValeursDefinies]:=y;exit;end;{redéfinition}
if x<borneInf+1E-6 then begin image[1]:=y;exit;end;{redéfinition}
{on a donc une valeur intermédiaire éventuellement déjà définie}
numVal:=1;while antecedent[numVal]<x do inc(numVal);
{x est donc compris entre antecedent[numVal-1] et antecedent[numVal]}
if x<antecedent[numVal-1]+1E-6 then image[numVal-1]:=y{redéfinition}
else if x>antecedent[numVal]-1E-6 then image[numVal]:=y{redéfinition}
else begin {valeur à ajouter}
  if nombreDeValeursDefinies=NbValeursMax then begin result:=false;exit;end;
  inc(nombreDeValeursDefinies);
  for i:=nombreDeValeursDefinies downto numVal+1 do begin
  	antecedent[i]:=antecedent[i-1];image[i]:=image[i-1];end;
  antecedent[numVal]:=x;image[numVal]:=y;
	end;
end;
{-----------------------------------------------------------------}
procedure TobjetFonctionDefinieParValeurs.retireValeurs(xx1,xx2:real);
var i,numVal1,numVal2:integer;xx3:real;
begin if nombreDeValeursDefinies=0 then exit;
if xx1>xx2 then begin xx3:=xx1;xx1:=xx2;xx2:=xx3;end;
if (xx1>borneSup+1E-6)or(xx2<borneInf-1E-6) then exit;
numVal1:=1;numVal2:=nombreDeValeursDefinies;
while xx1>antecedent[numVal1]+1E-6 do inc(numVal1);
while xx2<antecedent[numVal2]-1E-6 do dec(numVal2);
if numVal2<numVal1 then exit;
if numVal2<nombreDeValeursDefinies then for i:=numVal2+1 to nombreDeValeursDefinies do begin
  antecedent[i-(numVal2-numVal1+1)]:=antecedent[i];image[i-(numVal2-numVal1+1)]:=image[i];end;
dec(nombreDeValeursDefinies,numVal2-numVal1+1);
if nombreDeValeursDefinies=0 then exit;
borneInf:=antecedent[1];borneSup:=antecedent[nombreDeValeursDefinies];
end;
{-----------------------------------------------------------------}

{méthodes de TobjetFonctionDefinieParPrototype}
procedure TobjetFonctionDefinieParPrototype.calculeImage(x,x22,x33:real;var HS:boolean;var y,y2:real);
var i:byte;
begin with foncFigure^ do begin CR[foncNumCR1varMu[1]]:=x;
  if OC[NbOC].genre=ge_complexe then CR[foncNumCR1varMu[1]+1]:=x22;
if foncNbVariablesMuettes>1 then CR[foncNumCR1varMu[2]]:=x22;
if foncNbVariablesMuettes>2 then CR[foncNumCR1varMu[3]]:=x33;
for i:=foncPremierAcalculerPourImage to NbOC do
	if i in foncEnsAreconstruirePourFonction then construitObjet(foncFigure,i);
HS:=OC[NbOC].HS;
if not HS then begin y:=CR[foncNuCRresultat];
  if OC[NbOC].genre=ge_complexe then y2:=CR[foncNuCRresultat+1] else y2:=0;end; 
end;end;
{-----------------------------------------------------------------}

			{méthodes de TblocFonction}
function TblocFonction.numeroLibre:byte;
var numFonction:byte;
begin numFonction:=0;
repeat inc(numFonction) until
	(numFonction>NbFonctionMax)or(objetFonction[numFonction]=nil);
if numFonction>NbFonctionMax then numFonction:=0;
result:=numFonction;end;
{-----------------------------------------------------------------}
function TblocFonction.nombreDeNumerosLibres:byte;
var i,nbFonction:byte;
begin nbFonction:=0;
for i:=1 to NbFonctionMax do if objetFonction[i]=nil then inc(nbFonction);
result:=nbFonction;end;
{-----------------------------------------------------------------}
           {procedures de gestion multitypes}
procedure disposeFonction(var P:PobjetFonction);
var i:byte;
begin if P=nil then exit;
case P^.typeFonction of
	typFct_parExpression:begin with PobjetFonctionParExpression(P)^ do
    for i:=1 to NbFonctionAntecedentMax do if (fonctionAntecedent[i]<>nil)and proprietaireAntecedent[i]
     	then disposeFonction(fonctionAntecedent[i]);
    dispose(PobjetFonctionParExpression(P));end;
  typFct_suiteNonRecurrente:begin with PobjetFonctionSuiteNonRecurrente(P)^ do
    for i:=1 to NbFonctionAntecedentMax do if (fonctionAntecedent[i]<>nil)and proprietaireAntecedent[i]
     	then disposeFonction(fonctionAntecedent[i]);
    dispose(PobjetFonctionSuiteNonRecurrente(P));end;
  typFct_suiteRecurrente:begin with PobjetFonctionSuiteRecurrente(P)^ do
    for i:=1 to NbFonctionAntecedentMax do if (fonctionAntecedent[i]<>nil)and proprietaireAntecedent[i]
     	then disposeFonction(fonctionAntecedent[i]);
    dispose(PobjetFonctionSuiteRecurrente(P));end;
  typFct_fonctionDefinieParValeurs:dispose(PobjetFonctionDefinieParValeurs(P));
  typFct_fonctionDefinieParPrototype:begin with PobjetFonctionDefinieParPrototype(P)^ do
    if foncFigure<>nil then detruitFigure(foncFigure);
  	dispose(PobjetFonctionDefinieParPrototype(P));end;
  else dispose(P);
	end;
P:=nil;end;
{-----------------------------------------------------------------}
procedure NewEtInitFonction(typFct:byte;var P:PobjetFonction);
var i:byte;
begin if P<>nil then disposeFonction(P);
case typFct of
	typFct_parExpression:begin new(PobjetFonctionParExpression(P));
    with PobjetFonctionParExpression(P)^ do for i:=1 to NbFonctionAntecedentMax do begin
    	fonctionAntecedent[i]:=nil;proprietaireAntecedent[i]:=false;end;end;
  typFct_suiteNonRecurrente:begin new(PobjetFonctionSuiteNonRecurrente(P));
    with PobjetFonctionSuiteNonRecurrente(P)^ do for i:=1 to NbFonctionAntecedentMax do begin
    	fonctionAntecedent[i]:=nil;proprietaireAntecedent[i]:=false;end;end;
  typFct_suiteRecurrente:begin new(PobjetFonctionSuiteRecurrente(P));
    with PobjetFonctionSuiteRecurrente(P)^ do for i:=1 to NbFonctionAntecedentMax do begin
    	fonctionAntecedent[i]:=nil;proprietaireAntecedent[i]:=false;end;end;
  typFct_fonctionDefinieParValeurs:begin new(PobjetFonctionDefinieParValeurs(P));
    PobjetFonctionDefinieParValeurs(P)^.nombreDeValeursDefinies:=0;end;
  typFct_fonctionDefinieParPrototype:begin new(PobjetFonctionDefinieParPrototype(P));
    PobjetFonctionDefinieParPrototype(P)^.foncFigure:=nil;end;
  else new(P);
	end;
P^.typeFonction:=typFct;P^.indiceInitial:=0;P^.bcc_initBlocCalculCommun;
end;
{-----------------------------------------------------------------}
procedure DisposeBlocFonction(var P:pointer);
var i:byte;
begin if P=nil then exit;
with PblocFonction(P)^ do for i:=1 to NbFonctionMax do
	if (objetFonction[i]<>nil)and proprietaireFonction[i] then disposeFonction(objetFonction[i]);
dispose(PBlocFonction(P));P:=nil;end;
{-----------------------------------------------------------------}
procedure NewBlocFonction(var P:pointer);
var i:byte;
begin if P<>nil then disposeBlocFonction(P);P:=New(PblocFonction);
with PBlocFonction(P)^ do for i:=1 to NbFonctionMax do begin objetFonction[i]:=nil;
	proprietaireFonction[i]:=false;end;end;
{-----------------------------------------------------------------}
procedure copieObjetFonction(source:PobjetFonction;var dest:PobjetFonction);
var i:byte;
begin newEtInitFonction(source^.typeFonction,dest);
case source^.typeFonction of
	typFct_parExpression:begin
    PobjetFonctionParExpression(dest)^:=PobjetFonctionParExpression(source)^;
  	for i:=1 to NbFonctionAntecedentMax do begin
      PobjetFonctionParExpression(dest)^.proprietaireAntecedent[i]:=false;
  		PobjetFonctionParExpression(dest)^.fonctionAntecedent[i]:=nil;end;
  	with PObjetfonctionParExpression(source)^ do
  	for i:=1 to NbFonctionAntecedentMax do if fonctionAntecedent[i]<>nil then begin
      copieObjetFonction
      	(fonctionAntecedent[i],PobjetFonctionParExpression(dest)^.fonctionAntecedent[i]);
      PobjetFonctionParExpression(dest)^.proprietaireAntecedent[i]:=true;end;
    end;
  typFct_suiteNonRecurrente:begin
    PobjetFonctionSuiteNonRecurrente(dest)^:=PobjetFonctionSuiteNonRecurrente(source)^;
    for i:=1 to NbFonctionAntecedentMax do begin
      PobjetFonctionSuiteNonRecurrente(dest)^.proprietaireAntecedent[i]:=false;
  		PobjetFonctionSuiteNonRecurrente(dest)^.fonctionAntecedent[i]:=nil;end;
  	with PObjetfonctionSuiteNonRecurrente(source)^ do
  	for i:=1 to NbFonctionAntecedentMax do if fonctionAntecedent[i]<>nil then begin
    	copieObjetFonction
      	(fonctionAntecedent[i],PobjetFonctionSuiteNonRecurrente(dest)^.fonctionAntecedent[i]);
      PobjetFonctionSuiteNonRecurrente(dest)^.proprietaireAntecedent[i]:=true;end;
    end;
  typFct_suiteRecurrente:begin
    PobjetFonctionSuiteRecurrente(dest)^:=PobjetFonctionSuiteRecurrente(source)^;
  	for i:=1 to NbFonctionAntecedentMax do begin
      PobjetFonctionSuiteRecurrente(dest)^.proprietaireAntecedent[i]:=false;
  		PobjetFonctionSuiteRecurrente(dest)^.fonctionAntecedent[i]:=nil;end;
  	with PObjetfonctionSuiteRecurrente(source)^ do
  	for i:=1 to NbFonctionAntecedentMax do if fonctionAntecedent[i]<>nil then begin
    	copieObjetFonction
      	(fonctionAntecedent[i],PobjetFonctionSuiteRecurrente(dest)^.fonctionAntecedent[i]);
      PobjetFonctionSuiteRecurrente(dest)^.proprietaireAntecedent[i]:=true;end;
    end;
  typFct_fonctionDefinieParValeurs:
  	PobjetFonctionDefinieParValeurs(dest)^:=PobjetFonctionDefinieParValeurs(source)^;
  typFct_fonctionDefinieParPrototype:begin
  	PobjetFonctionDefinieParPrototype(dest)^:=PobjetFonctionDefinieParPrototype(source)^;
    PobjetFonctionDefinieParPrototype(dest)^.foncFigure:=nil;
    dupliqueFigurePourFonctionDefinieParPrototype(
    	PobjetFonctionDefinieParPrototype(source)^.foncFigure,
      PobjetFonctionDefinieParPrototype(dest)^.foncFigure);
    end;
  else dest^:=source^;
	end;
end;
{-----------------------------------------------------------------}
procedure copieBlocFonction(source:PblocFonction;var dest:pointer);
var i:byte;
begin newBlocFonction(dest);
for i:=1 to NbFonctionMax do if source.objetFonction[i]<>nil then begin
	copieObjetFonction(source.objetFonction[i],PblocFonction(dest).objetFonction[i]);
  PblocFonction(dest).proprietaireFonction[i]:=true;end;
end;
{-----------------------------------------------------------------}
procedure calculIndicePremierNul(fig:PfigureGeoplan;numSuite:byte;var HS:boolean;var nPremier:integer);
var P:PobjetFonction;
begin with fig^,PblocFonction(blocFonctions)^ do begin P:=objetFonction[OC[numSuite].nuFonction];
if P=nil then begin HS:=true;exit;end;
case P^.typeFonction of
  typFct_suiteNonRecurrente:PobjetFonctionSuiteNonRecurrente(P)^.calculeIndicePremierNul(HS,nPremier);
  typFct_suiteRecurrente:PobjetFonctionSuiteRecurrente(P)^.calculeIndicePremierNul(HS,nPremier);
  else HS:=true;end;
	end;
end;
{-----------------------------------------------------------------}
procedure calculImage(P:PobjetFonction;x,x22,x33:real;var HS:boolean;var y,y2:real);
begin y2:=0;if P=nil then begin HS:=true;y:=0;exit;end;
case P^.typeFonction of
  typFct_parExpression:PobjetFonctionParExpression(P)^.calculeImage(x,x22,x33,HS,y,y2);
  typFct_suiteNonRecurrente:PobjetFonctionSuiteNonRecurrente(P)^.calculeImage(x,x22,x33,HS,y,y2);
  typFct_suiteRecurrente:PobjetFonctionSuiteRecurrente(P)^.calculeImage(x,x22,x33,HS,y,y2);
  typFct_fonctionDefinieParValeurs:PobjetFonctionDefinieParValeurs(P)^.calculeImage(x,x22,x33,HS,y);
  typFct_fonctionDefinieParPrototype:PobjetFonctionDefinieParPrototype(P)^.calculeImage(x,x22,x33,HS,y,y2);
  else begin HS:=true;y:=0;end;
	end;
end;
{-----------------------------------------------------------------}
procedure calculeImageFonction(fig:PfigureGeoplan;numFonc:byte;x,x22,x33:real;
	var HS:boolean;var y,y2:real);
begin with fig^,PblocFonction(blocFonctions)^ do
calculImage(objetFonction[OC[numFonc].nuFonction],x,x22,x33,HS,y,y2);end;
{-----------------------------------------------------------------}
procedure retireFonction(fig:PfigureGeoplan;numOC:byte);
begin with fig^,PblocFonction(blocFonctions)^,OC[numOC] do
if (genre in [ge_suite,ge_fonction,ge_fonctionA2variables,ge_fonctionA3variables,
  ge_fonctionDeCdansC])and(nuFonction<>0)
  then begin
 	if proprietaireFonction[nuFonction] then disposeFonction(objetFonction[nuFonction]);
  objetFonction[nuFonction]:=nil;
  proprietaireFonction[nuFonction]:=false;
  nuFonction:=0;
end;end;
{-----------------------------------------------------------------}
function ajouteObjetFonction(fig:PfigureGeoplan;code:byte):byte;
var numFonction,typeFonc:byte;
begin with fig^,PblocFonction(blocFonctions)^ do begin
numFonction:=numeroLibre;result:=numFonction;
if numFonction=0 then exit;
case code of
  cm_fonctionNumerique,cm_fonctionExpression2var,cm_fonctionExpression3var,
  cm_fonctionDeCdansC:
  	typeFonc:=typFct_parExpression;
  cm_fonctionDefinieParValeurs:typeFonc:=typFct_fonctionDefinieParValeurs;
  cm_suiteNonRecurrente:typeFonc:=typFct_suiteNonRecurrente;
  cm_suiteRecurrenteDordre1,cm_suiteRecurrenteDordre2:typeFonc:=typFct_suiteRecurrente;
  cm_fonction1variableParPrototype,cm_fonction2variablesParPrototype,
  cm_fonction3variablesParPrototype,cm_fonctionDeCdansCparPrototype
    :typeFonc:=typFct_fonctionDefinieParPrototype;
  else typeFonc:=typFct_fonctionOuSuiteDonnee;
  end;
newEtInitFonction(typeFonc,objetFonction[numFonction]);
proprietaireFonction[numFonction]:=true;
end;end;
{-----------------------------------------------------------------}
procedure construitFonctionParExpression(fig:PfigureGeoplan;numOC:byte);
var j:word;i,nu:byte;
begin with fig^,OC[numOC],EX[EX1(numOC)],PblocFonction(blocFonctions)^,
 PobjetFonctionParExpression(objetFonction[nuFonction])^ do begin
for i:=1 to NbFonctionAntecedentMax do if fonctionAntecedent[i]<>nil
     	then begin if proprietaireAntecedent[i] then disposeFonction(fonctionAntecedent[i]);
      proprietaireAntecedent[i]:=false;fonctionAntecedent[i]:=nil;end;
fonctionConstante:=constante;fonctionIdentique:=false;
fonctionIdentique2:=false;fonctionIdentique3:=false;
f_AvaleurComplexe:=code=cm_fonctionDeCdansC;
if fonctionConstante then begin valeurConstante:=CR1(numOC);exit;end;
{on récupère la pile des bytes dans le tableau des BC}
	j:=EXnuBC;for i:=1 to EXnoBC do begin bcc_PB[i]:=BC[j];inc(j);end;
	NbparamC:=bcc_PB[2];NbVar:=bcc_PB[3];
if EXnoBC<NbParamC+NbVar+5 {pas de calculs: x=a ou x=t1 ou x=t2 ou x=t3} then begin
		if NbParamC=1{x=a} then begin fonctionConstante:=true;
    	valeurConstante:=CR1(bcc_PB[4]);end
    else begin{x=t1 ou x=t2 ou x=t3}
      case bcc_PB[4] of
      	1:fonctionIdentique:=true;
      	2:fonctionIdentique2:=true;
      	3:fonctionIdentique3:=true;
        end;
      end;
    exit;end;
{  préparation de la pile des réels}
for i:=1 to EXnoCT do bcc_PR[i+12]:=CTEX[EXnuCT+i-1]; {récupère constantes}
j:=40;{récupération des valeurs des paramètres antécédents}
for i:=1 to NbParamC do begin
		nu:=bcc_PB[3+i]; {numéro du ième antécédent}
		if OC[nu].genre in [ge_fonction,ge_suite,ge_fonctionA2variables,ge_fonctionA3variables,
      ge_fonctionDeCdansC] then begin
      fonctionAntecedent[i]:=objetFonction[OC[nu].nuFonction];
      proprietaireAntecedent[i]:=false;
    	continue;
      end;
		inc(j);bcc_PR[j]:=CR1(nu);
		if OC[nu].genre in [ge_point,ge_vecteur,ge_complexe] then begin
			inc(j);bcc_PR[j]:=CR2(nu);end; {2° coordonnée enregistrée}
		end;
bcc_CpBinitial:=NbParamC+NbVar+4;bcc_CpBmax:=ExNoBC;
bcc_ValeurUL:=UniteDeLongueur(numOC);
end;end;
{-----------------------------------------------------------------}
procedure construitFonctionSuiteNonRecurrente(fig:PfigureGeoplan;numOC:byte);
var j:word;i,nu:byte;
begin with fig^,OC[numOC],EX[EX2(numOC)],PblocFonction(blocFonctions)^,
 PobjetFonctionSuiteNonRecurrente(objetFonction[nuFonction])^ do begin
for i:=1 to NbFonctionAntecedentMax do if fonctionAntecedent[i]<>nil
     	then begin if proprietaireAntecedent[i] then disposeFonction(fonctionAntecedent[i]);
      proprietaireAntecedent[i]:=false;fonctionAntecedent[i]:=nil;end;
indiceInitial:=round(CR1(numOC));
f_AvaleurComplexe:=false;
suiteConstante:=constante;suiteIdentique:=false;
if suiteConstante then begin valeurConstante:=CR2(numOC);exit;end;
{on récupère la pile des bytes dans le tableau des BC}
	j:=EXnuBC;for i:=1 to EXnoBC do begin bcc_PB[i]:=BC[j];inc(j);end;
	NbparamC:=bcc_PB[2];NbVar:=bcc_PB[3];
if EXnoBC<NbParamC+NbVar+5 {pas de calculs: Un=a ou Un=n} then begin
		if NbParamC=1{Un=a} then begin suiteConstante:=true;valeurConstante:=CR1(bcc_PB[4]);end
    else {Un=n}suiteIdentique:=true;
    exit;end;
{  préparation de la pile des réels}
for i:=1 to EXnoCT do bcc_PR[i+12]:=CTEX[EXnuCT+i-1]; {récupère constantes}
j:=40;{récupération des valeurs des paramètres antécédents}
for i:=1 to NbParamC do begin
		nu:=bcc_PB[3+i]; {numéro du ième antécédent}
		if OC[nu].genre in [ge_fonction,ge_suite,ge_fonctionA2variables,ge_fonctionA3variables,
      ge_fonctionDeCdansC] then begin
      fonctionAntecedent[i]:=objetFonction[OC[nu].nuFonction];
      proprietaireAntecedent[i]:=false;
    	continue;
      end;
		inc(j);bcc_PR[j]:=CR1(nu);
		if OC[nu].genre in [ge_point,ge_vecteur,ge_complexe] then begin
			inc(j);bcc_PR[j]:=CR2(nu);end; {2° coordonnée enregistrée}
		end;
bcc_CpBinitial:=NbParamC+NbVar+4;bcc_CpBmax:=ExNoBC;
bcc_ValeurUL:=UniteDeLongueur(numOC);
end;end;
{-----------------------------------------------------------------}
procedure construitFonctionSuiteRecurrente(fig:PfigureGeoplan;numOC:byte);
var j:word;i,nu:byte;
begin with fig^,OC[numOC],EX[EX2(numOC)],PblocFonction(blocFonctions)^,
 PobjetFonctionSuiteRecurrente(objetFonction[nuFonction])^ do begin
for i:=1 to NbFonctionAntecedentMax do if fonctionAntecedent[i]<>nil
     	then begin if proprietaireAntecedent[i] then disposeFonction(fonctionAntecedent[i]);
      proprietaireAntecedent[i]:=false;fonctionAntecedent[i]:=nil;end;
indiceInitial:=round(CR1(numOC));
suiteConstante:=constante;suiteIdentique:=false;suiteAlternee:=false;
ordre2:=code=cm_suiteRecurrenteDordre2;
premierTerme:=CR6(numOC);if ordre2 then secondTerme:=CR7(numOC);
indiceDuPremierTermeHS:=0;
f_AvaleurComplexe:=false;
if ordre2 then indiceDuDernierTermeCalcule:=indiceInitial+1
	else indiceDuDernierTermeCalcule:=indiceInitial;
if ordre2 then valeurDuDernierTermeCalcule:=secondTerme
	else valeurDuDernierTermeCalcule:=premierTerme;
if ordre2 then valeurDeLavantDernierTermeCalcule:=premierTerme;
if suiteConstante then begin valeurConstante:=CR2(numOC);exit;end;
{on récupère la pile des bytes dans le tableau des BC}
	j:=EXnuBC;for i:=1 to EXnoBC do begin bcc_PB[i]:=BC[j];inc(j);end;
	NbparamC:=bcc_PB[2];NbVar:=bcc_PB[3];
if EXnoBC<NbParamC+NbVar+5 {pas de calculs: Un=a ou Un=n ou Un=Un-1 ou Un=Un-2} then begin
		if NbParamC=1{Un=a} then begin suiteConstante:=true;valeurConstante:=CR1(bcc_PB[4]);end
    else {Un=n ou Un=Un-1 ou Un=Un-2}case bcc_PB[EXnoBC] of{numéro de la première valeur recue à prendre}
      1:{Un=n}suiteIdentique:=true;
      2:{Un=Un-1}begin suiteConstante:=true;
      	if ordre2 then valeurConstante:=secondTerme else valeurConstante:=premierTerme;
        end;
      3:{Un=Un-2}suiteAlternee:=true;
      end;
    exit;end;
{  préparation de la pile des réels}
for i:=1 to EXnoCT do bcc_PR[i+12]:=CTEX[EXnuCT+i-1]; {récupère constantes}
j:=40;{récupération des valeurs des paramètres antécédents}
for i:=1 to NbParamC do begin
		nu:=bcc_PB[3+i]; {numéro du ième antécédent}
		if OC[nu].genre in [ge_fonction,ge_suite,ge_fonctionA2variables,ge_fonctionA3variables,
      ge_fonctionDeCdansC] then begin
      fonctionAntecedent[i]:=objetFonction[OC[nu].nuFonction];
      proprietaireAntecedent[i]:=false;
    	continue;
      end;
		inc(j);bcc_PR[j]:=CR1(nu);
		if OC[nu].genre in [ge_point,ge_vecteur,ge_complexe] then begin
			inc(j);bcc_PR[j]:=CR2(nu);end; {2° coordonnée enregistrée}
		end;
bcc_CpBinitial:=NbParamC+NbVar+4;bcc_CpBmax:=ExNoBC;
bcc_ValeurUL:=UniteDeLongueur(numOC);
end;end;
{-----------------------------------------------------------------}
function indiceDuPremierTerme(fig:PfigureGeoplan;numSuite:byte):integer;
begin with fig^,PblocFonction(blocFonctions)^ do
result:=objetFonction[OC[numSuite].nuFonction].indiceInitial;end;
{-----------------------------------------------------------------}
procedure ajouteValeurs(fig:PfigureGeoplan;numFonc:byte;donnee:string;var codeErreur:word);
var couple,antecedent,image:mot;profPar:integer;i,po,po2,nu:byte;x,y:real;
	correct:boolean;
	function posCoupe:byte;
	var j:byte;
	begin profPar:=0;
	for j:=1 to length(donnee) do case donnee[j] of
	'(':inc(profPar);
	')':begin dec(profPar);
		if profPar=0 then begin posCoupe:=j+1;exit;end;end;
		end;
	posCoupe:=0;end;
begin with fig^,PblocFonction(blocFonctions)^,
PobjetFonctionDefinieParValeurs(objetFonction[numFonc])^ do begin
while (donnee<>'')and(codeErreur<er_lim) do begin
	while (donnee<>'')and(donnee[1] in [' ',',']) do delete(donnee,1,1);
	if donnee='' then break;
	po:=posCoupe;{on recherche la fin de parenthèse}
	if po=0 then begin codeErreur:=er_syntaxeIncorrecte;break;end;
	couple:=copy(donnee,1,po-1);
	delete(donnee,1,po-1);
	if couple[1]<>'(' then begin codeErreur:=er_syntaxeIncorrecte;break;end;
	{on retire les parenthèses}
	delete(couple,1,1);delete(couple,length(couple),1);
	if couple='' then begin codeErreur:=er_donneeManquante;break;end;
	{on recherche la virgule entre antécédent et image}
  po:=0;profPar:=0;
	for i:=1 to length(couple) do case couple[i] of
	'(':inc(profPar);
	',':if profPar=0 then begin po:=i;break;end;
	')':dec(profPar);
	end;
	if po=0 then begin codeErreur:=er_syntaxeIncorrecte;break;end;
  if executionDeParagrapheProgrammeurEnCours then begin
  	calculValeurDonnee(fig,copy(couple,1,po-1),1,x,codeErreur);
    correct:=codeErreur=0;
    end else x:=valeurControlee(copy(couple,1,po-1),correct);
  if not correct then begin nomConteste:=couple;codeErreur:=er_valeurIncorrecte;break;end;
  if executionDeParagrapheProgrammeurEnCours then begin
  	calculValeurDonnee(fig,copy(couple,po+1,length(couple)-po),1,y,codeErreur);
    correct:=codeErreur=0;
    end else y:=valeurControlee(copy(couple,po+1,length(couple)-po),correct);
  if not correct then begin nomConteste:=couple;codeErreur:=er_valeurIncorrecte;break;end;
  correct:=ajouteValeur(x,y);
  if not correct then begin codeErreur:=er_structureSaturee;break;end;
	end;

end;end;
{-----------------------------------------------------------------}
procedure retireAntecedents(fig:PfigureGeoplan;numFonc:byte;donnee:shortString;codeErreur:word);
var po:byte;bout:mot;xx1,xx2:real;
begin with fig^,PblocFonction(blocFonctions)^,
PobjetFonctionDefinieParValeurs(objetFonction[numFonc])^ do begin
donnee:=retireBlanc(donnee);if donnee='' then exit;donnee:=donnee+',';
remplace(donnee,'-inf',chaine(borneInf));
remplace(donnee,'+inf',chaine(borneSup));
repeat bout:=copy(donnee,1,pos(',',donnee));
	delete(donnee,1,length(bout));
  delete(bout,length(bout),1);
  while pos('...',bout)>0 do delete(bout,pos('...',bout),1);
  po:=pos('..',bout);
  if po=0 then begin calculValeurDonnee(fig,bout,1,xx1,codeErreur);
    if codeErreur>0 then exit;xx2:=xx1;
  end else begin calculValeurDonnee(fig,copy(bout,1,po-1),1,xx1,codeErreur);
    if codeErreur>0 then exit;
    calculValeurDonnee(fig,copy(bout,po+2,length(bout)-po-1),1,xx2,codeErreur);
    if codeErreur>0 then exit;
    end;
  retireValeurs(xx1,xx2);
until donnee='';
end;end;
{-----------------------------------------------------------------}
initialization
end.
