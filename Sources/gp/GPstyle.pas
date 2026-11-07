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
{version du 28-11-2002}
unit GPstyle;
interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls,GCconst,GPconst,baseProc,baseType,GPatome,GPtype,GPinterF,GPselect,FenExpr;

const
{Il est important que les constantes ci-dessous soient différentes de
 cm_style}
	id_FermeFenetreStyle=100;
	id_AideFenetreStyle=101;
  maxCouleurs=35; {pour 36 couleurs}
	MaxCases=MaxCouleurs+26;

type
  texteLigne=record
		X,Y:integer;
		Texte:string[15];
	end;

  TFenetreStyle = class(TForm)
    BoutonFermer: TButton;
    BoutonRappel: TButton;
    BoutonAide: TButton;
    procedure PeintFenetreDeStyle(Sender: TObject);
    procedure FormMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure BoutonFermerClick(Sender: TObject);
    procedure BoutonRappelClick(Sender: TObject);
    procedure BoutonAideClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Déclarations privées}
		TheLogFont:TLogFont;
		SelectCase,ColCase:TRect;{cases de sélection et de couleur courante}
		CaseSelectionnee:byte;
		CouleurCouranteNonRVB:byte;
		BnFocus:byte;
		Cases:Array[0..MaxCases] of TRect;
		Styles: Array[0..MaxCases] of Byte;
		Textes:array[1..8] of TexteLigne;
    xBn,yBn,lBn:word;{abscisse (du premier), ordonnée et largeur des boutons}
    AideDemandee:boolean;
    numeroFigureClienteStyle:integer;

    procedure InitCases;
    procedure initStyles;
    procedure InitTextes;
    procedure InitTheLogFont;
    function InsideCase(X,Y:Integer;var Index:byte):Boolean;
    procedure DessineCase(aDC:HDC;index:byte;select:boolean);
    procedure Peint(PaintDC:HDC);
    procedure ChangeCase(index:byte);
    procedure prepareFenetre;
    procedure prepareFermeture;
    procedure WMSaisie(var Message: TMessage); message WM_user+WM_Saisie;
  public
    { Déclarations publiques}
  end;

var fenetreStyleOuverte:boolean;
procedure fermeFenetreStyle;
procedure AfficheFenetreStyle(numeroFigure:word);
procedure focusFenetreStyle;
function FenetreStyleSelectionne:byte;
{-----------------------------------------------------------------}
implementation
uses GPraPour,GPfenFig;

{$R *.DFM}
const
id_ChangeCoulParDefaut=102;
	id_Valid=1;
	id_Rappel=2;
	id_Aide=3;
	hEdit=25;hCar=14;lCarE=10;lCar=8;
	L4Rect=30;L3Rect=39;L2Rect=58;h1Rect=18;h2Rect=23;inter=4;
  L6Rect=20;
		 {dimensions des éléments de la fenêtre}
	hZoneCoul=6;{(maxCouleurs+1) div 4)}
var FenetreStyle: TFenetreStyle;
{-----------------------------------------------------------------}
{ Retourne true si le point X, Y est dans une des cases }
function TFenetreStyle.InsideCase(X,Y:Integer;var Index:byte):Boolean;
var Curseur:TPoint;
		i:byte;
begin
	Curseur.X:=X;Curseur.Y:=Y;InsideCase:=true;
	if PtInRect(ColCase,Curseur) then begin Index:=MaxCases+1;exit;end;
	for i:=0 to maxCases do	if PtInRect(Cases[i],Curseur) then	begin
		 { A l'intérieur de la case n° i}
		Index:=i;exit;
	end;
	InsideCase:=false
end;
{-----------------------------------------------------------------------}
procedure TFenetreStyle.InitCases;
var	i,j,k:byte;
		Gche:integer;
		Ht:integer;
begin
	{Couleur}
	Gche:=2;Ht:=2;
	for k:=0 to MaxCouleurs do begin
		i:=k div 6;j:=k mod 6;
		with Cases[k] do begin Left:=Gche+j*L6Rect;Top:=Ht+i*h1Rect;
    	Right:=left+L6Rect;Bottom:=Top+h1Rect;end;
	end;
	{Point}
	Gche:=1{round(Max(0,(Attr.W-3*(L3Rect+1)+1)/2))};Ht:=Ht+6*h1Rect+inter+hCar;
	for k:=0 to 5 do with Cases[MaxCouleurs+1+k] do begin
		if k<3 then begin Left:=Gche+k*(L4Rect+1);Top:=ht;end
		else begin Left:=Gche+(k-3)*(L4Rect+1);Top:=ht+h1Rect+1;end;
		Right:=left+L4Rect;Bottom:=Top+h1Rect;
	end;
	with Cases[MaxCouleurs+7] do begin
		Left:=Gche+3*(L4Rect+1);Top:=ht;Right:=left+l4Rect;Bottom:=Top+2*h1Rect+1;
	end;
	{Ligne}
	Gche:=1;Ht:=Ht+2*h1Rect+inter+hCar;
	for k:=0 to 3 do with Cases[MaxCouleurs+8+k] do begin
			Left:=Gche+k*(L4Rect+1);Top:=ht;Right:=left+L4Rect;Bottom:=Top+h1Rect;
	end;
	{Repère}
	Gche:=1{round(Max(0,(Attr.W-3*(L3Rect+1)+1)/2))};Ht:=Ht+h1Rect+inter+hCar;
	for k:=0 to 3 do with Cases[MaxCouleurs+12+k] do begin
			Left:=Gche+k*(L4Rect{3Rect}+1);Top:=ht;Right:=left+L4Rect{3Rect};Bottom:=Top+h2Rect;
	end;
	{Motif}
	Gche:=1{round(Max(0,(Attr.W-3*(L3Rect+1)+1)/2))};Ht:=Ht+h2Rect+inter+hCar;
	for k:=0 to 8 do begin
		i:=k div 3;j:=k mod 3;
		with Cases[MaxCouleurs+16+k] do begin
			Left:=Gche+j*(L3Rect+1);Top:=Ht+i*(h1Rect+1);Right:=left+L3Rect;Bottom:=Top+h1Rect;
		end;
	end;
	{Etat:dessiné ou non}
	Gche:=round(Max(0,(Width-2*(L2Rect+2))/2));Ht:=Ht+3*(h1Rect+1)+inter;
	for k:=0 to 1 do with Cases[MaxCouleurs+25+k] do begin
			Left:=Gche+k*(L2Rect+2);Top:=ht;Right:=left+L2Rect;Bottom:=Top+h2Rect;
	end;
end;
{-----------------------------------------------------------------------}
procedure TFenetreStyle.initStyles;
var i:byte;

begin
	{les couleurs}
	Styles[0]:=exBlanc;Styles[1]:=exNoir;Styles[2]:=exGris;Styles[3]:=exGrisFonce;
	Styles[4]:=exRose;Styles[5]:=exRoseFonce;Styles[6]:=exRouge;Styles[7]:=exRougeFonce;
	Styles[8]:=exCiel;Styles[9]:=exCielFonce;Styles[10]:=exBleu;Styles[11]:=exBleuFonce;
	Styles[12]:=exJaune;Styles[13]:=exJauneFonce;Styles[14]:=exVert;Styles[15]:=exVertFonce;
  for i:=16 to 35 do Styles[i]:=sty_RVBmin+i-16;
	{les points}
	i:=MaxCouleurs+1;
	Styles[i]:=sty_Lettre;Styles[i+1]:=Sty_MarqueEtLettre;Styles[i+2]:=Sty_MarqueEpaisseEtLettre;
	Styles[i+3]:=sty_MarqueFine;Styles[i+4]:=Sty_Marque;Styles[i+5]:=Sty_MarqueEpaisse;
	Styles[i+6]:=sty_DeplacerNom;
	{les lignes}
	i:=MaxCouleurs+8;
	Styles[i]:=Sty_ContinuFin;Styles[i+1]:=Sty_ContinuEpais;
	Styles[i+2]:=Sty_TireteFin;Styles[i+3]:=Sty_TireteEpais;
	{les repères}
	i:=MaxCOuleurs+12;
	Styles[i]:=Sty_NonGradue;Styles[i+1]:=Sty_Gradue;
	Styles[i+2]:=Sty_Chiffre;Styles[i+3]:=Sty_Quadrille;
	{les motifs}
	i:=MaxCouleurs+16;
	Styles[i]:=Sty_Transparent;Styles[i+1]:=Sty_CouleurFond;
	Styles[i+2]:=Sty_Plein;Styles[i+3]:=Sty_hHorizontal;
	Styles[i+6]:=Sty_hVertical;Styles[i+4]:=Sty_hDiagonal;
	Styles[i+7]:=Sty_hDiagonalInverse;Styles[i+5]:=Sty_Croise;
	Styles[i+8]:=Sty_CroiseDiagonal;
	{les états}
	i:=MaxCouleurs+25;
	Styles[i]:=Sty_NonDessine;Styles[i+1]:=Sty_Dessine;

end;
{-----------------------------------------------------------------------}
procedure TFenetreStyle.InitTextes;
var i:byte;
begin
	with Textes[1] do begin Y:=2+hZoneCoul*h1Rect+Inter;Texte:=copy(PhraseDeNumero(MotGoStylePoint),1,12);end;
	with Textes[2] do begin Y:=Textes[1].Y+hCar+2*h1Rect+1+Inter;Texte:=Copy(PhraseDeNumero(MotGoStyleLigne),1,12);end;
	with Textes[3] do begin Y:=Textes[2].Y+hCar+h1Rect+Inter;Texte:=copy(PhraseDeNumero(MotGoStyleRepere),1,12);end;
	with Textes[4] do begin Y:=Textes[3].Y+hCar+h2Rect+Inter;Texte:=copy(PhraseDeNumero(MotGoStyleMotif),1,12);end;
	with Textes[5] do begin	Y:=Textes[4].Y+hCar+3*(h1Rect+1)+Inter;Texte:='';end;
	with Textes[6] do begin	Y:=Textes[5].Y+h2Rect+Inter;Texte:=copy(PhraseDeNumero(MotGoStyleSelection),1,12);end;
	with Textes[7] do begin	Y:=Textes[6].Y+hCar+{2* si nom exite...}hEdit+2*Inter;Texte:='';end;
	with Textes[8] do begin	Y:=Textes[7].Y+hEdit+Inter;Texte:='';end;
	for i:=1 to 8 do with Textes[i] do X:=round((width-Length(texte)*lCar)/2);
end;
{-----------------------------------------------------------------------}
procedure TFenetreStyle.InitTheLogFont;
 begin
	with TheLogFont do begin
		lfHeight:=16;lfWidth:=8;
		lfEscapement:=0;lfOrientation:=0;
		lfWeight:=FW_Medium;
		lfItalic:=0;lfUnderline:=0;lfStrikeOut:=0;
		lfCharSet:=ANSI_CHARSET;
		lfOutPrecision:=OUT_DEFAULT_PRECIS;
		lfClipPrecision:=CLIP_DEFAULT_PRECIS;
		lfQuality:=DEFAULT_QUALITY;
		lfPitchAndFamily:=FIXED_PITCH;
		StrCopy(lfFaceName,'CourierNew');
	 end;
 end;
{--------------------------------------------------------------------}
procedure TFenetreStyle.DessineCase(aDC:HDC;index:byte;select:boolean);
var NewBrush,OldBrush:HBrush;
		aLogBrush:TlogBrush;
		NewPen,oldPen:HPen;
		NewFont,OldFont:HFont;
		xO,yO,xD,yD,xF,yF,x,y:integer;
		epaisseur,i:byte;{pour simuler le crayon ps_Dot avec une épaisseur supérieure à 1}
		P:array[0..40] of char;
    motDessine,motNon:mot;
begin
	if Index=255 then exit;
	case index of
		0..maxCouleurs:begin
			if Styles[index]=exGris then NewPen:=createPen(ps_Solid,1,grisFR)
			else  NewPen:=createPen(ps_Solid,1,coulRVBdeNonRVB(Styles[index]));
			oldPen:=selectObject(aDC,NewPen);
			NewBrush :=CreateSolidBrush(coulRVBdeNonRVB(Styles[index]));
			OldBrush := SelectObject(aDC,NewBrush);
			if Select then with SelectCase do Rectangle(aDC,Left,Top,Right,Bottom)
			else with Cases[Index] do Rectangle(aDC,Left,Top,Right,Bottom);
		end;
		MaxCouleurs+1..MaxCouleurs+7:begin   {les points}
			NewBrush:=getStockObject(White_Brush);
			OldBrush:=SelectObject(aDC,NewBrush);
			NewPen:=getStockObject(Black_Pen);
			OldPen:=SelectObject(aDC,NewPen);
			if Select then with SelectCase do Rectangle(aDC,Left,Top,Right,Bottom)
			else with Cases[Index] do Rectangle(aDC,Left,Top,Right,Bottom);
			SelectObject(aDC,OldPen);DeleteObject(NewPen);
			if Select then with SelectCase do begin
				xO:=((Left+Right) div 2);xD:=xO-5;yO:=((Top+Bottom) div 2);yD:=Top+7;
				xF:=xD+3;yF:=Top+((Bottom-Top-hCar) div 2);
			end else with Cases[index] do begin
				xO:=((Left+Right) div 2);xD:=xO-5;yO:=((Top+Bottom) div 2);yD:=Top+7;
				xF:=xD+3;yF:=Top+((Bottom-Top-hCar) div 2);
			end;
			if index=MaxCouleurs+7 then begin xF:=xF-7;yF:=yF-3;end;
			with TheLogFont do begin lfHeight:=16;lfWidth:=8;end;
			DeleteObject(SelectObject(aDC,CreateFontIndirect(TheLogFont)));
			SetTextColor(aDC,bleuFR);
			if index-MaxCouleurs in [1,2,3,7] then textOut(aDC,xF,yF,'A',1);
			if index>MaxCouleurs+1 then begin
				if index-MaxCouleurs in [2,5] then NewPen:=createPen(ps_Solid,2,bleuFR);
				if index-MaxCouleurs in [4] then NewPen:=createPen(ps_Solid,1,bleuFR);
				if index-MaxCouleurs in [3,6] then NewPen:=createPen(ps_Solid,4,bleuFR);
				if index-MaxCouleurs in [7] then NewPen:=createPen(ps_Solid,1,rougeCR);
				OldPen:=SelectObject(aDC,NewPen);
				if index=MaxCouleurs+7 then begin
					xD:=xO-8;xF:=xO+8;yD:=yO-8;yF:=yO+8;arc(aDC,xD,yD,xF,yF,xD,yF-3,xO-2,yD+1);
					MoveTo(aDC,xO+2,yF-6);LineTo(aDC,xO-3,yF-1);LineTo(aDC,xO+2,yF+4);
				end else begin MoveTo(aDc,xD,yD);lineTo(aDC,xD+1,yD);end;
			end;
		end;
		MaxCouleurs+8..MaxCouleurs+11:begin   {les lignes}
			NewBrush:=getStockObject(White_Brush);
			OldBrush:=SelectObject(aDC,NewBrush);
			NewPen:=getStockObject(Black_Pen);
			OldPen:=SelectObject(aDC,NewPen);
			if Select then with SelectCase do Rectangle(aDC,Left,Top,Right,Bottom)
			else with Cases[Index] do Rectangle(aDC,Left,Top,Right,Bottom);
			SelectObject(aDC,OldPen);DeleteObject(NewPen);
			epaisseur:=1;
			if index=MaxCouleurs+8 then NewPen:=createPen(ps_Solid,2,bleuFR);
			if index=MaxCouleurs+9 then NewPen:=createPen(ps_Solid,4,bleuFR);
			if index=MaxCouleurs+10 then begin
				NewPen:=createPen(ps_Dot,1,bleuFR);epaisseur:=2;
			end;
			if index=MaxCouleurs+11 then begin
				NewPen:=createPen(ps_Dot,1,bleuFR);epaisseur:=4;
			end;
			OldPen:=SelectObject(aDC,NewPen);
			if Select then with SelectCase do begin
				yD:=((Top+Bottom) div 2)+1;xD:=left+2;xF:=Right-2;
			end else with Cases[index] do begin
				yD:=((Top+Bottom) div 2)+1;xD:=left+2;xF:=Right-2;
			end;
			for i:=1 to epaisseur do begin
				MoveTo(aDC,xD,yD+1-i);LineTo(aDC,xF,yD+1-i);
			end;
		end;{les lignes}
		MaxCouleurs+12..MaxCouleurs+15:begin {les repères}
			NewBrush:=getStockObject(White_Brush);
			OldBrush:=SelectObject(aDC,NewBrush);
			NewPen:=getStockObject(Black_Pen);
			OldPen:=SelectObject(aDC,NewPen);
			if Select then with SelectCase do begin
				Rectangle(aDC,Left,Top,Right,Bottom);
				xO:=((Left+Right) div 2)-2;yO:=((Top+Bottom) div 2)-2{+2};
				xD:=left+2;xF:=Right-2;yD:=Top+2;yF:=Bottom-2;
			end else with Cases[index] do begin
				Rectangle(aDC,Left,Top,Right,Bottom);
				xO:=((Left+Right) div 2)-2;yO:=((Top+Bottom) div 2)-2{+2};
				xD:=left+2;xF:=Right-2;yD:=Top+2;yF:=Bottom-2;
			end;
			SelectObject(aDC,OldPen);DeleteObject(NewPen);
			NewPen:=createPen(ps_Solid,1,rougeCR);
			OldPen:=SelectObject(aDC,NewPen);
			if (index=MaxCouleurs+13) or (index=MaxCouleurs+14) then begin
				x:=xO{-5};
				while x>xD do begin	MoveTo(aDC,x,yO-1);lineTo(aDc,x,yO+2);dec(x,5);end;
				x:=xO+5;
				while x<xF do begin	MoveTo(aDC,x,yO-1);lineTo(aDc,x,yO+2);inc(x,5);end;
			end;
			if index=MaxCouleurs+14 then begin
				with TheLogFont do begin lfHeight:=14;lfWidth:=6;end;
				DeleteObject(SelectObject(aDC,CreateFontIndirect(TheLogFont)));
				setTextColor(aDC,rougeCR);
				TextOut(aDC,xO+2,yO,'5',1);
				if select then TextOut(aDC,xO-23,yO,'0',1);
				with TheLogFont do begin lfHeight:=16;lfWidth:=8;end;
				DeleteObject(SelectObject(aDC,CreateFontIndirect(TheLogFont)));
			end;
			if index=MaxCouleurs+15 then begin
				yO:=yO+4;
				x:=xO-5;
				while x>xD do begin	MoveTo(aDC,x,yD);lineTo(aDc,x,yF);dec(x,5);end;
				x:=xO+5;
				while x<xF do begin	MoveTo(aDC,x,yD);lineTo(aDc,x,yF);inc(x,5);end;
				y:=yO-5;
				while y>yD do begin	MoveTo(aDC,xD,y);lineTo(aDc,xF,y);dec(y,5);end;
				y:=yO+5;
				while y<yF do begin	MoveTo(aDC,xD,y);lineTo(aDc,xF,y);inc(y,5);end;
			end;
			SelectObject(aDC,OldPen);DeleteObject(NewPen);
			NewPen:=createPen(ps_Solid,1,bleuFR);
			OldPen:=SelectObject(aDC,NewPen);
			MoveTo(aDC,xD,yO);lineTo(aDc,xF,yO);
			if index=MaxCouleurs+15 then begin
				MoveTo(aDC,xF-1,yO-1);lineTo(aDc,xF-1,yO+2);
				MoveTo(aDC,xO,yD);lineTo(aDc,xO,yF);
				MoveTo(aDC,xO-1,yD+1);lineTo(aDc,xO+2,yD+1);
			end;
		end;{les repères}
		MaxCouleurs+16..MaxCouleurs+24:begin  {les motifs}
			NewBrush:=getStockObject(White_Brush);
			OldBrush:=SelectObject(aDC,NewBrush);
			NewPen:=createPen(ps_Solid,1,noirFR);
			OldPen:=SelectObject(aDC,NewPen);
			if Select then with SelectCase do Rectangle(aDC,Left,Top,Right,Bottom)
			else with Cases[Index] do Rectangle(aDC,Left,Top,Right,Bottom);
			SelectObject(aDC,OldBrush);DeleteObject(NewBrush);
			{on a d'abord rempli les cases avec du blanc}
			i:=Index-MaxCouleurs-15;
			if i=1 then NewBrush:=getStockObject(LtGray_Brush);
			if i=2 then	NewBrush:=getStockObject(White_Brush);
			if i=3 then begin
				with aLogBrush do begin
					lbStyle:=bs_Solid;lbColor:=bleuFR;lbHatch:=bs_Solid;
				end;
				NewBrush:=createBrushIndirect(aLogBrush);
			end;
			if i=4 then newBrush:=createHatchBrush(hs_horizontal,bleuFR);
			if i=5 then newBrush:=createHatchBrush(hs_FDiagonal,bleuFR);
			if i=6 then newBrush:=createHatchBrush(hs_Cross,bleuFR);
			if i=7 then newBrush:=createHatchBrush(hs_vertical,bleuFR);
			if i=8 then newBrush:=createHatchBrush(hs_BDiagonal,bleuFR);
			if i=9 then newBrush:=createHatchBrush(hs_DiagCross,bleuFR);
			OldBrush:=SelectObject(aDC,NewBrush);
			if Select then with SelectCase do begin
				Rectangle(aDC,Left,Top,Right,Bottom);
				xD:=((Right+Left) div 2)-4;yD:=Top+((Bottom-Top-hCar) div 2);
			end else with Cases[Index] do begin
				Rectangle(aDC,Left,Top,Right,Bottom);
				xD:=((Right+Left) div 2)-3;yD:=Top+((Bottom-Top-hCar) div 2);
			end;
			setTextColor(aDC,rougeCR);
			if i=1 then TextOut(aDC,xD,yD,'T',1);
			if i=2 then TextOut(aDC,xD,yD,'F',1);
			if i=3 then TextOut(aDC,xD,yD,'P',1);
		end;{les motifs}
		maxCouleurs+25..MaxCouleurs+26:begin  {les états}
			NewBrush:=getStockObject(White_Brush);
			OldBrush:=SelectObject(aDC,NewBrush);
			if index=MaxCouleurs+25 then NewPen:=createPen(ps_Solid,1,rougeCR)
			else NewPen:=createPen(ps_Solid,1,bleuFR);
			OldPen:=SelectObject(aDC,NewPen);
      motDessine:=phraseDeNumero(MotGoStyleDessine);
      motNon:=phraseDeNumero(MotGoStyleNon);
			if Select then with SelectCase do begin
				Rectangle(aDC,Left,Top,Right,Bottom);
        xD:=Left+((Right-Left-length(motNon)*5) div 2);yD:=Top-1;
				xF:=left+((Right-left-length(motDessine)*5) div 2);yF:=Top+8;
				xO:=xF;yO:=Top+((Bottom-Top-hCar) div 2);
			end else with Cases[Index] do begin
				Rectangle(aDC,Left,Top,Right,Bottom);
				xD:=Left+((Right-Left-length(motNon)*5) div 2);yD:=Top-1;
				xF:=left+((Right-left-length(motDessine)*5) div 2);yF:=Top+8;
				xO:=xF;yO:=Top+((Bottom-Top-hCar) div 2);
			end;
			with TheLogFont do begin lfHeight:=14;lfWidth:=6;end;
			DeleteObject(SelectObject(aDC,CreateFontIndirect(TheLogFont)));
			if index=MaxCouleurs+25 then begin
				setTextColor(aDc,rougeCR);
				strPcopy(P,motNon);
				TextOut(aDC,xD,yD,P,length(motNon));
				strPcopy(P,motDessine);
				TexTOut(aDC,xF,yF,P,length(motDessine));
			end else begin
				setTextColor(aDc,bleuFR);
        strPcopy(P,motDessine);
				TexTOut(aDC,xO,yO,P,length(motDessine));
			end;
			with TheLogFont do begin lfHeight:=16;lfWidth:=8;end;
			DeleteObject(SelectObject(aDC,CreateFontIndirect(TheLogFont)));
		end;{les états}
		maxCases+1:begin {couleur courante}
			NewPen:=createPen(ps_Solid,1,noirFR);
			oldPen:=selectObject(aDC,NewPen);
			NewBrush:=getStockObject(Hollow_Brush);
			OldBrush:=SelectObject(aDC,NewBrush);
			with ColCase do begin
				RoundRect(aDC,Left,Top,Right+1,Bottom+1,2,2);
				SelectObject(aDC,OldPen);DeleteObject(NewPen);
				NewPen:=createPen(Ps_Solid,1,blancCR);
				OldPen:=selectObject(aDC,NewPen);
				MoveTo(aDC,left+1,Top+1);LineTo(aDC,Right-1,top+1);
				MoveTo(aDC,left+1,Top+1);LineTo(aDC,Left+1,Bottom-1);
				SelectObject(aDC,OldPen);DeleteObject(NewPen);
				NewPen:=createPen(Ps_Solid,1,grisFR);
				OldPen:=selectObject(aDC,NewPen);
				MoveTo(aDC,left+1,Bottom-1);LineTo(aDC,Right-2,Bottom-1);
				MoveTo(aDC,Right-1,Top+1);LineTo(aDC,Right-1,Bottom-1);
				SelectObject(aDC,OldPen);DeleteObject(NewPen);
				NewPen:=createPen(Ps_Solid,1,coulRVBdeNonRVB(CouleurCouranteNonRVB));
				OldPen:=selectObject(aDC,NewPen);
				SelectObject(aDC,OldBrush);DeleteObject(NewBrush);
				NewBrush :=CreateSolidBrush(coulRVBdeNonRVB(CouleurCouranteNonRVB));
				OldBrush := SelectObject(aDC,NewBrush);
				Rectangle(aDC,Left+2,Top+2,Right-1,Bottom-1);
				if BnFocus=MaxCases+1 then begin
					SelectObject(aDC,OldPen);DeleteObject(NewPen);
					if CouleurCouranteNonRVB in [exJaune,exCiel,exBlanc,exVert]
          	then	NewPen:=createPen(Ps_Dot,2,rougeCR)
					 else NewPen:=createPen(Ps_Dot,2,jauneCR);
					OldPen:=selectObject(aDC,NewPen);
					MoveTo(aDC,Left+4,Bottom-6);LineTo(aDC,Right-4,Bottom-6);
				end;
				xD:=Left+((Right-Left-16*5) div 2);yD:=Top+3;
			end;
			with TheLogFont do begin lfHeight:=14;lfWidth:=6;end;
			DeleteObject(SelectObject(aDC,CreateFontIndirect(TheLogFont)));
			if couleurCouranteNonRVB in [exBlanc,exJaune,exVert,exGris,exCiel]
				then setTextColor(aDc,noirFR)
				 else setTextColor(aDc,blancCR);
				strPcopy(P,copy(phraseDeNumero(MotGoStyleCouleurCourante),1,16));
				TextOut(aDC,xD,yD,P,16);
			DeleteObject(SelectObject(aDC,CreateFontIndirect(TheLogFont)));
		end;{couleurCourante}
	end;{of case}
	SelectObject(aDC,OldBrush);DeleteObject(NewBrush);
	SelectObject(aDC,OldPen);DeleteObject(NewPen);
	DeleteObject(selectObject(aDC,getStockObject(system_Font)));
end;

{-----------------------------------------------------------------------}
{ Peint le contenu de la fenêtre }
procedure TFenetreStyle.Peint(PaintDC:HDC);
var
	NewPen,oldPen:HPen;
	NewBrush,OldBrush:HBrush;
	OldBkMode:integer;
	i:byte;
	Text:array[0..20] of char;
  MemoDC:hDC;
begin
  memoDC:=SaveDC(PaintDC);{pour rétablir les options par défaut}
	DeleteObject(SelectObject(PaintDC,CreateFontIndirect(TheLogFont)));
	OldBkMode:=SetBkMode(PaintDC,transparent);
	for i:=0 to maxCases+1 do DessineCase(PaintDc,i,false);
	NewPen:=createPen(ps_Solid,2,bleuFR);
	OldPen:=selectObject(PaintDC,NewPen);
	SetTextColor(PaintDc,noirFR);
	for i:=1 to 7{8} do with Textes[i] do begin
		moveTo(PaintDC,0,Y-2);lineTo(PaintDC,Width,Y-2);
		textOut(PaintDc,X,Y-2,StrPCopy(text,Texte),length(texte));
	end;
	DessineCase(paintDC,caseSelectionnee,true);
	DeleteObject(SelectObject(PaintDC,GetStockObject(Black_Pen)));
	DeleteObject(SelectObject(PaintDC,GetStockObject(Null_Brush)));
	DeleteObject(SelectObject(PaintDC,GetStockObject(SYSTEM_FONT)));
	SetBkMode(PaintDC,OldBkMode);
	SelectObject(PaintDC,OldPen);DeleteObject(NewPen);
  RestoreDC(PaintDC,MemoDC);{sinon mauvaise taille de font à la sortie}
end;
{-----------------------------------------------------------------------}
procedure TFenetreStyle.ChangeCase(index:byte);
begin with tableDesFigures[numeroFigureClienteStyle]^ do begin
if (index=MaxCases+1) and (caseSelectionnee<=MaxCouleurs) then begin
	CouleurCouranteNonRVB:=Styles[CaseSelectionnee];
	invalidateRect(Handle,@ColCase,false);
  CouleurParDefautNonRVB:=CouleurCouranteNonRVB;
	end	else if (index>=0) and (index<=MaxCases) then begin
	CaseSelectionnee:=index;
	invalidateRect(Handle,@selectCase,false);
  end;
styleSelectionne:=styles[caseSelectionnee];
with tableDesVariablesPartagees^ do if boiteSecondaireOuverte then
  actualiseRappelsPour(codeSelectionSelonStyle(styleSelectionne))
  else if styleSelectionne=sty_dessine then afficheRappelPour
    (numeroFigureClienteStyle,handle,cm_style,codeSelectionSelonStyle(styleSelectionne),width);
end;end;
{-----------------------------------------------------------------------}
procedure TfenetreStyle.prepareFenetre;
begin with tableDesFigures[numeroFigureClienteStyle]^ do begin
borderIcons:=[biSystemMenu];
caption:=PhraseDeNumero(MotGoStyleTitre);
Width:=4*L4Rect+6+2{PS};
commandeEnCours:=cm_style;
Height:=getSystemMetrics(sm_CYcaption){pour la barre de titre}
   +12*h1Rect+1 {6 pour les couleurs,2 pour les points,
							1 pour les lignes,3 pour les motifs}
			 +2*h2Rect{pour les repères, les états}
			 +3*hEdit {1 pour la zone sélection
					 (il faudrait en mettre 2 pour cette zone si on rétablit le TEdit nom),
								 2 pour les boutons}
			 +5*hCar {point,ligne,repère,motif,sélection}
			 +9*inter{pour séparer les différentes zones}
			 +4{pour les bords}
       +3{PS}
			 +3;{pour les intervalles entre les motifs}

left:=3;{GetSystemMetrics(sm_CXScreen)-w-2;}{pour être à gche de l'écran}
top:=Round(Max(0,getSystemMetrics(sm_CYScreen)-Height-50));{en bas
						de l'écran pas tout à fait à cause de Windows95 qui a sa barre en bas.}
yBn:=Height-getSystemMetrics(sm_CYcaption)-hEdit-2-3{PS};
with SelectCase do begin
  Left:=round((Width-6*LCarE)/2-2{PS});Right:=left+6*LCarE;
  Top:=yBn-{3*}2*hEdit-3*Inter;{le 3 est au cas où on rétablit nom...}
  Bottom:=top+hEdit;
  end;
with ColCase do begin
  Left:=2;Right:=Width-5;Top:=yBn-hEdit-Inter+1;Bottom:=top+hEdit;
  end;
CaseSelectionnee:=43;CouleurCouranteNonRVB:=couleurParDefautNonRVB;
InitTheLogFont;initCases;InitStyles;initTextes;
{	Nom:=New(PEdit,init(@Self,id_Nom,'',
			round((Attr.W-6*LCarE)/2),yBn-Inter-hEdit,6*LCarE,hEdit,7,false));
}
lBn:=16;xBn:=2;
with boutonRappel do begin left:=xBn;top:=yBn;width:=39;height:=hEdit;end;
with boutonAide do begin left:=xBn+boutonRappel.width+2;top:=yBn;width:=39;height:=hEdit;end;
with boutonFermer do begin {visible:=false;}
	caption:='X'{PhraseDeNumero(MotGoStyleFermer)};
  left:=xBn+boutonRappel.width+boutonAide.width+4;top:=yBn;width:=39;height:=hEdit;end;
BnFocus:=Id_Valid;
AideDemandee:=false;
top:=0;left:=0;
installeFenetreAnnexe(numeroFigureClienteStyle,handle);
end;end;
{-----------------------------------------------------------------}
procedure TFenetreStyle.PeintFenetreDeStyle(Sender: TObject);
begin peint(canvas.handle);end;
{-----------------------------------------------------------------}
procedure TFenetreStyle.FormMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var index:byte;
begin if InsideCase(X,Y,index)	then changeCase(index);end;
{-----------------------------------------------------------------}
procedure TFenetreStyle.BoutonFermerClick(Sender: TObject);
begin prepareFermeture;end;
{-----------------------------------------------------------------}
procedure TFenetreStyle.BoutonRappelClick(Sender: TObject);
begin  afficheRappelPour(numeroFigureClienteStyle,handle,cm_style,
  codeSelectionSelonStyle(tableDesFigures[numeroFigureClienteStyle]^.styleSelectionne),width);
end;
{-----------------------------------------------------------------}
procedure TFenetreStyle.WMSaisie(var Message: TMessage);
begin if message.lparam<>id_saisieOkSansFermer then begin fermeFenetreRappelPour;
  montrePageHTMLSelonFig(numeroFigureClienteStyle);show;end;
end;
{-----------------------------------------------------------------}
procedure TFenetreStyle.prepareFermeture;
begin with tableDesFigures[numeroFigureClienteStyle]^ do begin
if tableDesVariablesPartagees^.boiteSecondaireOuverte then fermeFenetreRappelPour;
commandePrecedente:=cm_style;
actualiserTexteSelonFig(numeroFigureClienteStyle,false);
tableDesVariablesPartagees^.demandeFermetureFenetreAnnexe(handle);
end;end;
{-----------------------------------------------------------------}
procedure TFenetreStyle.FormCloseQuery(Sender: TObject;var CanClose: Boolean);
begin with tableDesVariablesPartagees^ do begin canClose:=fermetureParFenetreMere;
if not fermetureParFenetreMere then prepareFermeture;end;end;
{-----------------------------------------------------------------}
procedure fermeFenetreStyle;
begin if not fenetreStyleOuverte then exit;cacheFiche(fenetreStyle);
fenetreStyle.free;fenetreStyle:=nil;fenetreStyleOuverte:=false;end;
{-----------------------------------------------------------------}
procedure AfficheFenetreStyle(numeroFigure:word);
begin with tableDesVariablesPartagees^,tableDesFigures[numeroFigure]^ do begin
if not autoriseOuvertureFenetreAnnexe(fenetreCourrier,numeroFigure) then exit;
FenetreStyle:=TFenetreStyle.Create(application);
fenetreStyleOuverte:=true;
with FenetreStyle do begin numeroFigureClienteStyle:=numeroFigure;
prepareFenetre;codeFenetreAnnexe:=cf_gpstyle;handleFenetreAnnexe:=handle;
show;end;end;end;
{-----------------------------------------------------------------}
procedure focusFenetreStyle;
begin if fenetreStyleOuverte then fenetreStyle.show;end;
{-----------------------------------------------------------------}
function FenetreStyleSelectionne:byte;
begin if not fenetreStyleOuverte then begin fenetreStyleSelectionne:=0;exit;end;
with fenetreStyle do FenetreStyleSelectionne:=styles[caseSelectionnee];end;
{-----------------------------------------------------------------}
procedure TFenetreStyle.BoutonAideClick(Sender: TObject);
begin {dialogueCouleursRVB.execute;exit;{}
aideDemandee:=true;AppelAideGP32(handle,HELP_CONTEXT,cm_style);end;
{-----------------------------------------------------------------}
initialization
FenetreStyle:=nil;fenetreStyleOuverte:=false;end.
