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
{version du 11-10-2002}
unit GPcharge;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,SysUtils,Graphics,forms,GCconst,GPconst,baseType,BaseProc,fenExpr,
		 GPbasCal,GPType,GPconstr,GPpredes,GPDesFig,GPpremob,
		 gpctexpr,gpCtrl,gpAtome,gPcreObj,gpExeTex,GPclose,GPfrigo,GPmodele,
		 gpmenu,GPfenCom,GPfenRap, Types, WinCompat, SurfaceDessin, Verification;

var fenetreGeoplanw:Hwnd;{<>O si geoplanw est déjà ouvert}
		parametresGeoplanw:string;{pour geoplanw de la part de geoplanw-bis}

procedure SetparametresGeoplanw(parametres:string);export;
function getParametresGeoplanw:string;export;
procedure SetFenetreGeoplanw(fenetrePrincipale:Hwnd);export;
function getFenetreGeoplanw:Hwnd;export;
procedure initFigure(fig:PfigureGeoplan);
function chargeFigureEnTexte(Fig:PfigureGeoplan;var nomcomplet:string):word;
function creeFigureGP(fenetreHote:Hwnd;var nomComplet:string;NumeroFig:integer):PfigureGeoplan;export;
procedure dessineFigureEnTexte(DCfourni:HDC;Xgauche,Yhaut,largeur,hauteur:word;
	texte:Pchar);
{procedure dessineFigureDansRectangle(DCfourni:HDC;Xgauche,Yhaut:word;
	var largeur,hauteur:word;fig:PfigureGeoplan);
	export;}
function FigureDejaChargee(NomNouvelleFigure:string):boolean;export;
function creeFigureGPPourFenetreExterne(fenetreExterne:Hwnd;
	nomComplet:Pchar;couleurDuFond:TcolorRef):integer;export;


implementation
uses GPdialog;

procedure setParametresGeoplanw(parametres:string);
begin parametresGeoplanw:=parametres;end;
{-----------------------------------------------------------------}
function getParametresGeoplanw:string;
begin getParametresGeoplanw:=parametresGeoplanw;end;
{-----------------------------------------------------------------}
procedure SetFenetreGeoplanw(fenetrePrincipale:Hwnd);
begin fenetreGeoplanw:=fenetrePrincipale;end;
{-----------------------------------------------------------------}
function getFenetreGeoplanw:Hwnd;
begin getFenetreGeoplanw:=fenetreGeoplanw;end;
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
{reinitFigure et initFigureSansBlocDessin dans GPfrigo}
procedure initFigure(fig:PfigureGeoplan);{pour initialisation sans fenêtre}
begin with fig^ do begin LargCadre:=491;HautCadre:=263;
InitFigureSansBlocDessin(fig);newBlocDessin(blocAdessiner);end;end;
{-----------------------------------------------------------------}
function chargeFigureEnTexte(Fig:PfigureGeoplan;var nomcomplet:string):word;
var codeErreur:word;texteFigure:pchar;fichierLu:boolean;imageDeFond:Tpicture;
begin with fig^ do begin
initFigure(fig);codeErreur:=0;result:=0;
nomFic:=nomfig(nomComplet);nomFichierComplet:=nomComplet;
if nomComplet='' then with tableDesVariablesPartagees^ do begin
  if figureDeGeoplace and(pref_texteFigureGeoplan<>nil) then
  	executeTexteFigure(fig,pref_texteFigureGeoplan,1);
  uXinit:=uX;XorigInit:=Xorig;YorigInit:=Yorig;
  figureModifiee:=false;
	exit;end;
if figureDeGeoplace then begin nomFichierImage:=nomComplet;
	delete(nomFichierImage,length(nomFichierImage)-2,3);
  nomFichierImage:=nomFichierImage+'jpg';
  if not fileExists(nomFichierImage) then nomFichierImage:='';
  end;
dejaTeste:=false;
getmem(texteFigure,tailleMaxTexteFigure+1);
fichierLu:=chargeTexte(nomComplet,texteFigure,tailleMaxTexteFigure)=0;
if fichierLu then begin executerPhrasesDifferees:=false;
	codeErreur:=executeTexteFigure(fig,texteFigure,1);
  executerPhrasesDifferees:=true;end;
if fichierLu then result:=codeErreur else result:=2000;
if VerificationActive and (result<>0) then TermineVerification(1+ord(not fichierLu),nil);{portage}
if codeErreur<>0 then begin
	 disposeBlocDessin(blocAdessiner);initFigure(fig);nomFic:='';NomFichierComplet:='';
	 erreur:=codeErreur<>0;
   if fichierLu and figureDeGeoplace then begin texteFaux:=texteFigure;
     postMessage(fenetre,wm_user+wm_texteFauxAcorriger,0,0);
     end else freemem(texteFigure,tailleMaxTexteFigure+1);
	 exit;
 end;
 dejaTeste:=true;
uXinit:=uX;XorigInit:=Xorig;YorigInit:=Yorig;
if NomFichierImage<>'' then begin
	imageDeFond:= TPicture.Create;
  try imageDeFond.LoadFromFile(NomFichierImage)
  	except begin NomFichierImage:='';imageDeFond.free;imageDeFond:=nil;
  		info(PhraseDeNumero(MotEditWndsChargementImpossible)+#13#10+NomFichierImage,PhraseDeNumero(MotEditWndsErreur));end;
  	end;
  if (nomFichierImage<>'') then begin bitmapDeFond:=Tbitmap.create;
  	bitmapDeFond.Height:=imageDeFond.height;bitmapDeFond.Width:=imageDeFond.Width;
    bitmapDeFond.Canvas.draw(0,0,imageDeFond.graphic);end;
  imageDeFond.free;
  end;
freemem(texteFigure,tailleMaxTexteFigure+1);
exportePosition(fig);
end;end;
{-----------------------------------------------------------------}
function creeFigureGP(fenetreHote:Hwnd;var nomComplet:string;NumeroFig:integer):PfigureGeoplan;
var fig:PfigureGeoplan;i:integer;
begin sablier(fenetreHote);
New(fig);with fig^ do
 begin fenetre:=fenetreHote;NumeroFigure:=NumeroFig;
	TableDesFigures[NumeroFig]:=fig;menuFigure:=0;
	chargeFigureEnTexte(fig,nomComplet);
	figureModifiee:=false;Result:=fig;
  if paragrapheAexecutionDifferee<>nil then
  	postMessage(tableDesVariablesPartagees.fenetreMereDeGP32,wm_User+wm_fenetreDLL,0,65536*numeroFig+id_executionDifferee);
	end;
finSablier(fenetreHote);end;
{-----------------------------------------------------------------}
function creeFigureGPPourFenetreExterne(
	fenetreExterne:Hwnd;nomComplet:Pchar;couleurDuFond:TcolorRef):integer;{numFig}
var numFig:byte;fig:PfigureGeoplan;nomPas:string;
begin
numFig:=0;
repeat inc(numFig)until (numFig>NumeroFigMax)or(TableDesFigures[numFig]=nil);
sablier(fenetreExterne);
New(fig);
with fig^ do begin fenetre:=fenetreExterne;menuFigure:=0;
	NumeroFigure:=NumFig;nomPas:=strpas(nomComplet);
	chargeFigureEnTexte(fig,nomPas);
	couleurFond:=couleurDuFond;
  if figureDeGeoplace and tableDesVariablesPartagees^.grosAffichageDansGeoplace then
  	AvoirDeLoin:=true;
	figureModifiee:=false;Result:=numFig;TableDesFigures[NumFig]:=fig;
	appliqueNouveauCadre(fig);
	if nomPas='' then nomFigure:='Figure Géoplan '+chaine(numFig)+' : '
	else nomFigure:=nomFic+' : ';
  if nomPas<>'' then with tableDesVariablesPartagees^ do begin
  	while (nomPas<>'') and (nomPas[length(nomPas)]<>PathDelim) do delete(nomPas,length(nomPas),1);{portage : séparateur de chemin \ -> PathDelim}
    dernierRepertoireUtilise:=nomPas;end;
  finSablier(fenetreExterne);
  if paragrapheAexecutionDifferee<>nil then
  	postMessage(tableDesVariablesPartagees.fenetreMereDeGP32,wm_User+wm_fenetreDLL,0,65536*numeroFigure+id_executionDifferee);
 end;
end;
{-----------------------------------------------------------------}
procedure ExDessineFigureEnTexte(DCfourni:HDC;Xgauche,Yhaut,largeur,hauteur:word;
	texte:Pchar);
var fig:PfigureGeoplan;i:byte;
begin new(fig);with fig^ do begin largCadre:=largeur;hautCadre:=hauteur;
couleurFond:=blancCR;
initFigureSansBlocDessin(fig);newBlocDessin(blocAdessiner);
if executeTexteFigure(fig,texte,1)<>0 then begin detruitfigure(fig);exit;end;
DCdeLaFigure:=SurfaceDe(DCfourni);
dessinPartiel:=true;
decalageHorizontal:=Xgauche;decalageVertical:=Yhaut;
prepareDessin(fig);
OffSetWindowOrg(DCdeLaFigure,-decalageHorizontal,-decalageVertical);
dessineFigure(fig);
dessinPartiel:=false;
OffSetWindowOrg(DCdeLaFigure,decalageHorizontal,decalageVertical);
DCdeLaFigure:=nil;
detruitfigure(fig);
end;end;
{-----------------------------------------------------------------}
procedure dessineFigureEnTexte(DCfourni:HDC;Xgauche,Yhaut,largeur,hauteur:word;texte:Pchar);
var fig:PfigureGeoplan;
begin new(fig);with fig^ do begin
initFigureSansBlocDessin(fig);newBlocDessin(blocAdessiner);
largCadre:=largeur;hautCadre:=hauteur;
if executeTexteFigure(fig,texte,1)<>0 then begin detruitfigure(fig);exit;end;
prepareDessin(fig);
{DCdeLaFigure:=DCfourni;dessineFigure(fig);DCdeLaFigure:=nil;}
dessineFigureDansBitmapAdessiner(fig);
bitBlt(DCfourni,Xgauche,Yhaut,largeur,hauteur,
	PblocDessin(blocAdessiner)^.bitmapAdessiner.canvas.handle,0,0,SRCcopy);
detruitfigure(fig);
end;end;
{-----------------------------------------------------------------}
procedure dessineFigureDansRectangle(DCfourni:HDC;Xgauche,Yhaut:word;
	var largeur,hauteur:word;fig:PfigureGeoplan);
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
begin fenetreGeoplanw:=0;parametresGeoplanw:='';end.