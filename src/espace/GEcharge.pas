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
unit GEcharge;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,SysUtils,Graphics,gcconst,Geconst,basetype,BaseProc,
		 GPbasCal,GEtype,GEconstr,GEpreDes,GEDesFig,GEpremob,GElibre,GEexeCom,
		 geCtexpr,geCtrl,gEAtome,GEcreobj,gEExeTex,GEclose,GEfrigo,GEcovex2,
		 GEmenu,GEmodele,GPGEimpor,GEmaillage, Types, WinCompat, Verification;

procedure previentFigureAdupliquer(fig:PfigureGeospace);export;
procedure initFigure(fig:PfigureGeospace);
function chargeFigureEnTexte(Fig:PfigureGeospace;var nomcomplet:string):word;
function creeFigureGE(fenetreHote:Hwnd;var nomComplet:string;NumeroFig:integer):PfigureGeospace;
function creeFigureGEPourFenetreExterne
	(fenetreExterne:Hwnd;nomComplet:Pchar;couleurDuFond:TcolorRef):integer;{numFig}export;
procedure dessineFigureEnTexte(DCfourni:HDC;Xgauche,Yhaut,largeur,hauteur:word;
	texte:Pchar;copiePossible:boolean);export;
procedure dessineFigureDansRectangle(DCfourni:HDC;Xgauche,Yhaut:word;
	var largeur,hauteur:word;fig:PfigureGeospace);	export;
function DefautPresent:boolean; export;
function FigureDejaChargee(NomNouvelleFigure:string):boolean;export;
{function NombreDeFigures(var TableDesFig:TabFig):byte;export;}

implementation
uses GEdialog;

var figureADupliquer:PfigureGeospace;

procedure previentFigureAdupliquer(fig:PfigureGeospace);
begin figureAdupliquer:=fig;end;
{-----------------------------------------------------------------}
function FigureDejaChargee(NomNouvelleFigure:string):boolean;
var i:integer;
begin
	for i:=1 to NumeroFigMax do
		if (TableDesFigures[i]<>NIL)and(Majuscule(TableDesFigures[i]^.NomFichierComplet)=Majuscule(NomNouvelleFigure))
    then begin FigureDejaChargee:=true;exit;end;
	FigureDejaChargee:=false;
end;
{-----------------------------------------------------------------}
{reinitFigure transféré dans GPfrigo}
procedure initFigure(fig:PfigureGeospace);{pour initialisation sans fenêtre}
begin with fig^ do begin initFigureSansBlocDessin(fig);
newDessinTournable(dessinTournable);newBlocDessin(blocAdessiner);end;end;
{-----------------------------------------------------------------}
function DefautPresent:boolean;
var fichier:text;
begin {$I-}ioresult;{pour remettre à zéro le drapeau d'erreur d'E/S}
assign(fichier,'defaut.g3w');reset(fichier);
DefautPresent:=ioResult=0;close(fichier);{$I+}end;
{-----------------------------------------------------------------}
procedure dupliqueFigureAdupliquer(fig:PfigureGeospace);
{********* procédure périmée à revoir}
var tampon:PfigureGeospace;i:byte;
begin with fig^ do begin new(tampon);tampon^:=fig^;
{pour récupérer les pointeurs le nom et la fenêtre de cette nouvelle figure}
{figureAdupliquer^.dialogueOuvert:=true;{pour ne plus traiter les timers}
fig^:=figureAdupliquer^;{elle ne traite pas les timers non plus}
nomFic:=tampon^.nomFic;
nomFichierComplet:=tampon^.nomFichierComplet;
fenetre:=tampon^.fenetre;
blocAdessiner:=tampon^.blocAdessiner;
dessinTournable:=tampon^.dessinTournable;
blocConvexe:=tampon^.blocConvexe;
blocLibre:=tampon^.blocLibre;
blocMaillages:=tampon^.blocMaillages;
blocPC:=tampon^.blocPC;
tableDesVues:=tampon^.tabledesVues;
Pselection:=tampon^.Pselection;
TracesTournables:=tampon^.tracesTournables;
dispose(tampon);
{copie des autres pointeurs}
blocPC^:=figureAdupliquer^.blocPC^;
copieBlocLibre(figureAdupliquer^.blocLibre,blocLibre);
copieBlocMaillages(figureAdupliquer^.blocMaillages,blocMaillages);
copieBlocConvexe(figureAdupliquer^.blocConvexe,blocConvexe);
copieDessinTournable(figureAdupliquer^.dessinTournable,dessinTournable);
NewCopieTracesTournables(figureAdupliquer^.tracesTournables,tracesTournables);
new(tableDesVues);tableDesVues^:=figureAdupliquer^.tableDesVues^;
copieBlocDessin(figureAdupliquer^.blocAdessiner,blocAdessiner);
if commentaire<>nil then commentaire:=strnew(figureAdupliquer^.commentaire);
if TempsActif then if fenetre=0 then tempsActif:=false
	else SetTimer(fenetre, Timer_Id,delaiTemps,nil);
if modeRepetition then if fenetre=0 then begin modeRepetition:=false;
	for i:=premOC to NbOC do with OC[i] do if (code=cm_comRepetition)and(nuPC<>0)
	then nuPC:=0;end
	else for i:=premOC to NbOC do with OC[i] do if (code=cm_comRepetition)and(nuPC<>0)
	then setTimer(fenetre,nuPC,round(CR[nuCR+1]),nil);
if import then newBlocImport(fig);
figureModifiee:=false;
{dialogueOuvert:=false;figureAdupliquer^.dialogueOuvert:=false;{traiter les timers}
figureAdupliquer:=nil;
end;end;
{-----------------------------------------------------------------}
function chargeFigureEnTexte(Fig:PfigureGeospace;var nomcomplet:string):word;
var codeErreur:word;texteFigure:pchar;fichierLu:boolean;
begin with fig^ do begin
initFigure(fig);chargeFigureEnTexte:=0;
nomFic:=nomfig(nomComplet);nomFichierComplet:=nomComplet;
{portage : situation d'Interesp (énoncé et aide affichés par les touches E et A) : zone des
 affichages tassée}
affichagesTasses:=(DossierAffichagesTasses<>'')and(nomComplet<>'')
  and(CompareText(copy(ExpandFileName(nomComplet),1,length(DossierAffichagesTasses)+1),
  IncludeTrailingPathDelimiter(DossierAffichagesTasses))=0);
if figureAdupliquer<>nil then begin dupliqueFigureAdupliquer(fig);exit;end;
if nomComplet='' then with GPtableDesVariablesPartagees^ do begin
  if figureDeGeoplace and(pref_texteFigureGeospace<>nil) then
  	executeTexteFigure(fig,pref_texteFigureGeospace,1);
  rotVerticaleInit:=rotVerticale;
	rotHorizontaleInit:=rotHorizontale;
	rotFrontaleInit:=rotFrontale;
  enregistreVue(fig);
  figureModifiee:=false;
	exit;end;
dejateste:=false;
getmem(texteFigure,tailleMaxTexteFigure+1);
fichierLu:=chargeTexte(nomComplet,texteFigure,tailleMaxTexteFigure)=0;
executerPhrasesDifferees:=false;
if fichierLu then codeErreur:=executeTexteFigure(fig,texteFigure,2);
executerPhrasesDifferees:=true;
if fichierLu then result:=codeErreur else result:=2000;
if VerificationActive and (result<>0) then TermineVerification(1+ord(not fichierLu),nil);{portage}
if codeErreur<>0 then begin disposeDessinTournable(dessinTournable);
	disposeBlocDessin(blocAdessiner);
	newDessinTournable(dessinTournable);newBlocDessin(blocAdessiner);
	reinitFigure(fig);nomFic:='';NomFichierComplet:='';
	erreur:=codeErreur<>0;
  if fichierLu and figureDeGeoplace then begin texteFaux:=texteFigure;
     postMessage(fenetre,wm_user+wm_texteFauxAcorriger,0,0);
     end else freemem(texteFigure,tailleMaxTexteFigure+1);
	exit;
	end;
dejaTeste:=true;
rotVerticaleInit:=rotVerticale;
rotHorizontaleInit:=rotHorizontale;
rotFrontaleInit:=rotFrontale;
enregistreVue(fig);
freemem(texteFigure,tailleMaxTexteFigure+1);
exportePosition(fig);
end;end;
{-----------------------------------------------------------------}
function creeFigureGE(fenetreHote:Hwnd;var nomComplet:string;NumeroFig:integer):PfigureGeospace;
var fig:PfigureGeospace;i:integer;
begin sablier(fenetreHote);
New(fig);with fig^ do
 begin fenetre:=fenetreHote;NumeroFigure:=NumeroFig;chargeFigureEnTexte(fig,nomComplet);
	figureModifiee:=false;Result:=fig;TableDesFigures[NumeroFig]:=fig;
  if paragrapheAexecutionDifferee<>nil then
  	postMessage(GPtableDesVariablesPartagees.fenetreMereDeGE32,wm_User+wm_fenetreDLL,0,65536*numeroFig+id_executionDifferee);
 end;
finSablier(fenetreHote);end;
{-----------------------------------------------------------------}
function creeFigureGEPourFenetreExterne
	(fenetreExterne:Hwnd;nomComplet:Pchar;couleurDuFond:TcolorRef):integer;{numFig}
var numFig:byte;fig:PfigureGeospace;nomPas:string;
begin
numFig:=0;
repeat inc(numFig)until (numFig>NumeroFigMax)or(TableDesFigures[numFig]=nil);
sablier(fenetreExterne);
New(fig);
with fig^ do begin fenetre:=fenetreExterne;
	NumeroFigure:=NumFig;nomPas:=strpas(nomComplet);
	chargeFigureEnTexte(fig,nomPas);
	couleurFond:=couleurDuFond;
  if figureDeGeoplace and GPtableDesVariablesPartagees^.grosAffichageDansGeoplace then
  	AvoirDeLoin:=true;
	figureModifiee:=false;Result:=numFig;TableDesFigures[NumFig]:=fig;
	appliqueNouveauCadre(fig);
	if nomPas<>'' then nomFigure:=nomFic+' : '
	else nomFigure:='Figure Géospace '+chaine(numeroFigure)+' : ';
  if paragrapheAexecutionDifferee<>nil then
  	postMessage(GPtableDesVariablesPartagees.fenetreMereDeGE32,wm_User+wm_fenetreDLL,0,65536*numFig+id_executionDifferee);
  if nomPas<>'' then with GPtableDesVariablesPartagees^ do begin
  	while (nomPas<>'') and (nomPas[length(nomPas)]<>PathDelim) do delete(nomPas,length(nomPas),1);{portage : séparateur de chemin \ -> PathDelim}
    dernierRepertoireUtilise:=nomPas;end;
 end;
finSablier(fenetreExterne);
end;
{-----------------------------------------------------------------}
procedure dessineFigureEnTexte(DCfourni:HDC;Xgauche,Yhaut,largeur,hauteur:word;
	texte:Pchar;copiePossible:boolean);
var fig:PfigureGeospace;
begin new(fig);with fig^ do begin
initFigureSansBlocDessin(fig);largCadre:=largeur;hautCadre:=hauteur;
newBlocDessin(blocAdessiner);
if executeTexteFigure(fig,texte,1)<>0 then begin detruitfigure(fig);exit;end;
dessineFigureDansBitmapAdessiner(fig);
bitBlt(DCfourni,Xgauche,Yhaut,largeur,hauteur,
	PblocDessin(blocAdessiner)^.bitmapAdessiner.canvas.handle,0,0,SRCcopy);
detruitfigure(fig);
end;end;
{-----------------------------------------------------------------}
procedure dessineFigureDansRectangle(DCfourni:HDC;Xgauche,Yhaut:word;
	var largeur,hauteur:word;fig:PfigureGeospace);
var bitmapCopie:Tbitmap;rect:Trect;
begin with fig^,PblocDessin(blocAdessiner)^ do begin
hauteur:=round(hautCadre*largeur/largCadre);
bitmapCopie:=Tbitmap.create;
bitmapCopie.width:=largeur;bitmapCopie.height:=hauteur;
if bitmapAdessiner=nil then dessineFigureDansBitmapAdessiner(fig);
rect.left:=0;rect.right:=largeur;rect.top:=0;rect.bottom:=hauteur;
bitmapCopie.Canvas.StretchDraw(rect,bitmapAdessiner);
bitblt(DCfourni,Xgauche,Yhaut,largeur,hauteur,bitmapCopie.Canvas.handle,0,0,SRCcopy);
bitmapCopie.free;
end;end;
{-----------------------------------------------------------------}
begin figureADupliquer:=nil;end.
