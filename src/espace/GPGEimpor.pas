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
{version du 05-01-2003}
unit GPGEimpor;
{unite d'importation pour GE32}
interface

uses Windows,graphics,baseType;

type PItemChaineMath=^TItemChaineMath;
		TItemChaineMath=object
		LongG,AudessusG,AudessousG:integer;
		{correspondant à l'encombrement de l'écriture de la chaîne}
		LaChaine:ANSIstring;
		{le texte proprement dit}
		constructor init(m:ANSIstring);
		Procedure Dessine(DC:HDC;x,y:real;ColExp,ColTexte:integer);
		end;
  const {dllPlan='GP32.DLL';{}
  dllPlan='Geoplan.dll';{}

function GPTableDesVariablesPartagees:PtableDesVariablesPartagees;external dllPlan;
procedure inscription(blocImportRecu:PblocImport);external dllPlan;
procedure desinscription(numeroDinscription:integer);external dllPlan;
function GPalerteEnCours:boolean;external dllPlan;
function larg:byte;external dllPlan;
function haut:byte;external dllPlan;
procedure GEexpformTailleTypCol(DC:hDC;m:string;ht,vt:real;Taille:FontTaille;
					TypExp:FontType;scolExp:integer);
{procedure ExpFormTailleTypCol(DC:hDC;m:string;ht,vt:real;Taille:FontTaille;
					var TypExp:FontType;var colExp:integer);}external dllPlan;
procedure expformTexteColExpColTxtTypExpTypTxtTaille(DC:HDC;texte:Pchar;ht,vt:real;
ColExp,ColTxt:integer;TypExp,TypTxt:FontType;Taille:FontTaille);external dllPlan;
{procedure ExpForm(DC:HDC;m:string;ht,vt:real);external dllPlan;}
procedure expformTexte(DC:HDC;texte:Pchar;ht,vt:real);external dllPlan;
function CouleurTexte:integer;external dllPlan;
procedure EmessG(DC:HDC;m:string;x,y:real);external dllPlan;
procedure EncombrementExpG(m:string;var yHaut,yBas,xLong:integer;var OKsyntax:boolean);external dllPlan;
procedure SetTexteCoul(DC:hDC;col:integer);external dllPlan;
procedure SetFontTailleEtType(Taille:FontTaille;aFontType:FontType);external dllPlan;
procedure SetFontTaille(Taille:FontTaille);external dllPlan;
procedure EmessStylePave(Dc:hDC;m:string;X1,Y1,X2,Y2:real;
	 colTexte,colFond:integer;aFontType:FontType);external dllPlan;
procedure DessineRectangle(DC:HDC;X1,Y1,X2,Y2:real;epaisseur:byte;col:integer);external dllPlan;
procedure EncombrementExp(m:string;var audessus,audessous,longueur:real;var OKsyntax:boolean);external dllPlan;
procedure EncomBrementTexteG(texte:Pchar;var yHaut,yBas,xLong:integer);external dllPlan;
procedure ExpFormColExpColTxtTypExpTypTxtTaille(DC:HDC;m:string;ht,vt:real;
					var ColExp,ColTxt:integer;var TypExp,TypTxt:FontType;Taille:FontTaille);external dllPlan;
procedure DessineSegment(DC:HDC;X1,Y1,X2,Y2:real;epaisseur:integer;col:integer);external dllPlan;
procedure montreExpression(fenetreAppelante:hwnd;expression:string;xg,yh:integer);external dllPlan;
procedure fermeFenetreExpression;external dllPlan;
function expressionSecondaireActive:boolean;external dllPlan;
procedure afficheInfoObj(Xsouris,Ysouris:integer;texte:string);external dllPlan;
procedure fermeInfoObj;external dllPlan;
function testeEgaliteEnsembles(chA,chB:string;tolerance:byte):byte;external dllPlan;
function GPphraseDeNumero(numeroPhrase:word):string;external dllPlan;
function GPEnregistreTexte(texte:pchar;NomComplet:string):boolean;external dllPlan;
function GPEnregistreTexteSous(texte:pchar;NomDorigine,suffixe:string):string;external dllPlan;
procedure GPappliqueLangue(langue:word);external dllPlan;
function GPalerte(TexteAafficher:Pchar;Titre,texteBoutons:string):smallint;external dllPlan;
{procedures et fonctions de GP32 destinées à être exportées immédiatement
pour GP0 et GE0 sans être utilisées par GE32 (elles sont en stdcall)}
Function GP32NumeroVersion:LongInt;stdcall;external dllPlan;
Function GPCreeFigEtRenvoieNumero(FenetreHote:Hwnd;NomDuFichier,TexteDeLaFigure,
	Initialisation:PChar):smallint;stdcall;external dllPlan;
procedure GPCreeFig(NumeroFig:smallint;NomDuFichier,TexteDeLaFigure,
	Initialisation:PChar);stdcall;external dllPlan;
Procedure GPDetruitFigure(NumeroFig:smallint);stdcall;external dllPlan;
procedure GPSize(NumeroFig:smallint;FenetreControle:hwnd);stdcall;external dllPlan;
Procedure GPRedessineBrutal(NumeroFig:smallint);stdcall;external dllPlan;
procedure GPExecuteCommande(NumeroFig:smallint;NomCommande:Pchar);stdcall;external dllPlan;
function GPValeurScalaireDouble(NumeroFig:smallint;Scal:Pchar):Double;stdcall;external dllPlan;
procedure GPCopierDessin(NumeroFig:smallint);stdcall;external dllPlan;
procedure GPCopierDessinAjuste(NumeroFig,LargeurImage:smallint);stdcall;external dllPlan;
function GPTexteFigure(NumeroFig:smallint):LongInt;stdcall;external dllPlan;
procedure EcritExpr(DC:HDC;P:Pchar;x,y:word);stdcall;external dllPlan;
function ParamEncombr(Expr:Pchar):LongInt;stdcall;external dllPlan;
function GPAffecteScalaire(NumeroFig:smallint;NomScalaire:Pchar;Valeur:Double):word;stdcall;external dllPlan;
Procedure GPChangeCouleurFondFigure(NumeroFig:smallint;Couleur:LongInt);stdcall;external dllPlan;
function GPNomLibreActif(NumeroFig:smallint):LongInt;stdcall;external dllPlan;
function GPDernierLibreBouge(NumeroFig:smallint):LongInt;stdcall;external dllPlan;
function GPObjetValide(NumeroFig:smallint;NomObjet:Pchar):byte;stdcall;external dllPlan;
procedure GPRepeintFigure(numFig:smallint;DCfourni:hDC);stdcall;external dllPlan;
procedure GPMouseDown(numFig,button,Shift:smallint;X,Y:single);stdcall;external dllPlan;
Procedure GPDessineFigureEnTexte(DC:hDC;Largeur,hauteur:Longint;texte:Pchar);stdcall;external dllPlan;
Procedure CurseurGP(NomCurseur:Pchar);stdcall;external dllPlan;
function GPHandleSurPhraseDeNumero(NumeroPhrase:word):LongInt;stdcall;external dllPlan;
function GPHandleSurligneCreation(NumeroFigure:SmallInt;NomObjet:Pchar):LongInt;stdcall;external dllPlan;
function GPfournitHandleSurTexte(numeroFigure:smallInt;texte:Pchar):Longint;stdcall;external dllPlan;
Procedure PeindreFenEcritMath(hFenEcritMath:Hwnd;DC:hDC;Expression:Pchar;
	Couleur,IndicTaille:byte);stdcall;external dllPlan;
Procedure PeindreFenEcritMathDansWord(hFenEcritMath:Hwnd;DC:hDC;Expression:Pchar;
	Couleur,IndicTaille:byte);stdcall;external dllPlan;
Function HauteurExpression(Expression:Pchar;IndicTaille:byte):longint;stdcall;external dllPlan;
Function AudessusExpression(Expression:Pchar;IndicTaille:byte):longint;stdcall;external dllPlan;
Function AudessousExpression(Expression:Pchar;IndicTaille:byte):longint;stdcall;external dllPlan;
Function LargeurExpression(Expression:Pchar;IndicTaille:byte):longint;stdcall;external dllPlan;
function EnregistreTexteSous(texte,extension:pchar):LongInt;stdcall;external dllPlan;
Procedure GPGEChangeLangue(NomLangue:Pchar);stdcall;external dllPlan;
function Syntax(Expression:PChar):smallint;stdcall;external dllPlan;
Function ListeDesVariables(E:Pchar):LongInt;stdcall;external dllPlan;
function GPTestParTexte(numFig:smallint;texte:Pchar):smallint;stdcall;external dllPlan;
function HmetaDessin(numFig:smallint):LongInt;stdcall;external dllPlan;
procedure GPAfficheEditeurFigure(NumeroFig:smallint);stdcall;external dllPlan;
Procedure GPExecuteLigneFigEtRedessine(NumeroFig:SmallInt;LigneOuTexte:PChar);stdcall;external dllPlan;
procedure GPExecuterTexte(NumeroFig:SmallInt;Texte:PChar);stdcall;external dllPlan;
Procedure GPExecuteLigneFig(NumeroFig:SmallInt;LigneOuTexte:PChar);stdcall;external dllPlan;
procedure GPAfficheCommentaire(NumeroFig:smallint);stdcall;external dllPlan;
procedure GPAfficheRappels(NumeroFig:smallint);stdcall;external dllPlan;
Function Alerte(TexteAafficher,Titre,Boutons:PChar):smallint;stdcall;external dllPlan;
function AfficheEditeurExpression(fenetreEcritMath:Hwnd;texteInitial:Pchar):Longint;stdcall;external dllPlan;
function TermineEditeurExpression:Longint;stdcall;external dllPlan;
function AfficheEditeurTexteMathematique(fenetreEcritMath:Hwnd;
	texteInitial:Pchar):Longint;stdcall;external dllPlan;
function TermineEditeurTexteMathematique:Longint;stdcall;external dllPlan;
procedure DemandeFermetureFenetreDuTableauDeValeurs;stdcall;external dllPlan;
function LitFichierTexteEtRenvoieHandle(Filtre:Pchar):LongInt;stdcall;external dllPlan;
function RenvoieHandleNomFichier(RepertoireInitial,Filtre:pchar):LongInt;stdcall;external dllPlan;
procedure GPInstalleTexteFigureNouvelleEspace(texte:Pchar);external dllPlan;
function GPphraseSansEtCommercial(numero:word):string;external dllPlan;
function copieDessinTexte(texte:Pchar):boolean;external dllPlan;
procedure setSaveDCautorise(vraiOuFaux:boolean);external dllPlan;
procedure remplitBitmapImpressionCopie(bitmapRecu:graphics.Tbitmap);external dllPlan;
function enregistreImageJpegFigureGeoplace(nomDuFichier:Pchar):boolean;external dllPlan;
procedure copieBitmapFigureGeoplace;external dllPlan;
procedure copieAjusteeBitmapFigureGeoplace;external dllPlan;
procedure imprimeFigureGeoplace;external dllPlan;
function impressionPossible:boolean;external dllPlan;
function largeurCombo(reponse:string):integer;external dllPlan;
function NomDuFichierAcharger(Filtre,titre:string):string;external dllPlan;
function getVersionComprise:integer;external dllPlan;
{pour connaître les compétences du GG ou GP0 ou GE0 utilisateur}
procedure setVersionCompriseGP0GE0Defaut;external dllPlan;
{pour initialiser au niveau maximum pour un contrôle
 qui ignore l'existence de cette variable}

implementation

Constructor TItemChaineMath.Init(m:ANSIstring);
var	OkSyntax:boolean;
begin LaChaine:=m+#0;
EncombrementTexteG(@LaChaine[1],AudessusG,AudessousG,LongG);end;
{-----------------------------------------------------------------}
Procedure TItemChaineMath.Dessine(DC:HDC;x,y:real;ColExp,ColTexte:integer);
var TypExp,TypTexte:FontType;
 begin TypExp:=gras;TypTexte:=normal;ExpFormTexteColExpColTxtTypExpTypTxtTaille(DC,
 @LaChaine[1],x/larg,y/haut,ColExp,ColTexte,
	TypExp,TypTexte,TailleNormale); end;
{-----------------------------------------------------------------}
initialization
end.
