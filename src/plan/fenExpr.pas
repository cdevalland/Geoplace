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
unit fenExpr;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface

uses
  LCLIntf, LCLType, LMessages, SysUtils, Classes, Graphics,clipbrd, Controls, Forms, Dialogs,
  StdCtrls,baseType,BaseProc,Arbana,Desexp,Destext,gcconst,printers,PrintersDlgs, Types, WinCompat, SurfaceDessin;


type
  TFenetreExpression = class(TForm)
    BoutonOk: TButton;
    procedure FormPaint(Sender: TObject);
    procedure BoutonOkClick(Sender: TObject);

  private
    { Déclarations privées}
  fenAppelante:hWnd;
  expressionAdessiner:string;
  xdessin,ydessin:integer;
  AuDessusG,AuDessousG,longG,longTitre:integer;
  OkSyntax:boolean;
  public
    { Déclarations publiques}
  end;

var tableDesVariablesPartagees:PtableDesVariablesPartagees;
	versionComprise:integer;{variable initialisée à 1 qui permettra à GG d'indiquer aux DLL
  quelle version il comprend, de façon à permettre la coexistence de GG initial
  avec des DLL plus récentes, pour permettre une compatibilité entre un GG plus ancien
  et une DLL plus récente, ceci pour faciliter la maintenance}

procedure fermeFenetreExpression;export;
procedure montreExpression(fenetreAppelante:hwnd;expression:string;xg,yh:integer);export;
function expressionSecondaireActive:boolean;export;
procedure remplitBitmapImpressionCopie(bitmapRecu:graphics.Tbitmap);export;
{pour que ces procedures fonctionnent, il faut que les variables partagées
gaucheAimprimerCopier,hautAimprimerCopier,LargeurAimprimerCopier,HauteurAimprimerCopier
aient été calculées au préalable. Le bitmap reçu est supposé contenir
la totalité de l'image de la figure}
function enregistreImageJpegFigureGeoplace(nomDuFichier:Pchar):boolean;export;
procedure copieBitmapFigureGeoplace;export;
procedure copieAjusteeBitmapFigureGeoplace;export;
procedure imprimeFigureGeoplace;export;
procedure GPmetAjourPrinter;export;
function impressionPossible:boolean;export;
procedure setVersionComprise(numero:integer);export;{fonction destinée à de futures
	versions de GG pour indiquer leur connaissance ou non des
  nouveaux menus disponibles dans les dll
  GG 2003 ignore cette fonction et laisse donc versionComprise à 1
  GP0 et GE0 pourront utiliser aussi cette fonctionnalité}
function getVersionComprise:integer;export;{fonction utilisée par GE32
	pour connaître les compétences du GG qui l'utilise}
procedure setVersionCompriseGP0GE0Defaut;export;{destiné aux créations de figures
par GP0 ou GE0 de 2003 ou ultérieurs n'ayant pas la connaissance de versionComprise}
  
implementation

{$R *.lfm}
var FenetreExpression: TFenetreExpression;
{-----------------------------------------------------------------}
procedure CopieBitmapDansPressePapiers(B:Graphics.Tbitmap);
{portage : une image PNG, que tous les logiciels collent ; sous Windows, aussi le bitmap
 du système (CF_BITMAP). Sous Linux, le BMP que place clipboard.Assign(bitmap) n'est pas
 collé par LibreOffice : il n'y est donc pas mis.}
var Png:TPortableNetworkGraphic;FluxPNG{$IFDEF WINDOWS},FluxBMP{$ENDIF}:TMemoryStream;
begin FluxPNG:=TMemoryStream.Create;Png:=TPortableNetworkGraphic.Create;
{$IFDEF WINDOWS}FluxBMP:=TMemoryStream.Create;{$ENDIF}
try Png.Assign(B);Png.SaveToStream(FluxPNG);FluxPNG.Position:=0;
  {$IFDEF WINDOWS}B.SaveToStream(FluxBMP);FluxBMP.Position:=0;{$ENDIF}
  Clipboard.Open;
  try Clipboard.Clear;
    {$IFDEF WINDOWS}Clipboard.AddFormat(PredefinedClipboardFormat(pcfBitmap),FluxBMP);{$ENDIF}
    Clipboard.AddFormat(RegisterClipboardFormat('image/png'),FluxPNG);
  finally Clipboard.Close;end;
finally Png.Free;FluxPNG.Free;{$IFDEF WINDOWS}FluxBMP.Free;{$ENDIF}end;
end;
{-----------------------------------------------------------------}
procedure setVersionComprise(numero:integer);
begin versionComprise:=numero;end;
{-----------------------------------------------------------------}
function getVersionComprise:integer;
begin result:=versionComprise;end;
{-----------------------------------------------------------------}
procedure setVersionCompriseGP0GE0Defaut;
begin versionComprise:=2;end;
{-----------------------------------------------------------------}
procedure TFenetreExpression.FormPaint(Sender: TObject);
var oldBkMode,ColExp:integer;TypExp:FontType;
begin with canvas do begin
OldBkMode:=SetBkMode(handle,transparent);
pen.color:=clBlue;
brush.style:=bsSolid;
brush.color:=clwhite;
SetFontTailleEtType(TaillePetite,Normal);
setTexteCoul(SurfaceDe(handle),BleuFR);TypExp:=normal;ColExp:=bleuFR;
GEExpFormTailleTypCol(SurfaceDe(handle),expressionAdessiner,xdessin/larg,
			ydessin/haut,TaillePetite,TypExp,ColExp);
brush.style:=bsclear;
SetFontTailleEtType(TailleNormale,Normal);
SetBkMode(handle,OldBkMode);
end;end;
{-----------------------------------------------------------------}
procedure fermeFenetreExpression;
begin with tableDesVariablesPartagees^ do begin
if not fenExpressionOuverte then exit;
fermetureParFenetreMere:=true;cacheFiche(fenetreExpression);
fenetreExpression.free;fenetreExpression:=nil;
fermetureParFenetreMere:=false;
fenExpressionOuverte:=false;
end;end;
{-----------------------------------------------------------------}
procedure montreExpression(fenetreAppelante:hwnd;expression:string;xg,yh:integer);
begin
if not tableDesVariablesPartagees^.fenExpressionOuverte then
	FenetreExpression:=TFenetreExpression.Create(application);
with fenetreExpression do begin hide;top:=yh;left:=xg;borderIcons:=[];
fenAppelante:=fenetreAppelante;
expressionAdessiner:=expression;
EncombrementExpG(expressionAdessiner,AudessusG,AudessousG,LongG,OkSyntax);
clientWidth:=longG+20;if clientWidth<150 then clientWidth:=150;
xdessin:=round(clientWidth/2-longG/2);
clientHeight:=auDessousG-auDessusG+boutonOk.height+6;
boutonOK.top:=clientHeight-boutonOk.height-3;
boutonOk.left:=round(clientWidth/2-boutonOk.width/2);
ydessin:=-auDessusG;
tableDesVariablesPartagees^.fenExpressionOuverte:=true;
{portage : à l'origine, setParent(handle,getParent(fenetreAppelante)) en faisait une fenêtre fille
 de la fenêtre principale, qui gardait son cadre sous Windows ; avec la LCL, elle le perd (ni titre
 ni bordure). Elle reste une fenêtre à part, au-dessus du dialogue qui l'appelle, xg et yh étant
 alors des coordonnées d'écran (celles du dialogue).}
if FindControl(fenetreAppelante) is TCustomForm then begin
	PopupMode:=pmExplicit;PopupParent:=TCustomForm(FindControl(fenetreAppelante));end;
show;
end;end;
{-----------------------------------------------------------------}
procedure TFenetreExpression.BoutonOkClick(Sender: TObject);
begin postMessage(tableDesVariablesPartagees.fenetreMereDeGP32,wm_user+wm_fermeFenetreExpression,0,0);end;
{-----------------------------------------------------------------}
function expressionSecondaireActive:boolean;
begin result:=tableDesVariablesPartagees^.fenExpressionOuverte and fenetreExpression.Active;end;
{-----------------------------------------------------------------}
{procedures et fonctions de copie impression}
function enregistreImageJpegFigureGeoplace(nomDuFichier:Pchar):boolean;
var imageJpeg:TjpegImage;
begin with tableDesVariablesPartagees^ do begin
result:=false;if bitmapAimprimerCopier=nil then exit;result:=true;
imageJpeg:=TjpegImage.create;
imageJpeg.compressionQuality:=100;
imageJpeg.assign(bitmapAimprimerCopier);
try imageJpeg.SaveToFile(nomduFichier) except result:=false;end;
imageJpeg.free;bitmapAimprimerCopier.free;bitmapAimprimerCopier:=nil;
end;end;
{-----------------------------------------------------------------}
procedure remplitBitmapImpressionCopie(bitmapRecu:graphics.Tbitmap);
begin with tableDesVariablesPartagees^ do begin
if bitmapAimprimerCopier<>nil then begin bitmapAimprimerCopier.free;
  	bitmapAimprimerCopier:=nil;end;
if bitmapRecu=nil then exit;
bitmapAimprimerCopier:=graphics.Tbitmap.create;
bitmapAimprimerCopier.width:=largeurAimprimerCopier;
bitmapAimprimerCopier.height:=hauteurAimprimerCopier;
bitmapAimprimerCopier.canvas.Draw(-gaucheAimprimerCopier,-hautAimprimerCopier,bitmapRecu);
end;end;
{-----------------------------------------------------------------}
procedure copieAjusteeBitmapFigureGeoplace;
var bitmapLocal:Tbitmap;rectLocal:Trect;MyFormat:word;Adata:Thandle;Apalette:Hpalette;
begin with tableDesVariablesPartagees^ do begin
if bitmapAimprimerCopier=nil then exit;
bitmapLocal:=Graphics.Tbitmap.create;
rectLocal.left:=0;rectLocal.top:=0;
rectLocal.right:=round(largeurImageVoulueEnMM/25.4{passage en pouces}*96{ppp});
rectLocal.bottom:=round(rectLocal.right/LargeurAimprimerCopier*HauteurAimprimerCopier);
bitmapLocal.width:=rectLocal.Right+1;bitmapLocal.height:=rectLocal.bottom+1;
bitmapLocal.canvas.stretchDraw(rectLocal,bitMapAimprimerCopier);
CopieBitmapDansPressePapiers(bitmapLocal);{portage LCL : à la place de SaveToClipboardFormat/SetAsHandle}
bitmapLocal.free;
bitmapAimprimerCopier.free;bitmapAimprimerCopier:=nil;
{bitmapAimprimerCopier doit être détruit dans le module (GP32 ou GE32) où il a été créé.}
end;end;
{-----------------------------------------------------------------}
procedure copieBitmapFigureGeoplace;
var MyFormat:word;Adata:Thandle;Apalette:Hpalette;
begin with tableDesVariablesPartagees^ do begin
if bitmapAimprimerCopier=nil then exit;
CopieBitmapDansPressePapiers(bitmapAimprimerCopier);{portage LCL}
bitmapAimprimerCopier.free;bitmapAimprimerCopier:=nil;end;end;
{-----------------------------------------------------------------}
procedure imprimeFigureGeoplace;
{toutes les données sont supposées se trouver dans la table des variables partagées}
var {rectLocal,}rectLocal2:Trect;largeurRect,hauteurRect:integer;{bitmapLocal:Tbitmap;}
	MyFormat:word;Adata:Thandle;Apalette:Hpalette;pcharLocal:array[0..201]of char;
	dialogueImpression:TPrintDialog;choixFait:boolean;
begin with tableDesVariablesPartagees^,printer do begin
if bitMapAimprimerCopier=nil then exit;
{portage : sous Windows, l'imprimante se choisissait dans « Configurer l'imprimante » ;
 sous Linux et macOS, cette fenêtre ne règle que la page. On propose donc le choix de
 l'imprimante (ou d'un fichier PDF) au moment d'imprimer.}
dialogueImpression:=TPrintDialog.Create(nil);
try choixFait:=dialogueImpression.Execute;finally dialogueImpression.Free;end;
if not choixFait then begin
  bitmapAimprimerCopier.free;bitmapAimprimerCopier:=nil;exit;end;
{title:='Geoplan-Geospace';}
{tests}
{info(chaine(getDeviceCaps(handle,horzsize)),'Horzsize');
info(chaine(getDeviceCaps(handle,vertsize)),'Vertsize');
info(chaine(getDeviceCaps(handle,horzres)),'Horzres');
info(chaine(getDeviceCaps(handle,vertres)),'Vertres');
info(chaine(getDeviceCaps(handle,PHYSICALWIDTH)),'PHYSICALWIDTH');
info(chaine(getDeviceCaps(handle,PHYSICALHeight)),'PHYSICALHeight');
info(chaine(PageWidth),'PageWidth');}
{info(chaine(PageHeight),'PageHeight');}
{bitmapAimprimerCopier.free;bitmapAimprimerCopier:=nil;exit;}
{portage LCL : largeur imprimable en mm = PageWidth/XDPI*25,4 (au lieu de GetDeviceCaps(handle,HORZSIZE))}
largeurRect:=round(pageWidth*largeurImageVoulueEnMM/(pageWidth/XDPI*25.4));
hauteurRect:=round(hauteurAimprimerCopier/largeurAimprimerCopier*largeurRect);
rectLocal2.left:=(pageWidth-largeurRect) div 2;
if rectLocal2.left>200 then rectLocal2.left:=200;
rectLocal2.top:=(pageHeight-hauteurRect) div 2;
if rectLocal2.top>200 then rectLocal2.top:=200;
rectLocal2.right:=rectLocal2.left+largeurRect;
rectLocal2.bottom:=rectLocal2.top+	hauteurRect;
{bitmapLocal:=Graphics.Tbitmap.create;
bitmapLocal.width:=rectLocal2.Right+1;bitmapLocal.height:=rectLocal2.bottom+1;
rectLocal.left:=0;rectLocal.top:=0;
rectLocal.right:=rectLocal2.right-rectLocal2.left;
rectLocal.bottom:=rectLocal2.bottom-rectLocal2.top;
{bitmapLocal.canvas.stretchDraw(rectLocal,bitMapAimprimerCopier);}
StrPLCopy(pcharLocal,GetTempDir,200);{portage}
bitmapAimprimerCopier.saveToFile(pcharLocal+'essai.bmp');
bitmapAimprimerCopier.loadFromFile(pcharLocal+'essai.bmp');
{bitmapLocal.saveToFile(pcharLocal+'essai.bmp');
bitmapLocal.loadFromFile(pcharLocal+'essai.bmp');}
deleteFile(pcharLocal+'essai.bmp');
beginDoc;
  canvas.stretchDraw(rectLocal2,bitMapAimprimerCopier);
  {canvas.Draw(rectLocal2.left,rectLocal2.top,bitMapLocal);
	canvas.brush.color:=noirFR;canvas.FrameRect(rectLocal2);}
endDoc;
{bitmapLocal.free;}bitmapAimprimerCopier.free;bitmapAimprimerCopier:=nil;
end;end;
{-----------------------------------------------------------------}
procedure GPmetAjourPrinter;
begin with tableDesVariablesPartagees^ do begin
{portage LCL : HORZSIZE/VERTSIZE et PHYSICALOFFSETX/Y remplacés par XDPI/YDPI et la marge du papier}
largeurPapierMaxEnMM:=round(25.4/printer.XDPI
	*(printer.PageWidth-2*printer.PaperSize.PaperRect.WorkRect.Left));
hauteurPapierMaxEnMM:=round(25.4/printer.YDPI
	*(printer.PageHeight-2*printer.PaperSize.PaperRect.WorkRect.Top));
end;end;
{-----------------------------------------------------------------}
function impressionPossible:boolean;
begin result:=printer<>nil;end;
{-----------------------------------------------------------------}

var i:integer;
initialization
versionComprise:=1;
fenetreExpression:=nil;
tableDesVariablesPartagees:=new(PtableDesVariablesPartagees);
with tableDesVariablesPartagees^ do begin
	NbVarImport:=0;
  FenetreMereDeGE32:=0;
  FenetreMereDeGP32:=0;
  handleFenetreFigure:=0;
  codeFenetreAnnexe:=0;
  unNumeroDinscription:=0;
	tableModifiee:=false;
  fenExpressionOuverte:=false;
  boiteSecondaireOuverte:=false;
  fermetureParFenetreMere:=false;
  infoObjEnCours:=false;
  for i:=1 to NbMaxFigImport do blocImport[i]:=nil;
  LangueEnCours:=Francais;
  languePermanente:=Francais;
  numFigProprietaireDialogue:=0;
  FenetreAccueilGeoplace:=0;
  ficheGeoplace:=nil;
  fondNoirDansGeoplace:=false;
  dernierRepertoireUtilise:='';
  GrosAffichageDansGeoplace:=false;
  pref_ensembleOptionsAretirer:=[];
  pref_autresChoix:=[];
  pref_dossierDeTravail:='';
  pref_langueLue:=0;
  pref_texteFigureGeoplan:=nil;
  pref_texteFigureGeospace:=nil;
  pref_creerHS:=true;
  versionBridee:=false;
  onGardeUneFenetreDelphiVisible:=false;
  fenetreDelphiVisible:=0;
  dossierAideGeoplace:='';
  gaucheAimprimerCopier:=0;hautAimprimerCopier:=0;
  largeurAimprimerCopier:=700;
  hauteurAimprimerCopier:=500;
  PixelsPerInchAimprimer:=96;
  bitMapAimprimerCopier:=nil;
  end;
finalization        
if fenetreExpression<>nil then fenetreExpression.free;
with tableDesVariablesPartagees^ do begin
  if pref_texteFigureGeoplan<>nil then strdispose(pref_texteFigureGeoplan);
  if pref_texteFigureGeospace<>nil then strdispose(pref_texteFigureGeospace);
  pref_texteFigureGeoplan:=nil;
  pref_texteFigureGeospace:=nil;
  if bitmapAimprimerCopier<>nil then bitmapAimprimerCopier.free;
	end;
dispose(tableDesVariablesPartagees); 
end.

