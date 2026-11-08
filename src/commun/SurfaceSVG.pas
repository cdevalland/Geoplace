{ SurfaceSVG : surface de dessin qui produit une image vectorielle SVG (phase 8 du portage).

  Remplace le métafichier Windows (TMetafile, EMF) de la « copie vectorisée » et de
  l'enregistrement d'une image .emf : le SVG se colle dans LibreOffice, Inkscape, les
  traitements de texte récents, et s'agrandit sans perte.

  La surface dérive de TSurfaceBGRA : elle en garde l'émulation du GDI (crayon, pinceau,
  police, repères, découpage) et la construction des chemins (rectangles, ellipses, arcs,
  polygones), qu'elle écrit en éléments <path> au lieu de les peindre seulement. Elle peint
  aussi l'image BGRABitmap correspondante : le presse-papiers reçoit ainsi le SVG et, pour
  les logiciels qui ne lisent pas le SVG, une image PNG du même dessin.

  Coordonnées SVG = pixels de l'image ; la taille physique (en mm) est donnée à TexteSVG. }
unit SurfaceSVG;

{$mode delphi}{$H+}{$POINTERMATH ON}

interface

uses
  Classes, SysUtils, Types, Math, LCLType, LCLIntf, Graphics,
  BGRABitmap, BGRABitmapTypes, SurfaceDessin, SurfaceBGRA;

type
  TSurfaceSVG = class(TSurfaceBGRA)
  private
    FCorps: TStringList;
    FDefs: TStringList;
    FDecoupages: TStringList;
    FMotifs: TStringList;
    function Attributs(const Base: string): string;
    function Decoupage: string;
    function CheminSVG: string;
    function Motif(const Desc: TLogBrush): string;
    procedure Image(X, Y: Double; Source: TBGRABitmap);
  protected
    procedure Trace; override;
    procedure Remplit(const Desc: TLogBrush); override;
  public
    constructor Create(Largeur, Hauteur: Integer);
    destructor Destroy; override;
    function SetPixel(X, Y: Integer; Color: TColorRef): TColorRef; override;
    function TextOut(X, Y: Integer; Str: PChar; Count: Integer): Boolean; override;
    function CopieDepuisDC(X, Y, Largeur, Hauteur: Integer; Source: HDC; XSrc, YSrc: Integer;
      Rop: DWORD): Boolean; override;
    function CopieDepuisSurface(X, Y, Largeur, Hauteur: Integer; Source: TSurfaceDessin;
      XSrc, YSrc: Integer; Rop: DWORD): Boolean; override;
    { document SVG complet ; LargeurMM <= 0 : taille en pixels à 96 points par pouce }
    function TexteSVG(LargeurMM: Double): string;
    function EnregistreSVG(const NomFichier: string; LargeurMM: Double): Boolean;
    { place le SVG (image/svg+xml) et une image PNG du même dessin dans le presse-papiers }
    procedure CopieDansPressePapiers(LargeurMM: Double);
  end;

implementation

uses Base64, Clipbrd;

var
  Format: TFormatSettings;

function Nb(X: Double): string;
begin
  Result := FormatFloat('0.##', X, Format);
end;

function CouleurSVG(C: TColorRef): string;
begin
  Result := LowerCase(SysUtils.Format('#%.2x%.2x%.2x', [C and $FF, (C shr 8) and $FF, (C shr 16) and $FF]));
end;

function EchappeXML(const S: string): string;
var
  i: Integer;
begin
  Result := '';
  for i := 1 to Length(S) do
    case S[i] of
      '&': Result := Result + '&amp;';
      '<': Result := Result + '&lt;';
      '>': Result := Result + '&gt;';
      '"': Result := Result + '&quot;';
      #0..#8, #11, #12, #14..#31: ;
    else
      Result := Result + S[i];
    end;
end;

{ ---------- création ---------- }

constructor TSurfaceSVG.Create(Largeur, Hauteur: Integer);
begin
  inherited Create(Largeur, Hauteur);
  FCorps := TStringList.Create;
  FDefs := TStringList.Create;
  FDecoupages := TStringList.Create;
  FMotifs := TStringList.Create;
end;

destructor TSurfaceSVG.Destroy;
begin
  FMotifs.Free;
  FDecoupages.Free;
  FDefs.Free;
  FCorps.Free;
  inherited Destroy;
end;

{ ---------- outils ---------- }

{ découpage rectangulaire courant (en pixels) : un <clipPath> par rectangle distinct }
function TSurfaceSVG.Decoupage: string;
var
  Cle: string;
  i: Integer;
begin
  Result := '';
  if not FEtat.AvecDecoupage then Exit;
  with FEtat.Decoupage do
    Cle := SysUtils.Format('%d,%d,%d,%d', [Left, Top, Right, Bottom]);
  i := FDecoupages.IndexOf(Cle);
  if i < 0 then
  begin
    i := FDecoupages.Add(Cle);
    with FEtat.Decoupage do
      FDefs.Add(SysUtils.Format('<clipPath id="d%d"><rect x="%d" y="%d" width="%d" height="%d"/></clipPath>',
        [i, Left, Top, Right - Left, Bottom - Top]));
  end;
  Result := SysUtils.Format(' clip-path="url(#d%d)"', [i]);
end;

function TSurfaceSVG.Attributs(const Base: string): string;
begin
  Result := Base + Decoupage;
end;

{ chemin courant du Canvas2D (arcs déjà découpés en segments) ; les coordonnées du Canvas2D sont
  centrées sur les pixels : le centre du pixel 0 est en 0,5 dans le SVG }
function TSurfaceSVG.CheminSVG: string;
var
  P: ArrayOfTPointF;
  i: Integer;
  Debut: Boolean;
begin
  P := C.currentPath;
  Result := '';
  Debut := True;
  for i := 0 to High(P) do
    if isEmptyPointF(P[i]) then
      Debut := True
    else
    begin
      if Debut then Result := Result + 'M' else Result := Result + 'L';
      Result := Result + Nb(P[i].X + 0.5) + ' ' + Nb(P[i].Y + 0.5) + ' ';
      Debut := False;
    end;
  Result := Trim(Result);
end;

{ motif de hachures du GDI (8 x 8 pixels, aligné sur l'origine de l'image) }
function TSurfaceSVG.Motif(const Desc: TLogBrush): string;
const
  Lignes: array[0..5, 0..7] of Byte = (
    ($00, $00, $00, $FF, $00, $00, $00, $00),
    ($08, $08, $08, $08, $08, $08, $08, $08),
    ($80, $40, $20, $10, $08, $04, $02, $01),
    ($01, $02, $04, $08, $10, $20, $40, $80),
    ($08, $08, $08, $FF, $08, $08, $08, $08),
    ($81, $42, $24, $18, $18, $24, $42, $81));
var
  Numero, X, Y, i: Integer;
  Cle, Contenu: string;
begin
  Numero := EnsureRange(Desc.lbHatch, HS_HORIZONTAL, HS_DIAGCROSS) - HS_HORIZONTAL;
  Cle := SysUtils.Format('%d,%x,%d,%x', [Numero, Desc.lbColor, FEtat.ModeFond, FEtat.CouleurFond]);
  i := FMotifs.IndexOf(Cle);
  if i < 0 then
  begin
    i := FMotifs.Add(Cle);
    Contenu := '';
    if FEtat.ModeFond = OPAQUE then
      Contenu := '<rect width="8" height="8" fill="' + CouleurSVG(FEtat.CouleurFond) + '"/>';
    for Y := 0 to 7 do
      for X := 0 to 7 do
        if Lignes[Numero, Y] and ($80 shr X) <> 0 then
          Contenu := Contenu + SysUtils.Format('<rect x="%d" y="%d" width="1" height="1"/>', [X, Y]);
    FDefs.Add(SysUtils.Format('<pattern id="h%d" width="8" height="8" patternUnits="userSpaceOnUse">' +
      '<g fill="%s">%s</g></pattern>', [i, CouleurSVG(Desc.lbColor), Contenu]));
  end;
  Result := SysUtils.Format('url(#h%d)', [i]);
end;

{ ---------- tracé et remplissage du chemin courant ---------- }

procedure TSurfaceSVG.Trace;
var
  Epaisseur: Double;
  Style: Integer;
  Pointilles, Chemin, Bouts: string;
begin
  inherited Trace;
  if not AvecCrayon then Exit;
  Chemin := CheminSVG;
  if Chemin = '' then Exit;
  Epaisseur := Max(1, FEtat.DCrayon.lopnWidth.X * EchelleX);
  Style := FEtat.DCrayon.lopnStyle and PS_STYLE_MASK;
  Pointilles := '';
  if Epaisseur <= 1 then
    case Style of
      PS_DASH: Pointilles := '18 6';
      PS_DOT: Pointilles := '3 3';
      PS_DASHDOT: Pointilles := '9 6 3 6';
      PS_DASHDOTDOT: Pointilles := '9 3 3 3 3 3';
    end;
  if Epaisseur > 1 then Bouts := ' stroke-linecap="round" stroke-linejoin="round"'
  else Bouts := ' stroke-linecap="butt" stroke-linejoin="miter"';
  if (Pointilles <> '') and (FEtat.ModeFond = OPAQUE) then
    FCorps.Add('<path d="' + Chemin + '" fill="none" stroke="' + CouleurSVG(FEtat.CouleurFond) +
      '" stroke-width="' + Nb(Epaisseur) + '"' + Attributs(Bouts) + '/>');
  if Pointilles <> '' then Pointilles := ' stroke-dasharray="' + Pointilles + '"';
  FCorps.Add('<path d="' + Chemin + '" fill="none" stroke="' + CouleurSVG(FEtat.DCrayon.lopnColor) +
    '" stroke-width="' + Nb(Epaisseur) + '"' + Attributs(Bouts + Pointilles) + '/>');
end;

procedure TSurfaceSVG.Remplit(const Desc: TLogBrush);
var
  Chemin, Remplissage: string;
begin
  inherited Remplit(Desc);
  case Desc.lbStyle of
    BS_SOLID: Remplissage := CouleurSVG(Desc.lbColor);
    BS_HATCHED: Remplissage := Motif(Desc);
  else
    Exit;
  end;
  Chemin := CheminSVG;
  if Chemin = '' then Exit;
  FCorps.Add('<path d="' + Chemin + '" fill="' + Remplissage + '" fill-rule="evenodd" stroke="none"' +
    Attributs('') + '/>');
end;

function TSurfaceSVG.SetPixel(X, Y: Integer; Color: TColorRef): TColorRef;
begin
  Result := inherited SetPixel(X, Y, Color);
  FCorps.Add(SysUtils.Format('<rect x="%d" y="%d" width="1" height="1" fill="%s"%s/>',
    [Round(DX(X)), Round(DY(Y)), CouleurSVG(Color), Decoupage]));
end;

{ ---------- texte ---------- }

function TSurfaceSVG.TextOut(X, Y: Integer; Str: PChar; Count: Integer): Boolean;
var
  S, Police, Style, Rotation: string;
  T: TSize;
  M: TFontPixelMetric;
  PX, PY: Integer;
  Taille: Double;
begin
  Result := inherited TextOut(X, Y, Str, Count);
  if (Str = nil) or (Count <= 0) then Exit;
  SetString(S, Str, Count);
  AppliquePolice;{déjà fait par TSurfaceBGRA.TextOut, sans effet de bord}
  PX := Round(DX(X)); PY := Round(DY(Y));
  T := FBitmap.TextSize(S);
  M := FBitmap.FontPixelMetric;
  { taille SVG = hauteur des caractères (em) ; une hauteur GDI positive est celle de la cellule }
  with FEtat.DPolice do
    if FBitmap.FontHeight > 0 then Taille := FBitmap.FontHeight{hauteur em}
    else if M.Lineheight > 0 then Taille := M.Lineheight / 1.17
    else Taille := 16;
  Police := StrPas(FEtat.DPolice.lfFaceName);
  if SameText(Police, 'Courier New') then Police := 'Courier New, FreeMono, monospace';
  if Police = '' then Police := 'sans-serif'
  else if Pos('monospace', Police) = 0 then Police := EchappeXML(Police) + ', sans-serif';
  Style := '';
  if FEtat.DPolice.lfWeight >= FW_SEMIBOLD then Style := Style + ' font-weight="bold"';
  if FEtat.DPolice.lfItalic <> 0 then Style := Style + ' font-style="italic"';
  if FEtat.DPolice.lfUnderline <> 0 then Style := Style + ' text-decoration="underline"';
  Rotation := '';
  if FEtat.DPolice.lfEscapement <> 0 then
    Rotation := ' transform="rotate(' + Nb(-FEtat.DPolice.lfEscapement / 10) + ' ' +
      IntToStr(PX) + ' ' + IntToStr(PY) + ')"';
  if FEtat.ModeFond = OPAQUE then
    FCorps.Add(SysUtils.Format('<rect x="%d" y="%d" width="%d" height="%d" fill="%s"%s%s/>',
      [PX, PY, T.cx, T.cy, CouleurSVG(FEtat.CouleurFond), Rotation, Decoupage]));
  { le GDI place le texte par son coin supérieur gauche, le SVG par sa ligne de base }
  FCorps.Add('<text x="' + IntToStr(PX) + '" y="' + IntToStr(PY + M.Baseline) +
    '" font-family="' + Police + '" font-size="' + Nb(Taille) + '" fill="' +
    CouleurSVG(FEtat.CouleurTexte) + '"' + Style + Rotation + Decoupage +
    ' xml:space="preserve">' + EchappeXML(S) + '</text>');
end;

{ ---------- images (fond de figure, copies de pixels) ---------- }

procedure TSurfaceSVG.Image(X, Y: Double; Source: TBGRABitmap);
var
  Flux: TStringStream;
begin
  Flux := TStringStream.Create('');
  try
    Source.SaveToStreamAsPng(Flux);
    FCorps.Add('<image x="' + Nb(X) + '" y="' + Nb(Y) + '" width="' + IntToStr(Source.Width) +
      '" height="' + IntToStr(Source.Height) + '"' + Decoupage +
      ' href="data:image/png;base64,' + EncodeStringBase64(Flux.DataString) + '"/>');
  finally
    Flux.Free;
  end;
end;

function TSurfaceSVG.CopieDepuisDC(X, Y, Largeur, Hauteur: Integer; Source: HDC;
  XSrc, YSrc: Integer; Rop: DWORD): Boolean;
var
  Partie: TBGRABitmap;
begin
  Result := inherited CopieDepuisDC(X, Y, Largeur, Hauteur, Source, XSrc, YSrc, Rop);
  if not Result then Exit;
  Partie := FBitmap.GetPart(Rect(Round(DX(X)), Round(DY(Y)), Round(DX(X)) + Largeur,
    Round(DY(Y)) + Hauteur));
  try
    Image(Round(DX(X)), Round(DY(Y)), Partie);
  finally
    Partie.Free;
  end;
end;

function TSurfaceSVG.CopieDepuisSurface(X, Y, Largeur, Hauteur: Integer;
  Source: TSurfaceDessin; XSrc, YSrc: Integer; Rop: DWORD): Boolean;
var
  Partie: TBGRABitmap;
begin
  Result := inherited CopieDepuisSurface(X, Y, Largeur, Hauteur, Source, XSrc, YSrc, Rop);
  if not Result then Exit;
  Partie := FBitmap.GetPart(Rect(Round(DX(X)), Round(DY(Y)), Round(DX(X)) + Largeur,
    Round(DY(Y)) + Hauteur));
  try
    Image(Round(DX(X)), Round(DY(Y)), Partie);
  finally
    Partie.Free;
  end;
end;

{ ---------- document ---------- }

function TSurfaceSVG.TexteSVG(LargeurMM: Double): string;
var
  L, H: Integer;
  Dimensions: string;
  Lignes: TStringList;
begin
  L := FBitmap.Width; H := FBitmap.Height;
  if LargeurMM > 0 then
    Dimensions := 'width="' + Nb(LargeurMM) + 'mm" height="' + Nb(LargeurMM * H / L) + 'mm"'
  else
    Dimensions := SysUtils.Format('width="%d" height="%d"', [L, H]);
  Lignes := TStringList.Create;
  try
    Lignes.Add('<?xml version="1.0" encoding="UTF-8"?>');
    Lignes.Add('<svg xmlns="http://www.w3.org/2000/svg" version="1.1" ' + Dimensions +
      SysUtils.Format(' viewBox="0 0 %d %d">', [L, H]));
    Lignes.Add('<title>Geoplan-Geospace</title>');
    if FDefs.Count > 0 then
    begin
      Lignes.Add('<defs>');
      Lignes.AddStrings(FDefs);
      Lignes.Add('</defs>');
    end;
    Lignes.Add(SysUtils.Format('<rect width="%d" height="%d" fill="#ffffff"/>', [L, H]));
    Lignes.AddStrings(FCorps);
    Lignes.Add('</svg>');
    Result := Lignes.Text;
  finally
    Lignes.Free;
  end;
end;

function TSurfaceSVG.EnregistreSVG(const NomFichier: string; LargeurMM: Double): Boolean;
var
  Flux: TStringStream;
begin
  Flux := TStringStream.Create(TexteSVG(LargeurMM));
  try
    try
      Flux.SaveToFile(NomFichier);
      Result := True;
    except
      Result := False;
    end;
  finally
    Flux.Free;
  end;
end;

procedure TSurfaceSVG.CopieDansPressePapiers(LargeurMM: Double);
var
  FluxSVG, FluxPNG: TMemoryStream;
  Texte: string;
begin
  Texte := TexteSVG(LargeurMM);
  FluxSVG := TMemoryStream.Create;
  FluxPNG := TMemoryStream.Create;
  try
    if Texte <> '' then FluxSVG.WriteBuffer(Texte[1], Length(Texte));
    FluxSVG.Position := 0;
    FBitmap.SaveToStreamAsPng(FluxPNG);
    FluxPNG.Position := 0;
    Clipboard.Open;
    try
      Clipboard.Clear;
      Clipboard.AddFormat(RegisterClipboardFormat('image/svg+xml'), FluxSVG);
      Clipboard.AddFormat(RegisterClipboardFormat('image/png'), FluxPNG);
    finally
      Clipboard.Close;
    end;
  finally
    FluxPNG.Free;
    FluxSVG.Free;
  end;
end;

initialization
  Format := DefaultFormatSettings;
  Format.DecimalSeparator := '.';
end.
