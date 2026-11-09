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
{version du 17-01-2003}
unit fenEditExpr;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses
  LCLIntf, LCLType, LMessages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls,GCConst,GPconst,baseType,BaseProc,GPatome,Arbana,Destext,Desexp,Menus,fenExpr, Types, WinCompat, SurfaceDessin;

Const NbBnOutil=11;
type
	TFenEditExp = class(TForm)
    Edit1:TEdit;
    ExpressionEnLigne: TLabel;
    ExpressionDessinee: TLabel;
    MainMenu1: TMainMenu;
    Editer: TMenuItem;
    Coller: TMenuItem;
    Copier: TMenuItem;
    Appliquer: TMenuItem;
    CopierDessin: TMenuItem;
    Aide: TMenuItem;
    Dfaire1: TMenuItem;
    Edit2: TEdit;
    Slectionnertout1: TMenuItem;
    procedure PeintBoiteDeDialogue(Sender: TObject);
		procedure EditKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BoutonAideClick(Sender: TObject);
    procedure FormMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure preFermeture(casAbandon:boolean);

    procedure CopierClick(Sender: TObject);
    procedure CollerClick(Sender: TObject);
    procedure CopierDessinClick(Sender: TObject);
    procedure AppliquerClick(Sender: TObject);
    procedure AideClick(Sender: TObject);
    procedure Dfaire1Click(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure Slectionnertout1Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Déclarations privées}
    fenetreClient:Hwnd;
	yligne:word;{ordonnée de la ligne courante}
{zone des boutons barre d'outils}
	lBnOutil,hBnOutil:byte;{nbre,largeur,hauteur boutons barre outil pour expression}
  yhBnOutil,ybBnOutil:integer;
  xgBnOutil,xdBnOutil:array[1..NbBnOutil] of integer;
	Formule:array[1..NbBnOutil] of string[20];{textes des boutons de la barre d'outils
		pour les expressions}
  yHaut,yBas,xLong:integer;OKsyntax:boolean;
{zone de saisie}
  rectRep:Trect;
  posDeBut,PosFin:integer;{sélection du TeditActif}
  copieTexte,texteInitialMemorise:shortString;
  syntaxeValable:boolean;

  procedure controleSyntaxe;{fabrique copieTexte à partir de edit1.text en rajoutant
   les antislash si utile et affecte yHaut,yBas,xLong et OKsyntax}
	procedure prepareFenetreEditeurExpression;
 	procedure insereMot(bout:mot);
  function copieDessin:boolean;
	public
		{ Déclarations publiques}
	end;

function AfficheEditeurExpression(fenetreEcritMath:Hwnd;texteInitial:Pchar):Longint;stdcall;
function TermineEditeurExpression:Longint;stdcall;

implementation
{$R *.lfm}

const InterGd=5;InterPt=3;
var fenEditExp:TfenEditExp;
    fermetureUnit,termineEnCours:boolean;
    var handleTexte:longint;
	{méthodes de TFenEditExp}
{-----------------------------------------------------------------}
procedure TFenEditExp.insereMot(bout:mot);
var futurSelStart:integer;
begin with edit1 do begin
if length(text)-selLength+length(bout)>maxLength then exit;
{portage : insertion directe ; le passage par le presse-papiers (memo2) collait sous Windows
 un contenu ancien du presse-papiers et écrasait celui de l'utilisateur}
SelText:=bout;
{	futurSelStart:=SelStart+length(bout);
	text:=copy(text,1,selStart)+bout
		+copy(text,selStart+selLength+1,length(text));
	selStart:=futurSelStart;}
end;end;
{-----------------------------------------------------------------}
procedure TFenEditExp.controleSyntaxe;
begin copieTexte:=edit1.text;retireBlancsEnBouts(copieTexte);
if copieTexte='' then copieTexte:=' ';yHaut:=0;yBas:=0;xlong:=0;
encombrementExpG('\'+copieTexte+'\',yHaut,yBas,xLong,OKsyntax);
end;
{-----------------------------------------------------------------}
function TFenEditExp.copieDessin:boolean;
var DC:HDC;meta:PmetafilePict;memo:THandle;
begin controleSyntaxe;
result:=OKsyntax;
if not OKsyntax then begin info(PhraseDeNumero(er_SyntaxeIncorrecte),PhraseDeNumero(PhrSuppDessinNonCopiable));
	exit;end;
DC:=createMetafile(nil);SetMapMode(DC,MM_ANISOTROPIC);
SetWindowOrg(DC,0,0);SetWindowExt(DC,xLong,yBas-yHaut);
SetSaveDCautorise(false);
GEexpformTailleTypCol(SurfaceDe(DC),'\'+copieTexte+'\',0,-yHaut/haut,tailleNormale,normal,noirFR);
SetSaveDCautorise(true);
memo:=globalAlloc(Gmem_discardable or Gmem_Moveable,16);meta:=globalLock(memo);
with meta^ do begin mm:=mm_AnIsotropic;xExt:=27*xLong;yExt:=27*(yBas-yHaut);
	hMF:=closeMetaFile(DC);end;
openClipBoard(handle);emptyClipBoard;
setClipBoardData(cf_metafilePict,memo);globalUnLock(memo);closeClipBoard;end;
{-----------------------------------------------------------------}
procedure TFenEditExp.prepareFenetreEditeurExpression;
var i,j:byte;
begin
{initialisation des variables}
{borderIcons:=[];}
doubleBuffered:=true;
Formule[1]:='PI';Formule[2]:='rac(a)';Formule[3]:='abs(a)';
Formule[4]:='µ()';Formule[5]:='vec(u)';Formule[6]:='vec(A,B)';
Formule[7]:='norm(vec(u))';Formule[8]:='vec(u)&vec(v)';Formule[9]:='vec(u)§vec(v)';
Formule[10]:='hat(ABC)';
Formule[NbBnOutil]:='« »';
hBnOutil:=22;lBnOutil:=30;
caption:=PhrasedeNumero(PhrSuppEditeurExpression);
with ExpressionEnLigne do begin  Left:=72;Top:=8;Height:=16;{Width:=132;}end;
with ExpressionDessinee do begin	Left:=72;Top:=96;Height:=16;{Width:=141;}end;
rectRep.left:=72;rectRep.Right:=600;
rectRep.top:=expressionDessinee.top+expressionDessinee.height+5;
rectRep.bottom:=rectRep.top+150;
left:=125;
with Edit1 do begin Left:=8;Top:=32;Height:=24;Width:=513;end;
{boutonsOutils}
yhBnOutil:=edit1.top+edit1.Height+5;
ybBnOutil:=yhBnOutil+hBnOutil;
	for i:=1 to NbBnOutil do begin
		xgBnOutil[i]:=interGd+(i-1)*(lBnOutil+interPt);
		xdBnOutil[i]:=xgBnOutil[i]+lBnOutil;
		end;
		Editer.Caption:=PhraseDeNumero(cm_Editer);
		Coller.Caption:=PhraseDeNumero(cm_EditPaste);
		Copier.Caption:=PhraseDeNumero(cm_EditCopy);
		Appliquer.Caption:=PhraseDeNumero(cm_EditeurTexteMathAppliquer);
		CopierDessin.Caption:=PhraseDeNumero(cm_EditeurTexteMathCopierLeDessin);
		Aide.Caption:=PhraseDeNumero(cm_AideEditeur);
		Dfaire1.Caption:=PhraseDeNumero(cm_EditUndo);
		Slectionnertout1.Caption:=PhraseDeNumero(cm_ToutSelectionner);
		ExpressionEnLigne.Caption:=PhraseDeNumero(MotLabelExpressionEnLigne);
		ExpressionDessinee.Caption:=PhraseDeNumero(MotLabelExpressionDessinee);
LCLIntf.setparent(handle,fenetreParent(fenetreClient));
show;edit1.setFocus;
end;
{-----------------------------------------------------------------}
procedure TFenEditExp.PeintBoiteDeDialogue(Sender: TObject);
var oldBkMode:integer;i:byte;bou:string[20];
var AuDessusG,AudessousG,longG:integer;posit:real;
		hx,vy:real;xgauche,xdroite,yLigne,ColExp:integer;TypExp:FontType;
begin with canvas do begin
OldBkMode:=SetBkMode(handle,transparent);
SetFontTailleEtType(TailleNormale,gras);
{ligne de séparation entre la partie editeur du texte et la partie dessin}
yLigne:=expressionDessinee.top-5;
moveTo(1,yligne-1);pen.color:=clWhite;lineTo(width,yligne-1);
moveTo(1,yligne+1);pen.color:=clBlack;lineTo(width,yligne+1);
{dessin des boutons outils}
	pen.color:=clBlue;
	brush.style:=bsSolid;
	brush.color:=clwhite;
	SetFontTailleEtType(TaillePetite,Normal);
	setTexteCoul(SurfaceDe(handle),BleuFR);ColExp:=bleuFR;TypExp:=Normal;
	vy:=haut div 2+2;
	for i:=1 to NbBnOutil do begin
		rectangle(xgBnOutil[i],yhBnOutil,xdBnOutil[i],ybBnOutil);
		bou:=Formule[i];
		if i<NbBnOutil then bou:='\'+bou+'\';{pas pour les guillemets français}
		EncombrementExpG(bou,AudessusG,AudessousG,LongG,OkSyntax);
		hx:=(lBnOutil-longG) div 2-1;
		GEExpFormTailleTypCol(SurfaceDe(handle),bou,(xgBnOutil[i]+hx)/larg,
			(yhBnOutil+vy)/haut,TaillePetite,TypExp,ColExp);
		end;
	brush.style:=bsclear;
 {dessin de l'expression}
 setTexteCoul(SurfaceDe(handle),NoirFR);
 SetFontTailleEtType(TailleNormale,Normal);
 controleSyntaxe;
 if OKsyntax then GEexpformTailleTypCol(SurfaceDe(handle),'\'+copieTexte+'\',edit1.left/larg,
 	(expressionDessinee.top+expressionDessinee.height+5-yHaut)/haut,tailleNormale,normal,noirFR)
   else GEexpformTailleTypCol(SurfaceDe(handle),copieTexte+' ???',edit1.left/larg,
 	(expressionDessinee.top+expressionDessinee.height+5-yHaut)/haut,tailleNormale,normal,noirFR);
 {remise en état du handle (nécessaire?)}
SetFontTailleEtType(TailleNormale,Normal);
SetBkMode(handle,OldBkMode);
end;end;
{-----------------------------------------------------------------}
procedure TfenEditExp.preFermeture(casAbandon:boolean);
begin
if HandleTexte<>0 then begin globalUnlock(handleTexte);globalFree(handleTexte);
	handleTexte:=0;end;
if casAbandon then copieTexte:=texteInitialMemorise
else begin {cas appliquer}
  controleSyntaxe;
  if not OKsyntax then OkSyntax:=
			(MessageDlg(PhraseDeNumero(PhraseExpressionIncorrecte),
			mtConfirmation, mbYesNoCancel, 0) = idYes);
  if not OKsyntax then exit;
  if copieTexte=' ' then copieTexte:='?';
  end;
handleTexte:=globalAlloc(GMEM_fixed,length(copieTexte)+1);
if handleTexte<>0 then begin strPcopy(globalLock(handleTexte),copieTexte);
  globalUnLock(handleTexte);end;
LCLIntf.setActiveWindow(fenetreParent(fenetreClient));hide;  
PostMessage(FenetreClient,WM_KEYUP,BasePourKeyUp+1,0);
end;
{-----------------------------------------------------------------}
procedure TFenEditExp.EditKeyDown(Sender: TObject; var Key: Word;
	Shift: TShiftState);
begin  case key of
	vk_escape,vk_F4:preFermeture(true);

  vk_F1:AppelAideEcritMath(handle,1050);
	vk_return:preFermeture(false);
  		end;
end;
{-----------------------------------------------------------------}
procedure TFenEditExp.BoutonAideClick(Sender: TObject);
begin AppelAideEcritMath(handle,1050);end;
{-----------------------------------------------------------------}
function AfficheEditeurExpression(fenetreEcritMath:Hwnd;texteInitial:Pchar):Longint;stdcall;
var conteneur:Hwnd;copie:Pchar;
begin result:=0;
if FenEditExp<>nil then begin result:=1;exit;end;
FenEditExp:=TFenEditExp.Create(application);
with FenEditExp do begin fenetreClient:=fenetreEcritMath;
getmem(copie,300);
strcopy(copie,texteInitial);
edit1.text:=copie;
freeMem(copie,300);
texteInitialMemorise:=edit1.text;
prepareFenetreEditeurExpression;
end;end;
{-----------------------------------------------------------------}
function TermineEditeurExpression:Longint;stdcall;
begin with tableDesVariablesPartagees^ do begin
result:=handleTexte;handleTexte:=0;termineEnCours:=true;
if FenEditExp<>nil then begin FenEditExp.free;fenEditExp:=nil;end;
termineEnCours:=false;end;end;
{-----------------------------------------------------------------}
procedure TFenEditExp.FormMouseDown(Sender: TObject; Button: TMouseButton;
	Shift: TShiftState; X, Y: Integer);
var i:byte;
begin if (Y>yhBnOutil) and (Y<ybBnOutil) then for i:=1 to NbBnOutil do
  if (X>xgBnOutil[i])and(X<xdBnOutil[i])
	 then begin insereMot(Formule[i]);exit;end;
end;
{-----------------------------------------------------------------}
procedure TFenEditExp.CopierClick(Sender: TObject);
begin edit1.CopyToClipboard;end;
{-----------------------------------------------------------------}
procedure TFenEditExp.CollerClick(Sender: TObject);
begin edit1.pasteFromClipboard;end;
{-----------------------------------------------------------------}
procedure TFenEditExp.CopierDessinClick(Sender: TObject);
begin copieDessin;end;
{-----------------------------------------------------------------}
procedure TFenEditExp.AppliquerClick(Sender: TObject);
begin preFermeture(false);end;
{-----------------------------------------------------------------}
procedure TFenEditExp.AideClick(Sender: TObject);
begin AppelAideEcritMath(handle,1050);end;
{-----------------------------------------------------------------}
procedure TFenEditExp.Dfaire1Click(Sender: TObject);
begin edit1.Undo;end;
{-----------------------------------------------------------------}
procedure TFenEditExp.Edit1Change(Sender: TObject);
begin repaint;end;
{-----------------------------------------------------------------}
procedure TFenEditExp.Slectionnertout1Click(Sender: TObject);
begin edit1.selectAll;end;
{-----------------------------------------------------------------}
procedure TFenEditExp.FormCloseQuery(Sender: TObject;var CanClose: Boolean);
begin CanClose:=fermetureUnit or termineEnCours;
if not CanClose then preFermeture(true);end;
{-----------------------------------------------------------------}
initialization
fenEditExp:=nil;handleTexte:=0;fermetureUnit:=false;termineEnCours:=false;
finalization
fermetureUnit:=true;
if handleTexte<>0 then globalFree(handleTexte);
handleTexte:=0;
if fenEditExp<>nil then begin 
	fenEditExp.free;fenEditExp:=nil;end;
end.

