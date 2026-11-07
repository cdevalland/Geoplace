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

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

{unite d'importation pour GE32}
interface

uses LCLIntf, LCLType, LMessages,graphics,basetype, Types, WinCompat, SurfaceDessin;

type PItemChaineMath=^TItemChaineMath;
		TItemChaineMath=object
		LongG,AudessusG,AudessousG:integer;
		{correspondant à l'encombrement de l'écriture de la chaîne}
		LaChaine:ANSIstring;
		{le texte proprement dit}
		constructor init(m:ANSIstring);
		Procedure Dessine(DC:TSurfaceDessin;x,y:real;ColExp,ColTexte:integer);
		end;
  const {dllPlan='GP32.DLL';{}
  dllPlan='Geoplan.dll';{}

function GPTableDesVariablesPartagees:PtableDesVariablesPartagees;
procedure inscription(blocImportRecu:PblocImport);
procedure desinscription(numeroDinscription:integer);
function GPalerteEnCours:boolean;
function larg:byte;
function haut:byte;
procedure GEexpformTailleTypCol(DC:TSurfaceDessin;m:string;ht,vt:real;Taille:FontTaille;
					TypExp:FontType;scolExp:integer);
{procedure ExpFormTailleTypCol(DC:TSurfaceDessin;m:string;ht,vt:real;Taille:FontTaille;
					var TypExp:FontType;var colExp:integer);}
procedure expformTexteColExpColTxtTypExpTypTxtTaille(DC:TSurfaceDessin;texte:Pchar;ht,vt:real;
ColExp,ColTxt:integer;TypExp,TypTxt:FontType;Taille:FontTaille);
{procedure ExpForm(DC:TSurfaceDessin;m:string;ht,vt:real);external dllPlan;}
procedure expformTexte(DC:TSurfaceDessin;texte:Pchar;ht,vt:real);
function CouleurTexte:integer;
procedure EmessG(DC:TSurfaceDessin;m:string;x,y:real);
procedure EncombrementExpG(m:string;var yHaut,yBas,xLong:integer;var OKsyntax:boolean);
procedure SetTexteCoul(DC:TSurfaceDessin;col:integer);
procedure SetFontTailleEtType(Taille:FontTaille;aFontType:FontType);
procedure SetFontTaille(Taille:FontTaille);
procedure EmessStylePave(Dc:TSurfaceDessin;m:string;X1,Y1,X2,Y2:real;
	 colTexte,colFond:integer;aFontType:FontType);
procedure DessineRectangle(DC:TSurfaceDessin;X1,Y1,X2,Y2:real;epaisseur:byte;col:integer);
procedure EncombrementExp(m:string;var audessus,audessous,longueur:real;var OKsyntax:boolean);
procedure EncomBrementTexteG(texte:Pchar;var yHaut,yBas,xLong:integer);
procedure ExpFormColExpColTxtTypExpTypTxtTaille(DC:TSurfaceDessin;m:string;ht,vt:real;
					var ColExp,ColTxt:integer;var TypExp,TypTxt:FontType;Taille:FontTaille);
procedure DessineSegment(DC:TSurfaceDessin;X1,Y1,X2,Y2:real;epaisseur:integer;col:integer);
procedure montreExpression(fenetreAppelante:hwnd;expression:string;xg,yh:integer);
procedure fermeFenetreExpression;
function expressionSecondaireActive:boolean;
procedure afficheInfoObj(Xsouris,Ysouris:integer;texte:string);
procedure fermeInfoObj;
function testeEgaliteEnsembles(chA,chB:string;tolerance:byte):byte;
function GPphraseDeNumero(numeroPhrase:word):string;
function GPEnregistreTexte(texte:pchar;NomComplet:string):boolean;
function GPEnregistreTexteSous(texte:pchar;NomDorigine,suffixe:string):string;
procedure GPappliqueLangue(langue:word);
function GPalerte(TexteAafficher:Pchar;Titre,texteBoutons:string):smallint;
{procedures et fonctions de GP32 destinées à être exportées immédiatement
pour GP0 et GE0 sans être utilisées par GE32 (elles sont en stdcall)}
{Function GP32NumeroVersion:LongInt; portage : définie dans le .dpr de geoplan.dll, abandonnée avec l'API DLL}
Function GPCreeFigEtRenvoieNumero(FenetreHote:Hwnd;NomDuFichier,TexteDeLaFigure,
	Initialisation:PChar):smallint;
procedure GPCreeFig(NumeroFig:smallint;NomDuFichier,TexteDeLaFigure,
	Initialisation:PChar);
Procedure GPDetruitFigure(NumeroFig:smallint);
procedure GPSize(NumeroFig:smallint;FenetreControle:hwnd);
Procedure GPRedessineBrutal(NumeroFig:smallint);
procedure GPExecuteCommande(NumeroFig:smallint;NomCommande:Pchar);
function GPValeurScalaireDouble(NumeroFig:smallint;Scal:Pchar):Double;
procedure GPCopierDessin(NumeroFig:smallint);
procedure GPCopierDessinAjuste(NumeroFig,LargeurImage:smallint);
function GPTexteFigure(NumeroFig:smallint):LongInt;
procedure EcritExpr(DC:HDC;P:Pchar;x,y:word);
function ParamEncombr(Expr:Pchar):LongInt;
function GPAffecteScalaire(NumeroFig:smallint;NomScalaire:Pchar;Valeur:Double):word;
Procedure GPChangeCouleurFondFigure(NumeroFig:smallint;Couleur:LongInt);
function GPNomLibreActif(NumeroFig:smallint):LongInt;
function GPDernierLibreBouge(NumeroFig:smallint):LongInt;
function GPObjetValide(NumeroFig:smallint;NomObjet:Pchar):byte;
procedure GPRepeintFigure(numFig:smallint;DCfourni:hDC);
procedure GPMouseDown(numFig,button,Shift:smallint;X,Y:single);
Procedure GPDessineFigureEnTexte(DC:hDC;Largeur,hauteur:Longint;texte:Pchar);
Procedure CurseurGP(NomCurseur:Pchar);
function GPHandleSurPhraseDeNumero(NumeroPhrase:word):LongInt;
function GPHandleSurligneCreation(NumeroFigure:SmallInt;NomObjet:Pchar):LongInt;
function GPfournitHandleSurTexte(numeroFigure:smallInt;texte:Pchar):Longint;
Procedure PeindreFenEcritMath(hFenEcritMath:Hwnd;DC:hDC;Expression:Pchar;
	Couleur,IndicTaille:byte);
Procedure PeindreFenEcritMathDansWord(hFenEcritMath:Hwnd;DC:hDC;Expression:Pchar;
	Couleur,IndicTaille:byte);
Function HauteurExpression(Expression:Pchar;IndicTaille:byte):longint;
Function AudessusExpression(Expression:Pchar;IndicTaille:byte):longint;
Function AudessousExpression(Expression:Pchar;IndicTaille:byte):longint;
Function LargeurExpression(Expression:Pchar;IndicTaille:byte):longint;
function EnregistreTexteSous(texte,extension:pchar):LongInt;
Procedure GPGEChangeLangue(NomLangue:Pchar);
function Syntax(Expression:PChar):smallint;
Function ListeDesVariables(E:Pchar):LongInt;
function GPTestParTexte(numFig:smallint;texte:Pchar):smallint;
function HmetaDessin(numFig:smallint):LongInt;
procedure GPAfficheEditeurFigure(NumeroFig:smallint);
Procedure GPExecuteLigneFigEtRedessine(NumeroFig:SmallInt;LigneOuTexte:PChar);
procedure GPExecuterTexte(NumeroFig:SmallInt;Texte:PChar);
Procedure GPExecuteLigneFig(NumeroFig:SmallInt;LigneOuTexte:PChar);
procedure GPAfficheCommentaire(NumeroFig:smallint);
procedure GPAfficheRappels(NumeroFig:smallint);
Function Alerte(TexteAafficher,Titre,Boutons:PChar):smallint;
function AfficheEditeurExpression(fenetreEcritMath:Hwnd;texteInitial:Pchar):Longint;
function TermineEditeurExpression:Longint;
function AfficheEditeurTexteMathematique(fenetreEcritMath:Hwnd;
	texteInitial:Pchar):Longint;
function TermineEditeurTexteMathematique:Longint;
procedure DemandeFermetureFenetreDuTableauDeValeurs;
function LitFichierTexteEtRenvoieHandle(Filtre:Pchar):LongInt;
function RenvoieHandleNomFichier(RepertoireInitial,Filtre:pchar):LongInt;
procedure GPInstalleTexteFigureNouvelleEspace(texte:Pchar);
function GPphraseSansEtCommercial(numero:word):string;
function copieDessinTexte(texte:Pchar):boolean;
procedure setSaveDCautorise(vraiOuFaux:boolean);
procedure remplitBitmapImpressionCopie(bitmapRecu:graphics.Tbitmap);
function enregistreImageJpegFigureGeoplace(nomDuFichier:Pchar):boolean;
procedure copieBitmapFigureGeoplace;
procedure copieAjusteeBitmapFigureGeoplace;
procedure imprimeFigureGeoplace;
function impressionPossible:boolean;
function largeurCombo(reponse:string):integer;
function NomDuFichierAcharger(Filtre,titre:string):string;
function getVersionComprise:integer;
{pour connaître les compétences du GG ou GP0 ou GE0 utilisateur}
procedure setVersionCompriseGP0GE0Defaut;
{pour initialiser au niveau maximum pour un contrôle
 qui ignore l'existence de cette variable}

implementation
{portage : appels directs aux unités du projet, à la place des DLL d'origine}
uses BaseProc, Arbana, Desexp, Destext, EcritMath, GPBase, GPDesFig, GPEdit, GPFenCom, GPatome, GPctExpr, GPexeTex, GPexeclig, GPfenMer, GPfenRap, GPtabVal, MsgBx, Partiesr, fenEditExpr, fenEditTM, fenExpr, gpexetes, infobj;

function GPTableDesVariablesPartagees:PtableDesVariablesPartagees;
begin result:=GPctExpr.GPTableDesVariablesPartagees;end;

procedure inscription(blocImportRecu:PblocImport);
begin GPctExpr.inscription(blocImportRecu);end;

procedure desinscription(numeroDinscription:integer);
begin GPctExpr.desinscription(numeroDinscription);end;

function GPalerteEnCours:boolean;
begin result:=MsgBx.GPalerteEnCours;end;

function larg:byte;
begin result:=Destext.larg;end;

function haut:byte;
begin result:=Destext.haut;end;

procedure GEexpformTailleTypCol(DC:TSurfaceDessin;m:string;ht,vt:real;Taille:FontTaille;
					TypExp:FontType;scolExp:integer);
{procedure ExpFormTailleTypCol(DC:TSurfaceDessin;m:string;ht,vt:real;Taille:FontTaille;
					var TypExp:FontType;var colExp:integer);}
begin Desexp.GEexpformTailleTypCol(DC,m,ht,vt,Taille,TypExp,scolExp);end;

procedure expformTexteColExpColTxtTypExpTypTxtTaille(DC:TSurfaceDessin;texte:Pchar;ht,vt:real;
ColExp,ColTxt:integer;TypExp,TypTxt:FontType;Taille:FontTaille);
begin Desexp.expformTexteColExpColTxtTypExpTypTxtTaille(DC,texte,ht,vt,ColExp,ColTxt,TypExp,TypTxt,Taille);end;

procedure expformTexte(DC:TSurfaceDessin;texte:Pchar;ht,vt:real);
begin Desexp.expformTexte(DC,texte,ht,vt);end;

function CouleurTexte:integer;
begin result:=Destext.CouleurTexte;end;

procedure EmessG(DC:TSurfaceDessin;m:string;x,y:real);
begin Destext.EmessG(DC,m,x,y);end;

procedure EncombrementExpG(m:string;var yHaut,yBas,xLong:integer;var OKsyntax:boolean);
begin Arbana.EncombrementExpG(m,yHaut,yBas,xLong,OKsyntax);end;

procedure SetTexteCoul(DC:TSurfaceDessin;col:integer);
begin Destext.SetTexteCoul(DC,col);end;

procedure SetFontTailleEtType(Taille:FontTaille;aFontType:FontType);
begin Destext.SetFontTailleEtType(Taille,aFontType);end;

procedure SetFontTaille(Taille:FontTaille);
begin Destext.SetFontTaille(Taille);end;

procedure EmessStylePave(Dc:TSurfaceDessin;m:string;X1,Y1,X2,Y2:real;
	 colTexte,colFond:integer;aFontType:FontType);
begin Destext.EmessStylePave(Dc,m,X1,Y1,X2,Y2,colTexte,colFond,aFontType);end;

procedure DessineRectangle(DC:TSurfaceDessin;X1,Y1,X2,Y2:real;epaisseur:byte;col:integer);
begin Destext.DessineRectangle(DC,X1,Y1,X2,Y2,epaisseur,col);end;

procedure EncombrementExp(m:string;var audessus,audessous,longueur:real;var OKsyntax:boolean);
begin Arbana.EncombrementExp(m,audessus,audessous,longueur,OKsyntax);end;

procedure EncomBrementTexteG(texte:Pchar;var yHaut,yBas,xLong:integer);
begin Arbana.EncomBrementTexteG(texte,yHaut,yBas,xLong);end;

procedure ExpFormColExpColTxtTypExpTypTxtTaille(DC:TSurfaceDessin;m:string;ht,vt:real;
					var ColExp,ColTxt:integer;var TypExp,TypTxt:FontType;Taille:FontTaille);
begin Desexp.ExpFormColExpColTxtTypExpTypTxtTaille(DC,m,ht,vt,ColExp,ColTxt,TypExp,TypTxt,Taille);end;

procedure DessineSegment(DC:TSurfaceDessin;X1,Y1,X2,Y2:real;epaisseur:integer;col:integer);
begin Destext.DessineSegment(DC,X1,Y1,X2,Y2,epaisseur,col);end;

procedure montreExpression(fenetreAppelante:hwnd;expression:string;xg,yh:integer);
begin fenExpr.montreExpression(fenetreAppelante,expression,xg,yh);end;

procedure fermeFenetreExpression;
begin fenExpr.fermeFenetreExpression;end;

function expressionSecondaireActive:boolean;
begin result:=fenExpr.expressionSecondaireActive;end;

procedure afficheInfoObj(Xsouris,Ysouris:integer;texte:string);
begin infobj.afficheInfoObj(Xsouris,Ysouris,texte);end;

procedure fermeInfoObj;
begin infobj.fermeInfoObj;end;

function testeEgaliteEnsembles(chA,chB:string;tolerance:byte):byte;
begin result:=Partiesr.testeEgaliteEnsembles(chA,chB,tolerance);end;

function GPphraseDeNumero(numeroPhrase:word):string;
begin result:=GPBase.GPphraseDeNumero(numeroPhrase);end;

function GPEnregistreTexte(texte:pchar;NomComplet:string):boolean;
begin result:=GPatome.GPEnregistreTexte(texte,NomComplet);end;

function GPEnregistreTexteSous(texte:pchar;NomDorigine,suffixe:string):string;
begin result:=GPatome.GPEnregistreTexteSous(texte,NomDorigine,suffixe);end;

procedure GPappliqueLangue(langue:word);
begin GPatome.GPappliqueLangue(langue);end;

function GPalerte(TexteAafficher:Pchar;Titre,texteBoutons:string):smallint;
begin result:=MsgBx.GPalerte(TexteAafficher,Titre,texteBoutons);end;


Function GPCreeFigEtRenvoieNumero(FenetreHote:Hwnd;NomDuFichier,TexteDeLaFigure,
	Initialisation:PChar):smallint;
begin result:=GPBase.GPCreeFigEtRenvoieNumero(FenetreHote,NomDuFichier,TexteDeLaFigure,Initialisation);end;

procedure GPCreeFig(NumeroFig:smallint;NomDuFichier,TexteDeLaFigure,
	Initialisation:PChar);
begin GPBase.GPCreeFig(NumeroFig,NomDuFichier,TexteDeLaFigure,Initialisation);end;

Procedure GPDetruitFigure(NumeroFig:smallint);
begin GPBase.GPDetruitFigure(NumeroFig);end;

procedure GPSize(NumeroFig:smallint;FenetreControle:hwnd);
begin GPBase.GPSize(NumeroFig,FenetreControle);end;

Procedure GPRedessineBrutal(NumeroFig:smallint);
begin GPBase.GPRedessineBrutal(NumeroFig);end;

procedure GPExecuteCommande(NumeroFig:smallint;NomCommande:Pchar);
begin GPBase.GPExecuteCommande(NumeroFig,NomCommande);end;

function GPValeurScalaireDouble(NumeroFig:smallint;Scal:Pchar):Double;
begin result:=GPBase.GPValeurScalaireDouble(NumeroFig,Scal);end;

procedure GPCopierDessin(NumeroFig:smallint);
begin GPBase.GPCopierDessin(NumeroFig);end;

procedure GPCopierDessinAjuste(NumeroFig,LargeurImage:smallint);
begin GPBase.GPCopierDessinAjuste(NumeroFig,LargeurImage);end;

function GPTexteFigure(NumeroFig:smallint):LongInt;
begin result:=GPBase.GPTexteFigure(NumeroFig);end;

procedure EcritExpr(DC:HDC;P:Pchar;x,y:word);
begin GPBase.EcritExpr(DC,P,x,y);end;

function ParamEncombr(Expr:Pchar):LongInt;
begin result:=GPBase.ParamEncombr(Expr);end;

function GPAffecteScalaire(NumeroFig:smallint;NomScalaire:Pchar;Valeur:Double):word;
begin result:=GPBase.GPAffecteScalaire(NumeroFig,NomScalaire,Valeur);end;

Procedure GPChangeCouleurFondFigure(NumeroFig:smallint;Couleur:LongInt);
begin GPBase.GPChangeCouleurFondFigure(NumeroFig,Couleur);end;

function GPNomLibreActif(NumeroFig:smallint):LongInt;
begin result:=GPBase.GPNomLibreActif(NumeroFig);end;

function GPDernierLibreBouge(NumeroFig:smallint):LongInt;
begin result:=GPBase.GPDernierLibreBouge(NumeroFig);end;

function GPObjetValide(NumeroFig:smallint;NomObjet:Pchar):byte;
begin result:=GPBase.GPObjetValide(NumeroFig,NomObjet);end;

procedure GPRepeintFigure(numFig:smallint;DCfourni:hDC);
begin GPBase.GPRepeintFigure(numFig,DCfourni);end;

procedure GPMouseDown(numFig,button,Shift:smallint;X,Y:single);
begin GPBase.GPMouseDown(numFig,button,Shift,X,Y);end;

Procedure GPDessineFigureEnTexte(DC:hDC;Largeur,hauteur:Longint;texte:Pchar);
begin GPBase.GPDessineFigureEnTexte(DC,Largeur,hauteur,texte);end;

Procedure CurseurGP(NomCurseur:Pchar);
begin GPBase.CurseurGP(NomCurseur);end;

function GPHandleSurPhraseDeNumero(NumeroPhrase:word):LongInt;
begin result:=GPBase.GPHandleSurPhraseDeNumero(NumeroPhrase);end;

function GPHandleSurligneCreation(NumeroFigure:SmallInt;NomObjet:Pchar):LongInt;
begin result:=GPBase.GPHandleSurligneCreation(NumeroFigure,NomObjet);end;

function GPfournitHandleSurTexte(numeroFigure:smallInt;texte:Pchar):Longint;
begin result:=GPBase.GPfournitHandleSurTexte(numeroFigure,texte);end;

Procedure PeindreFenEcritMath(hFenEcritMath:Hwnd;DC:hDC;Expression:Pchar;
	Couleur,IndicTaille:byte);
begin EcritMath.PeindreFenEcritMath(hFenEcritMath,SurfaceDe(DC),Expression,Couleur,IndicTaille);end;

Procedure PeindreFenEcritMathDansWord(hFenEcritMath:Hwnd;DC:hDC;Expression:Pchar;
	Couleur,IndicTaille:byte);
begin EcritMath.PeindreFenEcritMathDansWord(hFenEcritMath,SurfaceDe(DC),Expression,Couleur,IndicTaille);end;

Function HauteurExpression(Expression:Pchar;IndicTaille:byte):longint;
begin result:=EcritMath.HauteurExpression(Expression,IndicTaille);end;

Function AudessusExpression(Expression:Pchar;IndicTaille:byte):longint;
begin result:=EcritMath.AudessusExpression(Expression,IndicTaille);end;

Function AudessousExpression(Expression:Pchar;IndicTaille:byte):longint;
begin result:=EcritMath.AudessousExpression(Expression,IndicTaille);end;

Function LargeurExpression(Expression:Pchar;IndicTaille:byte):longint;
begin result:=EcritMath.LargeurExpression(Expression,IndicTaille);end;

function EnregistreTexteSous(texte,extension:pchar):LongInt;
begin result:=GPatome.EnregistreTexteSous(texte,extension);end;

Procedure GPGEChangeLangue(NomLangue:Pchar);
begin GPatome.GPGEChangeLangue(NomLangue);end;

function Syntax(Expression:PChar):smallint;
begin result:=Arbana.Syntax(Expression);end;

Function ListeDesVariables(E:Pchar):LongInt;
begin result:=Arbana.ListeDesVariables(E);end;

function GPTestParTexte(numFig:smallint;texte:Pchar):smallint;
begin result:=gpexetes.GPTestParTexte(numFig,texte);end;

function HmetaDessin(numFig:smallint):LongInt;
begin result:=GPDesFig.HmetaDessin(numFig);end;

procedure GPAfficheEditeurFigure(NumeroFig:smallint);
begin GPEdit.GPAfficheEditeurFigure(NumeroFig);end;

Procedure GPExecuteLigneFigEtRedessine(NumeroFig:SmallInt;LigneOuTexte:PChar);
begin GPexeclig.GPExecuteLigneFigEtRedessine(NumeroFig,LigneOuTexte);end;

procedure GPExecuterTexte(NumeroFig:SmallInt;Texte:PChar);
begin GPexeclig.GPExecuterTexte(NumeroFig,Texte);end;

Procedure GPExecuteLigneFig(NumeroFig:SmallInt;LigneOuTexte:PChar);
begin GPexeclig.GPExecuteLigneFig(NumeroFig,LigneOuTexte);end;

procedure GPAfficheCommentaire(NumeroFig:smallint);
begin GPFenCom.GPAfficheCommentaire(NumeroFig);end;

procedure GPAfficheRappels(NumeroFig:smallint);
begin GPfenRap.GPAfficheRappels(NumeroFig);end;

Function Alerte(TexteAafficher,Titre,Boutons:PChar):smallint;
begin result:=MsgBx.Alerte(TexteAafficher,Titre,Boutons);end;

function AfficheEditeurExpression(fenetreEcritMath:Hwnd;texteInitial:Pchar):Longint;
begin result:=fenEditExpr.AfficheEditeurExpression(fenetreEcritMath,texteInitial);end;

function TermineEditeurExpression:Longint;
begin result:=fenEditExpr.TermineEditeurExpression;end;

function AfficheEditeurTexteMathematique(fenetreEcritMath:Hwnd;
	texteInitial:Pchar):Longint;
begin result:=fenEditTM.AfficheEditeurTexteMathematique(fenetreEcritMath,texteInitial);end;

function TermineEditeurTexteMathematique:Longint;
begin result:=fenEditTM.TermineEditeurTexteMathematique;end;

procedure DemandeFermetureFenetreDuTableauDeValeurs;
begin GPtabVal.DemandeFermetureFenetreDuTableauDeValeurs;end;

function LitFichierTexteEtRenvoieHandle(Filtre:Pchar):LongInt;
begin result:=BaseProc.LitFichierTexteEtRenvoieHandle(Filtre);end;

function RenvoieHandleNomFichier(RepertoireInitial,Filtre:pchar):LongInt;
begin result:=BaseProc.RenvoieHandleNomFichier(RepertoireInitial,Filtre);end;

procedure GPInstalleTexteFigureNouvelleEspace(texte:Pchar);
begin GPexeTex.GPInstalleTexteFigureNouvelleEspace(texte);end;

function GPphraseSansEtCommercial(numero:word):string;
begin result:=GPatome.GPphraseSansEtCommercial(numero);end;

function copieDessinTexte(texte:Pchar):boolean;
begin result:=GPatome.copieDessinTexte(texte);end;

procedure setSaveDCautorise(vraiOuFaux:boolean);
begin Desexp.setSaveDCautorise(vraiOuFaux);end;

procedure remplitBitmapImpressionCopie(bitmapRecu:graphics.Tbitmap);
begin fenExpr.remplitBitmapImpressionCopie(bitmapRecu);end;

function enregistreImageJpegFigureGeoplace(nomDuFichier:Pchar):boolean;
begin result:=fenExpr.enregistreImageJpegFigureGeoplace(nomDuFichier);end;

procedure copieBitmapFigureGeoplace;
begin fenExpr.copieBitmapFigureGeoplace;end;

procedure copieAjusteeBitmapFigureGeoplace;
begin fenExpr.copieAjusteeBitmapFigureGeoplace;end;

procedure imprimeFigureGeoplace;
begin fenExpr.imprimeFigureGeoplace;end;

function impressionPossible:boolean;
begin result:=fenExpr.impressionPossible;end;

function largeurCombo(reponse:string):integer;
begin result:=GPfenMer.largeurCombo(reponse);end;

function NomDuFichierAcharger(Filtre,titre:string):string;
begin result:=GPatome.NomDuFichierAcharger(Filtre,titre);end;

function getVersionComprise:integer;
begin result:=fenExpr.getVersionComprise;end;

procedure setVersionCompriseGP0GE0Defaut;
begin fenExpr.setVersionCompriseGP0GE0Defaut;end;


Constructor TItemChaineMath.Init(m:ANSIstring);
var	OkSyntax:boolean;
begin LaChaine:=m+#0;
EncombrementTexteG(@LaChaine[1],AudessusG,AudessousG,LongG);end;
{-----------------------------------------------------------------}
Procedure TItemChaineMath.Dessine(DC:TSurfaceDessin;x,y:real;ColExp,ColTexte:integer);
var TypExp,TypTexte:FontType;
 begin TypExp:=gras;TypTexte:=normal;ExpFormTexteColExpColTxtTypExpTypTxtTaille(DC,
 @LaChaine[1],x/larg,y/haut,ColExp,ColTexte,
	TypExp,TypTexte,TailleNormale); end;
{-----------------------------------------------------------------}
initialization
end.
