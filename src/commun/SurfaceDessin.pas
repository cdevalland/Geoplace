{ SurfaceDessin : surface de dessin des figures (phase 7 du portage).

  Le code de dessin d'origine (gppredes, GPDesFig, GEDesFig, Destext, Desexp, EcritMath) est écrit
  en appels GDI de Windows : CreatePen, SelectObject, LineTo, TextOut… sur un contexte HDC.
  Décision du projet : il reste écrit ainsi, mais ses paramètres « DC:HDC » deviennent
  « DC:TSurfaceDessin ». Cette unité fournit, pour une surface, des fonctions de mêmes noms et de mêmes
  paramètres que celles du GDI (LineTo(DC,X,Y)…), qui appellent les méthodes de la surface.

  Les crayons, pinceaux et polices restent des objets de la LCL (CreatePen, CreateFontIndirect,
  DeleteObject inchangés) : une surface qui ne dessine pas par la LCL lit leurs caractéristiques
  avec GetObject au moment de SelectObject.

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
  Classes, SysUtils, Types, Math, LCLType, LCLIntf, Graphics, WinCompat;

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

finalization
  for i := 0 to TAILLE_RESERVE - 1 do
    Reserve[i].Free;
end.
