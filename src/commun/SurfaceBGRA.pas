{ SurfaceBGRA : surface de dessin des figures par BGRABitmap (phase 7 du portage).

  Reproduit, sur une image TBGRABitmap hors écran, le comportement du GDI de Windows tel que
  l'utilise le code de dessin d'origine :
    - crayon (style plein, tirets, points, nul ; épaisseur), pinceau (plein, hachures, nul),
      police (TLogFont) : décrits par SurfaceDessin.DescriptionObjet ;
    - mode de fond (OPAQUE remplit le fond du texte et les intervalles des pointillés) ;
    - origines et étendues (fenêtre, vue), SaveDC/RestoreDC, découpage rectangulaire.
  Les tracés passent par le Canvas2D de BGRABitmap, en coordonnées centrées sur les pixels :
  les traits horizontaux et verticaux d'un pixel restent nets même avec l'anticrénelage.

  Le rendu ne dépend plus du système (Linux, Windows, macOS) et se fait sans serveur graphique,
  sauf le texte, rendu par la LCL (TLCLFontRenderer de BGRABitmap).

  Inclure cette unité dans le programme suffit : son initialisation installe sa fabrique dans
  SurfaceDessin.CreeSurfaceImage. }
unit SurfaceBGRA;

{$mode delphi}{$H+}{$POINTERMATH ON}

interface

uses
  Classes, SysUtils, Types, Math, LCLType, LCLIntf, Graphics,
  BGRABitmap, BGRABitmapTypes, BGRACanvas2D, SurfaceDessin;

var
  { anticrénelage des tracés et du texte à l'écran (décision : activé, désactivable).
    La variable d'environnement GEOPLACE_ANTICRENELAGE=0 le coupe (tests de non-régression,
    comparés à l'original sans lissage) ; la préférence viendra en phase 8. }
  AnticrenelageEcran: Boolean = True;

type
  TEtatSurface = record
    Crayon, Pinceau, Police: HGDIOBJ;
    DCrayon: TLogPen;
    DPinceau: TLogBrush;
    DPolice: TLogFont;
    ModeFond: Integer;
    CouleurFond, CouleurTexte: TColorRef;
    ModeRepere: Integer;
    OrigineFenetre, OrigineVue: TPoint;
    EtendueFenetre, EtendueVue: TSize;
    AvecDecoupage: Boolean;
    Decoupage: TRect;
    Position: TPoint;
  end;

  TSurfaceBGRA = class(TSurfaceDessin)
  protected {portage phase 8 : la surface SVG (SurfaceSVG) dérive de celle-ci}
    FBitmap: TBGRABitmap;
    FEtat: TEtatSurface;
    FPile: array of TEtatSurface;
    FHachure: TBGRACustomBitmap;
    function C: TBGRACanvas2D;
    function EchelleX: Double;
    function EchelleY: Double;
    function DX(X: Double): Double;
    function DY(Y: Double): Double;
    function LX(X: Double): Double;
    function LY(Y: Double): Double;
    procedure Prepare;
    function AvecCrayon: Boolean;
    function AvecPinceau: Boolean;
    procedure Trace; virtual;
    procedure Remplit(const Desc: TLogBrush); virtual;
    procedure LibereHachure;
    procedure AppliquePolice;
    procedure AppliqueDecoupage;
    procedure CheminArc(Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer; Centre: Boolean);
  public
    constructor Create(Largeur, Hauteur: Integer);
    destructor Destroy; override;
    property Bitmap: TBGRABitmap read FBitmap;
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

implementation

function Couleur(C: TColorRef): TBGRAPixel;
begin
  Result := ColorToBGRA(TColor(C and $FFFFFF));
end;

{ ---------- création ---------- }

constructor TSurfaceBGRA.Create(Largeur, Hauteur: Integer);
var
  D: TDescriptionObjetGDI;
begin
  inherited Create;
  FBitmap := TBGRABitmap.Create(Max(Largeur, 1), Max(Hauteur, 1), BGRAWhite);
  { état d'un contexte GDI neuf }
  FillChar(FEtat, SizeOf(FEtat), 0);
  FEtat.Crayon := GetStockObject(BLACK_PEN);
  FEtat.DCrayon := DescriptionObjet(FEtat.Crayon).Crayon;
  FEtat.Pinceau := GetStockObject(WHITE_BRUSH);
  FEtat.DPinceau := DescriptionObjet(FEtat.Pinceau).Pinceau;
  FEtat.Police := GetStockObject(SYSTEM_FONT);
  D := DescriptionObjet(FEtat.Police);
  FEtat.DPolice := D.Police;
  FEtat.ModeFond := OPAQUE;
  FEtat.CouleurFond := $FFFFFF;
  FEtat.CouleurTexte := 0;
  FEtat.ModeRepere := MM_TEXT;
  FEtat.EtendueFenetre := Size(1, 1);
  FEtat.EtendueVue := Size(1, 1);
end;

destructor TSurfaceBGRA.Destroy;
begin
  LibereHachure;
  FBitmap.Free;
  inherited Destroy;
end;

function CreeSurfaceImageBGRA(Largeur, Hauteur: Integer): TSurfaceDessin;
begin
  Result := TSurfaceBGRA.Create(Largeur, Hauteur);
end;

{ ---------- repère : coordonnées logiques -> pixels ---------- }

function TSurfaceBGRA.EchelleX: Double;
begin
  if (FEtat.ModeRepere in [MM_ISOTROPIC, MM_ANISOTROPIC]) and (FEtat.EtendueFenetre.cx <> 0) then
    Result := FEtat.EtendueVue.cx / FEtat.EtendueFenetre.cx
  else
    Result := 1;
end;

function TSurfaceBGRA.EchelleY: Double;
begin
  if (FEtat.ModeRepere in [MM_ISOTROPIC, MM_ANISOTROPIC]) and (FEtat.EtendueFenetre.cy <> 0) then
    Result := FEtat.EtendueVue.cy / FEtat.EtendueFenetre.cy
  else
    Result := 1;
end;

function TSurfaceBGRA.DX(X: Double): Double;
begin Result := (X - FEtat.OrigineFenetre.X) * EchelleX + FEtat.OrigineVue.X; end;

function TSurfaceBGRA.DY(Y: Double): Double;
begin Result := (Y - FEtat.OrigineFenetre.Y) * EchelleY + FEtat.OrigineVue.Y; end;

function TSurfaceBGRA.LX(X: Double): Double;
begin Result := (X - FEtat.OrigineVue.X) / EchelleX + FEtat.OrigineFenetre.X; end;

function TSurfaceBGRA.LY(Y: Double): Double;
begin Result := (Y - FEtat.OrigineVue.Y) / EchelleY + FEtat.OrigineFenetre.Y; end;

{ ---------- crayon et pinceau ---------- }

function TSurfaceBGRA.C: TBGRACanvas2D;
begin
  Result := FBitmap.Canvas2D;
end;

procedure TSurfaceBGRA.Prepare;
begin
  C.pixelCenteredCoordinates := True;
  C.antialiasing := AnticrenelageEcran;
  C.resetTransform;
  C.fillMode := fmAlternate;
  C.beginPath;
end;

function TSurfaceBGRA.AvecCrayon: Boolean;
begin
  Result := (FEtat.DCrayon.lopnStyle and PS_STYLE_MASK) <> PS_NULL;
end;

function TSurfaceBGRA.AvecPinceau: Boolean;
begin
  Result := not (FEtat.DPinceau.lbStyle in [BS_NULL, BS_PATTERN, BS_DIBPATTERN]);
end;

{ trace le chemin courant avec le crayon sélectionné. Comme le GDI : épaisseur 0 = 1 pixel ;
  tirets et points seulement pour une épaisseur de 1 (au-delà, trait plein) ; en mode OPAQUE,
  les intervalles des pointillés sont remplis de la couleur de fond. }
procedure TSurfaceBGRA.Trace;
var
  Epaisseur: Single;
  Style: Integer;
  Motif: array of Single;
begin
  if not AvecCrayon then Exit;
  Epaisseur := Max(1, FEtat.DCrayon.lopnWidth.X * EchelleX);
  Style := FEtat.DCrayon.lopnStyle and PS_STYLE_MASK;
  Motif := nil;
  if Epaisseur <= 1 then
    case Style of
      PS_DASH: Motif := [18, 6];
      PS_DOT: Motif := [3, 3];
      PS_DASHDOT: Motif := [9, 6, 3, 6];
      PS_DASHDOTDOT: Motif := [9, 3, 3, 3, 3, 3];
    end;
  C.lineWidth := Epaisseur;
  if Epaisseur > 1 then
  begin
    C.lineCap := 'round';
    C.lineJoin := 'round';
  end
  else
  begin
    C.lineCap := 'butt';
    C.lineJoin := 'miter';
  end;
  if (Motif <> nil) and (FEtat.ModeFond = OPAQUE) then
  begin
    C.lineStyle(psSolid);
    C.strokeStyle(Couleur(FEtat.CouleurFond));
    C.stroke;
  end;
  C.strokeStyle(Couleur(FEtat.DCrayon.lopnColor));
  if Motif <> nil then
  begin
    { pointillés fins (arêtes cachées…) sans lissage : lissés, ils s'étalent sur deux rangées
      de pixels et deviennent gris pâle }
    C.lineStyle(Motif);
    C.antialiasing := False;
    C.stroke;
    C.antialiasing := AnticrenelageEcran;
  end
  else
  begin
    C.lineStyle(psSolid);
    C.stroke;
  end;
end;

procedure TSurfaceBGRA.LibereHachure;
begin
  if FHachure <> nil then
  begin
    C.fillStyle(BGRABlack);
    FreeAndNil(FHachure);
  end;
end;

{ motifs de hachures 8x8 du GDI (un octet par ligne, bit de poids fort = colonne 0),
  dans l'ordre HS_HORIZONTAL, HS_VERTICAL, HS_FDIAGONAL, HS_BDIAGONAL, HS_CROSS, HS_DIAGCROSS }
const
  MotifsHachures: array[0..5, 0..7] of Byte = (
    ($00, $00, $00, $FF, $00, $00, $00, $00),
    ($08, $08, $08, $08, $08, $08, $08, $08),
    ($80, $40, $20, $10, $08, $04, $02, $01),
    ($01, $02, $04, $08, $10, $20, $40, $80),
    ($08, $08, $08, $FF, $08, $08, $08, $08),
    ($81, $42, $24, $18, $18, $24, $42, $81));

{ remplit le chemin courant avec le pinceau décrit. Les hachures sont posées pixel par pixel,
  sans lissage, alignées sur l'origine de l'image comme dans le GDI : deux remplissages hachurés
  superposés ont leurs traits aux mêmes pixels. }
procedure TSurfaceBGRA.Remplit(const Desc: TLogBrush);
var
  Fond, Trait: TBGRAPixel;
  Motif, X, Y: Integer;
  Lissage: Boolean;
begin
  case Desc.lbStyle of
    BS_SOLID:
      begin
        C.fillStyle(Couleur(Desc.lbColor));
        C.fill;
      end;
    BS_HATCHED:
      begin
        Motif := EnsureRange(Desc.lbHatch, HS_HORIZONTAL, HS_DIAGCROSS) - HS_HORIZONTAL;
        if FEtat.ModeFond = OPAQUE then Fond := Couleur(FEtat.CouleurFond)
        else Fond := BGRAPixelTransparent;
        Trait := Couleur(Desc.lbColor);
        LibereHachure;
        FHachure := TBGRABitmap.Create(8, 8, Fond);
        for Y := 0 to 7 do
          for X := 0 to 7 do
            if MotifsHachures[Motif, Y] and ($80 shr X) <> 0 then
              FHachure.SetPixel(X, Y, Trait);
        Lissage := C.antialiasing;
        C.antialiasing := False;
        { motif créé sans le décalage d'un demi-pixel des coordonnées centrées : sinon le
          Canvas2D l'interpole et les traits deviennent flous }
        C.pixelCenteredCoordinates := False;
        C.fillStyle(FHachure);
        C.pixelCenteredCoordinates := True;
        C.fill;
        C.antialiasing := Lissage;
        LibereHachure;
      end;
  end;
end;

{ ---------- objets sélectionnés ---------- }

function TSurfaceBGRA.SelectObject(GDIObj: HGDIOBJ): HGDIOBJ;
var
  D: TDescriptionObjetGDI;
begin
  Result := 0;
  if GDIObj = 0 then Exit;
  D := DescriptionObjet(GDIObj);
  case D.Genre of
    ogCrayon:
      begin
        Result := FEtat.Crayon;
        FEtat.Crayon := GDIObj;
        FEtat.DCrayon := D.Crayon;
      end;
    ogPinceau:
      begin
        Result := FEtat.Pinceau;
        FEtat.Pinceau := GDIObj;
        FEtat.DPinceau := D.Pinceau;
      end;
    ogPolice:
      begin
        Result := FEtat.Police;
        FEtat.Police := GDIObj;
        FEtat.DPolice := D.Police;
      end;
  end;
end;

function TSurfaceBGRA.SetBkMode(Mode: Integer): Integer;
begin
  Result := FEtat.ModeFond;
  FEtat.ModeFond := Mode;
end;

function TSurfaceBGRA.SetBkColor(Color: TColorRef): TColorRef;
begin
  Result := FEtat.CouleurFond;
  FEtat.CouleurFond := Color;
end;

function TSurfaceBGRA.SetTextColor(Color: TColorRef): TColorRef;
begin
  Result := FEtat.CouleurTexte;
  FEtat.CouleurTexte := Color;
end;

{ ---------- tracés ---------- }

function TSurfaceBGRA.MoveToEx(X, Y: Integer; OldPoint: PPoint): Boolean;
begin
  if OldPoint <> nil then OldPoint^ := FEtat.Position;
  FEtat.Position := Point(X, Y);
  Result := True;
end;

function TSurfaceBGRA.LineTo(X, Y: Integer): Boolean;
begin
  if AvecCrayon then
  begin
    Prepare;
    C.moveTo(DX(FEtat.Position.X), DY(FEtat.Position.Y));
    C.lineTo(DX(X), DY(Y));
    Trace;
  end;
  FEtat.Position := Point(X, Y);
  Result := True;
end;

{ Rectangle du GDI : le rectangle couvre les pixels X1..X2-1 ; sans crayon, la surface remplie
  perd une ligne et une colonne (X1..X2-2), ce que le code d'origine compense par des « +1 ». }
function TSurfaceBGRA.Rectangle(X1, Y1, X2, Y2: Integer): Boolean;
var
  A, B, U, V: Double;
  Reduit: Integer;
begin
  if X2 < X1 then begin Reduit := X1; X1 := X2; X2 := Reduit; end;
  if Y2 < Y1 then begin Reduit := Y1; Y1 := Y2; Y2 := Reduit; end;
  A := DX(X1); B := DY(Y1); U := DX(X2); V := DY(Y2);
  if AvecPinceau then
  begin
    Reduit := Ord(not AvecCrayon);
    Prepare;
    C.rect(A - 0.5, B - 0.5, U - A - Reduit, V - B - Reduit);
    Remplit(FEtat.DPinceau);
  end;
  if AvecCrayon then
  begin
    Prepare;
    C.rect(A, B, U - A - 1, V - B - 1);
    Trace;
  end;
  Result := True;
end;

function TSurfaceBGRA.RoundRect(X1, Y1, X2, Y2, RX, RY: Integer): Boolean;
var
  A, B, U, V: Double;
begin
  A := DX(X1); B := DY(Y1); U := DX(X2) - 1; V := DY(Y2) - 1;
  Prepare;
  C.roundRect(A, B, U - A, V - B, RX * EchelleX / 2, RY * EchelleY / 2);
  if AvecPinceau then Remplit(FEtat.DPinceau);
  Trace;
  Result := True;
end;

function TSurfaceBGRA.Ellipse(X1, Y1, X2, Y2: Integer): Boolean;
var
  A, B, U, V: Double;
begin
  A := DX(X1); B := DY(Y1); U := DX(X2) - 1; V := DY(Y2) - 1;
  Prepare;
  C.ellipse((A + U) / 2, (B + V) / 2, Abs(U - A) / 2, Abs(V - B) / 2);
  if AvecPinceau then Remplit(FEtat.DPinceau);
  Trace;
  Result := True;
end;

{ chemin d'un arc d'ellipse : du rayon passant par (X1,Y1) à celui passant par (X2,Y2),
  dans le sens inverse des aiguilles d'une montre à l'écran (sens par défaut du GDI) }
procedure TSurfaceBGRA.CheminArc(Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer; Centre: Boolean);
var
  A, B, U, V, CX, CY, RX, RY, Debut, Fin: Double;
begin
  A := DX(Left); B := DY(Top); U := DX(Right) - 1; V := DY(Bottom) - 1;
  CX := (A + U) / 2; CY := (B + V) / 2;
  RX := Max(Abs(U - A) / 2, 0.01); RY := Max(Abs(V - B) / 2, 0.01);
  Debut := ArcTan2((DY(Y1) - CY) / RY, (DX(X1) - CX) / RX);
  Fin := ArcTan2((DY(Y2) - CY) / RY, (DX(X2) - CX) / RX);
  { sens inverse des aiguilles d'une montre : angles décroissants dans le repère de l'écran }
  if Fin >= Debut then Fin := Fin - 2 * Pi;
  Prepare;
  if Centre then C.moveTo(CX, CY);
  C.arc(CX, CY, RX, RY, 0, Debut, Fin, True);
end;

function TSurfaceBGRA.Arc(Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean;
begin
  CheminArc(Left, Top, Right, Bottom, X1, Y1, X2, Y2, False);
  Trace;
  Result := True;
end;

function TSurfaceBGRA.Chord(Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean;
begin
  CheminArc(Left, Top, Right, Bottom, X1, Y1, X2, Y2, False);
  C.closePath;
  if AvecPinceau then Remplit(FEtat.DPinceau);
  Trace;
  Result := True;
end;

function TSurfaceBGRA.Pie(Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean;
begin
  CheminArc(Left, Top, Right, Bottom, X1, Y1, X2, Y2, True);
  C.closePath;
  if AvecPinceau then Remplit(FEtat.DPinceau);
  Trace;
  Result := True;
end;

function TSurfaceBGRA.Polygon(Points: PPoint; Count: Integer): Boolean;
var
  i: Integer;
begin
  Result := Count > 1;
  if not Result then Exit;
  Prepare;
  C.moveTo(DX(Points[0].X), DY(Points[0].Y));
  for i := 1 to Count - 1 do
    C.lineTo(DX(Points[i].X), DY(Points[i].Y));
  C.closePath;
  if AvecPinceau then Remplit(FEtat.DPinceau);
  Trace;
end;

function TSurfaceBGRA.PolyLine(Points: PPoint; Count: Integer): Boolean;
var
  i: Integer;
begin
  Result := Count > 1;
  if not Result then Exit;
  Prepare;
  C.moveTo(DX(Points[0].X), DY(Points[0].Y));
  for i := 1 to Count - 1 do
    C.lineTo(DX(Points[i].X), DY(Points[i].Y));
  Trace;
end;

function TSurfaceBGRA.SetPixel(X, Y: Integer; Color: TColorRef): TColorRef;
var
  PX, PY: Integer;
begin
  PX := Round(DX(X)); PY := Round(DY(Y));
  if (not FEtat.AvecDecoupage) or PtInRect(FEtat.Decoupage, Point(PX, PY)) then
    FBitmap.SetPixel(PX, PY, Couleur(Color));
  Result := Color;
end;

function TSurfaceBGRA.FillRect(const R: TRect; Brush: HBRUSH): Boolean;
var
  A, B, U, V: Double;
begin
  A := DX(R.Left); B := DY(R.Top); U := DX(R.Right); V := DY(R.Bottom);
  Prepare;
  C.rect(A - 0.5, B - 0.5, U - A, V - B);
  Remplit(DescriptionObjet(Brush).Pinceau);
  Result := True;
end;

{ ---------- texte ---------- }

procedure TSurfaceBGRA.AppliquePolice;
var
  Style: TFontStyles;
  H: Integer;
begin
  with FEtat.DPolice do
  begin
    if lfFaceName[0] <> #0 then FBitmap.FontName := StrPas(lfFaceName)
    else FBitmap.FontName := 'default';
    Style := [];
    if lfWeight >= FW_SEMIBOLD then Include(Style, fsBold);
    if lfItalic <> 0 then Include(Style, fsItalic);
    if lfUnderline <> 0 then Include(Style, fsUnderline);
    if lfStrikeOut <> 0 then Include(Style, fsStrikeOut);
    FBitmap.FontStyle := Style;
    { hauteur GDI : négative = hauteur des caractères, positive = hauteur de la cellule }
    H := Round(Abs(lfHeight) * Abs(EchelleY));
    if lfHeight < 0 then FBitmap.FontHeight := Max(H, 1)
    else if lfHeight > 0 then FBitmap.FontFullHeight := Max(H, 1)
    else FBitmap.FontFullHeight := 16;
    FBitmap.FontOrientation := lfEscapement;
  end;
  if AnticrenelageEcran then FBitmap.FontQuality := fqFineAntialiasing
  else FBitmap.FontQuality := fqSystem;
  FBitmap.FontVerticalAnchor := fvaTop;
end;

function TSurfaceBGRA.TextOut(X, Y: Integer; Str: PChar; Count: Integer): Boolean;
var
  S: string;
  T: TSize;
  PX, PY: Integer;
begin
  Result := True;
  if (Str = nil) or (Count <= 0) then Exit;
  SetString(S, Str, Count);
  AppliquePolice;
  PX := Round(DX(X)); PY := Round(DY(Y));
  if FEtat.ModeFond = OPAQUE then
  begin
    T := FBitmap.TextSize(S);
    FBitmap.FillRect(PX, PY, PX + T.cx, PY + T.cy, Couleur(FEtat.CouleurFond), dmSet);
  end;
  FBitmap.TextOut(PX, PY, S, Couleur(FEtat.CouleurTexte));
end;

function TSurfaceBGRA.GetTextExtentPoint(Str: PChar; Count: Integer; var Size: TSize): Boolean;
var
  S: string;
begin
  SetString(S, Str, Max(Count, 0));
  AppliquePolice;
  Size := FBitmap.TextSize(S);
  Size.cx := Round(Size.cx / Abs(EchelleX));
  Size.cy := Round(Size.cy / Abs(EchelleY));
  Result := True;
end;

function TSurfaceBGRA.GetTextMetrics(var TM: TTextMetric): Boolean;
var
  M: TFontPixelMetric;
begin
  AppliquePolice;
  M := FBitmap.FontPixelMetric;
  FillChar(TM, SizeOf(TM), 0);
  TM.tmHeight := M.Lineheight;
  TM.tmAscent := M.Baseline;
  TM.tmDescent := M.Lineheight - M.Baseline;
  TM.tmAveCharWidth := FBitmap.TextSize('x').cx;
  TM.tmMaxCharWidth := FBitmap.TextSize('W').cx;
  TM.tmWeight := FEtat.DPolice.lfWeight;
  TM.tmItalic := FEtat.DPolice.lfItalic;
  TM.tmUnderlined := FEtat.DPolice.lfUnderline;
  TM.tmStruckOut := FEtat.DPolice.lfStrikeOut;
  Result := True;
end;

{ ---------- repère, état, découpage ---------- }

function TSurfaceBGRA.GetDeviceCaps(Index: Integer): Integer;
begin
  case Index of
    LOGPIXELSX, LOGPIXELSY: Result := 96;
    HORZRES: Result := FBitmap.Width;
    VERTRES: Result := FBitmap.Height;
    HORZSIZE: Result := Round(FBitmap.Width * 25.4 / 96);
    VERTSIZE: Result := Round(FBitmap.Height * 25.4 / 96);
    BITSPIXEL: Result := 32;
    PLANES: Result := 1;
    NUMCOLORS: Result := -1;
  else
    Result := 0;
  end;
end;

function TSurfaceBGRA.SaveDC: Integer;
begin
  SetLength(FPile, Length(FPile) + 1);
  FPile[High(FPile)] := FEtat;
  Result := Length(FPile);
end;

function TSurfaceBGRA.RestoreDC(SavedDC: Integer): Boolean;
var
  Niveau: Integer;
begin
  if SavedDC < 0 then Niveau := Length(FPile) + SavedDC + 1 else Niveau := SavedDC;
  Result := (Niveau >= 1) and (Niveau <= Length(FPile));
  if not Result then Exit;
  FEtat := FPile[Niveau - 1];
  SetLength(FPile, Niveau - 1);
  AppliqueDecoupage;
end;

function TSurfaceBGRA.SetMapMode(Mode: Integer): Integer;
begin
  Result := FEtat.ModeRepere;
  FEtat.ModeRepere := Mode;
  if not (Mode in [MM_ISOTROPIC, MM_ANISOTROPIC]) then
  begin
    FEtat.EtendueFenetre := Size(1, 1);
    FEtat.EtendueVue := Size(1, 1);
  end;
end;

function TSurfaceBGRA.GetWindowOrgEx(P: PPoint): Integer;
begin
  if P <> nil then P^ := FEtat.OrigineFenetre;
  Result := 1;
end;

function TSurfaceBGRA.SetWindowOrgEx(X, Y: Integer; OldPoint: PPoint): Boolean;
begin
  if OldPoint <> nil then OldPoint^ := FEtat.OrigineFenetre;
  FEtat.OrigineFenetre := Point(X, Y);
  Result := True;
end;

function TSurfaceBGRA.GetViewportOrgEx(P: PPoint): Integer;
begin
  if P <> nil then P^ := FEtat.OrigineVue;
  Result := 1;
end;

function TSurfaceBGRA.SetViewportOrgEx(X, Y: Integer; OldPoint: PPoint): Boolean;
begin
  if OldPoint <> nil then OldPoint^ := FEtat.OrigineVue;
  FEtat.OrigineVue := Point(X, Y);
  Result := True;
end;

function TSurfaceBGRA.GetWindowExtEx(Size: PSize): Integer;
begin
  if Size <> nil then Size^ := FEtat.EtendueFenetre;
  Result := 1;
end;

function TSurfaceBGRA.SetWindowExtEx(X, Y: Integer; OldSize: PSize): Boolean;
begin
  if OldSize <> nil then OldSize^ := FEtat.EtendueFenetre;
  Result := FEtat.ModeRepere in [MM_ISOTROPIC, MM_ANISOTROPIC];
  if Result and (X <> 0) and (Y <> 0) then FEtat.EtendueFenetre := Types.Size(X, Y);
end;

function TSurfaceBGRA.SetViewportExtEx(X, Y: Integer; OldSize: PSize): Boolean;
begin
  if OldSize <> nil then OldSize^ := FEtat.EtendueVue;
  Result := FEtat.ModeRepere in [MM_ISOTROPIC, MM_ANISOTROPIC];
  if Result and (X <> 0) and (Y <> 0) then FEtat.EtendueVue := Types.Size(X, Y);
end;

procedure TSurfaceBGRA.AppliqueDecoupage;
begin
  if FEtat.AvecDecoupage then FBitmap.ClipRect := FEtat.Decoupage
  else FBitmap.NoClip;
end;

{ le GDI exprime les régions en pixels ; seul leur rectangle englobant est pris en compte }
function TSurfaceBGRA.SelectClipRgn(Rgn: HRGN): Integer;
var
  R: TRect;
begin
  if Rgn = 0 then
    FEtat.AvecDecoupage := False
  else
  begin
    LCLIntf.GetRgnBox(Rgn, @R);
    FEtat.AvecDecoupage := True;
    FEtat.Decoupage := R;
  end;
  AppliqueDecoupage;
  Result := SIMPLEREGION;
end;

{ ---------- copies de pixels ---------- }

function TSurfaceBGRA.CopieDepuisDC(X, Y, Largeur, Hauteur: Integer; Source: HDC;
  XSrc, YSrc: Integer; Rop: DWORD): Boolean;
var
  Tampon: TBitmap;
  Image: TBGRABitmap;
begin
  Result := (Largeur > 0) and (Hauteur > 0);
  if not Result then Exit;
  Tampon := TBitmap.Create;
  try
    Tampon.SetSize(Largeur, Hauteur);
    { BitBlt écrit sans que la LCL le sache : sans Changing et Changed, elle garde l'image vide
      d'avant la copie, et l'image de fond d'une figure est toute noire (Qt) }
    Tampon.Canvas.Changing;
    LCLIntf.BitBlt(Tampon.Canvas.Handle, 0, 0, Largeur, Hauteur, Source, XSrc, YSrc, SRCCOPY);
    Tampon.Canvas.Changed;
    Image := TBGRABitmap.Create(Tampon);
    try
      FBitmap.PutImage(Round(DX(X)), Round(DY(Y)), Image, dmSet);
    finally
      Image.Free;
    end;
  finally
    Tampon.Free;
  end;
end;

function TSurfaceBGRA.CopieDepuisSurface(X, Y, Largeur, Hauteur: Integer;
  Source: TSurfaceDessin; XSrc, YSrc: Integer; Rop: DWORD): Boolean;
var
  S: TSurfaceBGRA;
  SX, SY: Integer;
begin
  if Source is TSurfaceBGRA then
  begin
    S := TSurfaceBGRA(Source);
    SX := Round(S.DX(XSrc)); SY := Round(S.DY(YSrc));
    FBitmap.PutImagePart(Round(DX(X)), Round(DY(Y)), S.FBitmap,
      Rect(SX, SY, SX + Largeur, SY + Hauteur), dmSet);
    Result := True;
  end
  else if Source is TSurfaceHDC then
    Result := CopieDepuisDC(X, Y, Largeur, Hauteur, TSurfaceHDC(Source).Handle, XSrc, YSrc, Rop)
  else
    Result := False;
end;

function TSurfaceBGRA.CopieVersDC(Dest: HDC; X, Y, Largeur, Hauteur, XSrc, YSrc: Integer;
  Rop: DWORD): Boolean;
var
  Toile: TCanvas;
  SX, SY: Integer;
begin
  SX := Round(DX(XSrc)); SY := Round(DY(YSrc));
  Toile := TCanvas.Create;
  try
    Toile.Handle := Dest;
    FBitmap.DrawPart(Rect(SX, SY, SX + Largeur, SY + Hauteur), Toile, X, Y, True);
    Toile.Handle := 0;
  finally
    Toile.Free;
  end;
  Result := True;
end;

initialization
  CreeSurfaceImage := CreeSurfaceImageBGRA;
  if GetEnvironmentVariable('GEOPLACE_ANTICRENELAGE') = '0' then AnticrenelageEcran := False;
end.
