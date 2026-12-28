{ TikzCommun : ce que partagent les exports TikZ du plan (ExportTikz) et de l'espace
  (ExportTikzEspace) : écriture des nombres et des lignes, couleurs, noms des points, marques et
  noms, affichages, simplification des courbes. }
unit TikzCommun;

{$mode delphi}{$H+}

interface

uses Classes, SysUtils;

const
  LargeurMaxCm = 15;{largeur du dessin dans la page}
  CmParPixel = 2.54 / 96;
  LargeurLigne = 100;

type
  TOptionsTikz = record
    LargeurCm: Double;{largeur du dessin ; 0 : celle de l'écran, limitée à 15 cm}
    Commentaires: Boolean;
  end;

  TPointReel = record X, Y: Double; end;
  TPointsReels = array of TPointReel;
  TGarde = array of Boolean;

  { place du nom d'un point ; aucune : à l'opposé du centre de la figure }
  TPlaceNom = record
    Dessus, Dessous, Gauche, Droite: Boolean;
    MoitieBasse, MoitieDroite: Boolean;{moitié du dessin où est le point}
  end;

  TTexteAffichage = record
    X, Y: Integer;{coin haut-gauche à l'écran}
    Largeur: Integer;
    Texte: string;
    Couleur: Integer;
  end;
  TTextesAffichages = array of TTexteAffichage;

  TTikz = class
  protected
    Choix: TOptionsTikz;
    Points, Corps, Couleurs: TStringList;
    NomsPoints: array[0..255] of string;
    Format_: TFormatSettings;
    CouleurFond: Integer;
    Grossi: Boolean;{figure affichée en grand (« à voir de loin »)}
    function Nombre(V: Double; Dec: Integer): string;
    procedure Ligne(const S: string);
    procedure ListePoints(const Debut: string; const Bouts: array of string; const Fin: string);
    function Commentaire(S: string): string;
    function NomCouleur(C: Integer): string;
    function CouleurSaufNoir(C: Integer): string;
    function NomCoordonnee(num: Integer; const S: string): string;
    function StyleTrait(Couleur, Epaisseur: Integer; Tirets: Boolean): string;
    procedure MarqueEtNom(const Ref: string; Couleur, Marque: Integer; const Nom: string;
      Alias: Boolean; Place: TPlaceNom);
    procedure EcritAffichages(Textes: TTextesAffichages; const Coin: string; LargeurCm: Double;
      Sortie: TStringList);
    procedure SansCommentaires(Sortie: TStringList);
  public
    constructor Create(const Options: TOptionsTikz);
    destructor Destroy; override;
    procedure Ecrit(Sortie: TStringList); virtual; abstract;
  end;

procedure Option(var S: string; const O: string);
function Options(const S: string): string;
procedure Simplifie(const P: TPointsReels; Debut, Fin: Integer; Tolerance: Double; var Garde: TGarde);
function Recoupe(var A, B: TPointReel; X1, Y1, X2, Y2: Double): Boolean;

{ code produit par E, qui est ensuite libéré }
function CodeDe(E: TTikz): string;
function EnregistreCode(const Code, NomFichier: string): Boolean;

implementation

uses Math, GCconst, BaseType, TexteLatex;

constructor TTikz.Create(const Options: TOptionsTikz);
begin
  inherited Create;
  Choix := Options;
  Points := TStringList.Create;
  Corps := TStringList.Create;
  Couleurs := TStringList.Create;
  Format_ := DefaultFormatSettings;
  Format_.DecimalSeparator := '.';
end;

destructor TTikz.Destroy;
begin
  Points.Free;
  Corps.Free;
  Couleurs.Free;
  inherited Destroy;
end;

function TTikz.Nombre(V: Double; Dec: Integer): string;
begin
  Result := FloatToStrF(V, ffFixed, 18, Dec, Format_);
  if Pos('.', Result) > 0 then
  begin
    while Result[Length(Result)] = '0' do SetLength(Result, Length(Result) - 1);
    if Result[Length(Result)] = '.' then SetLength(Result, Length(Result) - 1);
  end;
  if Result = '-0' then Result := '0';
end;

procedure TTikz.Ligne(const S: string);
begin
  if S <> '' then Corps.Add('  ' + S);
end;

{ commande faite de nombreux morceaux, coupée en plusieurs lignes }
procedure TTikz.ListePoints(const Debut: string; const Bouts: array of string; const Fin: string);
var
  L: string;
  i: Integer;
begin
  L := Debut;
  for i := 0 to High(Bouts) do
  begin
    if Length(L) + Length(Bouts[i]) > LargeurLigne then
    begin
      Ligne(TrimRight(L));
      L := '  ';
    end;
    L := L + Bouts[i];
  end;
  Ligne(L + Fin);
end;

{ phrase de création d'un objet, en commentaire ; '' si on n'en veut pas }
function TTikz.Commentaire(S: string): string;
var
  Bout: string;
  i: Integer;
begin
  if not Choix.Commentaires then Exit('');
  { les noms sont écrits \A;s:A\ }
  Result := '';
  repeat
    i := Pos('\', S);
    if i = 0 then Break;
    Result := Result + Copy(S, 1, i - 1);
    Delete(S, 1, i);
    i := Pos('\', S);
    if i = 0 then i := Length(S) + 1;
    Bout := Copy(S, 1, i - 1);
    Delete(S, 1, i);
    i := Pos(';', Bout);
    if i > 0 then SetLength(Bout, i - 1);
    Result := Result + Bout;
  until False;
  Result := Result + S;
  for i := 1 to Length(Result) do if Result[i] in [#0..#31] then Result[i] := ' ';
  Result := '% ' + Trim(Result);
end;

{ nom TikZ du point num, dont le nom est S : TikZ n'accepte pas tous les caractères }
function TTikz.NomCoordonnee(num: Integer; const S: string): string;
var
  i: Integer;
  Change: Boolean;
begin
  Result := '';
  Change := False;
  for i := 1 to Length(S) do
    case S[i] of
      'a'..'z', 'A'..'Z', '0'..'9', '''': Result := Result + S[i];
      '"': Result := Result + '''''';
    else Change := True;
    end;
  for i := 1 to 255 do if NomsPoints[i] = Result then Change := True;
  if Change or (Result = '') then Result := 'P' + Result + '-' + IntToStr(num);
  NomsPoints[num] := Result;
end;

function TTikz.NomCouleur(C: Integer): string;
var
  R, G, B: Integer;
begin
  R := C and 255; G := (C shr 8) and 255; B := (C shr 16) and 255;
  case C of
    0, NoirFR: Result := 'black';
    BlancCR: Result := 'white';
    GrisCR: Result := 'lightgray';
    GrisFR: Result := 'gray';
    RoseCR: Result := 'rose';
    RoseFR: Result := 'violet';
    RougeCR: Result := 'red';
    RougeFR: Result := 'red!50!black';
    CielCR: Result := 'ciel';
    CielFR: Result := 'teal';
    BleuCR: Result := 'blue';
    BleuFR: Result := 'blue!50!black';
    JauneCR: Result := 'jaune';
    JauneFR: Result := 'olive';
    VertCR: Result := 'green';
    VertFR: Result := 'green!50!black';
  else
    Result := SysUtils.Format('couleur-%.2x%.2x%.2x', [R, G, B]);
    if Couleurs.IndexOfName(Result) < 0 then
      Couleurs.Add(SysUtils.Format('%s=%d,%d,%d', [Result, R, G, B]));
  end;
  { magenta, cyan et yellow sont dans xcolor des couleurs d'imprimerie, différentes à l'écran }
  if ((C = RoseCR) or (C = CielCR) or (C = JauneCR)) and (Couleurs.IndexOfName(Result) < 0) then
    Couleurs.Add(SysUtils.Format('%s=%d,%d,%d', [Result, R, G, B]));
end;

function TTikz.CouleurSaufNoir(C: Integer): string;
begin
  Result := NomCouleur(C);
  if Result = 'black' then Result := '';
end;

procedure Option(var S: string; const O: string);
begin
  if O = '' then Exit;
  if S <> '' then S := S + ', ';
  S := S + O;
end;

function Options(const S: string): string;
begin
  if S = '' then Result := '' else Result := '[' + S + ']';
end;

{ couleur, épaisseur et tirets ; '' pour un trait noir ordinaire }
function TTikz.StyleTrait(Couleur, Epaisseur: Integer; Tirets: Boolean): string;
begin
  Result := CouleurSaufNoir(Couleur);
  if Grossi then Epaisseur := 2 * Epaisseur;
  case Epaisseur of
    0, 1: ;
    2: Option(Result, 'thick');
    3: Option(Result, 'very thick');
  else Option(Result, 'ultra thick');
  end;
  if Tirets then Option(Result, 'dashed');
end;

{ point : marque (épaisseur 1 à 3, 0 : aucune) et nom ('' : aucun ; Alias : texte de Géoplan) }
procedure TTikz.MarqueEtNom(const Ref: string; Couleur, Marque: Integer; const Nom: string;
  Alias: Boolean; Place: TPlaceNom);
var
  S, P, N, C: string;
begin
  if (Marque = 0) and (Nom = '') then Exit;
  C := CouleurSaufNoir(Couleur);
  if Marque > 0 then
  begin
    { rayon en points : la marque ne grossit pas avec le dessin }
    case Marque of
      1: S := '0.6pt';
      2: S := '1pt';
    else S := '1.5pt';
    end;
    if Grossi then S := '2.5pt';
    S := '\fill' + Options(C) + ' ' + Ref + ' circle[radius=' + S + ']';
  end
  else if C = '' then S := '\path ' + Ref
  else S := '\path[' + C + '] ' + Ref;
  if Nom <> '' then
  begin
    P := '';
    if Place.Dessus then P := 'above' else if Place.Dessous then P := 'below';
    if Place.Gauche then P := Trim(P + ' left') else if Place.Droite then P := Trim(P + ' right');
    if P = '' then
    begin
      if Place.MoitieBasse then P := 'below' else P := 'above';
      if Place.MoitieDroite then P := P + ' right' else P := P + ' left';
    end;
    if Alias then N := TexteGeoplanEnLatex(Nom, Couleur, NomCouleur) else N := NomLatex(Nom);
    if Pos('\\', N) > 0 then P := P + ', align=left';
    if Grossi then P := P + ', font=\Large';
    S := S + ' node[' + P + '] {' + N + '}';
  end;
  Ligne(S + ';');
end;

{ affichages : au-dessus du dessin, une ligne de texte par ligne de la zone des affichages. Leur
  place exacte n'est pas gardée, les textes n'ayant pas la même largeur qu'à l'écran }
{ le texte se termine par un nombre ou un symbole de degré }
function FinitParMesure(const S: string): Boolean;
var
  i: Integer;
begin
  i := Length(S);
  while (i > 0) and (S[i] <= ' ') do Dec(i);
  Result := (i > 0) and ((S[i] in ['0'..'9']) or (Copy(S, i - 1, 2) = '°'));
end;

procedure TTikz.EcritAffichages(Textes: TTextesAffichages; const Coin: string; LargeurCm: Double;
  Sortie: TStringList);
var
  i, j, N, Y, Signes, Longueur: Integer;
  S, Coul, L: string;
  T: TTexteAffichage;

  { de haut en bas, puis de gauche à droite sur une même ligne (moins de 8 pixels d'écart) }
  function Avant(const A, B: TTexteAffichage): Boolean;
  begin
    if Abs(A.Y - B.Y) < 8 then Result := A.X < B.X else Result := A.Y < B.Y;
  end;

begin
  N := Length(Textes);
  if N = 0 then Exit;
  for i := 1 to N - 1 do
  begin
    T := Textes[i];
    j := i;
    while (j > 0) and Avant(T, Textes[j - 1]) do
    begin
      Textes[j] := Textes[j - 1];
      Dec(j);
    end;
    Textes[j] := T;
  end;
  Sortie.Add('  % affichages');
  { un texte qui serait plus large que la figure (environ 6 signes par cm) va à la ligne }
  Signes := 0;
  Longueur := 0;
  for i := 0 to N - 1 do
  begin
    if (i > 0) and (Abs(Textes[i].Y - Textes[i - 1].Y) < 8) then Inc(Longueur, Length(Textes[i].Texte))
    else Longueur := Length(Textes[i].Texte);
    Signes := Max(Signes, Longueur);
  end;
  { la bande des affichages a la couleur de fond de la figure }
  S := '';
  if CouleurFond <> BlancCR then S := ', fill=' + NomCouleur(CouleurFond) + ', outer sep=0pt';
  if (S <> '') or (Signes > 5.5 * LargeurCm) then S := S + ', text width=' + Nombre(LargeurCm, 3) + 'cm-6pt';
  Sortie.Add('  \node[above right, align=left, inner sep=3pt' + S + '] at ' + Coin + ' {%');
  i := 0;
  while i < N do
  begin
    Y := Textes[i].Y;
    S := '';
    for j := i to N - 1 do
    begin
      if Abs(Textes[j].Y - Y) >= 8 then Break;
      if S <> '' then
        { une phrase peut être faite de plusieurs affichages qui se suivent ; mais deux mesures
          voisines, comme 42° et 84°, restent séparées }
        if (Textes[j].X - Textes[j - 1].X - Textes[j - 1].Largeur < 12) and not FinitParMesure(Textes[j - 1].Texte) then
          S := S + ' '
        else S := S + '\qquad ';
      Coul := NomCouleur(Textes[j].Couleur);
      L := TexteGeoplanEnLatex(Textes[j].Texte, Textes[j].Couleur, NomCouleur);
      if Coul = 'black' then S := S + L
      else S := S + '\textcolor{' + Coul + '}{' +
        StringReplace(L, '\\ ', '}\\ \textcolor{' + Coul + '}{', [rfReplaceAll]) + '}';
      i := j;
    end;
    Inc(i);
    if i < N then S := S + '\\';
    Sortie.Add('    ' + S);
  end;
  Sortie.Add('  };');
end;

procedure TTikz.SansCommentaires(Sortie: TStringList);
var
  i: Integer;
begin
  if Choix.Commentaires then Exit;
  for i := Sortie.Count - 1 downto 0 do
    if Copy(TrimLeft(Sortie[i]), 1, 1) = '%' then Sortie.Delete(i);{un % du texte est écrit \%}
end;

{ retire les points inutiles d'une ligne brisée (Douglas et Peucker), à la tolérance près }
procedure Simplifie(const P: TPointsReels; Debut, Fin: Integer; Tolerance: Double; var Garde: TGarde);
var
  i, Pire: Integer;
  L, D, Max_: Double;
begin
  Garde[Debut] := True;
  Garde[Fin] := True;
  if Fin <= Debut + 1 then Exit;
  L := Hypot(P[Fin].X - P[Debut].X, P[Fin].Y - P[Debut].Y);
  Max_ := -1;
  Pire := Debut + 1;
  for i := Debut + 1 to Fin - 1 do
  begin
    { la distance aux extrémités compte aussi : la ligne peut revenir en arrière }
    D := Min(Hypot(P[i].X - P[Debut].X, P[i].Y - P[Debut].Y), Hypot(P[i].X - P[Fin].X, P[i].Y - P[Fin].Y));
    if L > 0 then
      if (((P[i].X - P[Debut].X) * (P[Fin].X - P[Debut].X) + (P[i].Y - P[Debut].Y) * (P[Fin].Y - P[Debut].Y)) >= 0)
        and (((P[i].X - P[Fin].X) * (P[Debut].X - P[Fin].X) + (P[i].Y - P[Fin].Y) * (P[Debut].Y - P[Fin].Y)) >= 0) then
        D := Abs((P[Fin].X - P[Debut].X) * (P[i].Y - P[Debut].Y) - (P[Fin].Y - P[Debut].Y) * (P[i].X - P[Debut].X)) / L;
    if D > Max_ then
    begin
      Max_ := D;
      Pire := i;
    end;
  end;
  if Max_ <= Tolerance then Exit;
  Simplifie(P, Debut, Pire, Tolerance, Garde);
  Simplifie(P, Pire, Fin, Tolerance, Garde);
end;

{ partie du segment AB dans le rectangle (Liang et Barsky) }
function Recoupe(var A, B: TPointReel; X1, Y1, X2, Y2: Double): Boolean;
var
  T1, T2, DX, DY: Double;
  A0: TPointReel;

  function Bord(D, Q: Double): Boolean;
  var
    R: Double;
  begin
    if D = 0 then Exit(Q >= 0);
    R := Q / D;
    if D < 0 then T1 := Max(T1, R) else T2 := Min(T2, R);
    Result := T1 <= T2;
  end;

begin
  T1 := 0; T2 := 1;
  DX := B.X - A.X; DY := B.Y - A.Y;
  Result := Bord(-DX, A.X - X1) and Bord(DX, X2 - A.X) and Bord(-DY, A.Y - Y1) and Bord(DY, Y2 - A.Y);
  if not Result then Exit;
  A0 := A;
  if T2 < 1 then begin B.X := A0.X + T2 * DX; B.Y := A0.Y + T2 * DY; end;
  if T1 > 0 then begin A.X := A0.X + T1 * DX; A.Y := A0.Y + T1 * DY; end;
end;

function CodeDe(E: TTikz): string;
var
  Sortie: TStringList;
begin
  Sortie := TStringList.Create;
  try
    E.Ecrit(Sortie);
    Result := Sortie.Text;
  finally
    Sortie.Free;
    E.Free;
  end;
end;

function EnregistreCode(const Code, NomFichier: string): Boolean;
var
  Sortie: TStringList;
begin
  Result := Code <> '';
  if not Result then Exit;
  Sortie := TStringList.Create;
  try
    Sortie.Text := Code;
    try
      Sortie.SaveToFile(NomFichier);
    except
      on EStreamError do Result := False;{dossier protégé, disque plein : l'appelant le signale}
    end;
  finally
    Sortie.Free;
  end;
end;

end.
