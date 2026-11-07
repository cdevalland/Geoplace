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
{version du 16-01-2003}
unit fenEditTM;

interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls,GCconst,GPconst,baseType,baseProc,
  GPatome,Arbana,destext,desexp,Menus, ExtCtrls,fenExpr;

Const NbBnOutil=11;
type
	TFenEditTexMath = class(TForm)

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
    Slectionnertout1: TMenuItem;
    Memo1: TMemo;
    Memo2: TMemo;
    ScrollBox1: TScrollBox;
    PaintBox1: TPaintBox;
    procedure PeintBoiteDeDialogue(Sender: TObject);
		procedure EditKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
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
    procedure PaintBox1Paint(Sender: TObject);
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
  posDeBut,PosFin:integer;{sélection du TeditActif}
  copieTexte,texteInitialMemorise:pchar;
  syntaxeValable:boolean;

  procedure controleSyntaxe;{fabrique copieTexte à partir de memo1.text
   et affecte yHaut,yBas,xLong et OKsyntax}
	procedure prepareFenetreEditeurExpression;
 	procedure insereMot(bout:mot);
  function copieDessin:boolean;
	public
		{ Déclarations publiques}
	end;

function AfficheEditeurTexteMathematique(fenetreEcritMath:Hwnd;texteInitial:Pchar):Longint;stdcall;
function TermineEditeurTexteMathematique:Longint;stdcall;


implementation
{$R *.DFM}

const InterGd=5;InterPt=3;
var fenEditTexMath:TfenEditTexMath;
    fermetureUnit,termineEnCours:boolean;
    var handleTexte:longint;
	{méthodes de TFenEditExp}
{-----------------------------------------------------------------}
procedure TFenEditTexMath.insereMot(bout:mot);
begin with memo1 do begin
if length(text)-selLength+length(bout)>maxLength then exit;
memo2.text:=bout;memo2.SelectAll;memo2.CopyToClipboard;
pasteFromClipBoard;end;end;
{-----------------------------------------------------------------}
procedure TFenEditTexMath.controleSyntaxe;
begin strPcopy( copieTexte,memo1.text);
OkSyntax:=copieTexte<>'';if not OKsyntax then exit;
encombrementTexteG(copieTexte,yHaut,yBas,xLong);
paintBox1.width:=xlong+2;paintBox1.height:=yBas-yHaut+8;end;
{-----------------------------------------------------------------}
function TFenEditTexMath.copieDessin:boolean;
var DC:HDC;meta:PmetafilePict;memo:THandle;
begin controleSyntaxe;
result:=OKsyntax;
if not OKsyntax then exit;
DC:=createMetafile(nil);SetMapMode(DC,MM_ANISOTROPIC);
SetWindowOrg(DC,0,0);SetWindowExt(DC,xLong,yBas-yHaut);
expformTexteColExpColTxtTypExpTypTxtTaille(DC,copieTexte,0,-yHaut/haut,noirFR,noirFR,gras,normal,TailleNormale);
//expformTexte(DC,copieTexte,0,-yHaut/haut);
memo:=globalAlloc(Gmem_discardable or Gmem_Moveable,16);meta:=globalLock(memo);
with meta^ do begin mm:=mm_AnIsotropic;xExt:=27*xLong;yExt:=27*(yBas-yHaut);
	hMF:=closeMetaFile(DC);end;
openClipBoard(handle);emptyClipBoard;
setClipBoardData(cf_metafilePict,memo);globalUnLock(memo);closeClipBoard;end;
{-----------------------------------------------------------------}
procedure TFenEditTexMath.prepareFenetreEditeurExpression;
var i,j:byte;X,Y:longint;
begin
{initialisation des variables}
{borderIcons:=[];}
Formule[1]:='PI';Formule[2]:='rac(a)';Formule[3]:='abs(a)';
Formule[4]:='µ()';Formule[5]:='vec(u)';Formule[6]:='vec(A,B)';
Formule[7]:='norm(vec(u))';Formule[8]:='vec(u)&vec(v)';Formule[9]:='vec(u)§vec(v)';
Formule[10]:='hat(ABC)';
Formule[NbBnOutil]:='« »';
hBnOutil:=22;lBnOutil:=30;
caption:=PhrasedeNumero(PhrSuppEditeurTexteMath);
with ExpressionEnLigne do begin  Left:=72;Top:=8;Height:=16;{Width:=132;}end;
left:=125;
with memo1 do begin Left:=8;Top:=32;Height:=84;Width:=513;end;
with ExpressionDessinee do begin  Left:=72;Top:=150;Height:=16;{Width:=141;}end;
scrollBox1.left:=memo1.left;scrollBox1.width:=memo1.width;
scrollBox1.top:=expressionDessinee.top+expressionDessinee.height+5;
paintBox1.left:=0;paintBox1.top:=0;
if clientheight>scrollBox1.top+32 then scrollBox1.height:=clientheight-scrollBox1.top-2
else scrollBox1.height:=30;
{boutonsOutils}
yhBnOutil:=memo1.top+memo1.Height+5;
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
		ExpressionEnLigne.Caption:=PhraseDeNumero(MotLabelTexteEnLigne);
		ExpressionDessinee.Caption:=PhraseDeNumero(MotLabelTexteDessine);
windows.setparent(handle,fenetreParent(fenetreClient));
show;memo1.setFocus;
end;
{-----------------------------------------------------------------}
procedure TFenEditTexMath.PeintBoiteDeDialogue(Sender: TObject);
var oldBkMode:integer;i:byte;bou:string[20];
var AuDessusG,AudessousG,longG:integer;posit:real;
		hx,vy:real;xgauche,xdroite,yLigne,ColExp:integer;
		OkSyntax:boolean;TypExp:FontType;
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
	setTexteCoul(handle,BleuFR);ColExp:=bleuFR;TypExp:=Normal;
	vy:=haut div 2+2;
	for i:=1 to NbBnOutil do begin
		rectangle(xgBnOutil[i],yhBnOutil,xdBnOutil[i],ybBnOutil);
    bou:=Formule[i];
    if i<NbBnOutil then bou:='\'+bou+'\';{pas pour les guillemets français}
		EncombrementExpG(bou,AudessusG,AudessousG,LongG,OkSyntax);
		hx:=(lBnOutil-longG) div 2-1;
		GEExpFormTailleTypCol(handle,bou,(xgBnOutil[i]+hx)/larg,
			(yhBnOutil+vy)/haut,TaillePetite,TypExp,ColExp);
		end;
	brush.style:=bsclear;
 {remise en état du handle (nécessaire?)}
SetFontTailleEtType(TailleNormale,Normal);
SetBkMode(handle,OldBkMode);
end;end;
{-----------------------------------------------------------------}
procedure TFenEditTexMath.preFermeture(casAbandon:boolean);
begin
if HandleTexte<>0 then begin globalUnlock(handleTexte);globalFree(handleTexte);
	handleTexte:=0;end;
if casAbandon then strcopy(copieTexte,texteInitialMemorise) else begin
  {cas appliquer}
  if copieTexte='' then begin StrPcopy(copieTexte,' ');OkSyntax:=true;end else controleSyntaxe; {SH 15 janv 02}
  if not OKsyntax then OkSyntax:=
  		(MessageDlg(PhraseDeNumero(PhraseExpressionIncorrecte),
			mtConfirmation, mbYesNoCancel, 0) = idYes);
  if not OKsyntax then exit;
  end;
handleTexte:=globalAlloc(GMEM_fixed,length(copieTexte)+1);
if handleTexte<>0 then begin strcopy(globalLock(handleTexte),copieTexte);
  globalUnLock(handleTexte);end;
freeMem(copieTexte,5000);freeMem(texteInitialMemorise,5000);
copieTexte:=nil;texteInitialMemorise:=nil;
windows.setActiveWindow(fenetreParent(fenetreClient));hide;
PostMessage(FenetreClient,WM_KEYUP,BasePourKeyUp+1,0);
end;
{-----------------------------------------------------------------}
procedure TFenEditTexMath.EditKeyDown(Sender: TObject; var Key: Word;
	Shift: TShiftState);
begin  case key of
	vk_escape,vk_F4:preFermeture(true);
  vk_F1:AppelAideEcritMath(handle,1051);
	vk_return:preFermeture(false);
  		end;
end;
{-----------------------------------------------------------------}
function AfficheEditeurTexteMathematique(fenetreEcritMath:Hwnd;texteInitial:Pchar):Longint;stdcall;
var conteneur:Hwnd;
begin result:=0;
if FenEditTexMath<>nil then begin result:=1;exit;end;
FenEditTexMath:=TFenEditTexMath.Create(application);
with FenEditTexMath do begin fenetreClient:=fenetreEcritMath;
getmem(texteInitialMemorise,5000);getmem(copieTexte,5000);
strcopy(texteInitialMemorise,texteInitial);
strcopy(copieTexte,texteInitial);
memo1.text:=texteInitialMemorise;
controleSyntaxe;
paintBox1.visible:=OkSyntax;
prepareFenetreEditeurExpression;
end;end;
{-----------------------------------------------------------------}
function TermineEditeurTexteMathematique:Longint;stdcall;
begin with tableDesVariablesPartagees^ do begin
result:=handleTexte;handleTexte:=0;termineEnCours:=true;
if FenEditTexMath<>nil then begin
	FenEditTexMath.free;fenEditTexMath:=nil;
  end;
termineEnCours:=false;
end;end;
{-----------------------------------------------------------------}
procedure TFenEditTexMath.FormMouseDown(Sender: TObject; Button: TMouseButton;
	Shift: TShiftState; X, Y: Integer);
var i:byte;
begin if (Y>yhBnOutil) and (Y<ybBnOutil) then for i:=1 to NbBnOutil do
  if (X>xgBnOutil[i])and(X<xdBnOutil[i])
	 then begin insereMot(Formule[i]);exit;end;
end;
{-----------------------------------------------------------------}
procedure TFenEditTexMath.CopierClick(Sender: TObject);
begin memo1.CopyToClipboard;end;
{-----------------------------------------------------------------}
procedure TFenEditTexMath.CollerClick(Sender: TObject);
begin memo1.pasteFromClipboard;end;
{-----------------------------------------------------------------}
procedure TFenEditTexMath.CopierDessinClick(Sender: TObject);
begin copieDessin;end;
{-----------------------------------------------------------------}
procedure TFenEditTexMath.AppliquerClick(Sender: TObject);
begin preFermeture(false);end;
{-----------------------------------------------------------------}
procedure TFenEditTexMath.AideClick(Sender: TObject);
begin AppelAideEcritMath(handle,1051);end;
{-----------------------------------------------------------------}
procedure TFenEditTexMath.Dfaire1Click(Sender: TObject);
begin memo1.Undo;end;
{-----------------------------------------------------------------}
procedure TFenEditTexMath.Edit1Change(Sender: TObject);
begin paintBox1.hide;controleSyntaxe;if OkSyntax then paintBox1.show;end;
{-----------------------------------------------------------------}
procedure TFenEditTexMath.Slectionnertout1Click(Sender: TObject);
begin memo1.selectAll;end;
{-----------------------------------------------------------------}
procedure TFenEditTexMath.PaintBox1Paint(Sender: TObject);
var i:byte;bou:string[20];
var posit:real;
begin with paintBox1.canvas do begin
{dessin de l'expression}
 setTexteCoul(handle,NoirFR);
 SetFontTailleEtType(TailleNormale,Normal);
case copieTexte[1] of
      '{':begin {delete(copieTexte,1,1);
        EncombrementExpG(copieTexte,yHaut,yBas,xlong,OkSyntax);
        if not OkSyntax then exit;
        Posit:=(5-yHaut)/haut;
        Accolade(handle,0,Posit+yHaut/haut,(ybas-yhaut)/Haut,noir);
        expform(handle,copieTexte,1,(5-yHaut)/haut);}
               end;
			else if OKsyntax then expformTexteColExpColTxtTypExpTypTxtTaille(handle,copieTexte,0,(5-yHaut)/haut,noirFR,noirFR,gras,normal,TailleNormale);
//expformTexte(handle,copieTexte,0,(5-yHaut)/haut);
      end;
 {remise en état du handle (nécessaire?)}
SetFontTailleEtType(TailleNormale,Normal);
end;end;
{-----------------------------------------------------------------}
procedure TFenEditTexMath.FormCloseQuery(Sender: TObject;var CanClose: Boolean);
begin CanClose:=fermetureUnit or termineEnCours;
if not CanClose then preFermeture(true);end;
{-----------------------------------------------------------------}
initialization
fenEditTexmath:=nil;handleTexte:=0;fermetureUnit:=false;termineEnCours:=false;
finalization
fermetureUnit:=true;
if handleTexte<>0 then globalFree(handleTexte);handleTexte:=0;
if fenEditTexMath<>nil then begin
  with fenEditTexMath do begin
  	freeMem(copieTexte,5000);freeMem(texteInitialMemorise,5000);end;
	fenEditTexMath.free;fenEditTexMath:=nil;end;
end.
