{ EcritureEMF : écriture d'un métafichier Windows amélioré (EMF) enregistrement par
  enregistrement, sans passer par le GDI (portage).

  Sert à la « copie vectorisée » : LibreOffice, sous Linux comme sous Windows, et les
  traitements de texte Windows collent un EMF comme un dessin vectoriel, alors qu'ils ne
  savent pas tous coller un SVG. TSurfaceSVG produit l'EMF en même temps que le SVG.

  Unités logiques = 1/Finesse de pixel de l'image (repère MM_ANISOTROPIC) : les coordonnées des
  enregistrements étant entières, cela garde la précision du tracé lissé. La taille physique
  est donnée à l'en-tête (Document). Spécification : [MS-EMF], Microsoft. }
unit EcritureEMF;

{$mode delphi}{$H+}

interface

uses
  Classes, SysUtils, Types, Math, LCLType;

const
  Finesse = 16;

type
  TPointsEMF = array of TPoint;{en unités logiques}

  TEcritEMF = class
  private
    FFlux: TMemoryStream;
    FNombre: Integer;
    FLargeur, FHauteur: Integer;{en pixels}
    FDecoupe: Boolean;
    FCleDecoupe: TRect;
    procedure Entier(V: LongInt);
    procedure Mot(V: Word);
    procedure Debut(Genre, Taille: LongWord);
    procedure Simple(Genre: LongWord; const Valeurs: array of LongInt);
    procedure Rect(const R: TRect);
    procedure Encadrement(const Polys: array of TPointsEMF);
    procedure Polygones(Genre: LongWord; const Polys: array of TPointsEMF);
    procedure Crayon(Couleur: TColorRef; Epaisseur: Double; Style: LongWord);
    procedure Pinceau(Style: LongWord; Couleur: TColorRef; Hachure: LongInt);
    procedure Libere(Objet: LongWord);
  public
    constructor Create(Largeur, Hauteur: Integer);
    destructor Destroy; override;
    { découpage rectangulaire (en pixels) à appliquer aux tracés suivants }
    procedure Decoupage(Avec: Boolean; const R: TRect);
    { tracé de lignes brisées ; Pointilles : PS_SOLID, PS_DASH, PS_DOT, PS_DASHDOT, PS_DASHDOTDOT }
    procedure Lignes(const Polys: array of TPointsEMF; Couleur: TColorRef; Epaisseur: Double;
      Pointilles: Integer; Arrondi: Boolean);
    { remplissage pair-impair ; Hachure < 0 : plein, sinon HS_xxx (fond opaque si FondOpaque) }
    procedure Surface(const Polys: array of TPointsEMF; Couleur: TColorRef; Hachure: Integer;
      FondOpaque: Boolean; CouleurFond: TColorRef);
    procedure Rectangle(X, Y, L, H: Double; Couleur: TColorRef);
    { texte UTF-8 posé par sa ligne de base en X, Y (pixels) ; Avances : avance de chaque
      caractère UTF-16, en pixels }
    procedure Texte(X, Y: Double; const S: string; const Avances: array of Double;
      const Police: TLogFont; TailleEm: Double; Couleur: TColorRef);
    { image en BGRA (lignes de haut en bas), posée en X, Y (pixels) }
    procedure Image(X, Y, L, H: Integer; Pixels: PByte);
    { document complet ; LargeurMM <= 0 : 96 points par pouce }
    procedure Document(Dest: TStream; LargeurMM: Double);
  end;

{ coordonnée en pixels -> unités logiques }
function UL(V: Double): LongInt;

implementation

const
  EMR_HEADER = 1;
  EMR_POLYPOLYLINE = 7;
  EMR_POLYPOLYGON = 8;
  EMR_SETWINDOWEXTEX = 9;
  EMR_SETWINDOWORGEX = 10;
  EMR_SETVIEWPORTEXTEX = 11;
  EMR_SETVIEWPORTORGEX = 12;
  EMR_SETMAPMODE = 17;
  EMR_EOF = 14;
  EMR_SETBKMODE = 18;
  EMR_SETPOLYFILLMODE = 19;
  EMR_SETTEXTALIGN = 22;
  EMR_SETTEXTCOLOR = 24;
  EMR_SETBKCOLOR = 25;
  EMR_INTERSECTCLIPRECT = 30;
  EMR_SAVEDC = 33;
  EMR_RESTOREDC = 34;
  EMR_SELECTOBJECT = 37;
  EMR_CREATEBRUSHINDIRECT = 39;
  EMR_DELETEOBJECT = 40;
  EMR_STRETCHDIBITS = 81;
  EMR_EXTCREATEFONTINDIRECTW = 82;
  EMR_EXTTEXTOUTW = 84;
  EMR_EXTCREATEPEN = 95;

  ObjetCrayon = 1;
  ObjetPinceau = 2;
  ObjetPolice = 3;
  Stock = $80000000;
  StockPinceauVide = Stock or 5;{NULL_BRUSH}
  StockCrayonVide = Stock or 8;{NULL_PEN}

  PS_GEOMETRIC_ = $00010000;
  PS_ENDCAP_ROUND_ = $00000000;
  PS_ENDCAP_FLAT_ = $00000200;
  PS_JOIN_ROUND_ = $00000000;
  PS_JOIN_MITER_ = $00002000;

function UL(V: Double): LongInt;
begin
  Result := Round(V * Finesse);
end;

constructor TEcritEMF.Create(Largeur, Hauteur: Integer);
begin
  inherited Create;
  FFlux := TMemoryStream.Create;
  FLargeur := Max(Largeur, 1);
  FHauteur := Max(Hauteur, 1);
end;

destructor TEcritEMF.Destroy;
begin
  FFlux.Free;
  inherited Destroy;
end;

procedure TEcritEMF.Entier(V: LongInt);
begin
  V := NtoLE(V);
  FFlux.WriteBuffer(V, 4);
end;

procedure TEcritEMF.Mot(V: Word);
begin
  V := NtoLE(V);
  FFlux.WriteBuffer(V, 2);
end;

procedure TEcritEMF.Debut(Genre, Taille: LongWord);
begin
  Entier(LongInt(Genre));
  Entier(LongInt(Taille));
  Inc(FNombre);
end;

procedure TEcritEMF.Simple(Genre: LongWord; const Valeurs: array of LongInt);
var
  i: Integer;
begin
  Debut(Genre, 8 + 4 * Length(Valeurs));
  for i := 0 to High(Valeurs) do Entier(Valeurs[i]);
end;

procedure TEcritEMF.Rect(const R: TRect);
begin
  Entier(R.Left); Entier(R.Top); Entier(R.Right); Entier(R.Bottom);
end;

procedure TEcritEMF.Encadrement(const Polys: array of TPointsEMF);
var
  R: TRect;
  i, j: Integer;
begin
  R := Types.Rect(MaxInt, MaxInt, -MaxInt, -MaxInt);
  for i := 0 to High(Polys) do
    for j := 0 to High(Polys[i]) do
      with Polys[i][j] do
      begin
        R.Left := Min(R.Left, X); R.Top := Min(R.Top, Y);
        R.Right := Max(R.Right, X); R.Bottom := Max(R.Bottom, Y);
      end;
  if R.Left > R.Right then R := Types.Rect(0, 0, 0, 0);
  Rect(R);
end;

{ EMR_POLYPOLYLINE ou EMR_POLYPOLYGON (points sur 32 bits) }
procedure TEcritEMF.Polygones(Genre: LongWord; const Polys: array of TPointsEMF);
var
  i, j, NbPolys, NbPoints: Integer;
begin
  NbPolys := 0; NbPoints := 0;
  for i := 0 to High(Polys) do
    if Length(Polys[i]) > 0 then
    begin
      Inc(NbPolys);
      Inc(NbPoints, Length(Polys[i]));
    end;
  if NbPolys = 0 then Exit;
  Debut(Genre, 8 + 16 + 8 + 4 * NbPolys + 8 * NbPoints);
  Encadrement(Polys);
  Entier(NbPolys);
  Entier(NbPoints);
  for i := 0 to High(Polys) do
    if Length(Polys[i]) > 0 then Entier(Length(Polys[i]));
  for i := 0 to High(Polys) do
    for j := 0 to High(Polys[i]) do
    begin
      Entier(Polys[i][j].X);
      Entier(Polys[i][j].Y);
    end;
end;

procedure TEcritEMF.Crayon(Couleur: TColorRef; Epaisseur: Double; Style: LongWord);
begin
  { EMR_EXTCREATEPEN : ihPen, offBmi, cbBmi, offBits, cbBits, puis LOGPEN étendu sans motif }
  Debut(EMR_EXTCREATEPEN, 8 + 20 + 24);
  Entier(ObjetCrayon);
  Entier(0); Entier(0); Entier(0); Entier(0);
  Entier(LongInt(Style));
  Entier(Max(UL(Epaisseur), 1));
  Entier(BS_SOLID);
  Entier(LongInt(Couleur and $FFFFFF));
  Entier(0);{hachure}
  Entier(0);{nombre de tirets personnalisés}
  Simple(EMR_SELECTOBJECT, [ObjetCrayon]);
end;

procedure TEcritEMF.Pinceau(Style: LongWord; Couleur: TColorRef; Hachure: LongInt);
begin
  Simple(EMR_CREATEBRUSHINDIRECT, [ObjetPinceau, LongInt(Style), LongInt(Couleur and $FFFFFF), Hachure]);
  Simple(EMR_SELECTOBJECT, [ObjetPinceau]);
end;

{ désélection (objet de réserve) puis destruction }
procedure TEcritEMF.Libere(Objet: LongWord);
begin
  case Objet of
    ObjetCrayon: Simple(EMR_SELECTOBJECT, [LongInt(StockCrayonVide)]);
    ObjetPinceau: Simple(EMR_SELECTOBJECT, [LongInt(StockPinceauVide)]);
    ObjetPolice: Simple(EMR_SELECTOBJECT, [LongInt(Stock or 13)]);{SYSTEM_FONT}
  end;
  Simple(EMR_DELETEOBJECT, [LongInt(Objet)]);
end;

{ ---------- découpage ---------- }

procedure TEcritEMF.Decoupage(Avec: Boolean; const R: TRect);
begin
  if (Avec = FDecoupe) and (not Avec or EqualRect(R, FCleDecoupe)) then Exit;
  if FDecoupe then Simple(EMR_RESTOREDC, [-1]);
  FDecoupe := Avec;
  FCleDecoupe := R;
  if Avec then
  begin
    Simple(EMR_SAVEDC, []);
    Simple(EMR_INTERSECTCLIPRECT, [UL(R.Left), UL(R.Top), UL(R.Right), UL(R.Bottom)]);
  end;
end;

{ ---------- dessin ---------- }

procedure TEcritEMF.Lignes(const Polys: array of TPointsEMF; Couleur: TColorRef;
  Epaisseur: Double; Pointilles: Integer; Arrondi: Boolean);
var
  Style: LongWord;
begin
  Style := PS_GEOMETRIC_ or LongWord(Pointilles);
  if Arrondi then Style := Style or PS_ENDCAP_ROUND_ or PS_JOIN_ROUND_
  else Style := Style or PS_ENDCAP_FLAT_ or PS_JOIN_MITER_;
  Crayon(Couleur, Epaisseur, Style);
  Polygones(EMR_POLYPOLYLINE, Polys);
  Libere(ObjetCrayon);
end;

{ Segments d'une famille de droites parallèles A*x + B*y = Decalage + k*Pas (unités logiques)
  intérieurs aux polygones (règle pair-impair). }
function SegmentsHachure(const Polys: array of TPointsEMF; A, B: Integer;
  Decalage, Pas: Double): TArray<TPointsEMF>;
var
  i, j, k, kMin, kMax, n: Integer;
  V, Mini, Maxi, C, Va, Vb, T, Px, Py: Double;
  Abs_: array of Double;
  P, Q: TPoint;
  Tmp: Double;
begin
  Result := nil;
  Mini := MaxDouble; Maxi := -MaxDouble;
  for i := 0 to High(Polys) do
    for j := 0 to High(Polys[i]) do
    begin
      V := A * Polys[i][j].X + B * Polys[i][j].Y;
      Mini := Min(Mini, V); Maxi := Max(Maxi, V);
    end;
  if Mini > Maxi then Exit;
  kMin := Ceil((Mini - Decalage) / Pas);
  kMax := Floor((Maxi - Decalage) / Pas);
  for k := kMin to kMax do
  begin
    C := Decalage + k * Pas;
    Abs_ := nil;
    for i := 0 to High(Polys) do
    begin
      n := Length(Polys[i]);
      for j := 0 to n - 1 do
      begin
        P := Polys[i][j];
        Q := Polys[i][(j + 1) mod n];
        Va := A * P.X + B * P.Y;
        Vb := A * Q.X + B * Q.Y;
        if (Va < C) <> (Vb < C) then
        begin
          T := (C - Va) / (Vb - Va);
          Px := P.X + T * (Q.X - P.X);
          Py := P.Y + T * (Q.Y - P.Y);
          SetLength(Abs_, Length(Abs_) + 1);
          Abs_[High(Abs_)] := -B * Px + A * Py;{abscisse le long de la droite}
        end;
      end;
    end;
    { tri par insertion (peu de points) puis segments entre points de rangs pair et impair }
    for i := 1 to High(Abs_) do
    begin
      Tmp := Abs_[i]; j := i - 1;
      while (j >= 0) and (Abs_[j] > Tmp) do begin Abs_[j + 1] := Abs_[j]; Dec(j); end;
      Abs_[j + 1] := Tmp;
    end;
    i := 0;
    while i + 1 <= High(Abs_) do
    begin
      { point de la droite d'abscisse s : (A*C - B*s, B*C + A*s) / (A² + B²) }
      SetLength(Result, Length(Result) + 1);
      SetLength(Result[High(Result)], 2);
      Result[High(Result)][0] := Point(Round((A * C - B * Abs_[i]) / (A * A + B * B)),
        Round((B * C + A * Abs_[i]) / (A * A + B * B)));
      Result[High(Result)][1] := Point(Round((A * C - B * Abs_[i + 1]) / (A * A + B * B)),
        Round((B * C + A * Abs_[i + 1]) / (A * A + B * B)));
      Inc(i, 2);
    end;
  end;
end;

procedure TEcritEMF.Surface(const Polys: array of TPointsEMF; Couleur: TColorRef;
  Hachure: Integer; FondOpaque: Boolean; CouleurFond: TColorRef);
{ Les hachures sont tracées en segments, et non par un pinceau hachuré (BS_HATCHED), que le
  lecteur d'EMF de LibreOffice remplace par une couleur pleine. Même dessin que le motif 8 x 8
  du GDI, aligné sur l'origine de l'image (coordonnées des centres des pixels). }
  procedure Famille(A, B: Integer; Decalage: Double);
  begin
    Lignes(SegmentsHachure(Polys, A, B, Decalage * Finesse, 8 * Finesse), Couleur, 1, PS_SOLID, False);
  end;
begin
  if Hachure >= 0 then
  begin
    if FondOpaque then Surface(Polys, CouleurFond, -1, False, 0);
    case Hachure of
      HS_HORIZONTAL: Famille(0, 1, 3.5);
      HS_VERTICAL: Famille(1, 0, 4.5);
      HS_FDIAGONAL: Famille(1, -1, 0);
      HS_BDIAGONAL: Famille(1, 1, 0);
      HS_CROSS: begin Famille(0, 1, 3.5); Famille(1, 0, 4.5); end;
      HS_DIAGCROSS: begin Famille(1, -1, 0); Famille(1, 1, 0); end;
    end;
    Exit;
  end;
  Simple(EMR_SELECTOBJECT, [LongInt(StockCrayonVide)]);
  Simple(EMR_SETPOLYFILLMODE, [ALTERNATE]);
  Pinceau(BS_SOLID, Couleur, 0);
  Polygones(EMR_POLYPOLYGON, Polys);
  Libere(ObjetPinceau);
end;

procedure TEcritEMF.Rectangle(X, Y, L, H: Double; Couleur: TColorRef);
var
  P: array[0..0] of TPointsEMF;
begin
  SetLength(P[0], 4);
  P[0][0] := Point(UL(X), UL(Y));
  P[0][1] := Point(UL(X + L), UL(Y));
  P[0][2] := Point(UL(X + L), UL(Y + H));
  P[0][3] := Point(UL(X), UL(Y + H));
  Surface(P, Couleur, -1, False, 0);
end;

procedure TEcritEMF.Texte(X, Y: Double; const S: string; const Avances: array of Double;
  const Police: TLogFont; TailleEm: Double; Couleur: TColorRef);
var
  U, Nom: UnicodeString;
  i, N, Taille, OffDx: Integer;
  Cumul, Precedent: Double;
begin
  U := UTF8Decode(S);
  N := Length(U);
  if N = 0 then Exit;
  { police : EMR_EXTCREATEFONTINDIRECTW avec un LOGFONTW seul (92 octets) }
  Debut(EMR_EXTCREATEFONTINDIRECTW, 8 + 4 + 92);
  Entier(ObjetPolice);
  Entier(-Max(UL(TailleEm), 1));{hauteur négative : hauteur des caractères}
  Entier(0);
  Entier(Police.lfEscapement);
  Entier(Police.lfEscapement);
  Entier(Police.lfWeight);
  FFlux.WriteByte(Police.lfItalic);
  FFlux.WriteByte(Police.lfUnderline);
  FFlux.WriteByte(Police.lfStrikeOut);
  FFlux.WriteByte(DEFAULT_CHARSET);
  FFlux.WriteByte(0);{OUT_DEFAULT_PRECIS}
  FFlux.WriteByte(0);{CLIP_DEFAULT_PRECIS}
  FFlux.WriteByte(ANTIALIASED_QUALITY);
  FFlux.WriteByte(Police.lfPitchAndFamily);
  Nom := UTF8Decode(StrPas(Police.lfFaceName));
  if Nom = '' then Nom := 'Arial';
  for i := 1 to 32 do
    if i <= Min(Length(Nom), 31) then Mot(Ord(Nom[i])) else Mot(0);
  Simple(EMR_SELECTOBJECT, [ObjetPolice]);
  Simple(EMR_SETBKMODE, [TRANSPARENT]);
  Simple(EMR_SETTEXTCOLOR, [LongInt(Couleur and $FFFFFF)]);
  Simple(EMR_SETTEXTALIGN, [TA_BASELINE or TA_LEFT]);
  { EMR_EXTTEXTOUTW : en-tête, EMRTEXT, chaîne UTF-16 (alignée sur 4 octets), avances }
  OffDx := 76 + ((2 * N + 3) div 4) * 4;
  Taille := OffDx + 4 * N;
  Debut(EMR_EXTTEXTOUTW, Taille);
  Rect(Types.Rect(0, 0, -1, -1));{encadrement non calculé}
  Entier(1);{GM_COMPATIBLE}
  Entier(0); Entier(0);{échelles (réels, inutilisées)}
  Entier(UL(X)); Entier(UL(Y));
  Entier(N);
  Entier(76);
  Entier(0);{options}
  Rect(Types.Rect(0, 0, -1, -1));
  Entier(OffDx);
  for i := 1 to N do Mot(Ord(U[i]));
  if Odd(N) then Mot(0);
  { avances entières sans dérive : différences des positions cumulées arrondies }
  Cumul := 0; Precedent := 0;
  for i := 0 to N - 1 do
  begin
    if i <= High(Avances) then Cumul := Cumul + Avances[i];
    Entier(UL(Cumul) - Round(Precedent));
    Precedent := UL(Cumul);
  end;
  Libere(ObjetPolice);
end;

procedure TEcritEMF.Image(X, Y, L, H: Integer; Pixels: PByte);
var
  Ligne, TailleBits, Lig, Col: Integer;
  P: PByte;
  Rangee: array of Byte;
begin
  if (L <= 0) or (H <= 0) or (Pixels = nil) then Exit;
  Ligne := ((L * 3) + 3) and not 3;
  TailleBits := Ligne * H;
  Debut(EMR_STRETCHDIBITS, 80 + 40 + TailleBits);
  Rect(Types.Rect(UL(X), UL(Y), UL(X + L) - 1, UL(Y + H) - 1));
  Entier(UL(X)); Entier(UL(Y));{destination}
  Entier(0); Entier(0); Entier(L); Entier(H);{source}
  Entier(80); Entier(40);{BITMAPINFOHEADER}
  Entier(120); Entier(TailleBits);
  Entier(0);{DIB_RGB_COLORS}
  Entier(LongInt($00CC0020));{SRCCOPY}
  Entier(UL(L)); Entier(UL(H));
  { BITMAPINFOHEADER : 24 bits, lignes de bas en haut }
  Entier(40); Entier(L); Entier(H); Mot(1); Mot(24); Entier(0); Entier(TailleBits);
  Entier(3780); Entier(3780); Entier(0); Entier(0);
  SetLength(Rangee, Ligne);
  for Lig := H - 1 downto 0 do
  begin
    FillChar(Rangee[0], Ligne, 0);
    P := Pixels + Lig * L * 4;
    for Col := 0 to L - 1 do
    begin
      { BGRA (alpha ignoré : le fond de la figure est opaque) }
      Rangee[Col * 3] := P[0];
      Rangee[Col * 3 + 1] := P[1];
      Rangee[Col * 3 + 2] := P[2];
      Inc(P, 4);
    end;
    FFlux.WriteBuffer(Rangee[0], Ligne);
  end;
end;

{ ---------- document ---------- }

procedure TEcritEMF.Document(Dest: TStream; LargeurMM: Double);
var
  En: TEcritEMF;
  HauteurMM: Double;
  Total, LargeurPx, HauteurPx: Integer;
begin
  if LargeurMM <= 0 then LargeurMM := FLargeur * 25.4 / 96;
  HauteurMM := LargeurMM * FHauteur / FLargeur;
  { périphérique de référence : un écran à 96 points par pouce, sur lequel l'image a la
    taille voulue ; les unités logiques y sont ramenées par le repère MM_ANISOTROPIC (c'est
    ainsi que LibreOffice écrit ses EMF, et la taille qu'il lit au collage) }
  LargeurPx := Max(Round(LargeurMM * 96 / 25.4), 1);
  HauteurPx := Max(Round(HauteurMM * 96 / 25.4), 1);
  if FDecoupe then Decoupage(False, Types.Rect(0, 0, 0, 0));
  Total := 108 + 12 + 4 * 16 + FFlux.Size + 20;
  En := TEcritEMF.Create(FLargeur, FHauteur);
  try
    with En do
    begin
      Debut(EMR_HEADER, 108);
      Rect(Types.Rect(0, 0, LargeurPx - 1, HauteurPx - 1));{encadrement (unités du périphérique)}
      Rect(Types.Rect(0, 0, Round(LargeurMM * 100), Round(HauteurMM * 100)));{cadre (1/100 mm)}
      Entier($464D4520);{« EMF »}
      Entier($00010000);
      Entier(Total);
      Entier(Self.FNombre + 2 + 5);
      Mot(4);{objets : 0 réservé, crayon, pinceau, police}
      Mot(0);
      Entier(0); Entier(0);{description}
      Entier(0);{palette}
      Entier(LargeurPx); Entier(HauteurPx);
      Entier(Max(Round(LargeurMM), 1)); Entier(Max(Round(HauteurMM), 1));
      Entier(0); Entier(0); Entier(0);{format de pixel, OpenGL}
      Entier(Round(LargeurMM * 1000)); Entier(Round(HauteurMM * 1000));{micromètres}
      Simple(EMR_SETMAPMODE, [MM_ANISOTROPIC]);
      Simple(EMR_SETWINDOWEXTEX, [UL(FLargeur), UL(FHauteur)]);
      Simple(EMR_SETWINDOWORGEX, [0, 0]);
      Simple(EMR_SETVIEWPORTEXTEX, [LargeurPx, HauteurPx]);
      Simple(EMR_SETVIEWPORTORGEX, [0, 0]);
    end;
    En.FFlux.Position := 0;
    Dest.CopyFrom(En.FFlux, En.FFlux.Size);
  finally
    En.Free;
  end;
  FFlux.Position := 0;
  Dest.CopyFrom(FFlux, FFlux.Size);
  { EMR_EOF : nPalEntries, offPalEntries, nSizeLast }
  En := TEcritEMF.Create(1, 1);
  try
    En.Debut(EMR_EOF, 20);
    En.Entier(0); En.Entier(16); En.Entier(20);
    En.FFlux.Position := 0;
    Dest.CopyFrom(En.FFlux, En.FFlux.Size);
  finally
    En.Free;
  end;
end;

end.
