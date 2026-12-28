{ ExportTikz : écrit une figure du plan sous forme de dessin TikZ lisible, à insérer dans un
  document LaTeX.

  La figure n'est pas redessinée trait par trait : on parcourt les objets préparés pour le dessin
  (EL, voir GPpreDes), dans l'ordre du dessin, et chacun donne une commande TikZ. Les coordonnées
  sont les valeurs calculées par le moteur (CR), dans le repère Roxy, et non des pixels. Les points
  sont déclarés par \coordinate et les autres objets s'y réfèrent par leur nom : un segment suit
  donc ses extrémités si on les déplace dans le fichier. Les constructions (milieux, intersections)
  ne sont pas refaites par TikZ : leur phrase est donnée en commentaire.

  Ne sont pas exportés : les traces, l'image de fond, le bouton et la barre des curseurs. }
unit ExportTikz;

{$mode delphi}{$H+}

interface

uses GPType, TikzCommun;

{ code TikZ de la partie à copier (les cadres écran doivent être ceux de la copie) }
function CodeTikz(fig: PfigureGeoplan; const Options: TOptionsTikz): string;
function EcritTikz(fig: PfigureGeoplan; const NomFichier: string): Boolean;

implementation

uses
  Classes, SysUtils, Math, Types, LCLIntf, LCLType, GCconst, BaseType, GPpreDes, GPAnobj;

const
  LoinCm = 300;{TeX ne sait pas placer un point à plus de 575 cm}

type
  TExportTikz = class(TTikz)
  private
    fig: PfigureGeoplan;
    Bloc: PBlocDessin;
    Unite: Double;{longueur en cm de l'unité de Roxy}
    EnCm: Boolean;{coordonnées en cm depuis le coin du dessin, si celles de la figure sont trop grandes}
    Decimales: Integer;
    XMin, XMax, YMin, YMax: Double;{cadre du dessin, dans Roxy}
    AvecMotifs: Boolean;
    { nombres et coordonnées }
    function Abscisse(X: Double): string;
    function Ordonnee(Y: Double): string;
    function Longueur(L: Double): string;
    function Coord(X, Y: Double): string;
    function XReel(XE: Double): Double;
    function YReel(YE: Double): Double;
    function TropLoin(X, Y: Double): Boolean;
    function DansCadre(X, Y: Double): Boolean;
    { points }
    function RefPoint(num: Integer): string;
    function RefAntecedent(num: Integer; X, Y: Double): string;
    function RefCentre(num: Integer; X, Y: Double): string;
    { style }
    function Trait(const GD: TgroupeDessin): string;
    function Remplissage(const GD: TgroupeDessin): string;
    function Phrase(num: Integer): string;
    { objets }
    procedure Point_(num: Integer; P: PpointAdessiner);
    procedure Segment(num: Integer; P: PsimpleAdessiner);
    procedure GrandArc(const Style: string; XC, YC, R, A1, A2: Double; Secteur, Ferme: Boolean);
    procedure Cercle(num: Integer; P: PsimpleAdessiner);
    procedure Arc_(num: Integer; P: ParcAdessiner);
    procedure Rectangle_(num: Integer; P: PsimpleAdessiner);
    procedure Polygone(num: Integer; P: PpolygoneAdessiner);
    procedure DemiPlan(num: Integer; P: PpolygoneAdessiner);
    procedure Courbe(num: Integer; P: PcourbeAdessiner);
    procedure Repere(num: Integer; P: PrepereAdessiner);
    procedure DroiteGraduee(num: Integer; P: PdroitegradueeAdessiner);
    procedure Objet(num: Integer);
    procedure Affichages(Dernier: Integer; Sortie: TStringList);
    procedure Mesure;
  public
    constructor Create(AFig: PfigureGeoplan; const Options: TOptionsTikz);
    procedure Ecrit(Sortie: TStringList); override;
  end;

{ ---------- nombres et coordonnées ---------- }

constructor TExportTikz.Create(AFig: PfigureGeoplan; const Options: TOptionsTikz);
begin
  inherited Create(Options);
  fig := AFig;
  Bloc := PBlocDessin(fig^.blocAdessiner);
  Grossi := fig^.AvoirDeLoin;
  if fig^.chaineCouleurFond <> '' then CouleurFond := fig^.couleurFondParTexte
  else CouleurFond := fig^.couleurFond;
end;

function TExportTikz.Abscisse(X: Double): string;
begin
  if EnCm then X := (X - XMin) * Unite;
  Result := Nombre(X, Decimales);
end;

function TExportTikz.Ordonnee(Y: Double): string;
begin
  if EnCm then Y := (Y - YMin) * Unite;
  Result := Nombre(Y, Decimales);
end;

function TExportTikz.Longueur(L: Double): string;
begin
  if EnCm then L := L * Unite;
  Result := Nombre(L, Decimales);
end;

function TExportTikz.Coord(X, Y: Double): string;
begin
  Result := '(' + Abscisse(X) + ',' + Ordonnee(Y) + ')';
end;

function TExportTikz.XReel(XE: Double): Double;
begin
  Result := (XE - fig^.XorigEcr) / fig^.uXecr;
end;

function TExportTikz.YReel(YE: Double): Double;
begin
  Result := (fig^.YorigEcr - YE) / fig^.uXecr;
end;

function TExportTikz.TropLoin(X, Y: Double): Boolean;
begin
  Result := (Abs(X - XMin) * Unite > LoinCm) or (Abs(Y - YMin) * Unite > LoinCm);
end;

function TExportTikz.DansCadre(X, Y: Double): Boolean;
begin
  Result := (X >= XMin) and (X <= XMax) and (Y >= YMin) and (Y <= YMax);
end;

{ cadre et unité ; les cadres écran ont été calculés par calculeCadresEcran }
procedure TExportTikz.Mesure;
var
  Largeur, Plus: Double;
begin
  with Bloc^.cadreGraphique do
  begin
    XMin := XReel(Left); XMax := XReel(Right);
    YMin := YReel(Bottom); YMax := YReel(Top);
  end;
  Largeur := (XMax - XMin) * fig^.uXecr * CmParPixel;
  Unite := fig^.uXecr * CmParPixel;
  if Choix.LargeurCm > 0 then Unite := Choix.LargeurCm / (XMax - XMin)
  else if Largeur > LargeurMaxCm then Unite := Unite * LargeurMaxCm / Largeur;
  Plus := Max(Max(Abs(XMin), Abs(XMax)), Max(Abs(YMin), Abs(YMax)));
  { un nombre TeX est limité à 16383, une longueur à 575 cm }
  EnCm := (Plus > 2000) or (Plus * Unite > LoinCm / 2) or (Unite < 0.001) or (Unite > 100);
  if EnCm then Decimales := 3
  else Decimales := EnsureRange(Ceil(Log10(Unite / 0.002)), 0, 6);{0,02 mm près}
end;

function TExportTikz.Phrase(num: Integer): string;
begin
  Result := Commentaire(phraseObjetSansAttributs(fig, num));
end;

{ ---------- points ---------- }

{ (A) : déclare le point num au premier appel ; '' s'il est trop loin ou n'existe pas }
function TExportTikz.RefPoint(num: Integer): string;
begin
  Result := '';
  with fig^ do
  begin
    if (num < 1) or (num > NbOC) or (OC[num].genre <> ge_point) or OC[num].HS then Exit;
    if TropLoin(CR1(num), CR2(num)) then Exit;
    if NomsPoints[num] = '' then
      Points.Add(TrimRight('  \coordinate (' + NomCoordonnee(num, nomOC(num)) + ') at ' +
        Coord(CR1(num), CR2(num)) + '; ' + Phrase(num)));
  end;
  Result := '(' + NomsPoints[num] + ')';
end;

{ point dont dépend l'objet num et qui est en X, Y ; à défaut les coordonnées }
function TExportTikz.RefAntecedent(num: Integer; X, Y: Double): string;
var
  i, n: Integer;
begin
  with fig^, OC[num] do
    for i := 0 to noAN - 1 do
    begin
      n := AN[nuAN + i];
      if (n >= 1) and (n <= NbOC) and (OC[n].genre = ge_point) and not OC[n].HS and
        (Abs(CR1(n) - X) * Unite < 1E-6) and (Abs(CR2(n) - Y) * Unite < 1E-6) then
      begin
        Result := RefPoint(n);
        if Result <> '' then Exit;
      end;
    end;
  Result := Coord(X, Y);
end;

{ centre X, Y du cercle ou de l'arc num : un antécédent, ou un point dessiné, comme le centre nommé
  d'un cercle circonscrit ; à défaut les coordonnées }
function TExportTikz.RefCentre(num: Integer; X, Y: Double): string;
var
  i, Dernier: Integer;
begin
  Result := RefAntecedent(num, X, Y);
  if Pos(',', Result) = 0 then Exit;{déjà un nom}
  with fig^ do
  begin
    if historiqueEnCours then Dernier := listeHistorique[posDansListeHistorique] else Dernier := NbOC;
    for i := premOC to Dernier do
      if (Bloc^.EL[i] <> nil) and (OC[i].genre = ge_point) and not OC[i].HS and
        (Abs(CR1(i) - X) * Unite < 1E-6) and (Abs(CR2(i) - Y) * Unite < 1E-6) and (RefPoint(i) <> '') then
        Exit(RefPoint(i));
  end;
end;

{ ---------- couleurs et styles ---------- }

function TExportTikz.Trait(const GD: TgroupeDessin): string;
var
  G: TgroupeDessin;
begin
  G := GD;
  Result := StyleTrait(G.couleurRVB, G.epaisseurCrayon, G.styleCrayon = PS_DOT);
end;

function TExportTikz.Remplissage(const GD: TgroupeDessin): string;
var
  G: TgroupeDessin;
begin
  G := GD;
  Result := '';
  if not G.Aremplir then Exit;
  if G.PleinCoulFond then Exit('fill=' + NomCouleur(CouleurFond));
  if G.stylePinceau = BS_SOLID then Exit('fill=' + NomCouleur(G.couleurRVB));
  AvecMotifs := True;
  case G.styleHachures of
    HS_BDIAGONAL: Result := 'north east lines';
    HS_FDIAGONAL: Result := 'north west lines';
    HS_CROSS: Result := 'grid';
    HS_DIAGCROSS: Result := 'crosshatch';
    HS_VERTICAL: Result := 'vertical lines';
  else Result := 'horizontal lines';
  end;
  Result := 'pattern=' + Result + ', pattern color=' + NomCouleur(G.couleurRVB);
end;

{ ---------- objets ---------- }

procedure TExportTikz.Point_(num: Integer; P: PpointAdessiner);
var
  Ref, Nom: string;
  Place: TPlaceNom;
begin
  Ref := RefPoint(num);
  if (Ref = '') or not DansCadre(fig^.CR1(num), fig^.CR2(num)) then Exit;
  Place.Dessus := P^.EGD.nomAuDessus; Place.Dessous := P^.EGD.nomAuDessous;
  Place.Gauche := P^.EGD.nomAgauche; Place.Droite := P^.EGD.nomADroite;
  Place.MoitieBasse := P^.Pt.y > fig^.hautCadre div 2;
  Place.MoitieDroite := P^.Pt.x > fig^.largCadre div 2;
  if P^.EGD.Anommer and fig^.OkLettres then Nom := P^.nomD else Nom := '';
  MarqueEtNom(Ref, P^.EGD.couleurRVB, P^.EGD.epaisseurMarque, Nom, P^.avecAlias, Place);
end;

{ segment, droite ou demi-droite ; une droite s'arrête au bord du dessin }
procedure TExportTikz.Segment(num: Integer; P: PsimpleAdessiner);
var
  X1, Y1, X2, Y2, XD, YD, K: Double;
  A, B: string;
  RX1, RY1, RX2, RY2: real;

  { plus petit k > 0 tel que (X1,Y1) + k (XD,YD) soit sorti du cadre par le bord visé }
  function Sortie(X0, Y0, DX, DY: Double): Double;
  begin
    if Abs(DX) * (YMax - YMin) > Abs(DY) * (XMax - XMin) then
      if DX > 0 then Result := (XMax - X0) / DX else Result := (XMin - X0) / DX
    else
      if DY > 0 then Result := (YMax - Y0) / DY else Result := (YMin - Y0) / DY;
  end;

begin
  with fig^, OC[num] do
  begin
    if genre = ge_segment then
    begin
      if code = cm_segments then extremitesN(AN1(num), AN2(num), RX1, RY1, RX2, RY2)
      else extremitesN(num, 0, RX1, RY1, RX2, RY2);
      X1 := RX1; Y1 := RY1; X2 := RX2; Y2 := RY2;
      { une extrémité hors de portée de TeX est ramenée plus près de l'autre, sur la même droite }
      K := Hypot(X2 - X1, Y2 - Y1);
      if K > 0 then K := 0.9 * LoinCm / Unite / K;
      if TropLoin(X2, Y2) and DansCadre(X1, Y1) and (K < 1) then
      begin
        X2 := X1 + K * (X2 - X1); Y2 := Y1 + K * (Y2 - Y1);
      end
      else if TropLoin(X1, Y1) and DansCadre(X2, Y2) and (K < 1) then
      begin
        X1 := X2 + K * (X1 - X2); Y1 := Y2 + K * (Y1 - Y2);
      end;
      if TropLoin(X1, Y1) or TropLoin(X2, Y2) then
      begin { positions à l'écran, déjà recoupées }
        A := Coord(XReel(P^.P1.x), YReel(P^.P1.y));
        B := Coord(XReel(P^.P2.x), YReel(P^.P2.y));
      end
      else
      begin
        A := RefAntecedent(num, X1, Y1);
        B := RefAntecedent(num, X2, Y2);
      end;
    end
    else
    begin
      X1 := CR1(num); Y1 := CR2(num); XD := CR3(num); YD := CR4(num);
      if (XD = 0) and (YD = 0) then Exit;
      K := Sortie(X1, Y1, XD, YD);
      if genre = ge_demiDroite then
      begin
        if K <= 0 then Exit;
        if TropLoin(X1, Y1) then A := Coord(XReel(P^.P1.x), YReel(P^.P1.y))
        else A := RefAntecedent(num, X1, Y1);
      end
      else A := Coord(X1 - Sortie(X1, Y1, -XD, -YD) * XD, Y1 - Sortie(X1, Y1, -XD, -YD) * YD);
      B := Coord(X1 + K * XD, Y1 + K * YD);
    end;
  end;
  Ligne(Phrase(num));
  Ligne('\draw' + Options(Trait(P^.EGD)) + ' ' + A + ' -- ' + B + ';');
end;

{ arc trop grand pour TeX : ligne brisée. Les points loin du dessin sont ramenés sur le bord d'un
  rectangle trois fois plus grand que lui : ce qui se voit, trait et remplissage, est inchangé }
procedure TExportTikz.GrandArc(const Style: string; XC, YC, R, A1, A2: Double; Secteur, Ferme: Boolean);
var
  Bouts: array of string;
  Q: TPointsReels;
  i, n, NbPas: Integer;
  Fin: string;

  procedure Ajoute(X, Y: Double);
  begin
    X := EnsureRange(X, 2 * XMin - XMax, 2 * XMax - XMin);
    Y := EnsureRange(Y, 2 * YMin - YMax, 2 * YMax - YMin);
    { un seul segment par côté du rectangle }
    if (n > 1) and (((Q[n - 1].X = X) and (Q[n - 2].X = X)) or ((Q[n - 1].Y = Y) and (Q[n - 2].Y = Y))) then Dec(n);
    Q[n].X := X;
    Q[n].Y := Y;
    Inc(n);
  end;

begin
  { écart de 0,002 cm au plus entre l'arc et une corde }
  NbPas := Ceil((A2 - A1) / Sqrt(0.016 / (R * Unite)));
  SetLength(Q, NbPas + 2);
  n := 0;
  if Secteur then Ajoute(XC, YC);
  for i := 0 to NbPas do
    Ajoute(XC + R * Cos(A1 + (A2 - A1) * i / NbPas), YC + R * Sin(A1 + (A2 - A1) * i / NbPas));
  if n < 2 then Exit;
  SetLength(Bouts, n);
  for i := 0 to n - 1 do Bouts[i] := Coord(Q[i].X, Q[i].Y) + ' ';
  if Secteur or Ferme then Fin := '} -- cycle;' else Fin := '};';
  ListePoints('\draw' + Style + ' plot coordinates {', Bouts, Fin);
end;

procedure TExportTikz.Cercle(num: Integer; P: PsimpleAdessiner);
var
  S: string;
begin
  if fig^.CR3(num) * Unite > LoinCm / 3 then
  begin
    S := Trait(P^.EGD);
    Option(S, Remplissage(P^.EGD));
    Ligne(Phrase(num));
    GrandArc(Options(S), fig^.CR1(num), fig^.CR2(num), fig^.CR3(num), 0, 2 * Pi, False, True);
    Exit;
  end;
  if TropLoin(fig^.CR1(num), fig^.CR2(num)) then Exit;{invisible : un rayon de plus de 10000 pixels n'est pas dessiné}
  S := Trait(P^.EGD);
  Option(S, Remplissage(P^.EGD));
  Ligne(Phrase(num));
  with fig^ do
    Ligne('\draw' + Options(S) + ' ' + RefCentre(num, CR1(num), CR2(num)) +
      ' circle[radius=' + Longueur(CR3(num)) + '];');
end;

{ arc parcouru dans le sens direct du point (CR6, CR7) au point (CR8, CR9) ; rempli : secteur }
procedure TExportTikz.Arc_(num: Integer; P: ParcAdessiner);
var
  XC, YC, R, A1, A2: Double;
  S, Centre, Debut, Arc: string;
begin
  with fig^ do
  begin
    XC := CR1(num); YC := CR2(num); R := CR3(num);
    A1 := RadToDeg(ArcTan2(CR7(num) - YC, CR6(num) - XC));
    A2 := RadToDeg(ArcTan2(CR[OC[num].nuCR + 8] - YC, CR8(num) - XC));
  end;
  while A2 <= A1 do A2 := A2 + 360;
  if R * Unite > LoinCm / 3 then
  begin
    S := Trait(P^.EGD);
    Option(S, Remplissage(P^.EGD));
    Ligne(Phrase(num));
    GrandArc(Options(S), XC, YC, R, DegToRad(A1), DegToRad(A2), P^.EGD.Aremplir, False);
    Exit;
  end;
  if TropLoin(XC, YC) then Exit;
  S := Trait(P^.EGD);
  Option(S, Remplissage(P^.EGD));
  Centre := RefCentre(num, XC, YC);
  Debut := '+(' + Nombre(A1, 3) + ':' + Longueur(R) + ')';
  Arc := ' arc[start angle=' + Nombre(A1, 3) + ', end angle=' + Nombre(A2, 3) +
    ', radius=' + Longueur(R) + ']';
  Ligne(Phrase(num));
  if P^.EGD.Aremplir then
    Ligne('\draw' + Options(S) + ' ' + Centre + ' -- +' + Debut + Arc + ' -- cycle;')
  else Ligne('\draw' + Options(S) + ' ' + Centre + ' +' + Debut + Arc + ';');
end;

procedure TExportTikz.Rectangle_(num: Integer; P: PsimpleAdessiner);
var
  S: string;
  X1, Y1, X2, Y2: Double;
begin
  S := Trait(P^.EGD);
  Option(S, Remplissage(P^.EGD));
  with fig^ do
  begin
    { un côté hors du dessin peut être très loin }
    X1 := EnsureRange(CR1(num), 2 * XMin - XMax, 2 * XMax - XMin);
    Y1 := EnsureRange(CR2(num), 2 * YMin - YMax, 2 * YMax - YMin);
    X2 := EnsureRange(CR3(num), 2 * XMin - XMax, 2 * XMax - XMin);
    Y2 := EnsureRange(CR4(num), 2 * YMin - YMax, 2 * YMax - YMin);
  end;
  Ligne(Phrase(num));
  Ligne('\draw' + Options(S) + ' ' + Coord(X1, Y1) + ' rectangle ' + Coord(X2, Y2) + ';');
end;

procedure TExportTikz.Polygone(num: Integer; P: PpolygoneAdessiner);
var
  Bouts: array of string;
  i, n: Integer;
  S: string;
  X, Y: Double;
begin
  SetLength(Bouts, P^.NbPt);
  with fig^, OC[num] do
    for i := 1 to P^.NbPt do
    begin
      with PblocPC(blocPC)^.PC[nuPC + i - 1] do
      begin
        X := XReel(XecR); Y := YReel(YecR);
      end;
      S := '';
      if (code = cm_PolygoneParSommets) and (noAN = noPC) then
      begin { le sommet de rang i est l'antécédent de rang i, si leurs positions sont les mêmes }
        n := AN[nuAN + i - 1];
        if (OC[n].genre = ge_point) and (Abs(CR1(n) - X) * uXecr < 1) and (Abs(CR2(n) - Y) * uXecr < 1) then
          S := RefPoint(n);
      end;
      if S = '' then
      begin
        if TropLoin(X, Y) then
        begin
          X := EnsureRange(X, XMin - LoinCm / Unite, XMin + LoinCm / Unite);
          Y := EnsureRange(Y, YMin - LoinCm / Unite, YMin + LoinCm / Unite);
        end;
        S := Coord(X, Y);
      end;
      Bouts[i - 1] := S + ' -- ';
    end;
  S := Trait(P^.EGD);
  Option(S, Remplissage(P^.EGD));
  Ligne(Phrase(num));
  ListePoints('\draw' + Options(S) + ' ', Bouts, 'cycle;');
end;

{ demi-plan à gauche de la droite dirigée par (CR3, CR4) ; sa frontière n'est dessinée que s'il est fermé }
procedure TExportTikz.DemiPlan(num: Integer; P: PpolygoneAdessiner);
var
  X0, Y0, XD, YD, N, T, D: Double;
  A, B, S: string;
begin
  with fig^ do
  begin
    X0 := CR1(num); Y0 := CR2(num); XD := CR3(num); YD := CR4(num);
  end;
  N := Hypot(XD, YD);
  if N = 0 then Exit;
  XD := XD / N; YD := YD / N;
  { point de la frontière le plus proche du centre du dessin }
  T := ((XMin + XMax) / 2 - X0) * XD + ((YMin + YMax) / 2 - Y0) * YD;
  X0 := X0 + T * XD; Y0 := Y0 + T * YD;
  if TropLoin(X0, Y0) then Exit;
  D := 1.1 * Hypot(XMax - XMin, YMax - YMin);
  A := Coord(X0 - D * XD, Y0 - D * YD);
  B := Coord(X0 + D * XD, Y0 + D * YD);
  Ligne(Phrase(num));
  S := Remplissage(P^.EGD);
  if S <> '' then
    Ligne('\path[' + S + '] ' + A + ' -- ' + B + ' -- ' +
      Coord(X0 + D * (XD - YD), Y0 + D * (YD + XD)) + ' -- ' +
      Coord(X0 - D * (XD + YD), Y0 + D * (XD - YD)) + ' -- cycle;');
  if fig^.OC[num].ferme then Ligne('\draw' + Options(Trait(P^.EGD)) + ' ' + A + ' -- ' + B + ';');
end;

procedure TExportTikz.Courbe(num: Integer; P: PcourbeAdessiner);
var
  Suite: TPointsReels;
  Isoles: array of string;
  S, Marques: string;
  Marge: Double;
  i: Integer;
  A, B: TPointReel;

  function PointDe(i: Integer): TPointReel;
  begin
    Result.X := XReel(P^.pcd[i].XecR);
    Result.Y := YReel(P^.pcd[i].YecR);
  end;

  procedure Isole(const Q: TPointReel);
  begin
    if not DansCadre(Q.X, Q.Y) then Exit;
    SetLength(Isoles, Length(Isoles) + 1);
    Isoles[High(Isoles)] := Coord(Q.X, Q.Y) + ' ';
  end;

  procedure VideSuite;
  var
    Garde: TGarde;
    Bouts: array of string;
    i, n: Integer;
  begin
    if Length(Suite) >= 2 then
    begin
      SetLength(Garde, Length(Suite));
      for i := 0 to High(Garde) do Garde[i] := False;
      Simplifie(Suite, 0, High(Suite), 0.15 / fig^.uXecr, Garde);
      SetLength(Bouts, Length(Suite));
      n := 0;
      for i := 0 to High(Suite) do
        if Garde[i] then
        begin
          Bouts[n] := Coord(Suite[i].X, Suite[i].Y) + ' ';
          if (n > 0) and (Bouts[n] = Bouts[n - 1]) then Continue;
          Inc(n);
        end;
      SetLength(Bouts, n);
      if n >= 2 then ListePoints('\draw' + Options(S) + ' plot coordinates {', Bouts, '};');
    end;
    Suite := nil;
  end;

  procedure Prolonge(const Q: TPointReel);
  begin
    SetLength(Suite, Length(Suite) + 1);
    Suite[High(Suite)] := Q;
  end;

begin
  Suite := nil;
  Isoles := nil;
  S := Trait(P^.EGD);
  Ligne(Phrase(num));
  if P^.EGD.pointsNonLies then
    for i := 1 to P^.NbPt do Isole(PointDe(i))
  else
  begin
    Marge := 0.05 * (XMax - XMin);
    for i := 2 to P^.NbPt do
      if not P^.pcd[i].debut then
      begin
        A := PointDe(i - 1); B := PointDe(i);
        if not Recoupe(A, B, XMin - Marge, YMin - Marge, XMax + Marge, YMax + Marge) then
        begin
          VideSuite;
          Continue;
        end;
        if (Suite = nil) or (Abs(Suite[High(Suite)].X - A.X) + Abs(Suite[High(Suite)].Y - A.Y) > 1E-9 * (XMax - XMin)) then
        begin
          VideSuite;
          Prolonge(A);
        end;
        Prolonge(B);
      end
      else
      begin
        VideSuite;
        if P^.pcd[i - 1].debut then Isole(PointDe(i - 1));
        if i = P^.NbPt then Isole(PointDe(i));
      end;
    VideSuite;
  end;
  if Isoles <> nil then
  begin
    if P^.EGD.epaisseurCrayon > 1 then Marques := '0.8pt' else Marques := '0.5pt';
    Marques := 'only marks, mark size=' + Marques;
    S := '';
    if NomCouleur(P^.EGD.couleurRVB) <> 'black' then S := NomCouleur(P^.EGD.couleurRVB);
    ListePoints('\draw' + Options(S) + ' plot[' + Marques + ', mark=*] coordinates {', Isoles, '};');
  end;
end;

function EstEntier(V: Double): Boolean;
begin
  Result := Abs(V - Round(V)) < 1E-9;
end;

{ position d'un nombre écrit près d'un axe, voir placeChiffres (GPpreDes) }
function PlaceChiffre(Direction: Integer): string;
begin
  case Direction of
    1: Result := 'left';
    2: Result := 'below';
    3: Result := 'above left';
    5: Result := 'below right';
  else Result := 'below left';
  end;
end;

{ repère : quadrillage ou graduations, axes, nombres. Un axe horizontal ou vertical est gradué par
  une boucle \foreach, un axe oblique par une liste de traits }
procedure TExportTikz.Repere(num: Integer; P: PrepereAdessiner);
var
  XO, YO, XV1, YV1, XV2, YV2, AMin, AMax, BMin, BMax, Det: Double;
  Oxy: Boolean;
  S: string;

  function PointDe(A, B: Double): TPointReel;
  begin
    Result.X := XO + A * XV1 + B * XV2;
    Result.Y := YO + A * YV1 + B * YV2;
  end;

  function C(A, B: Double): string;
  begin
    Result := Coord(PointDe(A, B).X, PointDe(A, B).Y);
  end;

  function AxeVisible(A, B: Double): Boolean;{assez près pour TeX}
  begin
    Result := not TropLoin(PointDe(A, B).X, PointDe(A, B).Y);
  end;

  { rang de la graduation dont le pied est en pixels }
  function Rang(const Pt: TPoint; Second: Boolean; Pas: Double): Integer;
  var
    X, Y, V: Double;
  begin
    X := XReel(Pt.x) - XO; Y := YReel(Pt.y) - YO;
    if Second then V := (XV1 * Y - YV1 * X) / Det else V := (X * YV2 - Y * XV2) / Det;
    Result := Round(V / Pas);
  end;

  { lignes b = k pas (Premiere, parallèles au premier axe) ou a = k pas }
  procedure Graduations(Premiere: Boolean; const Pt: array of TPoint; Nb: Integer; Pas: Double);
  var
    Rangs: array of Integer;
    Bouts: array of string;
    i, j, k: Integer;
    XV, YV, N, V: Double;
    Debut, Fin, Liste, St, Tiret: string;
    Q: TPointReel;
    Simple: Boolean;
  begin
    if (Nb = 0) or (Pas = 0) then Exit;
    SetLength(Rangs, Nb);
    for i := 0 to Nb - 1 do
    begin
      k := Rang(Pt[i], Premiere, Pas);
      j := i;
      while (j > 0) and (Rangs[j - 1] > k) do begin Rangs[j] := Rangs[j - 1]; Dec(j); end;
      Rangs[j] := k;
    end;
    if Premiere then begin XV := XV1; YV := YV1; end else begin XV := XV2; YV := YV2; end;
    N := Hypot(XV, YV);
    Tiret := '++(' + Nombre(0.1 * XV / N, 3) + 'cm,' + Nombre(0.1 * YV / N, 3) + 'cm)';
    St := S;
    if P^.EGD.Aquadriller and (Pos('dashed', St) = 0) then Option(St, 'densely dotted');
    if (Premiere and (YV1 = 0) and (XV2 = 0)) or (not Premiere and (XV2 = 0) and (YV1 = 0)) then
    begin
      { listes abrégées -3,-2,...,4 ; seulement pour un pas décimal simple : TikZ ajoute le pas de
        proche en proche, et un arrondi lui ferait manquer le dernier trait }
      if Premiere then V := Pas * YV2 else V := Pas * XV1;
      Simple := not EnCm and (Decimales >= 2) and EstEntier(100 * V) and
        EstEntier(100 * PointDe(0, 0).X) and EstEntier(100 * PointDe(0, 0).Y);
      Liste := '';
      i := 0;
      while i < Nb do
      begin
        j := i;
        while Simple and (j < Nb - 1) and (Rangs[j + 1] = Rangs[j] + 1) do Inc(j);
        if j - i < 4 then j := i;
        for k := i to j do
        begin
          if (k > i + 2) and (k < j) then Continue;
          if Liste <> '' then Liste := Liste + ',';
          if (k = i + 2) and (k < j) then Liste := Liste + '...'
          else if Premiere then Liste := Liste + Ordonnee(PointDe(0, Rangs[k] * Pas).Y)
          else Liste := Liste + Abscisse(PointDe(Rangs[k] * Pas, 0).X);
        end;
        i := j + 1;
      end;
      if Premiere then
      begin
        if P^.EGD.Aquadriller then
        begin
          Debut := '(' + Abscisse(PointDe(AMin, 0).X) + ',\y)';
          Fin := '(' + Abscisse(PointDe(AMax, 0).X) + ',\y)';
        end
        else begin Debut := '(' + Abscisse(XO) + ',\y)'; Fin := Tiret; end;
        Ligne('\foreach \y in {' + Liste + '} \draw' + Options(St) + ' ' + Debut + ' -- ' + Fin + ';');
      end
      else
      begin
        if P^.EGD.Aquadriller then
        begin
          Debut := '(\x,' + Ordonnee(PointDe(0, BMin).Y) + ')';
          Fin := '(\x,' + Ordonnee(PointDe(0, BMax).Y) + ')';
        end
        else begin Debut := '(\x,' + Ordonnee(YO) + ')'; Fin := Tiret; end;
        Ligne('\foreach \x in {' + Liste + '} \draw' + Options(St) + ' ' + Debut + ' -- ' + Fin + ';');
      end;
    end
    else
    begin
      SetLength(Bouts, Nb);
      for i := 0 to Nb - 1 do
      begin
        V := Rangs[i] * Pas;
        if P^.EGD.Aquadriller then
          if Premiere then Bouts[i] := C(AMin, V) + ' -- ' + C(AMax, V) + ' '
          else Bouts[i] := C(V, BMin) + ' -- ' + C(V, BMax) + ' '
        else
        begin
          if Premiere then Q := PointDe(0, V) else Q := PointDe(V, 0);
          Bouts[i] := Coord(Q.X, Q.Y) + ' -- ' + Tiret + ' ';
        end;
      end;
      ListePoints('\draw' + Options(St) + ' ', Bouts, ';');
    end;
  end;

  procedure Nombres;
  var
    i, Code: Integer;
    V: Double;
    Q: TPointReel;
    T, Place, Trait_, Coul: string;
  begin
    Coul := '';
    if NomCouleur(P^.EGD.couleurRVB) <> 'black' then Coul := ', ' + NomCouleur(P^.EGD.couleurRVB);
    for i := 1 to P^.NbChif do with P^.chif[i] do
    begin
      T := texte;
      Val(StringReplace(T, ',', '.', []), V, Code);
      if Code <> 0 then Continue;
      Q.X := XReel(placeMarque.X); Q.Y := YReel(placeMarque.Y);
      { axe auquel appartient ce nombre : le premier s'il en porte la direction }
      if Abs((Q.X - XO) * YV2 - (Q.Y - YO) * XV2 - V * Det) <= Abs((Q.Y - YO) * XV1 - (Q.X - XO) * YV1 - V * Det) then
        Q := PointDe(V, 0)
      else Q := PointDe(0, V);
      Place := PlaceChiffre(directionAxe);
      Trait_ := '';
      if P^.chiffrageVerticalEnBordure and (directionAxe = 1) then begin Q.X := XMin; Place := 'right'; end
      else if P^.chiffrageHorizontalEnBordure and (directionAxe = 2) then begin Q.Y := YMin; Place := 'above'; end
      else if not P^.EGD.Aquadriller then
        if directionAxe in [1, 3, 4] then Trait_ := ' -- ++(0.05cm,0)' else Trait_ := ' -- ++(0,0.05cm)';
      if not DansCadre(Q.X, Q.Y) then Continue;
      if Trait_ <> '' then
        Ligne('\draw' + Options(Copy(Coul, 3, MaxInt)) + ' ' + Coord(Q.X, Q.Y) + ' node[' + Place +
          ', font=\footnotesize] {$' + T + '$}' + Trait_ + ';')
      else Ligne('\node[' + Place + Coul + ', font=\footnotesize] at ' + Coord(Q.X, Q.Y) + ' {$' + T + '$};');
    end;
  end;

  procedure Lettre(const L, Place: string; X, Y: Double);
  var
    Coul: string;
  begin
    if not DansCadre(X, Y) then Exit;
    Coul := '';
    if NomCouleur(P^.EGD.couleurRVB) <> 'black' then Coul := ', ' + NomCouleur(P^.EGD.couleurRVB);
    Ligne('\node[' + Place + Coul + '] at ' + Coord(X, Y) + ' {$' + L + '$};');
  end;

begin
  with fig^, OC[num] do
  begin
    XO := CR[nuCR]; YO := CR[nuCR + 1];
    XV1 := CR[nuCR + 2]; YV1 := CR[nuCR + 3]; XV2 := CR[nuCR + 4]; YV2 := CR[nuCR + 5];
    AMin := CR[nuCR + 6]; AMax := CR[nuCR + 7]; BMin := CR[nuCR + 8]; BMax := CR[nuCR + 9];
  end;
  Oxy := num = 4;
  if Abs(YV1) < 1E-12 * Abs(XV1) then YV1 := 0;
  if Abs(XV2) < 1E-12 * Abs(YV2) then XV2 := 0;
  Det := XV1 * YV2 - YV1 * XV2;
  if Det = 0 then Exit;
  Ligne(Phrase(num));
  S := Trait(P^.EGD);
  if AxeVisible(AMin, 0) and AxeVisible(AMax, 0) and AxeVisible(0, BMin) and AxeVisible(0, BMax) then
  begin
    Graduations(True, P^.Pt1, P^.NbG1, P^.pasExact2);
    Graduations(False, P^.Pt2, P^.NbG2, P^.pasExact1);
  end;
  if AxeVisible(AMin, 0) and AxeVisible(AMax, 0) and (not Oxy or ((YO >= YMin) and (YO <= YMax))) then
    Ligne('\draw' + Options(S) + ' ' + C(AMin, 0) + ' -- ' + C(AMax, 0) + ';');
  if AxeVisible(0, BMin) and AxeVisible(0, BMax) and (not Oxy or ((XO >= XMin) and (XO <= XMax))) then
    Ligne('\draw' + Options(S) + ' ' + C(0, BMin) + ' -- ' + C(0, BMax) + ';');
  if Oxy then
  begin
    Lettre('x', 'below left', XMax, YO);
    Lettre('y', 'below left', XO, YMax);
    Lettre('o', 'below left', XO, YO);
  end;
  if P^.EGD.Achiffrer then Nombres;
end;

procedure TExportTikz.DroiteGraduee(num: Integer; P: PdroitegradueeAdessiner);
var
  XO, YO, XV, YV, Pas, V, N2: Double;
  Bouts: array of string;
  i, Code: Integer;
  S, T, Tiret, Coul: string;

  function C(V: Double): string;
  begin
    Result := Coord(XO + V * XV, YO + V * YV);
  end;

  function Mesure_(const Pt: TPoint): Double;
  begin
    Result := ((XReel(Pt.x) - XO) * XV + (YReel(Pt.y) - YO) * YV) / N2;
  end;

begin
  with fig^, OC[num] do
  begin
    XO := CR[nuCR]; YO := CR[nuCR + 1];
    XV := CR[nuCR + 4]; YV := CR[nuCR + 5]; Pas := CR[nuCR + 6];
  end;
  N2 := XV * XV + YV * YV;
  if N2 = 0 then Exit;
  S := Trait(P^.EGD);
  Ligne(Phrase(num));
  Ligne('\draw' + Options(S) + ' ' + C(Mesure_(P^.P1)) + ' -- ' + C(Mesure_(P^.P2)) + ';');
  if not P^.EGD.Agraduer then Exit;
  if P^.directionAxe in [1, 3, 4] then Tiret := ' -- ++(0.1cm,0)' else Tiret := ' -- ++(0,0.1cm)';
  if (P^.NbG1 > 0) and (Pas <> 0) then
  begin
    SetLength(Bouts, P^.NbG1);
    for i := 1 to P^.NbG1 do Bouts[i - 1] := C(Round(Mesure_(P^.Pt1[i]) / Pas) * Pas) + Tiret + ' ';
    ListePoints('\draw' + Options(S) + ' ', Bouts, ';');
  end;
  if not P^.EGD.Achiffrer then Exit;
  Coul := NomCouleur(P^.EGD.couleurRVB);
  if Coul = 'black' then Coul := '';
  for i := 1 to P^.NbChif do
  begin
    T := P^.texte[i];
    Val(StringReplace(T, ',', '.', []), V, Code);
    if Code <> 0 then Continue;
    Ligne('\draw' + Options(Coul) + ' ' + C(V) + ' node[' + PlaceChiffre(P^.directionAxe) +
      ', font=\footnotesize] {$' + T + '$}' + Tiret + ';');
  end;
end;

{ ---------- ensemble ---------- }

procedure TExportTikz.Objet(num: Integer);
var
  P: PsimpleAdessiner;
  n: Integer;
begin
  P := PsimpleAdessiner(Bloc^.EL[num]);
  if P = nil then Exit;
  n := P^.EnuCdr;
  if n > 0 then
  begin { dessin limité à un cadre de la figure }
    if Bloc^.cadre[n].cadreHS then Exit;
    Ligne('\begin{scope}');
    Ligne('\clip ' + Coord(fig^.CR1(n), fig^.CR2(n)) + ' rectangle ' +
      Coord(fig^.CR3(n), fig^.CR4(n)) + ';');
  end;
  case P^.typ of
    typ_point: Point_(num, PpointAdessiner(P));
    typ_ligne: Segment(num, P);
    typ_cercle: Cercle(num, P);
    typ_courbe: Courbe(num, PcourbeAdessiner(P));
    typ_rectangle, typ_cadre: Rectangle_(num, P);
    typ_repere: Repere(num, PrepereAdessiner(P));
    typ_polygone:
      if fig^.OC[num].genre = ge_demiPlan then DemiPlan(num, PpolygoneAdessiner(P))
      else Polygone(num, PpolygoneAdessiner(P));
    typ_arc: Arc_(num, ParcAdessiner(P));
    typ_droiteGraduee: DroiteGraduee(num, PdroitegradueeAdessiner(P));
  end;
  if n > 0 then Ligne('\end{scope}');
end;

procedure TExportTikz.Affichages(Dernier: Integer; Sortie: TStringList);
var
  Textes: TTextesAffichages;
  i, N: Integer;
begin
  Textes := nil;
  for i := premOC to Dernier do
    if (Bloc^.EL[i] <> nil) and dansZoneDesAffichages(fig^.OC[i]) then
      with PaffichageAdessiner(Bloc^.EL[i])^ do
      begin
        if Trim(texteAafficher) = '' then Continue;
        N := Length(Textes);
        SetLength(Textes, N + 1);
        Textes[N].X := xG; Textes[N].Y := yH; Textes[N].Largeur := largeurAffichage;
        Textes[N].Texte := texteAafficher;
        Textes[N].Couleur := EGD.couleurRVB;
      end;
  EcritAffichages(Textes, Coord(XMin, YMax), (XMax - XMin) * Unite, Sortie);
end;

procedure TExportTikz.Ecrit(Sortie: TStringList);
var
  i, Dernier: Integer;
  Textes: TStringList;
  Bibliotheques, S: string;
begin
  Mesure;
  Textes := TStringList.Create;
  try
    with fig^ do
      if historiqueEnCours then Dernier := listeHistorique[posDansListeHistorique] else Dernier := NbOC;
    { même ordre que dessineFigure : Roxy, les objets, puis les points par-dessus }
    Objet(4);
    for i := premOC to Dernier do
      if (Bloc^.EL[i] <> nil) and (fig^.OC[i].genre <> ge_point) and not dansZoneDesAffichages(fig^.OC[i]) then
        Objet(i);
    for i := premOC to Dernier do
      if (Bloc^.EL[i] <> nil) and (fig^.OC[i].genre = ge_point) then Objet(i);
    Affichages(Dernier, Textes);
    if CouleurFond <> BlancCR then S := NomCouleur(CouleurFond) else S := '';

    Sortie.Add('% Figure exportée par Géoplace');
    Sortie.Add('% Préambule du document : \usepackage{tikz}');
    Sortie.Add('% Pour changer la taille du dessin, modifier x=... et y=... ci-dessous');
    { babel : sans elle, les signes ; et : du français gênent TikZ avec pdflatex }
    Bibliotheques := 'babel';
    if AvecMotifs then Bibliotheques := Bibliotheques + ',patterns';
    Sortie.Add('\usetikzlibrary{' + Bibliotheques + '}%');
    if EnCm then Sortie.Add('\begin{tikzpicture}[x=1cm, y=1cm, line join=round, inner sep=2pt]')
    else Sortie.Add('\begin{tikzpicture}[x=' + Nombre(Unite, 4) + 'cm, y=' + Nombre(Unite, 4) +
      'cm, line join=round, inner sep=2pt]');
    if EnCm then
      Sortie.Add('  % coordonnées en cm : celles de la figure sont trop grandes pour TeX');
    for i := 0 to Couleurs.Count - 1 do
      Sortie.Add('  \definecolor{' + Couleurs.Names[i] + '}{RGB}{' + Couleurs.ValueFromIndex[i] + '}');
    Sortie.AddStrings(Points);
    Sortie.Add('  \begin{scope}');
    Sortie.Add('  \clip ' + Coord(XMin, YMin) + ' rectangle ' + Coord(XMax, YMax) + ';');
    if S <> '' then
      Sortie.Add('  \fill[' + S + '] ' + Coord(XMin, YMin) + ' rectangle ' + Coord(XMax, YMax) + ';');
    if fig^.bitmapDeFond <> nil then Sortie.Add('  % l''image de fond n''est pas exportée');
    if fig^.tracesArafraichir <> nil then Sortie.Add('  % les traces ne sont pas exportées');
    Sortie.AddStrings(Corps);
    Sortie.Add('  \end{scope}');
    Sortie.AddStrings(Textes);
    Sortie.Add('\end{tikzpicture}%');
    SansCommentaires(Sortie);
  finally
    Textes.Free;
  end;
end;

function CodeTikz(fig: PfigureGeoplan; const Options: TOptionsTikz): string;
begin
  if fig^.blocAdessiner = nil then Result := '' else Result := CodeDe(TExportTikz.Create(fig, Options));
end;

function EcritTikz(fig: PfigureGeoplan; const NomFichier: string): Boolean;
var
  Options: TOptionsTikz;
begin
  Options.LargeurCm := 0;
  Options.Commentaires := True;
  Result := EnregistreCode(CodeTikz(fig, Options), NomFichier);
end;

end.
