{ SurfaceDessin : surface de dessin des figures (phase 7 du portage).

  Le code de dessin d'origine (gppredes, GPDesFig, GEDesFig, Destext, Desexp, EcritMath) est écrit
  en appels GDI de Windows : CreatePen, SelectObject, LineTo, TextOut… sur un contexte HDC.
  Décision du projet : il reste écrit ainsi, mais ses paramètres « DC:HDC » deviennent
  « DC:TSurfaceDessin ». Cette unité fournit, pour une surface, des fonctions de mêmes noms et de mêmes
  paramètres que celles du GDI (LineTo(DC,X,Y)…), qui appellent les méthodes de la surface.

  Les crayons, pinceaux et polices restent des objets de la LCL, utilisables sur tout contexte.
  Mais cette unité redéfinit leurs fonctions de création (CreatePen, CreateBrushIndirect,
  CreateFontIndirect, GetStockObject…) et DeleteObject : elles appellent la LCL et retiennent en plus
  la description d'origine de chaque objet (TLogPen, TLogBrush, TLogFont), que les surfaces
  dessinant sans la LCL lisent par DescriptionObjet. Pour un objet créé ailleurs, la description
  est demandée à la LCL (GetObject), moins fidèle.

  Implémentations :
    TSurfaceHDC   transmet chaque appel tel quel à un contexte de la LCL (TCanvas, imprimante,
                  fenêtre) : même comportement qu'avant la phase 7 ;
    TSurfaceBGRA  (unité SurfaceBGRA) dessin hors écran par BGRABitmap, pour l'écran.

  IMPORTANT : cette unité doit être la DERNIÈRE de la clause uses (après LCLIntf, WinCompat et
  BaseProc), pour que ses fonctions « overload » s'ajoutent à celles de mêmes noms. }
unit SurfaceDessin;

{$mode delphi}{$H+}

interface

uses
  Classes, SysUtils, Types, Math, Generics.Collections, LCLType, LCLIntf, Graphics, WinCompat;

type
  { Surface de dessin abstraite : mêmes opérations et même sémantique que le GDI de Windows
    (coordonnées logiques, crayon et pinceau sélectionnés, position courante, mode de fond…). }
  TSurfaceDessin = class
  public
    { objets sélectionnés }
    function SelectObject(GDIObj: HGDIOBJ): HGDIOBJ; virtual; abstract;
    function SetBkMode(Mode: Integer): Integer; virtual; abstract;
    function SetBkColor(Color: TColorRef): TColorRef; virtual; abstract;
    function SetTextColor(Color: TColorRef): TColorRef; virtual; abstract;
    { tracés }
    function MoveToEx(X, Y: Integer; OldPoint: PPoint): Boolean; virtual; abstract;
    function LineTo(X, Y: Integer): Boolean; virtual; abstract;
    function Rectangle(X1, Y1, X2, Y2: Integer): Boolean; virtual; abstract;
    function RoundRect(X1, Y1, X2, Y2, RX, RY: Integer): Boolean; virtual; abstract;
    function Ellipse(X1, Y1, X2, Y2: Integer): Boolean; virtual; abstract;
    { arc, corde et secteur de l'ellipse inscrite dans (Left,Top,Right,Bottom), du rayon passant
      par (X1,Y1) au rayon passant par (X2,Y2), dans le sens inverse des aiguilles d'une montre }
    function Arc(Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean; virtual; abstract;
    function Chord(Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean; virtual; abstract;
    function Pie(Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean; virtual; abstract;
    function Polygon(Points: PPoint; Count: Integer): Boolean; virtual; abstract;
    function PolyLine(Points: PPoint; Count: Integer): Boolean; virtual; abstract;
    function SetPixel(X, Y: Integer; Color: TColorRef): TColorRef; virtual; abstract;
    function FillRect(const R: TRect; Brush: HBRUSH): Boolean; virtual; abstract;
    { texte (chaînes UTF-8) }
    function TextOut(X, Y: Integer; Str: PChar; Count: Integer): Boolean; virtual; abstract;
    function GetTextExtentPoint(Str: PChar; Count: Integer; var Size: TSize): Boolean; virtual; abstract;
    function GetTextMetrics(var TM: TTextMetric): Boolean; virtual; abstract;
    { repère, état, découpage }
    function GetDeviceCaps(Index: Integer): Integer; virtual; abstract;
    function SaveDC: Integer; virtual; abstract;
    function RestoreDC(SavedDC: Integer): Boolean; virtual; abstract;
    function SetMapMode(Mode: Integer): Integer; virtual; abstract;
    function GetWindowOrgEx(P: PPoint): Integer; virtual; abstract;
    function SetWindowOrgEx(X, Y: Integer; OldPoint: PPoint): Boolean; virtual; abstract;
    function GetViewportOrgEx(P: PPoint): Integer; virtual; abstract;
    function SetViewportOrgEx(X, Y: Integer; OldPoint: PPoint): Boolean; virtual; abstract;
    function GetWindowExtEx(Size: PSize): Integer; virtual; abstract;
    function SetWindowExtEx(X, Y: Integer; OldSize: PSize): Boolean; virtual; abstract;
    function SetViewportExtEx(X, Y: Integer; OldSize: PSize): Boolean; virtual; abstract;
    function SelectClipRgn(Rgn: HRGN): Integer; virtual; abstract;
    { copies de pixels (BitBlt) : depuis un contexte LCL, depuis une autre surface,
      et de la surface vers un contexte LCL (affichage dans la fenêtre) }
    function CopieDepuisDC(X, Y, Largeur, Hauteur: Integer; Source: HDC; XSrc, YSrc: Integer;
      Rop: DWORD): Boolean; virtual; abstract;
    function CopieDepuisSurface(X, Y, Largeur, Hauteur: Integer; Source: TSurfaceDessin;
      XSrc, YSrc: Integer; Rop: DWORD): Boolean; virtual;
    function CopieVersDC(Dest: HDC; X, Y, Largeur, Hauteur, XSrc, YSrc: Integer;
      Rop: DWORD): Boolean; virtual; abstract;
  end;

  { Transmission à un contexte de la LCL : comportement identique à celui d'avant la phase 7. }
  TSurfaceHDC = class(TSurfaceDessin)
  private
    FDC: HDC;
  public
    constructor Create(ADC: HDC);
    property Handle: HDC read FDC write FDC;
    function SelectObject(GDIObj: HGDIOBJ): HGDIOBJ; override;
    function SetBkMode(Mode: Integer): Integer; override;
    function SetBkColor(Color: TColorRef): TColorRef; override;
    function SetTextColor(Color: TColorRef): TColorRef; override;
    function MoveToEx(X, Y: Integer; OldPoint: PPoint): Boolean; override;
    function LineTo(X, Y: Integer): Boolean; override;
    function Rectangle(X1, Y1, X2, Y2: Integer): Boolean; override;
    function RoundRect(X1, Y1, X2, Y2, RX, RY: Integer): Boolean; override;
    function Ellipse(X1, Y1, X2, Y2: Integer): Boolean; override;
    function Arc(Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean; override;
    function Chord(Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean; override;
    function Pie(Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean; override;
    function Polygon(Points: PPoint; Count: Integer): Boolean; override;
    function PolyLine(Points: PPoint; Count: Integer): Boolean; override;
    function SetPixel(X, Y: Integer; Color: TColorRef): TColorRef; override;
    function FillRect(const R: TRect; Brush: HBRUSH): Boolean; override;
    function TextOut(X, Y: Integer; Str: PChar; Count: Integer): Boolean; override;
    function GetTextExtentPoint(Str: PChar; Count: Integer; var Size: TSize): Boolean; override;
    function GetTextMetrics(var TM: TTextMetric): Boolean; override;
    function GetDeviceCaps(Index: Integer): Integer; override;
    function SaveDC: Integer; override;
    function RestoreDC(SavedDC: Integer): Boolean; override;
    function SetMapMode(Mode: Integer): Integer; override;
    function GetWindowOrgEx(P: PPoint): Integer; override;
    function SetWindowOrgEx(X, Y: Integer; OldPoint: PPoint): Boolean; override;
    function GetViewportOrgEx(P: PPoint): Integer; override;
    function SetViewportOrgEx(X, Y: Integer; OldPoint: PPoint): Boolean; override;
    function GetWindowExtEx(Size: PSize): Integer; override;
    function SetWindowExtEx(X, Y: Integer; OldSize: PSize): Boolean; override;
    function SetViewportExtEx(X, Y: Integer; OldSize: PSize): Boolean; override;
    function SelectClipRgn(Rgn: HRGN): Integer; override;
    function CopieDepuisDC(X, Y, Largeur, Hauteur: Integer; Source: HDC; XSrc, YSrc: Integer;
      Rop: DWORD): Boolean; override;
    function CopieDepuisSurface(X, Y, Largeur, Hauteur: Integer; Source: TSurfaceDessin;
      XSrc, YSrc: Integer; Rop: DWORD): Boolean; override;
    function CopieVersDC(Dest: HDC; X, Y, Largeur, Hauteur, XSrc, YSrc: Integer;
      Rop: DWORD): Boolean; override;
  end;

  { Image hors écran, dessinée par la LCL (TBitmap) : implémentation par défaut de CreeSurfaceImage. }
  TSurfaceImageLCL = class(TSurfaceHDC)
  private
    FBitmap: TBitmap;
  public
    constructor Create(Largeur, Hauteur: Integer);
    destructor Destroy; override;
    property Bitmap: TBitmap read FBitmap;
  end;

  TFabriqueSurfaceImage = function(Largeur, Hauteur: Integer): TSurfaceDessin;

{ Crée une image hors écran (figure, traces) ; la surface appartient à l'appelant, qui la libère.
  Par défaut TSurfaceImageLCL ; l'unité SurfaceBGRA y installe sa propre fabrique. }
var
  CreeSurfaceImage: TFabriqueSurfaceImage;

{ Surface de transmission vers un contexte LCL déjà existant, pour les fenêtres de dialogue qui
  dessinent des expressions directement dans leur Canvas : f(SurfaceDe(Canvas.Handle), …).
  L'objet renvoyé est pris dans une réserve tournante de 32 objets : il ne vaut que le temps de
  l'appel où il est passé et ne doit pas être conservé ni libéré. }
function SurfaceDe(DC: HDC): TSurfaceDessin;

{ ---------- Objets graphiques (crayons, pinceaux, polices) ----------
  Ces fonctions masquent celles de LCLIntf et WinCompat dans les unités où SurfaceDessin est la
  dernière de la clause uses. }
type
  TGenreObjetGDI = (ogInconnu, ogCrayon, ogPinceau, ogPolice);
  TDescriptionObjetGDI = record
    Genre: TGenreObjetGDI;
    Crayon: TLogPen;
    Pinceau: TLogBrush;
    Police: TLogFont;
  end;

function CreatePen(Style, Width: Integer; Color: TColorRef): HPEN;
function CreatePenIndirect(const LogPen: TLogPen): HPEN;
function CreateSolidBrush(Color: TColorRef): HBRUSH;
function CreateBrushIndirect(const LogBrush: TLogBrush): HBRUSH;
function CreateHatchBrush(fnStyle: Integer; clrref: TColorRef): HBRUSH;
function CreateFontIndirect(const LogFont: TLogFont): HFONT;
function GetStockObject(Value: Integer): TLCLHandle;
function DeleteObject(GDIObject: HGDIOBJ): Boolean;
{ description d'un objet : celle retenue à sa création, sinon celle que donne la LCL }
function DescriptionObjet(GDIObject: HGDIOBJ): TDescriptionObjetGDI;

{ ---------- Fonctions de type GDI sur une surface ---------- }
function SelectObject(DC: TSurfaceDessin; GDIObj: HGDIOBJ): HGDIOBJ; overload;
function SetBkMode(DC: TSurfaceDessin; Mode: Integer): Integer; overload;
function SetBkColor(DC: TSurfaceDessin; Color: TColorRef): TColorRef; overload;
function SetTextColor(DC: TSurfaceDessin; Color: TColorRef): TColorRef; overload;
function MoveToEx(DC: TSurfaceDessin; X, Y: Integer; OldPoint: PPoint): Boolean; overload;
function LineTo(DC: TSurfaceDessin; X, Y: Integer): Boolean; overload;
function Rectangle(DC: TSurfaceDessin; X1, Y1, X2, Y2: Integer): Boolean; overload;
function RoundRect(DC: TSurfaceDessin; X1, Y1, X2, Y2, RX, RY: Integer): Boolean; overload;
function Ellipse(DC: TSurfaceDessin; X1, Y1, X2, Y2: Integer): Boolean; overload;
function Arc(DC: TSurfaceDessin; Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean; overload;
function Chord(DC: TSurfaceDessin; Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean; overload;
function Pie(DC: TSurfaceDessin; Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean; overload;
function Polygon(DC: TSurfaceDessin; const Points; Count: Integer): Boolean; overload;
function PolyLine(DC: TSurfaceDessin; const Points; Count: Integer): Boolean; overload;
function SetPixel(DC: TSurfaceDessin; X, Y: Integer; Color: TColorRef): TColorRef; overload;
function FillRect(DC: TSurfaceDessin; const R: TRect; Brush: HBRUSH): Boolean; overload;
function TextOut(DC: TSurfaceDessin; X, Y: Integer; Str: PChar; Count: Integer): Boolean; overload;
function GetTextExtentPoint(DC: TSurfaceDessin; Str: PChar; Count: Integer; var Size: TSize): Boolean; overload;
function GetTextExtentPoint32(DC: TSurfaceDessin; Str: PChar; Count: Integer; var Size: TSize): Boolean; overload;
function GetTextMetrics(DC: TSurfaceDessin; var TM: TTextMetric): Boolean; overload;
function GetDeviceCaps(DC: TSurfaceDessin; Index: Integer): Integer; overload;
function SaveDC(DC: TSurfaceDessin): Integer; overload;
function RestoreDC(DC: TSurfaceDessin; SavedDC: Integer): Boolean; overload;
function SetMapMode(DC: TSurfaceDessin; Mode: Integer): Integer; overload;
function GetWindowOrgEx(DC: TSurfaceDessin; P: PPoint): Integer; overload;
function SetWindowOrgEx(DC: TSurfaceDessin; X, Y: Integer; OldPoint: PPoint): Boolean; overload;
function GetViewportOrgEx(DC: TSurfaceDessin; P: PPoint): Integer; overload;
function SetViewportOrgEx(DC: TSurfaceDessin; X, Y: Integer; OldPoint: PPoint): Boolean; overload;
function OffsetWindowOrgEx(DC: TSurfaceDessin; nX, nY: Integer; var Points: TPoint): Boolean; overload;
function OffsetViewportOrgEx(DC: TSurfaceDessin; nX, nY: Integer; var Points: TPoint): Boolean; overload;
function GetWindowExtEx(DC: TSurfaceDessin; Size: PSize): Integer; overload;
function SetWindowExtEx(DC: TSurfaceDessin; X, Y: Integer; OldSize: PSize): Boolean; overload;
function SetViewportExtEx(DC: TSurfaceDessin; X, Y: Integer; OldSize: PSize): Boolean; overload;
function SelectClipRgn(DC: TSurfaceDessin; Rgn: HRGN): Integer; overload;
function BitBlt(Dest: TSurfaceDessin; X, Y, Width, Height: Integer; Src: HDC;
  XSrc, YSrc: Integer; Rop: DWORD): Boolean; overload;
function BitBlt(Dest: TSurfaceDessin; X, Y, Width, Height: Integer; Src: TSurfaceDessin;
  XSrc, YSrc: Integer; Rop: DWORD): Boolean; overload;
function BitBlt(Dest: HDC; X, Y, Width, Height: Integer; Src: TSurfaceDessin;
  XSrc, YSrc: Integer; Rop: DWORD): Boolean; overload;

{ ---------- Équivalents des procédures « D2 » de BaseProc (héritées de Delphi 2) ---------- }
procedure MoveTo(DC: TSurfaceDessin; X, Y: Integer); overload;
function GetWindowExt(DC: TSurfaceDessin): LongInt; overload;
procedure SetWindowExt(DC: TSurfaceDessin; X, Y: Integer); overload;
procedure SetViewportExt(DC: TSurfaceDessin; W, H: Integer); overload;
procedure SetWindowOrg(DC: TSurfaceDessin; X, Y: Integer); overload;
procedure OffSetWindowOrg(DC: TSurfaceDessin; X, Y: Integer); overload;
procedure OffSetViewPortOrg(DC: TSurfaceDessin; X, Y: Integer); overload;

implementation

uses Forms;

{ ---------- Outils ---------- }

procedure AnglesArc(Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer; out Debut, Etendue: Integer);
var
  CX, CY, D, F: Double;
begin
  { angles en 1/16 de degré (convention LCL), dans le sens trigonométrique, axe des y vers le bas }
  CX := (Left + Right) / 2;
  CY := (Top + Bottom) / 2;
  D := ArcTan2(CY - Y1, X1 - CX) * 180 / Pi;
  F := ArcTan2(CY - Y2, X2 - CX) * 180 / Pi;
  if F <= D then F := F + 360;
  Debut := Round(D * 16);
  Etendue := Round((F - D) * 16);
end;

{ ---------- TSurfaceDessin ---------- }

function TSurfaceDessin.CopieDepuisSurface(X, Y, Largeur, Hauteur: Integer;
  Source: TSurfaceDessin; XSrc, YSrc: Integer; Rop: DWORD): Boolean;
begin
  { par défaut : la source sait se recopier dans un contexte LCL ; les surfaces qui ne dessinent
    pas par la LCL redéfinissent cette méthode }
  Result := False;
end;

{ ---------- TSurfaceHDC ---------- }

constructor TSurfaceHDC.Create(ADC: HDC);
begin
  inherited Create;
  FDC := ADC;
end;

function TSurfaceHDC.SelectObject(GDIObj: HGDIOBJ): HGDIOBJ;
begin Result := LCLIntf.SelectObject(FDC, GDIObj); end;

function TSurfaceHDC.SetBkMode(Mode: Integer): Integer;
begin Result := LCLIntf.SetBkMode(FDC, Mode); end;

function TSurfaceHDC.SetBkColor(Color: TColorRef): TColorRef;
begin Result := LCLIntf.SetBkColor(FDC, Color); end;

function TSurfaceHDC.SetTextColor(Color: TColorRef): TColorRef;
begin Result := LCLIntf.SetTextColor(FDC, Color); end;

function TSurfaceHDC.MoveToEx(X, Y: Integer; OldPoint: PPoint): Boolean;
begin Result := LCLIntf.MoveToEx(FDC, X, Y, OldPoint); end;

function TSurfaceHDC.LineTo(X, Y: Integer): Boolean;
begin Result := LCLIntf.LineTo(FDC, X, Y); end;

function TSurfaceHDC.Rectangle(X1, Y1, X2, Y2: Integer): Boolean;
begin Result := LCLIntf.Rectangle(FDC, X1, Y1, X2, Y2); end;

function TSurfaceHDC.RoundRect(X1, Y1, X2, Y2, RX, RY: Integer): Boolean;
begin Result := LCLIntf.RoundRect(FDC, X1, Y1, X2, Y2, RX, RY); end;

function TSurfaceHDC.Ellipse(X1, Y1, X2, Y2: Integer): Boolean;
begin Result := LCLIntf.Ellipse(FDC, X1, Y1, X2, Y2); end;

function TSurfaceHDC.Arc(Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean;
begin Result := LCLIntf.RadialArc(FDC, Left, Top, Right, Bottom, X1, Y1, X2, Y2); end;

function TSurfaceHDC.Chord(Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean;
begin Result := LCLIntf.RadialChord(FDC, Left, Top, Right, Bottom, X1, Y1, X2, Y2); end;

function TSurfaceHDC.Pie(Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean;
var
  A1, A2: Integer;
begin
  AnglesArc(Left, Top, Right, Bottom, X1, Y1, X2, Y2, A1, A2);
  Result := LCLIntf.RadialPie(FDC, Left, Top, Right, Bottom, A1, A2);
end;

function TSurfaceHDC.Polygon(Points: PPoint; Count: Integer): Boolean;
begin Result := LCLIntf.Polygon(FDC, Points, Count, False); end;

function TSurfaceHDC.PolyLine(Points: PPoint; Count: Integer): Boolean;
begin Result := LCLIntf.Polyline(FDC, Points, Count); end;

function TSurfaceHDC.SetPixel(X, Y: Integer; Color: TColorRef): TColorRef;
begin Result := WinCompat.SetPixel(FDC, X, Y, Color); end;

function TSurfaceHDC.FillRect(const R: TRect; Brush: HBRUSH): Boolean;
begin Result := LCLIntf.FillRect(FDC, R, Brush); end;

function TSurfaceHDC.TextOut(X, Y: Integer; Str: PChar; Count: Integer): Boolean;
begin Result := LCLIntf.TextOut(FDC, X, Y, Str, Count); end;

function TSurfaceHDC.GetTextExtentPoint(Str: PChar; Count: Integer; var Size: TSize): Boolean;
begin Result := LCLIntf.GetTextExtentPoint(FDC, Str, Count, Size); end;

function TSurfaceHDC.GetTextMetrics(var TM: TTextMetric): Boolean;
begin Result := LCLIntf.GetTextMetrics(FDC, TM); end;

function TSurfaceHDC.GetDeviceCaps(Index: Integer): Integer;
begin Result := LCLIntf.GetDeviceCaps(FDC, Index); end;

function TSurfaceHDC.SaveDC: Integer;
begin Result := LCLIntf.SaveDC(FDC); end;

function TSurfaceHDC.RestoreDC(SavedDC: Integer): Boolean;
begin Result := LCLIntf.RestoreDC(FDC, SavedDC); end;

function TSurfaceHDC.SetMapMode(Mode: Integer): Integer;
begin Result := LCLIntf.SetMapMode(FDC, Mode); end;

function TSurfaceHDC.GetWindowOrgEx(P: PPoint): Integer;
begin Result := LCLIntf.GetWindowOrgEx(FDC, P); end;

function TSurfaceHDC.SetWindowOrgEx(X, Y: Integer; OldPoint: PPoint): Boolean;
begin Result := LCLIntf.SetWindowOrgEx(FDC, X, Y, OldPoint); end;

function TSurfaceHDC.GetViewportOrgEx(P: PPoint): Integer;
begin Result := LCLIntf.GetViewportOrgEx(FDC, P); end;

function TSurfaceHDC.SetViewportOrgEx(X, Y: Integer; OldPoint: PPoint): Boolean;
begin Result := LCLIntf.SetViewportOrgEx(FDC, X, Y, OldPoint); end;

function TSurfaceHDC.GetWindowExtEx(Size: PSize): Integer;
begin Result := LCLIntf.GetWindowExtEx(FDC, Size); end;

function TSurfaceHDC.SetWindowExtEx(X, Y: Integer; OldSize: PSize): Boolean;
begin Result := LCLIntf.SetWindowExtEx(FDC, X, Y, OldSize); end;

function TSurfaceHDC.SetViewportExtEx(X, Y: Integer; OldSize: PSize): Boolean;
begin Result := LCLIntf.SetViewportExtEx(FDC, X, Y, OldSize); end;

function TSurfaceHDC.SelectClipRgn(Rgn: HRGN): Integer;
begin Result := LCLIntf.SelectClipRgn(FDC, Rgn); end;

function TSurfaceHDC.CopieDepuisDC(X, Y, Largeur, Hauteur: Integer; Source: HDC;
  XSrc, YSrc: Integer; Rop: DWORD): Boolean;
begin Result := LCLIntf.BitBlt(FDC, X, Y, Largeur, Hauteur, Source, XSrc, YSrc, Rop); end;

function TSurfaceHDC.CopieDepuisSurface(X, Y, Largeur, Hauteur: Integer;
  Source: TSurfaceDessin; XSrc, YSrc: Integer; Rop: DWORD): Boolean;
begin Result := Source.CopieVersDC(FDC, X, Y, Largeur, Hauteur, XSrc, YSrc, Rop); end;

function TSurfaceHDC.CopieVersDC(Dest: HDC; X, Y, Largeur, Hauteur, XSrc, YSrc: Integer;
  Rop: DWORD): Boolean;
begin Result := LCLIntf.BitBlt(Dest, X, Y, Largeur, Hauteur, FDC, XSrc, YSrc, Rop); end;

{ ---------- TSurfaceImageLCL ---------- }

constructor TSurfaceImageLCL.Create(Largeur, Hauteur: Integer);
begin
  FBitmap := TBitmap.Create;
  FBitmap.SetSize(Largeur, Hauteur);
  inherited Create(FBitmap.Canvas.Handle);
end;

destructor TSurfaceImageLCL.Destroy;
begin
  FBitmap.Free;
  inherited Destroy;
end;

function CreeSurfaceImageLCL(Largeur, Hauteur: Integer): TSurfaceDessin;
begin
  Result := TSurfaceImageLCL.Create(Largeur, Hauteur);
end;

{ ---------- SurfaceDe ---------- }

const
  TAILLE_RESERVE = 32;
var
  Reserve: array[0..TAILLE_RESERVE - 1] of TSurfaceHDC;
  ProchaineReserve: Integer = 0;

function SurfaceDe(DC: HDC): TSurfaceDessin;
begin
  if Reserve[ProchaineReserve] = nil then
    Reserve[ProchaineReserve] := TSurfaceHDC.Create(DC)
  else
    Reserve[ProchaineReserve].Handle := DC;
  Result := Reserve[ProchaineReserve];
  ProchaineReserve := (ProchaineReserve + 1) mod TAILLE_RESERVE;
end;

{ ---------- Objets graphiques ---------- }

var
  Objets: TDictionary<HGDIOBJ, TDescriptionObjetGDI> = nil;

procedure Retient(H: HGDIOBJ; const D: TDescriptionObjetGDI);
begin
  if H <> 0 then Objets.AddOrSetValue(H, D);
end;

function CreatePenIndirect(const LogPen: TLogPen): HPEN;
var
  D: TDescriptionObjetGDI;
begin
  Result := LCLIntf.CreatePenIndirect(LogPen);
  D := Default(TDescriptionObjetGDI);
  D.Genre := ogCrayon;
  D.Crayon := LogPen;
  Retient(Result, D);
end;

function CreatePen(Style, Width: Integer; Color: TColorRef): HPEN;
var
  LP: TLogPen;
begin
  LP.lopnStyle := Style;
  LP.lopnWidth := Point(Width, 0);
  LP.lopnColor := Color;
  Result := CreatePenIndirect(LP);
end;

function CreateBrushIndirect(const LogBrush: TLogBrush): HBRUSH;
var
  D: TDescriptionObjetGDI;
begin
  Result := LCLIntf.CreateBrushIndirect(LogBrush);
  D := Default(TDescriptionObjetGDI);
  D.Genre := ogPinceau;
  D.Pinceau := LogBrush;
  Retient(Result, D);
end;

function CreateSolidBrush(Color: TColorRef): HBRUSH;
var
  LB: TLogBrush;
begin
  LB.lbStyle := BS_SOLID;
  LB.lbColor := Color;
  LB.lbHatch := 0;
  Result := CreateBrushIndirect(LB);
end;

function CreateHatchBrush(fnStyle: Integer; clrref: TColorRef): HBRUSH;
var
  LB: TLogBrush;
begin
  LB.lbStyle := BS_HATCHED;
  LB.lbColor := clrref;
  LB.lbHatch := fnStyle;
  Result := CreateBrushIndirect(LB);
end;

var
  CourierDisponible: Integer = -1;{-1 : pas encore cherché}

{ Courier New, police des expressions et des commentaires, est livrée avec Windows et
  macOS mais pas avec Linux, où fontconfig la remplace par Liberation Mono, aux traits
  épais. On prend alors FreeMono, plus fine et plus proche du rendu d'origine.
  Geoplan écrit ces textes caractère par caractère sur une grille dont la case a la
  largeur lfWidth (la moitié de la hauteur de cellule si lfWidth=0), qui est la chasse de
  Courier New sous Windows. Les caractères de FreeMono font 0,6 em de large : sa taille
  est choisie pour qu'ils tiennent dans la case, sinon ils empiètent sur leurs voisins. }
function PoliceDeRemplacement(const LogFont: TLogFont): TLogFont;
var
  Largeur: Integer;
begin
  Result := LogFont;
  if not SameText(StrPas(LogFont.lfFaceName), 'Courier New') then Exit;
  if CourierDisponible < 0 then
    CourierDisponible := Ord((Screen.Fonts.IndexOf('Courier New') >= 0)
      or (Screen.Fonts.IndexOf('FreeMono') < 0));
  if CourierDisponible = 1 then Exit;
  StrCopy(Result.lfFaceName, 'FreeMono');
  if LogFont.lfWidth > 0 then Largeur := LogFont.lfWidth
  else if LogFont.lfHeight > 0 then Largeur := LogFont.lfHeight div 2
  else Exit;
  Result.lfHeight := -Max(1, Trunc(Largeur / 0.6));{hauteur négative : em}
  Result.lfWidth := 0;
end;

function CreateFontIndirect(const LogFont: TLogFont): HFONT;
var
  D: TDescriptionObjetGDI;
  Police: TLogFont;
begin
  Police := PoliceDeRemplacement(LogFont);
  Result := LCLIntf.CreateFontIndirect(Police);
  D := Default(TDescriptionObjetGDI);
  D.Genre := ogPolice;
  D.Police := Police;
  Retient(Result, D);
end;

function DescriptionStock(Value: Integer): TDescriptionObjetGDI;
begin
  Result := Default(TDescriptionObjetGDI);
  case Value of
    WHITE_BRUSH, LTGRAY_BRUSH, GRAY_BRUSH, DKGRAY_BRUSH, BLACK_BRUSH, NULL_BRUSH:
      begin
        Result.Genre := ogPinceau;
        Result.Pinceau.lbStyle := BS_SOLID;
        case Value of
          WHITE_BRUSH: Result.Pinceau.lbColor := $FFFFFF;
          LTGRAY_BRUSH: Result.Pinceau.lbColor := $C0C0C0;
          GRAY_BRUSH: Result.Pinceau.lbColor := $808080;
          DKGRAY_BRUSH: Result.Pinceau.lbColor := $404040;
          BLACK_BRUSH: Result.Pinceau.lbColor := 0;
          NULL_BRUSH: Result.Pinceau.lbStyle := BS_NULL;
        end;
      end;
    WHITE_PEN, BLACK_PEN, NULL_PEN:
      begin
        Result.Genre := ogCrayon;
        Result.Crayon.lopnWidth := Point(1, 0);
        case Value of
          WHITE_PEN: Result.Crayon.lopnColor := $FFFFFF;
          BLACK_PEN: Result.Crayon.lopnColor := 0;
          NULL_PEN: Result.Crayon.lopnStyle := PS_NULL;
        end;
      end;
  else
    begin
      { polices de stock (SYSTEM_FONT, ANSI_VAR_FONT, DEFAULT_GUI_FONT…) : police par défaut }
      Result.Genre := ogPolice;
      Result.Police.lfHeight := 16;
      Result.Police.lfWeight := FW_BOLD * Ord(Value = SYSTEM_FONT) + FW_NORMAL * Ord(Value <> SYSTEM_FONT);
    end;
  end;
end;

function GetStockObject(Value: Integer): TLCLHandle;
begin
  Result := LCLIntf.GetStockObject(Value);
  if (Result <> 0) and not Objets.ContainsKey(Result) then
    Retient(Result, DescriptionStock(Value));
end;

function DeleteObject(GDIObject: HGDIOBJ): Boolean;
begin
  Objets.Remove(GDIObject);
  Result := LCLIntf.DeleteObject(GDIObject);
end;

function DescriptionObjet(GDIObject: HGDIOBJ): TDescriptionObjetGDI;
begin
  if Objets.TryGetValue(GDIObject, Result) then Exit;
  Result := Default(TDescriptionObjetGDI);
  if GDIObject = 0 then Exit;
  if LCLIntf.GetObject(GDIObject, SizeOf(TLogFont), @Result.Police) = SizeOf(TLogFont) then
    Result.Genre := ogPolice
  else if LCLIntf.GetObject(GDIObject, SizeOf(TLogPen), @Result.Crayon) = SizeOf(TLogPen) then
    Result.Genre := ogCrayon
  else if LCLIntf.GetObject(GDIObject, SizeOf(TLogBrush), @Result.Pinceau) = SizeOf(TLogBrush) then
    Result.Genre := ogPinceau;
end;

{ ---------- Fonctions de type GDI ---------- }

function SelectObject(DC: TSurfaceDessin; GDIObj: HGDIOBJ): HGDIOBJ;
begin Result := DC.SelectObject(GDIObj); end;

function SetBkMode(DC: TSurfaceDessin; Mode: Integer): Integer;
begin Result := DC.SetBkMode(Mode); end;

function SetBkColor(DC: TSurfaceDessin; Color: TColorRef): TColorRef;
begin Result := DC.SetBkColor(Color); end;

function SetTextColor(DC: TSurfaceDessin; Color: TColorRef): TColorRef;
begin Result := DC.SetTextColor(Color); end;

function MoveToEx(DC: TSurfaceDessin; X, Y: Integer; OldPoint: PPoint): Boolean;
begin Result := DC.MoveToEx(X, Y, OldPoint); end;

function LineTo(DC: TSurfaceDessin; X, Y: Integer): Boolean;
begin Result := DC.LineTo(X, Y); end;

function Rectangle(DC: TSurfaceDessin; X1, Y1, X2, Y2: Integer): Boolean;
begin Result := DC.Rectangle(X1, Y1, X2, Y2); end;

function RoundRect(DC: TSurfaceDessin; X1, Y1, X2, Y2, RX, RY: Integer): Boolean;
begin Result := DC.RoundRect(X1, Y1, X2, Y2, RX, RY); end;

function Ellipse(DC: TSurfaceDessin; X1, Y1, X2, Y2: Integer): Boolean;
begin Result := DC.Ellipse(X1, Y1, X2, Y2); end;

function Arc(DC: TSurfaceDessin; Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean;
begin Result := DC.Arc(Left, Top, Right, Bottom, X1, Y1, X2, Y2); end;

function Chord(DC: TSurfaceDessin; Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean;
begin Result := DC.Chord(Left, Top, Right, Bottom, X1, Y1, X2, Y2); end;

function Pie(DC: TSurfaceDessin; Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean;
begin Result := DC.Pie(Left, Top, Right, Bottom, X1, Y1, X2, Y2); end;

function Polygon(DC: TSurfaceDessin; const Points; Count: Integer): Boolean;
begin Result := DC.Polygon(@Points, Count); end;

function PolyLine(DC: TSurfaceDessin; const Points; Count: Integer): Boolean;
begin Result := DC.PolyLine(@Points, Count); end;

function SetPixel(DC: TSurfaceDessin; X, Y: Integer; Color: TColorRef): TColorRef;
begin Result := DC.SetPixel(X, Y, Color); end;

function FillRect(DC: TSurfaceDessin; const R: TRect; Brush: HBRUSH): Boolean;
begin Result := DC.FillRect(R, Brush); end;

function TextOut(DC: TSurfaceDessin; X, Y: Integer; Str: PChar; Count: Integer): Boolean;
begin Result := DC.TextOut(X, Y, Str, Count); end;

function GetTextExtentPoint(DC: TSurfaceDessin; Str: PChar; Count: Integer; var Size: TSize): Boolean;
begin Result := DC.GetTextExtentPoint(Str, Count, Size); end;

function GetTextExtentPoint32(DC: TSurfaceDessin; Str: PChar; Count: Integer; var Size: TSize): Boolean;
begin Result := DC.GetTextExtentPoint(Str, Count, Size); end;

function GetTextMetrics(DC: TSurfaceDessin; var TM: TTextMetric): Boolean;
begin Result := DC.GetTextMetrics(TM); end;

function GetDeviceCaps(DC: TSurfaceDessin; Index: Integer): Integer;
begin Result := DC.GetDeviceCaps(Index); end;

function SaveDC(DC: TSurfaceDessin): Integer;
begin Result := DC.SaveDC; end;

function RestoreDC(DC: TSurfaceDessin; SavedDC: Integer): Boolean;
begin Result := DC.RestoreDC(SavedDC); end;

function SetMapMode(DC: TSurfaceDessin; Mode: Integer): Integer;
begin Result := DC.SetMapMode(Mode); end;

function GetWindowOrgEx(DC: TSurfaceDessin; P: PPoint): Integer;
begin Result := DC.GetWindowOrgEx(P); end;

function SetWindowOrgEx(DC: TSurfaceDessin; X, Y: Integer; OldPoint: PPoint): Boolean;
begin Result := DC.SetWindowOrgEx(X, Y, OldPoint); end;

function GetViewportOrgEx(DC: TSurfaceDessin; P: PPoint): Integer;
begin Result := DC.GetViewportOrgEx(P); end;

function SetViewportOrgEx(DC: TSurfaceDessin; X, Y: Integer; OldPoint: PPoint): Boolean;
begin Result := DC.SetViewportOrgEx(X, Y, OldPoint); end;

function OffsetWindowOrgEx(DC: TSurfaceDessin; nX, nY: Integer; var Points: TPoint): Boolean;
var
  P: TPoint;
begin
  DC.GetWindowOrgEx(@P);
  Points := P;
  Result := DC.SetWindowOrgEx(P.X + nX, P.Y + nY, nil);
end;

function OffsetViewportOrgEx(DC: TSurfaceDessin; nX, nY: Integer; var Points: TPoint): Boolean;
var
  P: TPoint;
begin
  DC.GetViewportOrgEx(@P);
  Points := P;
  Result := DC.SetViewportOrgEx(P.X + nX, P.Y + nY, nil);
end;

function GetWindowExtEx(DC: TSurfaceDessin; Size: PSize): Integer;
begin Result := DC.GetWindowExtEx(Size); end;

function SetWindowExtEx(DC: TSurfaceDessin; X, Y: Integer; OldSize: PSize): Boolean;
begin Result := DC.SetWindowExtEx(X, Y, OldSize); end;

function SetViewportExtEx(DC: TSurfaceDessin; X, Y: Integer; OldSize: PSize): Boolean;
begin Result := DC.SetViewportExtEx(X, Y, OldSize); end;

function SelectClipRgn(DC: TSurfaceDessin; Rgn: HRGN): Integer;
begin Result := DC.SelectClipRgn(Rgn); end;

function BitBlt(Dest: TSurfaceDessin; X, Y, Width, Height: Integer; Src: HDC;
  XSrc, YSrc: Integer; Rop: DWORD): Boolean;
begin Result := Dest.CopieDepuisDC(X, Y, Width, Height, Src, XSrc, YSrc, Rop); end;

function BitBlt(Dest: TSurfaceDessin; X, Y, Width, Height: Integer; Src: TSurfaceDessin;
  XSrc, YSrc: Integer; Rop: DWORD): Boolean;
begin Result := Dest.CopieDepuisSurface(X, Y, Width, Height, Src, XSrc, YSrc, Rop); end;

function BitBlt(Dest: HDC; X, Y, Width, Height: Integer; Src: TSurfaceDessin;
  XSrc, YSrc: Integer; Rop: DWORD): Boolean;
begin Result := Src.CopieVersDC(Dest, X, Y, Width, Height, XSrc, YSrc, Rop); end;

{ ---------- Procédures « D2 » ---------- }

procedure MoveTo(DC: TSurfaceDessin; X, Y: Integer);
begin DC.MoveToEx(X, Y, nil); end;

function GetWindowExt(DC: TSurfaceDessin): LongInt;
var
  Taille: TSize;
begin
  DC.GetWindowExtEx(@Taille);
  Result := Taille.cx + 65536 * Taille.cy;
end;

procedure SetWindowExt(DC: TSurfaceDessin; X, Y: Integer);
begin DC.SetWindowExtEx(X, Y, nil); end;

procedure SetViewportExt(DC: TSurfaceDessin; W, H: Integer);
begin DC.SetViewportExtEx(W, H, nil); end;

procedure SetWindowOrg(DC: TSurfaceDessin; X, Y: Integer);
begin DC.SetWindowOrgEx(X, Y, nil); end;

procedure OffSetWindowOrg(DC: TSurfaceDessin; X, Y: Integer);
var
  P: TPoint;
begin OffsetWindowOrgEx(DC, X, Y, P); end;

procedure OffSetViewPortOrg(DC: TSurfaceDessin; X, Y: Integer);
var
  P: TPoint;
begin OffsetViewportOrgEx(DC, X, Y, P); end;

var
  i: Integer;

initialization
  CreeSurfaceImage := CreeSurfaceImageLCL;
  Objets := TDictionary<HGDIOBJ, TDescriptionObjetGDI>.Create;

finalization
  for i := 0 to TAILLE_RESERVE - 1 do
    Reserve[i].Free;
  Objets.Free;
end.
