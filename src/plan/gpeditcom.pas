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
unit GPEditCom;

interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls,GCconst,GPconst,baseType,baseProc,
  GPatome,Arbana,destext,desexp,Menus, ExtCtrls,fenExpr,GPtype, ComCtrls;

Const NbBnOutil=11;
type
	TFenEditCom = class(TForm)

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
    Memo2: TMemo;
    ScrollBox1: TScrollBox;
    PaintBox1: TPaintBox;
    Memo1: TRichEdit;
    procedure PeintBoiteDeDialogue(Sender: TObject);
		procedure EditKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BoutonAideClick(Sender: TObject);
    procedure FormMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure prepareFermeture;

    procedure CopierClick(Sender: TObject);
    procedure CollerClick(Sender: TObject);
    procedure CopierDessinClick(Sender: TObject);
    procedure AppliquerClick(Sender: TObject);
    procedure AideClick(Sender: TObject);
    procedure Dfaire1Click(Sender: TObject);
    procedure Slectionnertout1Click(Sender: TObject);
    procedure PaintBox1Paint(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure Memo1Change(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure Memo1KeyPress(Sender: TObject; var Key: Char);
    procedure Memo1SelectionChange(Sender: TObject);
    procedure FormCanResize(Sender: TObject; var NewWidth,
      NewHeight: Integer; var Resize: Boolean);
  private
    { Déclarations privées}
  numeroFigure:integer;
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
  copieTexte:pchar;
  syntaxeValable:boolean;
  controleSuspendu:boolean;
  annulationDemandee,memoModifie:boolean;
  texteJusquauCurseur:Pchar;
  hauteurJusquauCurseur,positionAscenseur,positionAscenseurMax,
  yBas2,yHaut2,xLong2:integer;
  showPasse:boolean;

  procedure controleSyntaxe;{fabrique copieTexte à partir de memo1.text
   et affecte yHaut,yBas,xLong et OKsyntax}
	procedure prepareFenetreEditeur;
 	procedure insereMot(bout:mot);
  function copieDessin:boolean;
	public
		{ Déclarations publiques}
	end;

procedure AfficheEditeurCommentaire(NumeroFig:smallint);
procedure FermeFenetreEditeurCommentaire;
procedure focusFenetreEditeurCommentaire;

implementation
{$R *.DFM}

const InterGd=5;InterPt=3;
var fenEditCom:TfenEditCom;
    termineEnCours:boolean;
	{méthodes de TFenEditExp}
{-----------------------------------------------------------------}
procedure TFenEditCom.insereMot(bout:mot);
begin with memo1 do begin
if length(text)-selLength+length(bout)>maxLength then exit;
memo2.text:=bout;memo2.SelectAll;memo2.CopyToClipboard;
pasteFromClipBoard;end;end;
{-----------------------------------------------------------------}
procedure TFenEditCom.controleSyntaxe;
begin if controleSuspendu then exit;strPcopy( copieTexte,memo1.text);
OkSyntax:=copieTexte<>'';if not OKsyntax then exit;
encombrementTexteG(copieTexte,yHaut,yBas,xLong);
paintBox1.width:=xlong+2;paintBox1.height:=yBas-yHaut+8;end;
{-----------------------------------------------------------------}
function TFenEditCom.copieDessin:boolean;
begin strPcopy( copieTexte,memo1.text);result:=copieDessinTexte(copieTexte);end;
{-----------------------------------------------------------------}
procedure TFenEditCom.prepareFenetreEditeur;
var i,j:byte;X,Y:longint;
begin with tableDesFigures[numeroFigure]^ do begin  showPasse:=false;
{initialisation des variables}
{borderIcons:=[];}controleSuspendu:=false;
Formule[1]:='PI';Formule[2]:='rac(a)';Formule[3]:='abs(a)';
Formule[4]:='µ()';Formule[5]:='vec(u)';Formule[6]:='vec(A,B)';
Formule[7]:='norm(vec(u))';Formule[8]:='vec(u)&vec(v)';Formule[9]:='vec(u)§vec(v)';
Formule[10]:='hat(ABC)';
Formule[NbBnOutil]:='« »';
hBnOutil:=22;lBnOutil:=30;
Caption:=NomFigure+PhraseDeNumero(PhrSuppEditionCommentaire);
expressionEnLigne.caption:=PhraseDeNumero(MotLabelTexteEnLigne);
expressionDessinee.caption:=PhraseDeNumero(MotLabelTexteDessine);
Editer.Caption:=PhrasedeNumero(cm_Editer);
Appliquer.Caption:=PhrasedeNumero(cm_ActualiserCommentaire);
Copier.Caption:=PhrasedeNumero(cm_EditCopy);
Editer.Caption:=PhrasedeNumero(cm_Editer);
Coller.Caption:=PhrasedeNumero(cm_EditPaste);
CopierDessin.Caption:=PhraseDeNumero(cm_EditeurTexteMathCopierLeDessin);
Aide.Caption:=PhrasedeNumero(cm_AideEditeur);
Dfaire1.Caption:=PhraseDeNumero(cm_EditUndo);
Slectionnertout1.Caption:=PhraseDeNumero(cm_ToutSelectionner);
tableDesVariablesPartagees^.codeFenetreAnnexe:=cf_gpEditCom;
tableDesVariablesPartagees^.handleFenetreAnnexe:=handle;
getmem(copieTexte,10000);
if commentaire<>nil then begin strcopy(copieTexte,commentaire);
  memo1.text:=copieTexte;end else memo1.text:='';
controleSyntaxe;paintBox1.visible:=true;{OkSyntax;}
color:=$E0FFFF;
top:=0;left:=0;
with ExpressionEnLigne do begin Left:=72;Top:=8;Height:=16;Width:=300;end;
memo1.left:=4;memo1.top:=32;memo1.height:=(clientHeight-90)div 2;memo1.width:=clientWidth-8;
memo1.maxlength:=tailleMaxTexteFigure;
yhBnOutil:=memo1.top+memo1.Height+5;
ybBnOutil:=yhBnOutil+hBnOutil;
for i:=1 to NbBnOutil do begin
  xgBnOutil[i]:=interGd+(i-1)*(lBnOutil+interPt);
  xdBnOutil[i]:=xgBnOutil[i]+lBnOutil;
  end;
with ExpressionDessinee do begin
  Left:=ExpressionEnLigne.left;Top:=ybBnOutil+7;
  Height:=ExpressionEnLigne.Height;Width:=ExpressionEnLigne.width;end;
scrollBox1.left:=memo1.left;scrollBox1.width:=memo1.width;
scrollBox1.top:=expressionDessinee.top+expressionDessinee.height+5;
paintBox1.left:=0;paintBox1.top:=0;
scrollBox1.height:=clientheight-scrollBox1.top-2;
controleSuspendu:=true;
installeFenetreAnnexe(numeroFigure,handle);{bouzille memo1.text !!}
memo1.text:=copieTexte;
controleSuspendu:=false;
if tableDesVariablesPartagees^.versionBridee then begin
	Copier.enabled:=false;
  CopierDessin.enabled:=false;
  SlectionnerTout1.enabled:=false;
  end;
show;memo1.setFocus;
memoModifie:=false;
showPasse:=true;
end;end;
{-----------------------------------------------------------------}
procedure TFenEditCom.PeintBoiteDeDialogue(Sender: TObject);
var oldBkMode:integer;i:byte;bou:string[20];
var AuDessusG,AudessousG,longG:integer;posit:real;
		hx,vy:real;xgauche,xdroite,yLigne,ColExp:integer;
		OkSyntax:boolean;TypExp:FontType;
begin with canvas do begin
{rectangle de fond}
pen.color:=color;brush.color:=pen.color;brush.style:=bsSolid;
rectangle(0,0,clientWidth,clientHeight);
{utile ???}
OldBkMode:=SetBkMode(handle,transparent);
{ligne de séparation entre la partie editeur du texte et la partie dessin}
yLigne:=expressionDessinee.top-5;
moveTo(1,yligne-1);pen.color:=clWhite;lineTo(clientwidth-1,yligne-1);
moveTo(1,yligne+1);pen.color:=clBlack;lineTo(clientWidth-1,yligne+1);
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
procedure TFenEditCom.prepareFermeture;
begin
if not annulationDemandee then with tableDesFigures[numeroFigure]^ do begin  {cas appliquer}
  if copieTexte='' then OkSyntax:=true else controleSyntaxe;
  if not OKsyntax then OkSyntax:=
			(MessageDlg(PhraseDeNumero(PhraseExpressionIncorrecte),
			mtConfirmation, mbYesNoCancel, 0) = idYes);
  if not OKsyntax then exit;
  if commentaire<>nil then strdispose(commentaire);
  commentaire:=strnew(Pchar(memo1.text));figureModifiee:=true;
  actualiserTexteSelonFig(numeroFigure,true);
  end;
freeMem(copieTexte,10000);
tableDesVariablesPartagees^.demandeFermetureFenetreAnnexe(handle);
end;
{-----------------------------------------------------------------}
procedure TFenEditCom.EditKeyDown(Sender: TObject; var Key: Word;
	Shift: TShiftState);
begin  case key of
	vk_escape,vk_F4:begin annulationDemandee:=true;prepareFermeture;end;
  vk_F1:AppelAideGP32(handle,HELP_CONTEXT,cm_editerCommentaire);
	vk_return:begin annulationDemandee:=false;prepareFermeture;end;
  		end;
end;
{-----------------------------------------------------------------}
procedure TFenEditCom.BoutonAideClick(Sender: TObject);
begin AppelAideGP32(handle,HELP_CONTEXT,cm_editerCommentaire);end;
{-----------------------------------------------------------------}
procedure AfficheEditeurCommentaire(NumeroFig:smallint);
var TexteFigure:Pchar;
begin if not existeFigureDeNumero(numeroFig) then exit;
with tableDesVariablesPartagees^,TableDesFigures[NumeroFig]^  do begin
if not autoriseOuvertureFenetreAnnexe(fenetreCourrier,numeroFig) then exit;
FenEditCom:=TFenEditCom.Create(application);
with FenEditCom do begin
NumeroFigure:=numeroFig;
prepareFenetreEditeur;
end;end;end;
{-----------------------------------------------------------------}
procedure FermeFenetreEditeurCommentaire;
begin with tableDesVariablesPartagees^ do begin
termineEnCours:=true;
if FenEditCom<>nil then begin
	FenEditCom.free;fenEditCom:=nil;
  end;
termineEnCours:=false;
end;end;
{-----------------------------------------------------------------}
procedure TFenEditCom.FormMouseDown(Sender: TObject; Button: TMouseButton;
	Shift: TShiftState; X, Y: Integer);
var i:byte;
begin if (Y>yhBnOutil) and (Y<ybBnOutil) then for i:=1 to NbBnOutil do
  if (X>xgBnOutil[i])and(X<xdBnOutil[i])
	 then begin insereMot(Formule[i]);exit;end;
end;
{-----------------------------------------------------------------}
procedure TFenEditCom.CopierClick(Sender: TObject);
begin memo1.CopyToClipboard;end;
{-----------------------------------------------------------------}
procedure TFenEditCom.CollerClick(Sender: TObject);
begin memo1.pasteFromClipboard;end;
{-----------------------------------------------------------------}
procedure TFenEditCom.CopierDessinClick(Sender: TObject);
begin copieDessin;end;
{-----------------------------------------------------------------}
procedure TFenEditCom.AppliquerClick(Sender: TObject);
begin annulationDemandee:=false;prepareFermeture;end;
{-----------------------------------------------------------------}
procedure TFenEditCom.AideClick(Sender: TObject);
begin AppelAideGP32(handle,HELP_CONTEXT,cm_editerCommentaire);end;
{-----------------------------------------------------------------}
procedure TFenEditCom.Dfaire1Click(Sender: TObject);
begin memo1.Undo;end;
{-----------------------------------------------------------------}
procedure TFenEditCom.Memo1Change(Sender: TObject);
begin if not showPasse then exit;
paintBox1.hide;controleSyntaxe;if OkSyntax then paintBox1.show;
memoModifie:=true;
if memo1.selStart<>0 then begin {choix de la position de l'ascenseur vertical}
  getmem(texteJusquauCurseur,5000);
  strPcopy(texteJusquauCurseur,copy(memo1.text,1,memo1.selStart));
  encombrementTexteG(texteJusquauCurseur,yHaut2,yBas2,xLong2);
  hauteurJusquauCurseur:=yBas2-yHaut2;
  freemem(texteJusquauCurseur,5000);
  positionAscenseurMax:=paintBox1.height-ScrollBox1.ClientHeight;
  positionAscenseur:=hauteurJusquauCurseur-ScrollBox1.clientHeight div 2;
  if positionAscenseur>positionAscenseurMax then positionAscenseur:=positionAscenseurMax;
  if positionAscenseur>0 then scrollBox1.vertScrollBar.position:=positionAscenseur;
	end;
end;
{-----------------------------------------------------------------}
procedure TFenEditCom.Slectionnertout1Click(Sender: TObject);
begin memo1.selectAll;end;
{-----------------------------------------------------------------}
procedure TFenEditCom.PaintBox1Paint(Sender: TObject);
begin with paintBox1.canvas do begin
setTexteCoul(handle,NoirFR);SetFontTailleEtType(TailleNormale,Normal);
if OKsyntax then expformTexteColExpColTxtTypExpTypTxtTaille(handle,
	copieTexte,0,(5-yHaut)/haut,noirFR,noirFR,normal,normal,TailleNormale);
end;end;
{-----------------------------------------------------------------}
procedure TFenEditCom.FormCloseQuery(Sender: TObject;var CanClose: Boolean);
begin with tableDesVariablesPartagees^ do begin
if fermetureParFenetreMere then begin canClose:=true;exit;end;
canClose:=not memoModifie or(MessageDlg(PhraseDeNumero
	(PhrSuppEditeurEnregistrerTexteModifie),mtConfirmation, mbYesNoCancel, 0) = idYes);
if canClose then begin annulationDemandee:=true;prepareFermeture;end;
end;end;
{-----------------------------------------------------------------}
procedure focusFenetreEditeurCommentaire;
begin if fenEditCom<>nil  then begin fenEditCom.show;
  fenEditCom.setFocus;end;end;
{-----------------------------------------------------------------}
procedure TFenEditCom.FormResize(Sender: TObject);
begin
memo1.width:=clientWidth-8;scrollBox1.width:=memo1.width;
memo1.height:=(clientHeight-90)div 2;
yhBnOutil:=memo1.top+memo1.height+5;ybBnOutil:=yhBnOutil+hBnOutil;
ExpressionDessinee.top:=ybBnOutil+7;
scrollBox1.top:=ybBnOutil+28;
scrollBox1.height:=clientHeight-scrollBox1.top-2;
repaint;
end;
{-----------------------------------------------------------------}
procedure TFenEditCom.Memo1KeyPress(Sender: TObject; var Key: Char);
begin if Key=#1 then with sender as TrichEdit do selectAll;end;
{-----------------------------------------------------------------}

procedure TFenEditCom.Memo1SelectionChange(Sender: TObject);
begin if tableDesVariablesPartagees^.versionBridee then
	with sender as TrichEdit do selLength:=0;end;
{-----------------------------------------------------------------}
procedure TFenEditCom.FormCanResize(Sender: TObject; var NewWidth,
  NewHeight: Integer; var Resize: Boolean);
begin if newHeight<400 then newHeight:=400;if newWidth<400 then newWidth:=400;
resize:=true;
end;
{-----------------------------------------------------------------}
initialization
fenEditCom:=nil;termineEnCours:=false;
finalization
if fenEditCom<>nil then begin
  with fenEditCom do begin freeMem(copieTexte,10000);end;
	fenEditCom.free;fenEditCom:=nil;end;
end.
