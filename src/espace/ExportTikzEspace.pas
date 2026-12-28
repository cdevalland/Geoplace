{ ExportTikzEspace : écrit une figure de l'espace sous forme de dessin TikZ lisible, à insérer dans
  un document LaTeX. Voir aussi ExportTikz, son équivalent pour le plan, et TikzCommun.

  La projection de Géospace est parallèle : elle est donnée à TikZ par les images x, y et z des
  vecteurs unitaires du repère, et les points sont déclarés avec leurs trois coordonnées. Les
  segments, arêtes et cercles se réfèrent aux points par leur nom.

  Ce qui est caché est calculé par Géospace, pour la position où la figure est vue : les segments
  sont lus dans les objets préparés pour le dessin (EL, voir GEDesFig), et les limites des arcs
  cachés sont cherchées ici par dichotomie. Les parties cachées ont le style « cache ».

  Les courbes, maillages et hachures sont écrits en centimètres dans le plan du dessin (style
  « ecran »).

  Ne sont pas exportés : les traces, l'image de fond, le bouton et la barre des curseurs. }
unit ExportTikzEspace;

{$mode delphi}{$H+}

interface

uses GEtype, TikzCommun;

{ code TikZ de la partie à copier (les cadres écran doivent être ceux de la copie) }
function CodeTikzEspace(fig: PfigureGeospace; const Options: TOptionsTikz): string;
function EcritTikzEspace(fig: PfigureGeospace; const NomFichier: string): Boolean;

implementation

uses
  Classes, SysUtils, Math, LCLIntf, LCLType, GCconst, BaseType, BaseProc, Gebascal,
  GEcovex0, GEtronc, GEcovex2, GEpreDes, GEanobj, GEDesFig;

const
  { état d'un point d'un cercle ou d'une courbe }
  Absent = 0; Visible = 1; Cache = 2;
  RayonMaxCm = 60;{au-delà, les arcs de TeX manquent de précision : lignes brisées}

type
  TVecteur = record X, Y, Z: Double; end;
  TChaines = array of string;

  { partie d'un segment, entre les paramètres T1 et T2 }
  TMorceau = record
    T1, T2: Double;
    Cachee: Boolean;
  end;

  TSegment = record A, B: string; end;
  TSegments = array of TSegment;

  { point d'une ligne brisée ; Debut : non relié au précédent }
  TPointBrisee = record
    P: TVecteur;
    Etat: Byte;
    Debut: Boolean;
  end;
  TBrisee = array of TPointBrisee;

  { cercle C + U cos t + V sin t, t de 0 à AngleMax }
  TCercle = record
    C, U, V: TVecteur;
    AngleMax: Double;
    Objet: Integer;
    Sauf: Integer;{convexe qui ne cache pas ce cercle : le sien}
    { du côté négatif du plan (N, D), en coordonnées entières, ses points ont l'état Derriere }
    AvecPlan: Boolean;
    N: TVecteur;
    D: Double;
    Derriere: Byte;
  end;

  TExportEspace = class(TTikz)
  private
    fig: PfigureGeospace;
    Bloc: PBlocDessin;
    Tournable: PdessinTournable;
    K: Double;{cm par pixel}
    Diviseur: Double;{des coordonnées, si celles de la figure sont trop grandes ou trop petites pour TeX}
    Decimales: Integer;
    XMin, XMax, YMin, YMax: Double;{cadre du dessin en cm ; l'origine est celle du repère}
    { coordonnées }
    function Ecran(const P: TVecteur): TPointReel;
    function Coord(const P: TVecteur): string;
    function CoordEcran(const Q: TPointReel): string;
    procedure Mesure;
    { points }
    function RefPoint(num: Integer): string;
    function RefEn(num: Integer; const P: TVecteur): string;
    { objets }
    function Phrase(num: Integer): string;
    function Trait(const GD: TgroupeDessin): string;
    function CachePar(X, Y, Z: Double; Sauf: Integer): Boolean;
    function Morceaux(const L: TligneEmiettee; const A, B: TVecteur): TArray<TMorceau>;
    procedure Decoupe(num: Integer; const L: TligneEmiettee; const P1, P2: Tpoint3DEntier;
      AEcran: Boolean; var Vus, Caches: TSegments);
    procedure Traits(const Style: string; const Vus, Caches: TSegments; AEcran: Boolean);
    function EtatSurCercle(const G: TCercle; T: Double): Byte;
    procedure Arcs(const G: TCercle; const Centre: string; var Vus, Caches: TChaines;
      var Rotation: string; const Style: string);
    procedure DessineCercle(const G: TCercle; const Style: string);
    procedure Brisee(var L: TBrisee; const Style: string; Sauf, Epaisseur, Couleur: Integer);
    procedure Marques(const Bouts: TChaines; Couleur, Epaisseur: Integer);
    procedure Point_(num: Integer);
    procedure Segment(num: Integer);
    procedure Axe(num: Integer);
    procedure Polyedre(num: Integer);
    procedure CercleOuArc(num: Integer);
    procedure Courbe(num: Integer);
    procedure Sphere(num: Integer);
    procedure Cone(num: Integer);
    procedure Maillage(num: Integer);
    procedure Objet(num: Integer);
    procedure Affichages(Dernier: Integer; Sortie: TStringList);
  public
    constructor Create(AFig: PfigureGeospace; const Options: TOptionsTikz);
    procedure Ecrit(Sortie: TStringList); override;
  end;

{ ---------- vecteurs ---------- }

function Vecteur(X, Y, Z: Double): TVecteur;
begin
  Result.X := X; Result.Y := Y; Result.Z := Z;
end;

{ A + s U + t V }
function Combine(const A, U, V: TVecteur; s, t: Double): TVecteur;
begin
  Result.X := A.X + s * U.X + t * V.X;
  Result.Y := A.Y + s * U.Y + t * V.Y;
  Result.Z := A.Z + s * U.Z + t * V.Z;
end;

{ A + t (B - A) }
function Entre(const A, B: TVecteur; t: Double): TVecteur;
begin
  Result := Combine(A, B, A, t, -t);
end;

procedure Ajoute(var L: TChaines; const S: string);
begin
  SetLength(L, Length(L) + 1);
  L[High(L)] := S;
end;

procedure AjouteSegment(var L: TSegments; const A, B: string);
begin
  if A = B then Exit;
  SetLength(L, Length(L) + 1);
  L[High(L)].A := A;
  L[High(L)].B := B;
end;

{ ---------- coordonnées ---------- }

constructor TExportEspace.Create(AFig: PfigureGeospace; const Options: TOptionsTikz);
begin
  inherited Create(Options);
  fig := AFig;
  Bloc := PBlocDessin(fig^.blocAdessiner);
  Tournable := PdessinTournable(fig^.dessinTournable);
  Grossi := fig^.AvoirDeLoin;
  if fig^.chaineCouleurFond <> '' then CouleurFond := fig^.couleurFondParTexte
  else CouleurFond := fig^.couleurFond;
end;

function DeTournable(fig: PfigureGeospace; const P: Tpoint3DEntier): TVecteur;
begin
  Result := Vecteur(P.x / fig^.coefReelsEntiers, P.y / fig^.coefReelsEntiers, P.z / fig^.coefReelsEntiers);
end;

{ position en cm dans le plan du dessin }
function TExportEspace.Ecran(const P: TVecteur): TPointReel;
begin
  with fig^ do
  begin
    Result.X := (P.X * coefHx + P.Y * coefHy + P.Z * coefHz) * coefReelsEntiers * K;
    Result.Y := -(P.X * coefVx + P.Y * coefVy + P.Z * coefVz) * coefReelsEntiers * K;
  end;
end;

function TExportEspace.Coord(const P: TVecteur): string;
begin
  Result := '(' + Nombre(P.X / Diviseur, Decimales) + ',' + Nombre(P.Y / Diviseur, Decimales) + ',' +
    Nombre(P.Z / Diviseur, Decimales) + ')';
end;

function TExportEspace.CoordEcran(const Q: TPointReel): string;
begin
  Result := '(' + Nombre(Q.X, 3) + ',' + Nombre(Q.Y, 3) + ')';
end;

procedure TExportEspace.Mesure;
var
  Largeur, Unite: Double;
begin
  with Bloc^.cadreGraphique do
  begin
    Largeur := Right - Left;
    K := CmParPixel;
    if Choix.LargeurCm > 0 then K := Choix.LargeurCm / Largeur
    else if Largeur * K > LargeurMaxCm then K := LargeurMaxCm / Largeur;
    XMin := (Left - fig^.XorigEcr) * K; XMax := (Right - fig^.XorigEcr) * K;
    YMin := (fig^.YorigEcr - Bottom) * K; YMax := (fig^.YorigEcr - Top) * K;
  end;
  Unite := fig^.coefReelsPixels * K;
  Diviseur := 1;
  if (Unite < 0.01) or (Unite > 100) then Diviseur := IntPower(10, -Floor(Log10(Unite)));
  Decimales := EnsureRange(Ceil(Log10(Unite * Diviseur / 0.002)), 0, 6);{0,02 mm près}
end;

{ ---------- points ---------- }

function TExportEspace.Phrase(num: Integer): string;
begin
  Result := Commentaire(phraseObjetSansAttributs(fig, num));
end;

{ (A) : déclare le point num au premier appel ; '' s'il n'existe pas ou est trop loin }
function TExportEspace.RefPoint(num: Integer): string;
var
  P: TVecteur;
begin
  Result := '';
  with fig^ do
  begin
    if (num < 1) or (num > NbOC) or (OC[num].genre <> ge_point) or OC[num].HS then Exit;
    P := Vecteur(CR1(num), CR2(num), CR3(num));
    if dehors(P.X) or dehors(P.Y) or dehors(P.Z) then Exit;
    if NomsPoints[num] = '' then
      Points.Add(TrimRight('  \coordinate (' + NomCoordonnee(num, nomOC(num)) + ') at ' + Coord(P) + '; ' + Phrase(num)));
  end;
  Result := '(' + NomsPoints[num] + ')';
end;

{ point de la figure qui est en P : un antécédent de l'objet num, ou un point dessiné ; à défaut
  les coordonnées }
function TExportEspace.RefEn(num: Integer; const P: TVecteur): string;
var
  i: Integer;
  Ecart: Double;

  function Essaie(n: Integer): Boolean;
  begin
    Result := False;
    with fig^ do
      if (n >= 1) and (n <= NbOC) and (OC[n].genre = ge_point) and not OC[n].HS and
        (Abs(CR1(n) - P.X) < Ecart) and (Abs(CR2(n) - P.Y) < Ecart) and (Abs(CR3(n) - P.Z) < Ecart) then
      begin
        RefEn := RefPoint(n);
        Result := NomsPoints[n] <> '';
      end;
  end;

begin
  Ecart := 3 / fig^.coefReelsEntiers;{les objets tournables ont des coordonnées entières}
  with fig^, OC[num] do
    for i := 0 to noAN - 1 do if Essaie(AN[nuAN + i]) then Exit;
  for i := premDessinable to fig^.NbOC do
    if (Bloc^.EL[i] <> nil) and Essaie(i) then Exit;
  Result := Coord(P);
end;

function TExportEspace.Trait(const GD: TgroupeDessin): string;
var
  G: TgroupeDessin;
begin
  G := GD;
  Result := StyleTrait(G.couleurRVB, G.epaisseurCrayon, G.styleCrayon <> PS_SOLID);
end;

{ ---------- segments ---------- }

{ parties visibles et cachées du segment AB. Celles de moins de 1,5 pixel, dues aux marges prises
  par GEcovex0, sont réunies à leurs voisines }
function TExportEspace.Morceaux(const L: TligneEmiettee; const A, B: TVecteur): TArray<TMorceau>;
var
  PA, PB: TPointReel;
  DX, DY, L2, T, Mini: Double;
  i, n: Integer;
  Cachee: Boolean;
begin
  Result := nil;
  if L.NbBouts = 0 then Exit;
  PA := Ecran(A); PB := Ecran(B);
  DX := (PB.X - PA.X) / K; DY := (PB.Y - PA.Y) / K;{pixels}
  L2 := DX * DX + DY * DY;
  if L2 < 0.25 then Exit;
  Mini := 1.5 / Sqrt(L2);
  SetLength(Result, L.NbBouts);
  n := 0;
  Cachee := L.debutCache;
  T := 0;
  for i := 1 to L.NbBouts do
  begin
    Result[n].T1 := T;
    if i = L.NbBouts then T := 1
    else T := EnsureRange(((L.Xec[i] - fig^.XorigEcr - PA.X / K) * DX + (L.Yec[i] - fig^.YorigEcr + PA.Y / K) * -DY) / L2, T, 1);
    Result[n].T2 := T;
    Result[n].Cachee := Cachee;
    Cachee := not Cachee;
    if (Result[n].T2 - Result[n].T1 < Mini) and (L.NbBouts > 1) then
    begin
      T := Result[n].T1;{abandonné : le suivant commence plus tôt}
      Continue;
    end;
    if (n > 0) and (Result[n - 1].Cachee = Result[n].Cachee) then Result[n - 1].T2 := Result[n].T2
    else Inc(n);
  end;
  SetLength(Result, n);
  if n > 0 then Result[n - 1].T2 := 1;
end;

procedure TExportEspace.Decoupe(num: Integer; const L: TligneEmiettee; const P1, P2: Tpoint3DEntier;
  AEcran: Boolean; var Vus, Caches: TSegments);
var
  A, B: TVecteur;
  RA, RB: string;
  M: TMorceau;

  { barycentre : l'écriture (A)!t!(B) de calc ne passe pas avec le français de babel }
  function PointEn(T: Double): string;
  begin
    if AEcran then Result := CoordEcran(Ecran(Entre(A, B, T)))
    else if T <= 0 then Result := RA
    else if T >= 1 then Result := RB
    else if (Pos(',', RA) = 0) and (Pos(',', RB) = 0) then Result := '($' + Nombre(1 - T, 4) + '*' + RA + '+' + Nombre(T, 4) + '*' + RB + '$)'
    else Result := Coord(Entre(A, B, T));
  end;

begin
  A := DeTournable(fig, P1);
  B := DeTournable(fig, P2);
  if not AEcran then
  begin
    RA := RefEn(num, A);
    RB := RefEn(num, B);
  end;
  for M in Morceaux(L, A, B) do
    if not M.Cachee then AjouteSegment(Vus, PointEn(M.T1), PointEn(M.T2))
    else if fig^.partiesCacheesEnPointille then AjouteSegment(Caches, PointEn(M.T1), PointEn(M.T2));
end;

{ met bout à bout les segments qui ont une extrémité commune : (A) -- (B) -- (C) -- cycle }
function Chainons(L: TSegments): TChaines;
var
  i, j, n: Integer;
  Debut, Fin, S: string;
  Trouve: Boolean;
begin
  Result := nil;
  n := Length(L);
  while n > 0 do
  begin
    Debut := L[0].A; Fin := L[0].B;
    S := Debut + ' -- ' + Fin;
    for i := 1 to n - 1 do L[i - 1] := L[i];
    Dec(n);
    repeat
      Trouve := False;
      for i := 0 to n - 1 do
      begin
        if L[i].A = Fin then Fin := L[i].B
        else if L[i].B = Fin then Fin := L[i].A
        else Continue;
        Trouve := True;
        for j := i + 1 to n - 1 do L[j - 1] := L[j];
        Dec(n);
        if Fin = Debut then S := S + ' -- cycle' else S := S + ' -- ' + Fin;
        Break;
      end;
    until not Trouve or (Fin = Debut);
    Ajoute(Result, S + ' ');
  end;
end;

procedure TExportEspace.Traits(const Style: string; const Vus, Caches: TSegments; AEcran: Boolean);

  procedure Ecrit(const L: TSegments; Cachee: Boolean);
  var
    S: string;
    Bouts: TChaines;
  begin
    if L = nil then Exit;
    S := '';
    if AEcran then S := 'ecran';
    Option(S, Style);
    if Cachee then Option(S, 'cache');
    Bouts := Chainons(L);
    Bouts[High(Bouts)] := TrimRight(Bouts[High(Bouts)]);
    ListePoints('\draw' + Options(S) + ' ', Bouts, ';');
  end;

begin
  Ecrit(Caches, True);
  Ecrit(Vus, False);
end;

{ ---------- parties cachées des cercles et des courbes ---------- }

{ point caché par un objet opaque autre que le convexe Sauf ; coordonnées entières }
function TExportEspace.CachePar(X, Y, Z: Double; Sauf: Integer): Boolean;
var
  i, n: Integer;
  P: PobjetConvexe;
begin
  Result := False;
  with fig^, PblocConvexe(blocConvexe)^ do
    for i := 1 to NbObjetsCachants do
    begin
      n := numConvexeCachant[i];
      if n = Sauf then Continue;
      P := convexe[n];
      case P^.typeConvexe of
        typCvx_polyedre: Result := PpolyedreConvexe(P)^.cachePoint(X, Y, Z);
        typCvx_cercle: Result := PcercleConvexe(P)^.cachePoint(X, Y, Z);
        typCvx_sphere: Result := PsphereConvexe(P)^.cachePoint(X, Y, Z);
        typCvx_troncDeCone: Result := PtroncDeConeConvexe(P)^.cachePoint(X, Y, Z);
        typCvx_patronPolyedre: Result := PpatronPolyedreConvexe(P)^.cachePoint(X, Y, Z);
        typCvx_calotte: Result := PcalotteConvexe(P)^.cachePoint(X, Y, Z);
      end;
      if Result then Exit;
    end;
end;

function TExportEspace.EtatSurCercle(const G: TCercle; T: Double): Byte;
var
  P: TVecteur;
  c: Double;
  Limite: Integer;
begin
  P := Combine(G.C, G.U, G.V, Cos(T), Sin(T));
  with fig^ do
  begin
    if dehors(P.X) or dehors(P.Y) or dehors(P.Z) then Exit(Absent);
    Limite := OC[G.Objet].nuCdr;
    if (Limite <> 0) and not OC[Limite].HS and not calculPointLimite(fig, Limite, P.X, P.Y, P.Z) then Exit(Absent);
    c := coefReelsEntiers;
    if G.AvecPlan and (c * (G.N.X * P.X + G.N.Y * P.Y + G.N.Z * P.Z) + G.D < -1) then Result := G.Derriere
    else if CachePar(c * P.X, c * P.Y, c * P.Z, G.Sauf) then Result := Cache
    else Result := Visible;
    if (Result = Cache) and not partiesCacheesEnPointille then Result := Absent;
  end;
end;

{ arcs visibles et cachés d'un cercle vu en projection : une ellipse, dont on cherche les axes.
  Centre : référence au centre, ou '' pour des arcs écrits en cm dans le plan du dessin (hachures) }
procedure TExportEspace.Arcs(const G: TCercle; const Centre: string; var Vus, Caches: TChaines;
  var Rotation: string; const Style: string);
var
  C, U, V, A, B, C2: TPointReel;
  T0, Alpha, RA, RB, Sens, Pas, T1, T2: Double;
  N, i, Depart, NbArcs: Integer;
  E: array of Byte;
  Bornes: array of record T1, T2: Double; Etat: Byte; end;
  Boucle, Rond: Boolean;
  L: TBrisee;

  function Vect(const W: TVecteur): TPointReel;
  begin
    Result := Ecran(W);
  end;

  { entre deux échantillons d'états différents }
  function Limite(T1, T2: Double; E1: Byte): Double;
  var
    j: Integer;
  begin
    for j := 1 to 18 do
    begin
      Result := (T1 + T2) / 2;
      if EtatSurCercle(G, Result) = E1 then T1 := Result else T2 := Result;
    end;
    Result := (T1 + T2) / 2;
  end;

  function Phi(T: Double): Double;{angle dans l'ellipse, en degrés}
  begin
    Result := RadToDeg(Sens * (T - T0));
  end;

  function Unite(R: Double): string;
  begin
    Result := Nombre(R, 3);
    if Centre <> '' then Result := Result + 'cm';
  end;

  function Rayons: string;
  begin
    if Rond then Result := 'radius=' + Unite(RA)
    else Result := 'x radius=' + Unite(RA) + ', y radius=' + Unite(RB);
  end;

  procedure Ecrit(T1, T2: Double; Etat: Byte);
  var
    S: string;
    P1, P2, Tour: Double;
    Q: TPointReel;
  begin
    P1 := Phi(T1); P2 := Phi(T2);
    if P1 > P2 then begin Tour := P1; P1 := P2; P2 := Tour; end;
    Tour := 360 * Floor(P1 / 360);
    P1 := P1 - Tour; P2 := P2 - Tour;
    if P1 >= 180 then begin P1 := P1 - 360; P2 := P2 - 360; end;
    if Centre = '' then
    begin
      Q.X := C2.X + RA * Cos(DegToRad(P1)); Q.Y := C2.Y + RB * Sin(DegToRad(P1));
      S := CoordEcran(Q);
    end
    else if Rond then S := Centre + ' +(' + Nombre(P1, 2) + ':' + Unite(RA) + ')'
    else S := Centre + ' +(' + Nombre(P1, 2) + ':' + Unite(RA) + ' and ' + Unite(RB) + ')';
    S := S + ' arc[start angle=' + Nombre(P1, 2) + ', end angle=' + Nombre(P2, 2) + ', ' + Rayons + '] ';
    if Etat = Visible then Ajoute(Vus, S) else Ajoute(Caches, S);
  end;

  procedure Entier_(Etat: Byte);
  var
    S: string;
  begin
    if Centre = '' then S := CoordEcran(C2) else S := Centre;
    if Rond then S := S + ' circle[' else S := S + ' ellipse[';
    S := S + Rayons + '] ';
    if Etat = Visible then Ajoute(Vus, S) else Ajoute(Caches, S);
  end;

begin
  Rotation := '';
  C := Ecran(G.C); U := Vect(G.U); V := Vect(G.V);
  T0 := 0.5 * ArcTan2(2 * (U.X * V.X + U.Y * V.Y), Sqr(U.X) + Sqr(U.Y) - Sqr(V.X) - Sqr(V.Y));
  A.X := U.X * Cos(T0) + V.X * Sin(T0); A.Y := U.Y * Cos(T0) + V.Y * Sin(T0);
  B.X := V.X * Cos(T0) - U.X * Sin(T0); B.Y := V.Y * Cos(T0) - U.Y * Sin(T0);
  RA := Hypot(A.X, A.Y); RB := Max(Hypot(B.X, B.Y), 0.001);
  if A.X * B.Y - A.Y * B.X < 0 then Sens := -1 else Sens := 1;
  Rond := RA - RB < 0.002;
  Boucle := G.AngleMax > 2 * Pi - 1E-6;
  if Rond then
  begin { un cercle n'a pas besoin d'être tourné : l'angle est compté depuis l'horizontale }
    T0 := T0 - Sens * ArcTan2(A.Y, A.X);
    Alpha := 0;
  end
  else
  begin
    Alpha := ArcTan2(A.Y, A.X);
    if Alpha > Pi / 2 + 1E-9 then Alpha := Alpha - Pi else if Alpha <= -Pi / 2 + 1E-9 then Alpha := Alpha + Pi;
    if Abs(Alpha - ArcTan2(A.Y, A.X)) > 1 then T0 := T0 + Pi;
    if Abs(RadToDeg(Alpha)) >= 0.005 then Rotation := Nombre(RadToDeg(Alpha), 2);
  end;
  C2.X := C.X * Cos(Alpha) + C.Y * Sin(Alpha);
  C2.Y := C.Y * Cos(Alpha) - C.X * Sin(Alpha);
  N := EnsureRange(Round(RA / K / 2), 120, 720);
  Pas := G.AngleMax / N;
  if RA > RayonMaxCm then
  begin
    N := EnsureRange(Ceil(G.AngleMax / Sqrt(0.016 / RA)), N, 5000);
    SetLength(L, N + 1);
    for i := 0 to N do
    begin
      L[i].P := Combine(G.C, G.U, G.V, Cos(G.AngleMax * i / N), Sin(G.AngleMax * i / N));
      L[i].Etat := EtatSurCercle(G, G.AngleMax * i / N);
      L[i].Debut := i = 0;
    end;
    Brisee(L, Style, G.Sauf, 0, 0);
    Exit;
  end;
  SetLength(E, N + 1);
  for i := 0 to N do E[i] := EtatSurCercle(G, i * Pas);
  { un cercle entier est parcouru à partir d'un changement d'état }
  Depart := 0;
  if Boucle then
  begin
    E[N] := E[0];
    while (Depart < N) and (E[Depart + 1] = E[Depart]) do Inc(Depart);
    if Depart = N then
    begin
      if E[0] <> Absent then Entier_(E[0]);
      Exit;
    end;
    T1 := Limite(Depart * Pas, (Depart + 1) * Pas, E[Depart]);
    Inc(Depart);
  end
  else T1 := 0;
  { arcs d'états différents, bout à bout }
  Bornes := nil;
  NbArcs := 0;
  for i := Depart to Depart + N - 1 do
  begin
    if not Boucle and (i = N) then Break;
    if (E[i mod N] = E[(i + 1) mod (N + Ord(not Boucle))]) and not (not Boucle and (i = N - 1)) and
      not (Boucle and (i = Depart + N - 1)) then Continue;
    if not Boucle and (i = N - 1) and (E[N - 1] = E[N]) then T2 := G.AngleMax
    else T2 := Limite(i * Pas, (i + 1) * Pas, E[i mod N]);
    { les morceaux de moins de 1,5 pixel sont réunis au précédent }
    if (NbArcs > 0) and (((T2 - T1) * RA / K < 1.5) or (Bornes[NbArcs - 1].Etat = E[i mod N])) then
      Bornes[NbArcs - 1].T2 := T2
    else
    begin
      SetLength(Bornes, NbArcs + 1);
      Bornes[NbArcs].T1 := T1; Bornes[NbArcs].T2 := T2; Bornes[NbArcs].Etat := E[i mod N];
      Inc(NbArcs);
    end;
    T1 := T2;
  end;
  if Boucle and (NbArcs = 1) then
  begin
    if Bornes[0].Etat <> Absent then Entier_(Bornes[0].Etat);
    Exit;
  end;
  for i := 0 to NbArcs - 1 do
    if Bornes[i].Etat <> Absent then Ecrit(Bornes[i].T1, Bornes[i].T2, Bornes[i].Etat);
end;

procedure TExportEspace.DessineCercle(const G: TCercle; const Style: string);
var
  Vus, Caches: TChaines;
  Centre, Rotation: string;

  procedure Ecrit(const L: TChaines; Cachee: Boolean);
  var
    S: string;
  begin
    if L = nil then Exit;
    S := Style;
    if Cachee then Option(S, 'cache');
    if Rotation <> '' then Option(S, 'rotate around={' + Rotation + ':' + Centre + '}');
    L[High(L)] := TrimRight(L[High(L)]);
    ListePoints('\draw' + Options(S) + ' ', L, ';');
  end;

begin
  Vus := nil; Caches := nil;
  Centre := RefEn(G.Objet, G.C);
  Arcs(G, Centre, Vus, Caches, Rotation, Style);
  Ecrit(Caches, True);
  Ecrit(Vus, False);
end;

{ points isolés d'une courbe }
procedure TExportEspace.Marques(const Bouts: TChaines; Couleur, Epaisseur: Integer);
var
  S, Taille: string;
begin
  if Bouts = nil then Exit;
  if Epaisseur > 1 then Taille := '0.8pt' else Taille := '0.5pt';
  S := 'ecran';
  Option(S, CouleurSaufNoir(Couleur));
  ListePoints('\draw' + Options(S) + ' plot[only marks, mark size=' + Taille + ', mark=*] coordinates {', Bouts, '};');
end;

{ ligne brisée, coupée là où elle passe derrière un objet ; un point sans voisin est marqué si
  Epaisseur > 0 }
procedure TExportEspace.Brisee(var L: TBrisee; const Style: string; Sauf, Epaisseur, Couleur: Integer);
var
  Suite: TPointsReels;
  Isoles: TChaines;
  i: Integer;
  T: TVecteur;

  procedure Prolonge(const P: TVecteur);
  begin
    SetLength(Suite, Length(Suite) + 1);
    Suite[High(Suite)] := Ecran(P);
  end;

  procedure VideSuite(Etat: Byte);
  var
    Garde: TGarde;
    Bouts: TChaines;
    j, n: Integer;
    S: string;
    X1, X2, Y1, Y2: Double;
  begin
    if (Length(Suite) >= 2) and (Etat <> Absent) then
    begin
      X1 := Suite[0].X; X2 := X1; Y1 := Suite[0].Y; Y2 := Y1;
      for j := 1 to High(Suite) do
      begin
        X1 := Min(X1, Suite[j].X); X2 := Max(X2, Suite[j].X);
        Y1 := Min(Y1, Suite[j].Y); Y2 := Max(Y2, Suite[j].Y);
      end;
      if (X2 >= XMin) and (X1 <= XMax) and (Y2 >= YMin) and (Y1 <= YMax) then
      begin
        SetLength(Garde, Length(Suite));
        for j := 0 to High(Garde) do Garde[j] := False;
        Simplifie(Suite, 0, High(Suite), 0.15 * K, Garde);
        SetLength(Bouts, Length(Suite));
        n := 0;
        for j := 0 to High(Suite) do
          if Garde[j] then
          begin
            Bouts[n] := CoordEcran(Suite[j]) + ' ';
            if (n > 0) and (Bouts[n] = Bouts[n - 1]) then Continue;
            Inc(n);
          end;
        SetLength(Bouts, n);
        S := 'ecran';
        Option(S, Style);
        if Etat = Cache then Option(S, 'cache');
        if n = 2 then Ligne('\draw' + Options(S) + ' ' + Bouts[0] + '-- ' + TrimRight(Bouts[1]) + ';')
        else if n > 2 then
        begin
          Bouts[n - 1] := TrimRight(Bouts[n - 1]);
          ListePoints('\draw' + Options(S) + ' plot coordinates {', Bouts, '};');
        end;
      end;
    end
    else if (Length(Suite) = 1) and (Etat = Visible) and (Epaisseur > 0) then
      Ajoute(Isoles, CoordEcran(Suite[0]) + ' ');
    Suite := nil;
  end;

  { passage d'un état à l'autre entre les points i - 1 et i }
  function Passage: TVecteur;
  var
    j: Integer;
    T1, T2, M, c: Double;
    Avant: Boolean;
  begin
    Result := Entre(L[i - 1].P, L[i].P, 0.5);
    if (L[i - 1].Etat = Absent) or (L[i].Etat = Absent) then Exit;
    T1 := 0; T2 := 1; c := fig^.coefReelsEntiers;
    Avant := L[i - 1].Etat = Cache;
    for j := 1 to 12 do
    begin
      M := (T1 + T2) / 2;
      Result := Entre(L[i - 1].P, L[i].P, M);
      if CachePar(c * Result.X, c * Result.Y, c * Result.Z, Sauf) = Avant then T1 := M else T2 := M;
    end;
  end;

begin
  Suite := nil; Isoles := nil;
  if L = nil then Exit;
  for i := 0 to High(L) do
  begin
    if (L[i].Etat = Cache) and not fig^.partiesCacheesEnPointille then L[i].Etat := Absent;
    if i > 0 then
      if L[i].Debut then VideSuite(L[i - 1].Etat)
      else if L[i].Etat <> L[i - 1].Etat then
      begin
        T := Passage;
        if L[i - 1].Etat <> Absent then Prolonge(T);
        VideSuite(L[i - 1].Etat);
        if L[i].Etat <> Absent then Prolonge(T);
      end;
    if L[i].Etat <> Absent then Prolonge(L[i].P);
  end;
  VideSuite(L[High(L)].Etat);
  Marques(Isoles, Couleur, Epaisseur);
end;

{ ---------- objets ---------- }

procedure TExportEspace.Point_(num: Integer);
var
  P: PpointAdessiner;
  Ref, Nom: string;
  Place: TPlaceNom;
begin
  P := PpointAdessiner(Bloc^.EL[num]);
  Ref := RefPoint(num);
  if Ref = '' then Exit;
  Place.Dessus := P^.EGD.nomAuDessus; Place.Dessous := P^.EGD.nomAuDessous;
  Place.Gauche := P^.EGD.nomAgauche; Place.Droite := P^.EGD.nomADroite;
  Place.MoitieBasse := P^.Pt.y > fig^.hautCadre div 2;
  Place.MoitieDroite := P^.Pt.x > fig^.largCadre div 2;
  if P^.EGD.Anommer and fig^.OkLettres then Nom := P^.nomD else Nom := '';
  MarqueEtNom(Ref, P^.EGD.couleurRVB, P^.EGD.epaisseurMarque, Nom, P^.avecAlias, Place);
end;

procedure TExportEspace.Segment(num: Integer);
var
  P: PsegmentAdessiner;
  Vus, Caches: TSegments;
begin
  P := PsegmentAdessiner(Bloc^.EL[num]);
  Vus := nil; Caches := nil;
  with PligneTournable(Tournable^.ELT[num])^ do
    Decoupe(num, P^.ligneEmiettee, P1T, P2T, False, Vus, Caches);
  if (Vus = nil) and (Caches = nil) then Exit;
  Ligne(Phrase(num));
  Traits(Trait(P^.EGD), Vus, Caches, False);
end;

{ axe du repère ou droite graduée ; une graduation est un point }
procedure TExportEspace.Axe(num: Integer);
var
  P: PdroiteGradueeAdessiner;
  T: PdroiteGradueeTournable;
  Vus, Caches: TSegments;
  Bouts: TChaines;
  i, Premier: Integer;
  S, Rayon, Place, V: string;
  Q: TPointReel;
  R: TVecteur;
  Entiers: Boolean;

  function Rang(i: Integer): Double;{abscisse sur un axe du repère}
  begin
    with T^.PtT[i] do Result := (x + y + z) / fig^.coefReelsEntiers;
  end;

begin
  P := PdroiteGradueeAdessiner(Bloc^.EL[num]);
  T := PdroiteGradueeTournable(Tournable^.ELT[num]);
  Vus := nil; Caches := nil;
  Decoupe(num, P^.ligneEmiettee, T^.P1, T^.P2, False, Vus, Caches);
  Ligne(Phrase(num));
  Traits(Trait(P^.EGD), Vus, Caches, False);
  if P^.EGD.Agraduer and (P^.NbGrD > 0) then
  begin
    if P^.EGD.epaisseurCrayon > 1 then Rayon := '1.1pt' else Rayon := '0.8pt';
    Bouts := nil;
    for i := 1 to P^.NbGrD do
      if fig^.filDeFer or (fig^.NbObjetsCachants = 0) or fig^.partiesCacheesEnPointille or not P^.grcache[i] then
        Ajoute(Bouts, Coord(DeTournable(fig, T^.PtT[i])) + ' circle[radius=' + Rayon + '] ');
    { axes du repère gradués par unités entières : boucle }
    Entiers := (num in [numOx, numOy, numOz]) and (Diviseur = 1) and (Length(Bouts) = P^.NbGrD) and (P^.NbGrD > 4);
    Premier := 0;
    if Entiers then Premier := Round(Rang(1));
    for i := 1 to P^.NbGrD do
      if Entiers and (Abs(Rang(i) - Premier - i + 1) > 1E-4) then Entiers := False;
    S := CouleurSaufNoir(P^.EGD.couleurRVB);
    if Entiers then
    begin
      if num = numOx then V := '(\t,0,0)' else if num = numOy then V := '(0,\t,0)' else V := '(0,0,\t)';
      Ligne('\foreach \t in {' + IntToStr(Premier) + ',...,' + IntToStr(Premier + P^.NbGrD - 1) + '} \fill' +
        Options(S) + ' ' + V + ' circle[radius=' + Rayon + '];');
    end
    else if Bouts <> nil then
    begin
      Bouts[High(Bouts)] := TrimRight(Bouts[High(Bouts)]);
      ListePoints('\fill' + Options(S) + ' ', Bouts, ';');
    end;
  end;
  if (P^.nom in ['x', 'y', 'z']) and (P^.nomVisible or fig^.partiesCacheesEnPointille) then
  begin
    R := DeTournable(fig, T^.P2);
    Q := Ecran(R);
    if Q.Y < (YMin + YMax) / 2 then Place := 'below' else Place := 'above';
    if Q.X > (XMin + XMax) / 2 then Place := Place + ' right' else Place := Place + ' left';
    Option(Place, CouleurSaufNoir(P^.EGD.couleurRVB));
    Ligne('\node[' + Place + '] at ' + Coord(R) + ' {$' + P^.nom + '$};');
  end;
end;

{ polyèdre, polygone ou patron ; les faces hachurées sont celles que GEcovex2 a découpées }
procedure TExportEspace.Polyedre(num: Integer);
var
  P: PpolyedreAdessiner;
  T: PpolyedreTournable;
  Cvx: PobjetConvexe;
  Vus, Caches: TSegments;
  i, j, n: Integer;
  S: string;

  function FaceDessinee(k: Integer): Boolean;
  begin
    if fig^.OC[num].genre = ge_patronPolyedre then
      with PpatronPolyedreConvexe(Cvx)^ do
        Result := (not (ferme and not face[k].Alendroit) or fig^.vuePlanIsole) and (T^.faceHachureeT[k]^.NbHT > 0)
    else
      with PpolyedreConvexe(Cvx)^ do
        Result := (casPolygone or face[k].cachante or fig^.vuePlanIsole) and (T^.faceHachureeT[k]^.NbHT > 0);
    if Result and fig^.vuePlanIsole then Result := T^.faceHachureeT[k]^.FHTdansPlanIsole;
  end;

begin
  P := PpolyedreAdessiner(Bloc^.EL[num]);
  T := PpolyedreTournable(Tournable^.ELT[num]);
  Cvx := PblocConvexe(fig^.blocConvexe)^.convexe[fig^.OC[num].nuCvx];
  S := Trait(P^.EGD);
  Ligne(Phrase(num));
  Vus := nil; Caches := nil;
  n := 0;
  for i := 1 to T^.NbFHT do
  begin
    if n >= P^.NbFHD then Break;
    if (T^.faceHachureeT[i] = nil) or not FaceDessinee(i) then Continue;
    Inc(n);
    with P^.faceHachureeD[n]^ do
      for j := 1 to Math.Min(NbHD, T^.faceHachureeT[i]^.NbHT) do
        Decoupe(num, hachureEmiettee[j], T^.faceHachureeT[i]^.H1T[j], T^.faceHachureeT[i]^.H2T[j], True, Vus, Caches);
  end;
  Traits(S, Vus, Caches, True);
  Vus := nil; Caches := nil;
  for i := 1 to P^.NbAr do
    if not P^.areteDHS[i] then Decoupe(num, P^.areteEmiettee[i], T^.P1T[i], T^.P2T[i], False, Vus, Caches);
  Traits(S, Vus, Caches, False);
end;

procedure TExportEspace.CercleOuArc(num: Integer);
var
  P: PcourbeAdessiner;
  T: PcourbeTournable;
  G: TCercle;
  Vus, Caches: TSegments;
  S: string;
  N: TVecteur;
  j: Integer;

  function Produit(const A, B: TVecteur): TVecteur;
  begin
    Result := Vecteur(A.Y * B.Z - A.Z * B.Y, A.Z * B.X - A.X * B.Z, A.X * B.Y - A.Y * B.X);
  end;

begin
  P := PcourbeAdessiner(Bloc^.EL[num]);
  T := PcourbeTournable(Tournable^.ELT[num]);
  G := Default(TCercle);
  G.Objet := num;
  with fig^ do
    if OC[num].genre = ge_cercle then
      with PcercleConvexe(PblocConvexe(blocConvexe)^.convexe[OC[num].nuCvx])^ do
      begin
        G.C := Vecteur(cer_XC, cer_YC, cer_ZC);
        G.U := Vecteur(cer_XP - cer_XC, cer_YP - cer_YC, cer_ZP - cer_ZC);
        N := Vecteur(cer_a, cer_b, cer_c);
        G.AngleMax := 2 * Pi;
        G.Sauf := OC[num].nuCvx;
      end
    else
    begin
      G.C := Vecteur(CR1(num), CR2(num), CR3(num));
      G.U := Vecteur(CR8(num) - CR1(num), CR9(num) - CR2(num), CR10(num) - CR3(num));
      N := Vecteur(CR4(num), CR5(num), CR6(num));
      G.AngleMax := CR11(num);
    end;
  G.V := Produit(N, G.U);
  { un cercle fait de points non liés est exporté comme une ligne en tirets }
  S := StyleTrait(P^.EGD.couleurRVB, P^.EGD.epaisseurCrayon, P^.EGD.pointsNonLies);
  Ligne(Phrase(num));
  if (P^.disqueHachureD <> nil) and (T^.disqueHachureT <> nil) then
  begin
    Vus := nil; Caches := nil;
    for j := 1 to P^.disqueHachureD^.NbHD do
      Decoupe(num, P^.disqueHachureD^.hachureEmiettee[j], T^.disqueHachureT^.H1T[j], T^.disqueHachureT^.H2T[j],
        True, Vus, Caches);
    Traits(StyleTrait(P^.EGD.couleurRVB, P^.EGD.epaisseurCrayon, False), Vus, Caches, True);
  end;
  DessineCercle(G, S);
end;

procedure TExportEspace.Courbe(num: Integer);
var
  P: PcourbeAdessiner;
  T: PcourbeTournable;
  L: TBrisee;
  Bouts: TChaines;
  i: Integer;
begin
  P := PcourbeAdessiner(Bloc^.EL[num]);
  T := PcourbeTournable(Tournable^.ELT[num]);
  Ligne(Phrase(num));
  Bouts := nil;
  SetLength(L, P^.NbPt);
  for i := 1 to P^.NbPt do
  begin
    L[i - 1].P := DeTournable(fig, T^.PtT[i].pt);
    L[i - 1].Debut := T^.PtT[i].debutT;
    if P^.pcd[i].cache then L[i - 1].Etat := Cache else L[i - 1].Etat := Visible;
    if P^.EGD.pointsNonLies and (not P^.pcd[i].cache or fig^.partiesCacheesEnPointille) then
      Ajoute(Bouts, CoordEcran(Ecran(L[i - 1].P)) + ' ');
  end;
  if P^.EGD.pointsNonLies then Marques(Bouts, P^.EGD.couleurRVB, P^.EGD.epaisseurCrayon)
  else Brisee(L, Trait(P^.EGD), 0, P^.EGD.epaisseurCrayon, P^.EGD.couleurRVB);
end;

{ contour, et hachures de la moitié visible : cercles parallèles }
procedure TExportEspace.Sphere(num: Integer);
var
  P: PsphereAdessiner;
  T: PsphereTournable;
  G: TCercle;
  R, YN, ZN, Ang: Double;
  X1, Y1, Z1, X2, Y2, Z2: real;
  i: Integer;
  S, Rotation: string;
  Vus, Caches: TChaines;

  procedure Ecrit(const L: TChaines; Cachee: Boolean);
  var
    St: string;
  begin
    if L = nil then Exit;
    St := 'ecran';
    Option(St, S);
    if Cachee then Option(St, 'cache');
    if Rotation <> '' then Option(St, 'rotate=' + Rotation);
    L[High(L)] := TrimRight(L[High(L)]);
    ListePoints('\draw' + Options(St) + ' ', L, ';');
  end;

begin
  P := PsphereAdessiner(Bloc^.EL[num]);
  T := PsphereTournable(Tournable^.ELT[num]);
  S := Trait(P^.EGD);
  Ligne(Phrase(num));
  G := Default(TCercle);
  G.Objet := num;
  G.Sauf := fig^.OC[num].nuCvx;
  G.AngleMax := 2 * Pi;
  with fig^, PsphereConvexe(PblocConvexe(blocConvexe)^.convexe[OC[num].nuCvx])^ do
  begin
    G.C := Vecteur(sph_XC, sph_YC, sph_ZC);
    R := rayon;
    G.N := Vecteur(Xdebout, Ydebout, Zdebout);
    G.D := -coefReelsEntiers * (Xdebout * sph_XC + Ydebout * sph_YC + Zdebout * sph_ZC);
    vecteurOrthogonalUnitaire(Xdebout, Ydebout, Zdebout, X1, Y1, Z1);
    produitVectoriel(Xdebout, Ydebout, Zdebout, X1, Y1, Z1, X2, Y2, Z2);
  end;
  if not fig^.filDeFer and (P^.sphereHachureeD <> nil) and (T^.sphereHachureeT <> nil) then
  begin { mêmes cercles que calculeDessinTournableSphere (GEpreDes) }
    case P^.EGD.styleObjetOpacifiable of
      sty_hVertical: begin YN := 1; ZN := 0; end;
      sty_hDiagonalInverse: begin YN := Sqrt(0.5); ZN := YN; end;
      sty_hDiagonal: begin YN := -Sqrt(0.5); ZN := -YN; end;
    else YN := 0; ZN := 1;
    end;
    G.AvecPlan := True;
    G.Derriere := Absent;
    Vus := nil; Caches := nil; Rotation := '';
    with T^.sphereHachureeT^ do
      for i := -demiNbH to demiNbH do
      begin
        Ang := Pi / 2 * i / (demiNbH + 1);
        G.U := Vecteur(0, -ZN * R * Cos(Ang), YN * R * Cos(Ang));
        G.V := Vecteur(R * Cos(Ang), 0, 0);
        with PsphereConvexe(PblocConvexe(fig^.blocConvexe)^.convexe[fig^.OC[num].nuCvx])^ do
          G.C := Vecteur(sph_XC, sph_YC + YN * R * Sin(Ang), sph_ZC + ZN * R * Sin(Ang));
        Arcs(G, '', Vus, Caches, Rotation, S);
      end;
    Ecrit(Caches, True);
    Ecrit(Vus, False);
    G.AvecPlan := False;
    with PsphereConvexe(PblocConvexe(fig^.blocConvexe)^.convexe[fig^.OC[num].nuCvx])^ do
      G.C := Vecteur(sph_XC, sph_YC, sph_ZC);
  end;
  G.U := Vecteur(R * X1, R * Y1, R * Z1);
  G.V := Vecteur(R * X2, R * Y2, R * Z2);
  DessineCercle(G, S);
end;

{ cylindre, cône ou tronc de cône : cercles de base, génératrices de contour, hachures }
procedure TExportEspace.Cone(num: Integer);
var
  P: PtroncDeConeAdessiner;
  T: PtroncDeConeTournable;
  Vus, Caches: TSegments;
  G: TCercle;
  S: string;
  i, j, n: Integer;
  Opaque_: Boolean;
begin
  P := PtroncDeConeAdessiner(Bloc^.EL[num]);
  T := PtroncDeConeTournable(Tournable^.ELT[num]);
  S := Trait(P^.EGD);
  Ligne(Phrase(num));
  with fig^, PtroncDeConeConvexe(PblocConvexe(blocConvexe)^.convexe[OC[num].nuCvx])^ do
  begin
    Vus := nil; Caches := nil;
    if T^.troncDeConeHachureT <> nil then
      for i := 1 to 3 do
        if P^.faceD[i] <> nil then
          with T^.troncDeConeHachureT^.faceT[i] do
          begin
            n := 0;
            for j := 1 to NbHT do
            begin
              { hachures latérales : seulement celles de devant, voir calculTroncDeConeCache }
              if (i = 3) and not sommetDansContourBase and
                (uP2 * H1T[j].x + vP2 * H1T[j].y + wP2 * H1T[j].z + tP2 < 1) then Continue;
              Inc(n);
              if n > P^.faceD[i]^.NbHD then Break;
              Decoupe(num, P^.faceD[i]^.hachureEmiettee[n], H1T[j], H2T[j], True, Vus, Caches);
            end;
          end;
    Traits(S, Vus, Caches, True);
    G := Default(TCercle);
    G.Objet := num;
    G.Sauf := OC[num].nuCvx;
    G.AngleMax := 2 * Pi;
    Opaque_ := P^.EGD.opaque and not filDeFer and not vuePlanIsole;
    for i := 1 to 2 do
    begin
      if ((i = 1) and (P^.NbPt1 = 0)) or ((i = 2) and (casCone or (P^.NbPt2 = 0))) then Continue;
      if i = 1 then
      begin
        G.C := Vecteur(XC1, YC1, ZC1);
        G.U := Vecteur(XR1C1, YR1C1, ZR1C1);
        G.V := Vecteur(XR2C1, YR2C1, ZR2C1);
      end
      else
      begin
        G.C := Vecteur(XC2, YC2, ZC2);
        G.U := Vecteur(XR1C2, YR1C2, ZR1C2);
        G.V := Vecteur(XR2C2, YR2C2, ZR2C2);
      end;
      { la base arrière est cachée derrière le plan des génératrices de contour }
      G.AvecPlan := Opaque_ and (base1Visible <> (i = 1));
      G.Derriere := Cache;
      if sommetDansContourBase then
      begin { vu de face : la petite base est cachée par la grande, qui reste visible }
        G.N := Vecteur(0, 0, 0);
        G.D := -2;
        if i = 1 then G.AvecPlan := False;
      end
      else
      begin
        G.N := Vecteur(uP2, vP2, wP2);
        G.D := tP2;
      end;
      DessineCercle(G, S);
    end;
    Vus := nil; Caches := nil;
    for j := 1 to 2 do
      if not P^.GHS[j] then Decoupe(num, P^.bordEmiette[j], T^.P1T[j], T^.P2T[j], False, Vus, Caches);
    Traits(S, Vus, Caches, False);
  end;
end;

procedure TExportEspace.Maillage(num: Integer);
var
  P: PmaillageAdessiner;
  T: PmaillageTournable;
  Style: string;
  Bouts: TChaines;
  L: TBrisee;
  i, j: Integer;
  Seule1, Seule2: Boolean;

  procedure Noeud(var Q: TPointBrisee; n: Integer; Debut: Boolean);
  begin
    Q.Debut := Debut;
    Q.Etat := Absent;
    if T^.NmT[n].NMTinvalide then Exit;
    Q.P := DeTournable(fig, T^.NmT[n].NMTpt);
    if not fig^.filDeFer and (fig^.NbObjetsCachants > 0) and P^.NmD[n].cache then Q.Etat := Cache else Q.Etat := Visible;
  end;

begin
  P := PmaillageAdessiner(Bloc^.EL[num]);
  T := PmaillageTournable(Tournable^.ELT[num]);
  Ligne(Phrase(num));
  Style := Trait(P^.EGD);
  Bouts := nil;
  if P^.EGD.pointsNonLies then
  begin
    SetLength(L, 1);
    for i := 1 to P^.NbValXD * P^.NbValYD do
    begin
      Noeud(L[0], i, True);
      if (L[0].Etat = Visible) or ((L[0].Etat = Cache) and fig^.partiesCacheesEnPointille) then
        Ajoute(Bouts, CoordEcran(Ecran(L[0].P)) + ' ');
    end;
    Marques(Bouts, P^.EGD.couleurRVB, P^.EGD.epaisseurCrayon);
    Exit;
  end;
  { lignes d'un seul des deux pilotes, ou des deux }
  Seule1 := P^.EGD.maillageLiePilote1Seul;
  Seule2 := P^.EGD.maillageLiePilote2Seul;
  if P^.pilotesInversesD then
  begin
    Seule1 := P^.EGD.maillageLiePilote2Seul;
    Seule2 := P^.EGD.maillageLiePilote1Seul;
  end;
  if not Seule2 then
    for i := 1 to P^.NbValXD do
    begin
      SetLength(L, P^.NbValYD);
      for j := 1 to P^.NbValYD do Noeud(L[j - 1], (i - 1) * P^.NbValYD + j, j = 1);
      Brisee(L, Style, 0, 0, 0);
    end;
  if not Seule1 then
    for i := 1 to P^.NbValYD do
    begin
      SetLength(L, P^.NbValXD);
      for j := 1 to P^.NbValXD do Noeud(L[j - 1], (j - 1) * P^.NbValYD + i, j = 1);
      Brisee(L, Style, 0, 0, 0);
    end;
end;

{ ---------- ensemble ---------- }

procedure TExportEspace.Objet(num: Integer);
begin
  if (Bloc^.EL[num] = nil) or (Tournable^.ELT[num] = nil) then Exit;
  with fig^.OC[num] do
    case genre of
      ge_point: Point_(num);
      ge_segment, ge_demiDroite: Segment(num);
      ge_droite: if code = cm_DroiteAvecRepere then Axe(num) else Segment(num);
      ge_polyedreConvexe, ge_polygoneConvexe, ge_patronPolyedre: Polyedre(num);
      ge_cercle, ge_arc: CercleOuArc(num);
      ge_courbe: Courbe(num);
      ge_sphere: Sphere(num);
      ge_cylindre, ge_cone, ge_troncDeCone: Cone(num);
      ge_maillage: Maillage(num);
    end;
end;

procedure TExportEspace.Affichages(Dernier: Integer; Sortie: TStringList);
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
  EcritAffichages(Textes, '(' + Nombre(XMin, 3) + 'cm,' + Nombre(YMax, 3) + 'cm)', XMax - XMin, Sortie);
end;

procedure TExportEspace.Ecrit(Sortie: TStringList);
var
  i, Dernier: Integer;
  Textes: TStringList;
  Cadre: string;

  function Image(X, Y, Z: Double): string;
  var
    Q: TPointReel;
  begin
    Q := Ecran(Vecteur(X * Diviseur, Y * Diviseur, Z * Diviseur));
    Result := '{(' + Nombre(Q.X, 4) + 'cm,' + Nombre(Q.Y, 4) + 'cm)}';
  end;

begin
  Mesure;
  Textes := TStringList.Create;
  try
    with fig^ do
      if historiqueEnCours then Dernier := listeHistorique[posDansListeHistorique] else Dernier := NbOC;
    { même ordre que dessineFigure : les points par-dessus les autres objets }
    for i := premDessinable to Dernier do
      if (fig^.OC[i].genre <> ge_point) and not dansZoneDesAffichages(fig^.OC[i]) then Objet(i);
    for i := premDessinable to Dernier do
      if fig^.OC[i].genre = ge_point then Objet(i);
    Affichages(Dernier, Textes);
    Cadre := '(' + Nombre(XMin, 3) + 'cm,' + Nombre(YMin, 3) + 'cm) rectangle (' +
      Nombre(XMax, 3) + 'cm,' + Nombre(YMax, 3) + 'cm)';
    if CouleurFond <> BlancCR then NomCouleur(CouleurFond);{déclare la couleur}

    Sortie.Add('% Figure exportée par Géoplace');
    Sortie.Add('% Préambule du document : \usepackage{tikz}');
    Sortie.Add('% Pour changer la taille du dessin, ajouter par exemple scale=0.8 aux options ci-dessous');
    { babel : sans elle, les signes ; et : du français gênent TikZ avec pdflatex }
    Sortie.Add('\usetikzlibrary{babel,calc}%');
    Sortie.Add('\begin{tikzpicture}[');
    Sortie.Add('  % images des vecteurs unitaires du repère ; ce qui est caché a été calculé pour cette vue');
    Sortie.Add('  x=' + Image(1, 0, 0) + ', y=' + Image(0, 1, 0) + ', z=' + Image(0, 0, 1) + ',');
    Sortie.Add('  cache/.style={thin, dash pattern=on 1.5pt off 1.5pt},% parties cachées');
    Sortie.Add('  ecran/.style={x=1cm, y=1cm},% coordonnées en cm dans le plan du dessin');
    Sortie.Add('  line join=round, inner sep=2pt]');
    if Diviseur <> 1 then
      Sortie.Add('  % les coordonnées de la figure ont été divisées par ' + Nombre(Diviseur, 9));
    for i := 0 to Couleurs.Count - 1 do
      Sortie.Add('  \definecolor{' + Couleurs.Names[i] + '}{RGB}{' + Couleurs.ValueFromIndex[i] + '}');
    Sortie.AddStrings(Points);
    Sortie.Add('  \begin{scope}');
    Sortie.Add('  \clip ' + Cadre + ';');
    if CouleurFond <> BlancCR then Sortie.Add('  \fill[' + NomCouleur(CouleurFond) + '] ' + Cadre + ';');
    if fig^.bitmapDeFond <> nil then Sortie.Add('  % l''image de fond n''est pas exportée');
    if fig^.tracesTournables <> nil then Sortie.Add('  % les traces ne sont pas exportées');
    Sortie.AddStrings(Corps);
    Sortie.Add('  \end{scope}');
    Sortie.AddStrings(Textes);
    Sortie.Add('\end{tikzpicture}%');
    SansCommentaires(Sortie);
  finally
    Textes.Free;
  end;
end;

function CodeTikzEspace(fig: PfigureGeospace; const Options: TOptionsTikz): string;
begin
  if (fig^.blocAdessiner = nil) or (fig^.dessinTournable = nil) then Result := ''
  else Result := CodeDe(TExportEspace.Create(fig, Options));
end;

function EcritTikzEspace(fig: PfigureGeospace; const NomFichier: string): Boolean;
var
  Options: TOptionsTikz;
begin
  Options.LargeurCm := 0;
  Options.Commentaires := True;
  Result := EnregistreCode(CodeTikzEspace(fig, Options), NomFichier);
end;

end.
