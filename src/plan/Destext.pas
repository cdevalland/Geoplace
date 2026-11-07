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
{FM le 23 juin}
{rectangles SH 21 Nov 95, puis 24 nov
FM le 8 décembre 1995 petite rectification dans EmessStylePave
le 3 février pour accolade
FM le 11 mars 1998 pour lfwidth mis à zéro dans le cas de taille normale
PS le 14 mars pour conseils delphi PS le 15-11-00 pour couleurs ligne 347}
{PSle 11-01-2001 pour couleursRVB}
//16-01-02 SH emessStyleG et emessStyle: passé col et aFontType en var pour Expform
//06-05-02 emessStyleG: ajoué $m, qui met en style normal et ne change pas la taille
unit Destext;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,SysUtils,baseType,BaseProc, Types, WinCompat, SurfaceDessin;

{variables à utiliser uniquement dans les autres unit de la dll}
var  largL,hautL,OldLargL,OldHautL:byte;
		 TheLogPen:TLogPen;
		 TheLogBrush:TlogBrush;
		 TheLogFont,OldLogFont:TLogFont;
		 CouleurTexteLRVB:integer;{dans un metaFile, on ne peut pas récupérer
la couleur actuelle du texte d'un DC, on va systématiquement la stocker}


function larg:byte;export;
function haut:byte;export;

function CouleurTexte:integer;export;
function GetTexteCoul(DC:TSurfaceDessin):integer;export; {renvoie le byte associé au
			TColorRef du texte}
procedure SetTexteCoul(DC:TSurfaceDessin;col:integer);export;{stocke la couleur dans
CouleurTexteL et fait le setTextColor idoine}

procedure SauveFont;export;{pour mettre de côté les caractéristiques
du logFont actuel}
procedure RecupereFont;export;

{pour sélectionner le TheLogFont avec une taille et ou un type donné
 indispensable avant TextOut, inutile avant Emess ou Expform}
procedure SelectFontTailleEtType(aDC:TSurfaceDessin;Taille:FontTaille;
		aFontType:FontType);export;
	{pour sélectionner TheLogFont dans le style aFontType, avec la taille
	 Taille !}
procedure SelectFontType(aDC:TSurfaceDessin;aFontType:FontType);export;
	{pour sélectionner TheLogFont dans le style aFontType}
procedure SelectFontTaille(aDC:TSurfaceDessin;Taille:FontTaille);export;

{Pour mettre à jour la taille et le style du TheLogFont, suffisant devant
	Emess ou expForm qui se charge de faire la sélection et le delete nécessaire}
procedure SetFontTailleEtType(Taille:FontTaille;aFontType:FontType);export;
	{pour mettre TheLogFont dans le style aFontType, avec la taille
	 Taille !}
procedure SetFontType(aFontType:FontType);export;
	{pour mettre TheLogFont dans le style aFontType}
procedure SetFontTaille(Taille:FontTaille);export;

function GetFontTaille:FontTaille;export;{pour récupérer la taille}
function GetFontType:FontType;export;{récupère le style de TheLogFont}

procedure EmessG(DC:TSurfaceDessin;m:string;x,y:real);export;{pour écrire en coordonnées
	graphiques... dans la couleur et avec le style du LogFont courant}
procedure emessGStyle(DC:TSurfaceDessin;m:string;x,y:real;var col:integer;var aFontType:FontType);
	{idem pour graphiques... mais avec changements de styles et de couleurs}
procedure Emess(DC:TSurfaceDessin;m:string;ht,vt:real);export;{même chose en coord Texte...}
procedure EmessStyle(DC:TSurfaceDessin;m:string;ht,vt:real;var col:integer;var aFontType:FontType);export;


{pour dessiner sans sélectionner et "deleter" les objets}
procedure DessineRoundRectangle(DC:TSurfaceDessin;X1,Y1,X2,Y2:real;epaisseur:byte;col:integer);export;
procedure DessineRectangle(DC:TSurfaceDessin;X1,Y1,X2,Y2:real;epaisseur:byte;col:integer);export;
procedure DessineSegment(DC:TSurfaceDessin;X1,Y1,X2,Y2:real;epaisseur:byte;col:integer);export;
procedure DessinePave(DC:TSurfaceDessin;X1,Y1,X2,Y2:real;col:integer);export;
procedure DessineRoundPave(DC:TSurfaceDessin;X1,Y1,X2,Y2:real;col:integer);export;
procedure EncadreChaine(DC:TSurfaceDessin;m:string;ht,vt:real;col:integer);export;
procedure EmessStylePave(Dc:TSurfaceDessin;m:string;X1,Y1,X2,Y2:real;
	 colTexte,colFond:integer;aFontType:FontType);export;
{ces 3 procs sont à vérifier pour les ressources (select etc..)}

procedure accolade(DC:TSurfaceDessin;ht,vt,taille:real;col:integer);export;
procedure CrochetOuvrant(DC:TSurfaceDessin;ht,vt,taille:real;col:integer);
procedure CrochetFermant(DC:TSurfaceDessin;ht,vt,taille:real;col:integer);

implementation


function larg:Byte; begin larg:=LargL;end;
function haut:Byte; begin haut:=hautL;end;
function CouleurTexte; begin result:=CouleurTexteLRVB;end;

function GetTexteCoul(DC:TSurfaceDessin):integer;
begin result:=CouleurTexteLRVB;end;
{-----------------------------------------------------------------}
procedure SetTexteCoul(Dc:TSurfaceDessin;col:integer);
begin	CouleurTexteLRVB:=col;setTextColor(DC,col);end;
{-----------------------------------------------------------------}
procedure InitLogTools;
 begin
	TheLogPen.lopnstyle:=ps_Solid;
	TheLogPen.lopnWidth.x:=1;
	TheLogPen.lopnColor:=bleuCR;
	TheLogBrush.lbstyle:=bs_Hollow;
 end;
{-----------------------------------------------------------------}
procedure initTheLogFontSansTaille;
begin
	with TheLogFont do begin
		lfEscapement:=0;lfOrientation:=0;
		lfWeight:=FW_NORMAL;lfItalic:=0;lfUnderline:=0;lfStrikeOut:=0;
		lfCharSet:=ANSI_CHARSET;
		lfOutPrecision:=OUT_TT_PRECIS;lfClipPrecision:=CLIP_DEFAULT_PRECIS;
		lfQuality:=proof_QUALITY;lfPitchAndFamily:=FIXED_PITCH;
		StrCopy(lfFaceName,'Courier New');
	end;
end;
{-----------------------------------------------------------------}
procedure InitialiseTheLogFont;
begin
	InitTheLogFontSansTaille;
	with TheLogFont do begin lfHeight:=16;lfWidth:=0{8};end;{taille normale}
	OldLogFont:=TheLogFont;
	largL:=8;hautL:=15;OldLargL:=LargL;OldHautL:=HautL;
end;
{-----------------------------------------------------------------}
procedure SauveFont;
begin	OldLogFont:=TheLogFont;OldLargL:=LargL;OldHautL:=HautL;end;
procedure RecupereFont;
begin	TheLogFont:=OldLogFont;LargL:=OldLargL;HautL:=OldHautL;end;
{-----------------------------------------------------------------}
procedure SetFontTaille(Taille:FontTaille);
begin
	with thelogFont do	StrCopy(lfFaceName,'Courier New');
	{dans le cas où on utilise une autre police c'est tranformé ailleurs}
	case Taille of
		TaillePetite:begin
			with TheLogFont do begin lfHeight:=14;lfWidth:=7;end;
			largL:=7;hautL:=10;
		end;
		TailleGrande:begin
			with TheLogFont do begin lfHeight:=20;lfWidth:=14;end;
			largL:=14;hautL:=18;
		end;
		TailleGeante:begin
			with TheLogFont do begin
				lfHeight:=55;lfWidth:=16;StrCopy(lfFaceName,'Arial');
				lfPitchAndFamily:=VARIABLE_PITCH;
			end;
			largL:=26;hautL:=45;
		end;
		Taillehaute:begin
			with TheLogFont do begin lfHeight:=20;lfWidth:=8;end;
			largL:=8;hautL:=18;
		end;
		TailleNormale:begin
			with TheLogFont do begin lfHeight:=16;lfWidth:=0{8};end;
			largL:=8;hautL:=15;
		end;
		Taille12:begin
			with TheLogFont do begin lfHeight:=18;lfWidth:=0{8};end;
			largL:=10;hautL:=15;
		end;
	end;
end;
{-----------------------------------------------------------------}
Procedure SetFontTailleEtType(Taille:FontTaille;aFontType:FontType);
begin
	With TheLogFont do begin
		if (aFontType<>Symbol) then initTheLogFontSansTaille;
			{pour repartir du style normal sauf si on passe en symbol, auquel
			 cas on empile}
		SetFontTaille(Taille);
		Case aFontType of
		 Italique:lfItalic:=1;
		 Gras:lfWeight:=FW_Bold;
		 ItaliqueGras:begin lfItalic:=1;lfWeight:=FW_Bold;end;
		 Souligne:lfUnderline:=1;
		 ItaliqueSouligne:begin lfItalic:=1;lfUnderline:=1;end;
		 GrasSouligne:begin lfWeight:=FW_Bold;lfUnderline:=1;end;
		 Biffe:lfStrikeOut:=1;
		 Symbol:begin
			 StrCopy(lfFaceName,'Symbol');
			 case Taille of
				 TailleNormale:begin lfHeight:=17;lfwidth:=0{9};end;
				 TaillePetite:begin lfHeight:=15;lfwidth:=9;end;
				 TailleGrande:begin lfHeight:=20;lfwidth:=16;end;
				 Taillehaute:begin lfHeight:=20;lfwidth:=12;end;
				 Taille12:begin lfHeight:=17;lfwidth:=0{9};end;
			 end;
			 lfPitchAndFamily:=VARIABLE_PITCH;
		 end;
		end;{case}
	 end;{with}
 end;
{-----------------------------------------------------------------}
Procedure SetFontType(aFontType:FontType);
begin
	SetFontTailleEtType(GetFontTaille,aFontType);
end;
{-----------------------------------------------------------------}
function GetFontTaille:FontTaille;
begin with TheLogFont do case lfHeight of
      14,15:result:=TaillePetite;
      16,17:result:=TailleNormale;
      20:if lfWidth=8 then result:=TailleHaute else result:=TailleGrande;
      55:result:=TailleGeante;
      18:result:=Taille12;
      else result:=tailleNormale;
end;end;
{-----------------------------------------------------------------}
Procedure SelectFontTailleEtType(aDC:TSurfaceDessin;Taille:FontTaille;aFontType:FontType);
begin
	SetFontTailleEtType(Taille,aFontType);
	DeleteObject(SelectObject(aDC,CreateFontIndirect(TheLogFont)));
	{bien qu'ILS disent tous qu'on ne peut pas effacer
	 un objet du stock, il semble que le fait d'effacer le system_font
	 n'agit pas de façon néfaste !!}
 end;
{-----------------------------------------------------------------}
Procedure SelectFontTaille(aDC:TSurfaceDessin;Taille:FontTaille);
begin
	SelectFontTailleEtType(aDC,Taille,GetFontType);
end;
{-----------------------------------------------------------------}
Procedure SelectFontType(aDC:TSurfaceDessin;aFontType:FontType);
begin
	SelectFontTailleEtType(aDC,GetFontTaille,aFontType);
end;
{-----------------------------------------------------------------}
function getFontType:fontType;
begin	with TheLogFont do begin
	if (lfItalic=1) and (lfWeight=FW_Bold) then GetFontType:=ItaliqueGras
	else if (lfItalic=1) and (lfUnderLine=1) then GetFontType:=ItaliqueSouligne
	else if (lfWeight=FW_Bold) and (lfUnderLine=1) then GetFontType:=GrasSouligne
	else if (lfItalic=1) then GetFontType:=Italique
	else if (lfWeight=FW_Bold) then GetFontType:=Gras
	else if (lfUnderLine=1) then GetFontType:=Souligne
	else if (lfStrikeOut=1) then getFontType:=Biffe
	else GetFontType:=Normal;
end;end;
{-----------------------------------------------------------------}
procedure emessG(DC:TSurfaceDessin;m:string;x,y:real);
var c:char;i:byte;IndicSymb:boolean;
{		FaceNameMemo:String[Lf_FACESIZE];} {inutile si on ne prend
	que les polices Courier et Symbol ?}
		OldFontType:fontType;OldFontTaille:FontTaille;
begin
 i:=1;if m='' then EXIT;
 OldFontType:=getFontType;OldFontTaille:=getFontTaille;
 SelectFontTailleEtType(DC,OldFontTaille,OldFontType);{pour sélectionner  TheLogFont avec
	la FontTaille et le FontType en cours}
 repeat
		c:=m[i];IndicSymb:=(c=Symb); {true si m[i]=symb}
		if IndicSymb then begin
{			FaceNameMemo:=StrPas(TheLogFont.lfFaceName);}
			SelectFontType(DC,Symbol);delete(m,i,1);c:=m[i];
			TextOut(DC,round(x)+(i-1)*largL,round(y-2),@c,1);
{			StrPCopy(TheLogFont.lfFaceName,FaceNameMemo);}
			SelectFontTailleEtType(DC,OldFontTaille,OldFontType);
		end	else TextOut(DC,round(x)+(i-1)*largL,round(y),@c,1);
		{provisoire: on remonte les car en symbole...}
    {Rectangle(DC,round(x),round(y),round(x+LargL),round(y+HautL));}
		inc(i);
 until i>length(m);
 DeleteObject(SelectObject(DC,GetStockObject(SYSTEM_FONT)));
end;
{-----------------------------------------------------------------}
procedure emess(DC:TSurfaceDessin;m:string;ht,vt:real);
begin	EmessG(DC,m,ht*largL,vt*hautL);end;
{-----------------------------------------------------------------}
procedure emessGStyle(DC:TSurfaceDessin;m:string;x,y:real;var col:integer;var aFontType:FontType);
var c:char;i,j:byte;
		OldFontType:FontType;
		OldFontTaille:FontTaille;
		OldCoul:integer;
		xMemo:real;
{		FaceNameMemo:String[Lf_FACESIZE];}
		mm:string;
{col et aLogType sont la couleur et le style de TheLogFont
 au début d'écriture, on indique les changements de type, de couleur et
 de ligne par $ suivi d'une des lettres ci-dessous}
{styles : N normal,i italique,g gras, J italiqueGras,
	S Souligné,I italiqueSouligne G grasSouligne, B biffe, S Symbol}
{les couleurs sont représentées par
	n noir,r rouge,k bleu,y jaune, v vert,p rose,c ciel,q gris,b blanc
				 R rougeFonce,K bleuFonce .....}
{le changement de ligne par $(il faut donc écrire '$$')}
begin
xMemo:=x;
OldFontType:=getFontType;OldFontTaille:=getFontTaille;
OldCoul:=GetTexteCoul(DC);
SelectFontTailleEtType(DC,OldFontTaille,aFontType);SetTexteCoul(DC,col);
repeat
 j:=pos('$',m);
 if j=1 then mm:='' else if j>1 then mm:=copy(m,1,j-1) else mm:=m;
 i:=1;
 if mm<>'' then repeat
			c:=mm[i];{true si mm[i]=symb}
			if c=Symb then begin  {m[i]=symb='~'}
				OldFontType:=getFontType;
{				FaceNameMemo:=StrPas(TheLogFont.lfFaceName);}
				SelectFontType(DC,Symbol);delete(mm,i,1);c:=mm[i];
				TextOut(DC,round(x)+(i-1)*largL,round(y-2),@c,1);
{				StrPCopy(TheLogFont.lfFaceName,FaceNameMemo);}
				SelectFontType(DC,OldFontType);
			end	else TextOut(DC,round(x)+(i-1)*largL,round(y),@c,1);
			{provisoire: on remonte de 1 point les car en symbole...}
			inc(i);
 until i>length(mm);
 if j<>0 then begin  {changement de style ou de couleur ou de ligne}
	 c:=m[j+1];delete(m,1,j+1);{on prend le caractère qui suit le '$' et on
	 efface tout le début de la chaine}
	 x:=round(x)+(i-1)*largL;{actualisation du x}
	 case c of
		 '$':begin y:=y+hautL;x:=xMemo;end;
		 'N':SelectFontTailleEtType(DC,TailleNormale,Normal);'m':SelectFontType(DC,Normal);
		 'i':SelectFontType(DC,Italique);  '<':selectFontTaille(DC,TaillePetite);
		 'g':SelectFontType(DC,Gras);   	 'J':SelectFontTYpe(DC,ItaliqueGras);
		 'S':SelectFontType(DC,Souligne);  'I':SelectFontType(DC,ItaliqueSouligne);
		 'G':SelectFontType(DC,GrasSouligne); 'B':SelectFontType(DC,Biffe);
		 'n':SetTexteCoul(DC,noirFR); 'b':SetTexteCoul(DC,blancCR);
		 'k':SetTexteCoul(DC,bleuCR); 'K':SetTexteCoul(DC,bleuFR);
		 'v':SetTexteCoul(DC,vertCR); 'V':SetTexteCoul(DC,vertFR);
		 'y':SetTexteCoul(DC,jauneCR);'Y':SetTexteCoul(DC,jauneFR);
		 'c':SetTexteCoul(DC,cielCR); 'C':SetTexteCoul(DC,cielFR);
		 'r':SetTexteCoul(DC,rougeCR);'R':SetTexteCoul(DC,rougeFR);
		 'p':SetTexteCoul(DC,roseCR); 'P':SetTexteCoul(DC,roseFR);
		 'q':SetTexteCoul(DC,grisCR); 'Q':SetTexteCoul(DC,grisFR);
	 end;
 end;
until j=0;
aFontType:=GetFontType;col:=GetTexteCoul(DC);
SetFontTailleEtType(OldFontTaille,OldFontType);
{SetTexteCoul(DC,OldCoul);}
{on remet les données comme avant, mais pas la couleur}
DeleteObject(SelectObject(DC,GetStockObject(SYSTEM_FONT)));
end;
{-----------------------------------------------------------------}
procedure emessStyle(DC:TSurfaceDessin;m:string;ht,vt:real;var col:integer;var aFontType:FontType);
begin	EmessGStyle(DC,m,ht*largL,vt*hautL,col,aFontType);end;
{-----------------------------------------------------------------}
procedure DessineRectangle(DC:TSurfaceDessin;X1,Y1,X2,Y2:real;epaisseur:byte;col:integer);
var oldBkMode:integer;
begin
	OldBkMode:=setbkMode(DC,transparent);
	SelectObject(DC,createPen(ps_solid,epaisseur,col));
	selectObject(Dc,getStockObject(Null_brush));
	Rectangle(DC,round(X1),round(Y1),round(X2),round(Y2));
	deleteObject(selectObject(DC,GetStockObject(black_Pen)));
	setbkMode(DC,oldBkMode);
end;
{-----------------------------------------------------------------}
procedure DessineSegment(DC:TSurfaceDessin;X1,Y1,X2,Y2:real;epaisseur:byte;col:integer);
begin
	SelectObject(DC,createPen(ps_solid,epaisseur,col));
	MoveTo(DC,round(X1),round(Y1));LineTo(DC,round(X2),round(Y2));
	deleteObject(selectObject(DC,GetStockObject(black_Pen)));
end;
{-----------------------------------------------------------------}
procedure DessineRoundRectangle(DC:TSurfaceDessin;X1,Y1,X2,Y2:real;epaisseur:byte;col:integer);
var oldBkMode:integer;
begin
	OldBkMode:=setbkMode(DC,transparent);
	SelectObject(DC,createPen(ps_solid,epaisseur,col));
	selectObject(Dc,getStockObject(Null_brush));
	RoundRect(DC,round(X1),round(Y1),round(X2),round(Y2),16,16);
	deleteObject(selectObject(DC,GetStockObject(black_Pen)));
	setbkMode(DC,oldBkMode);
end;
{-----------------------------------------------------------------}
procedure Encombrement(m:string;var lgT,hGT:integer;Var Souligner:boolean);
var S:string;		lg,ht:integer;
begin
	Souligner:=false;
	if m='' then begin lgt:=0;hgT:=0;exit;end;
	lg:=0;ht:=1;S:='';
	while m<>'' do begin
		if m[1]='$' then begin
			delete(m,1,1);
			if m[1]='$' then begin {on demande un changement de ligne}
				lg:=round(max(lg,length(S)));inc(ht);S:='';
			end else if m[1] in ['G','S','I'] then Souligner:=true;
			delete(m,1,1);
		end else begin
			S:=S+m[1];delete(m,1,1);
		end;
	end;
	lgT:=round(max(lg,length(S)));
	hgT:=ht;
end;
{-----------------------------------------------------------------}
procedure EmessStylePave(Dc:TSurfaceDessin;m:string;X1,Y1,X2,Y2:real;
											colTexte,colFond:integer;aFontType:FontType);
var oldBkMode:integer;OldBkColor:integer;OldBrush:Thandle;
		lgT,hgT:integer;
		hx,vy:integer;
		Souligner:Boolean;
begin
	OldBkMode:=setbkMode(DC,Opaque);
	OldBkColor:=SetBkColor(DC,colFond);
	TheLogBrush.lbstyle:=bs_Solid;
	TheLogBrush.lbcolor:=colFond;
	OldBrush:=SelectObject(DC,createBrushIndirect(TheLogBrush));
	SelectObject(DC,GetStockObject(Null_Pen));
	Rectangle(DC,round(X1),round(Y1),round(X2),round(Y2));
	Encombrement(m,lgT,hgT,Souligner);
	hx:=round(X1)+round(X2-X1-lgT*largL) div 2;
	vy:=round(Y1)+round(Y2-Y1-hgT*hautL) div 2;
	if Souligner and (vy>1) then vy:=vy-1;
	{OldBkMode:=}SetBkMode(DC,TRANSPARENT);{A vérifier par FM ou SH}
	EmessGStyle(DC,m,hx,vy,colTexte,aFontType);
	selectObject(DC,GetStockObject(black_Pen));
	setbkMode(DC,oldBkMode);
	setbkColor(DC,OldBkColor);
	DeleteObject(SelectObject(DC,OldBrush));
end;
{-----------------------------------------------------------------}
procedure DessinePave(DC:TSurfaceDessin;X1,Y1,X2,Y2:real;col:integer);
var oldBkMode:integer;OldBkColor:LongInt;OldBrush:Thandle;
begin
	OldBkMode:=setbkMode(DC,Opaque);
	OldBkColor:=SetBkColor(DC,col);
	TheLogBrush.lbstyle:=bs_Solid;
	TheLogBrush.lbcolor:=col;
	OldBrush:=SelectObject(DC,createBrushIndirect(TheLogBrush));
	SelectObject(DC,GetStockObject(Null_Pen));
	Rectangle(DC,round(X1),round(Y1),round(X2),round(Y2));
	selectObject(DC,GetStockObject(black_Pen));
	setbkMode(DC,oldBkMode);
	setbkColor(DC,OldBkColor);
	DeleteObject(SelectObject(DC,OldBrush));
end;
{-----------------------------------------------------------------}
procedure DessineRoundPave(DC:TSurfaceDessin;X1,Y1,X2,Y2:real;col:integer);
var oldBkMode:integer;OldBkColor:LongInt;OldBrush:Thandle;
begin
	OldBkMode:=setbkMode(DC,Opaque);
  OldBkColor:=SetBkColor(DC,col);
  TheLogBrush.lbstyle:=bs_Solid;
  TheLogBrush.lbcolor:=col;
  OldBrush:=SelectObject(DC,createBrushIndirect(TheLogBrush));
	SelectObject(DC,GetStockObject(Null_Pen));
	RoundRect(DC,round(X1),round(Y1),round(X2),round(Y2),16,16);
	selectObject(DC,GetStockObject(black_Pen));
	setbkMode(DC,oldBkMode);
	setbkColor(DC,OldBkColor);
  DeleteObject(SelectObject(DC,OldBrush));
end;
{-----------------------------------------------------------------}
procedure EncadreChaine(DC:TSurfaceDessin;m:string;ht,vt:real;col:integer);
 const  eps=2;
begin  Emess(DC,m,ht,vt);
DessineRectangle(DC,larg*(ht-0.5),haut*(vt-0.5),larg*(ht+length(m)+0.5),haut*(vt+1.5),1,col);
end;
{----------------------------------------------------------------}
procedure accolade(DC:TSurfaceDessin;ht,vt,taille:real;col:integer);
{accolade ouvrante en ht,vt}
var sommets:array [0..11] of TPoint;
    x,y,a:real;
		oldBkMode:integer;
begin
	a:=taille*haut/16;x:=ht*larg;y:=vt*haut;
	sommets[0].x:=round(x+a);sommets[0].y:=round(y);
	sommets[1].x:=round(x);sommets[1].y:=round(y+2*a);
	sommets[2].x:=round(x);sommets[2].y:=round(y+4*a);
	sommets[3].x:=round(x+a);sommets[3].y:=round(y+6*a);
	sommets[4].x:=round(x+a);sommets[4].y:=round(y+7*a);
	sommets[5].x:=round(x);sommets[5].y:=round(y+8*a);
	sommets[6].x:=round(x+a);sommets[6].y:=round(y+9*a);
	sommets[7].x:=round(x+a);sommets[7].y:=round(y+10*a);
	sommets[8].x:=round(x);sommets[8].y:=round(y+12*a);
	sommets[9].x:=round(x);sommets[9].y:=round(y+14*a);
	sommets[10].x:=round(x+a);sommets[10].y:=round(y+16*a);
	OldBkMode:=setbkMode(DC,transparent);
	SelectObject(DC,createPen(ps_solid,1,col));
	PolyLine(DC,Sommets,11);
	deleteObject(selectObject(DC,GetStockObject(black_Pen)));
	setbkMode(DC,oldBkMode);
end;
{---------------}
{----------------------------------------------------------------}
procedure CrochetOuvrant(DC:TSurfaceDessin;ht,vt,taille:real;col:integer);
{accolade ouvrante en ht,vt}
var sommets:array [0..11] of TPoint;
    x,y,a:real;
		oldBkMode:integer;
begin
	a:=taille*haut/16;x:=ht*larg;y:=vt*haut;
	sommets[0].x:=round(x+a);sommets[0].y:=round(y);
	sommets[1].x:=round(x);sommets[1].y:=round(y);
	sommets[2].x:=round(x);sommets[2].y:=round(y+16*a);
	sommets[3].x:=round(x+a);sommets[3].y:=round(y+16*a);
	OldBkMode:=setbkMode(DC,transparent);
	SelectObject(DC,createPen(ps_solid,1,col));
	PolyLine(DC,Sommets,4);
	deleteObject(selectObject(DC,GetStockObject(black_Pen)));
	setbkMode(DC,oldBkMode);
end;
{---------------}
procedure CrochetFermant(DC:TSurfaceDessin;ht,vt,taille:real;col:integer);
{accolade ouvrante en ht,vt}
var sommets:array [0..4] of TPoint;
    x,y,a:real;
		oldBkMode:integer;
begin
	a:=taille*haut/16;x:=ht*larg;y:=vt*haut;
	sommets[0].x:=round(x);sommets[0].y:=round(y);
	sommets[1].x:=round(x+a);sommets[1].y:=round(y);
	sommets[2].x:=round(x+a);sommets[2].y:=round(y+16*a);
	sommets[3].x:=round(x);sommets[3].y:=round(y+16*a);
	OldBkMode:=setbkMode(DC,transparent);
	SelectObject(DC,createPen(ps_solid,1,col));
	PolyLine(DC,Sommets,4);
	deleteObject(selectObject(DC,GetStockObject(black_Pen)));
	setbkMode(DC,oldBkMode);
end;
{-----------------------------------------------------------------}
begin
	randomize;InitLogTools;InitialiseTheLogFont;CouleurTexteLRVB:=noirFR;
end.