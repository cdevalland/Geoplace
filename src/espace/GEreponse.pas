{ Vérification de la réponse d'une situation d'Interesp (portage, touche R).

  Interesp (AID-CREEM, 2003) demandait à l'élève de construire l'objet cherché et de le nommer X,
  puis vérifiait sa réponse avec les tests du moteur de Geospace (GEEXPORT.DLL, unité geTest).
  Les messages d'Interesp ne sont connus que par les chaînes de son exécutable (Windows 3.x,
  sans sources) : ceux-ci en reprennent l'esprit.

  Chaque situation a sa règle (RegleSituation) :
  - la solution : un objet de la figure, caché et d'accès interdit (M127, D127, S127, I128…), ou
    plusieurs ; sans solution (deux situations), la réponse est jugée sur les conditions seules ;
  - des objets auxiliaires, créés le temps de la vérification puis supprimés (droite (XA),
    centre du cercle X…), quand les tests en ont besoin ;
  - des conditions (X passe par M, X est dans le plan (ABC)…), qui expliquent une réponse fausse.

  La réponse X est juste si elle est du même genre que la solution et si elle lui reste égale
  (ou, sans solution, si elle vérifie les conditions) quand on fait bouger tous les objets libres
  de la figure (TestVAR) : un objet posé à la main au bon endroit n'est donc pas accepté. Si X ne
  convient que dans la position actuelle, le message le dit.

  Situations « Intersections classiques » : solution M127 (point d'intersection, auxiliaires :
  droite d128, plan P128), D127 (droite d'intersection, plans P128 et P129) ou S127 (section).
  Situations « Autres intersections » : une règle par situation, d'après son énoncé et les objets
  cachés de la figure. Le texte est en français seulement, comme les situations. }
unit GEreponse;

{$mode objfpc}{$H+}

interface

uses GEtype;

{ Vérifie l'objet X de la figure et affiche le résultat. Renvoie True (la touche est traitée). }
function VerifieReponseInteresp(fig: PfigureGeospace): Boolean;

implementation

uses SysUtils, gcconst, Geconst, geTest, GEanobj, GEDesFig, GPGEimpor, geexetex;

const
  SerieClassique = 'Intersections classiques'; {dossiers des séries, dans le dossier Interesp}
  SerieAutres = 'Autres intersections';
  ToleranceExacte = 0;    {égalité stricte (1E-4), pour les tests où tout bouge}
  TolerancePixels = 3;    {à 3 pixels près, pour les tests dans la position actuelle}
  MaxConditions = 4;
  MaxAuxiliaires = 4;

type
  TGenreCondition = (cPointSur, cPosition);
  TCondition = record
    genre: TGenreCondition;
    donnees: string;   {objets du test, séparés par « ; »}
    parametre: Byte;   {genre de l'objet porteur (cPointSur) ou constante de choix (cPosition)}
    oui, non: string;  {propositions affirmative et négative : « X passe bien par M »}
  end;
  TRegle = record
    solutions: array[1..2] of string; {noms des solutions possibles ; aucune : conditions seules}
    nbSolutions: Integer;
    genre: Byte;                      {genre attendu pour X}
    attendu: string;                  {« la droite cherchée »}
    auxiliaires: array[1..MaxAuxiliaires] of string; {lignes de figure ; noms en 197-199 (d199, K199…), rares dans les figures}
    nbAuxiliaires: Integer;
    conditions: array[1..MaxConditions] of TCondition;
    nbConditions: Integer;
  end;

function Numero(fig: PfigureGeospace; const nom: string): Byte;
var i: Integer;
begin
  Result := 0;
  with fig^ do
    for i := premOC to NbOC do
      if nomOC(i) = nom then exit(i);
end;

{ texte sans le codage des noms : « (\M;s:M\\N;s:N\) » devient « (MN) » }
function SansCodage(const t: string): string;
var i, j: Integer; code: string;
begin
  Result := '';
  i := 1;
  while i <= Length(t) do
    if t[i] = '\' then
    begin
      j := i + 1;
      while (j <= Length(t)) and (t[j] <> '\') do Inc(j);
      code := Copy(t, i + 1, j - i - 1);
      if Pos(':', code) > 0 then Delete(code, 1, Pos(':', code)) {« M;s:M » : le texte affiché}
      else if Pos(';', code) > 0 then code := Copy(code, 1, Pos(';', code) - 1);
      Result := Result + code;
      i := j + 1;
    end
    else begin Result := Result + t[i]; Inc(i); end;
end;

{ définition d'un objet sans son nom : « droite (SD) » pour « d128 droite (SD) » }
function Definition(fig: PfigureGeospace; const nom: string): string;
var p: Integer; num: Byte;
begin
  Result := '';
  num := Numero(fig, nom);
  if num = 0 then exit;
  Result := phraseObjetSansAttributs(fig, num);
  p := Pos(' ', Result);
  if p > 0 then Delete(Result, 1, p);
  Result := Trim(SansCodage(Result));
end;

function UnGenre(genre: Byte): string;
begin
  case genre of
    ge_point: Result := 'un point';
    ge_droite: Result := 'une droite';
    ge_segment: Result := 'un segment';
    ge_demiDroite: Result := 'une demi-droite';
    ge_plan: Result := 'un plan';
    ge_polygoneConvexe: Result := 'un polygone convexe';
    ge_polygone: Result := 'un polygone';
    ge_cercle: Result := 'un cercle';
    ge_sphere: Result := 'une sphère';
    ge_cone: Result := 'un cône';
  else Result := 'un objet de ce genre';
  end;
end;

function AttenduParDefaut(genre: Byte): string;
begin
  case genre of
    ge_point: Result := 'le point cherché';
    ge_droite: Result := 'la droite cherchée';
    ge_plan: Result := 'le plan cherché';
    ge_cercle: Result := 'le cercle cherché';
    ge_sphere: Result := 'la sphère cherchée';
    ge_cone: Result := 'le cône cherché';
    ge_polygoneConvexe: Result := 'la section cherchée (un polygone convexe)';
  else Result := 'l''objet cherché';
  end;
end;

procedure Message(const texte: string);
begin
  GPalerte(PChar(texte), 'Vérification de la réponse', 'OK');
end;

{ ---------- Règles ---------- }

procedure Solution(var r: TRegle; const nom: string);
begin
  Inc(r.nbSolutions);
  r.solutions[r.nbSolutions] := nom;
end;

procedure Auxiliaire(var r: TRegle; const ligne: string);
begin
  Inc(r.nbAuxiliaires);
  r.auxiliaires[r.nbAuxiliaires] := ligne;
end;

procedure Condition(var r: TRegle; g: TGenreCondition; const donnees: string; parametre: Byte;
  const oui, non: string);
begin
  Inc(r.nbConditions);
  r.conditions[r.nbConditions].genre := g;
  r.conditions[r.nbConditions].donnees := donnees;
  r.conditions[r.nbConditions].parametre := parametre;
  r.conditions[r.nbConditions].oui := oui;
  r.conditions[r.nbConditions].non := non;
end;

{ X sur un objet de la figure (droite, plan), désigné par sa définition }
procedure PointSurObjet(fig: PfigureGeospace; var r: TRegle; const nom: string; genre: Byte);
var lieu: string;
begin
  if genre = ge_plan then lieu := 'dans le ' else lieu := 'sur la ';
  lieu := lieu + Definition(fig, nom);
  Condition(r, cPointSur, 'X;' + nom, genre, 'X est bien ' + lieu, 'X n''est pas ' + lieu);
end;

procedure DroiteDansPlan(fig: PfigureGeospace; var r: TRegle; const nom: string);
var lieu: string;
begin
  lieu := 'dans le ' + Definition(fig, nom);
  Condition(r, cPosition, 'X;' + nom, Droites_DansPlan, 'X est bien ' + lieu, 'X n''est pas ' + lieu);
end;

procedure PassePar(var r: TRegle; const point: string; genreX: Byte);
begin
  Condition(r, cPointSur, point + ';X', genreX, 'X passe bien par ' + point,
    'X ne passe pas par ' + point);
end;

{ numéro de la situation, d'après le nom du fichier (Situation07.g3w) }
function NumeroSituation(const nomFichier: string): Integer;
var s: string; i: Integer;
begin
  s := '';
  for i := 1 to Length(nomFichier) do
    if nomFichier[i] in ['0'..'9'] then s := s + nomFichier[i];
  Result := StrToIntDef(s, 0);
end;

function RegleSituation(fig: PfigureGeospace; out r: TRegle): Boolean;
var serie: string; n: Integer; sol: string;
begin
  Result := False;
  r := Default(TRegle);
  serie := ExtractFileName(ExcludeTrailingPathDelimiter(ExtractFileDir(fig^.nomFichierComplet)));
  n := NumeroSituation(ChangeFileExt(ExtractFileName(fig^.nomFichierComplet), ''));
  if CompareText(serie, SerieClassique) = 0 then
  begin
    if Numero(fig, 'M127') <> 0 then
    begin
      Solution(r, 'M127');
      PointSurObjet(fig, r, 'd128', ge_droite);
      PointSurObjet(fig, r, 'P128', ge_plan);
    end
    else if Numero(fig, 'D127') <> 0 then
    begin
      Solution(r, 'D127');
      DroiteDansPlan(fig, r, 'P128');
      DroiteDansPlan(fig, r, 'P129');
    end
    else if Numero(fig, 'S127') <> 0 then Solution(r, 'S127');
  end
  else if CompareText(serie, SerieAutres) = 0 then
    case n of
      1: begin {droite passant par M, parallèle à (ABC) et à (IJK)}
           Solution(r, 'D127');
           PassePar(r, 'M', ge_droite);
           Condition(r, cPosition, 'X;P128', Droites_ParallelesAPlan,
             'X est bien parallèle au plan (ABC)', 'X n''est pas parallèle au plan (ABC)');
           Condition(r, cPosition, 'X;P129', Droites_ParallelesAPlan,
             'X est bien parallèle au plan (IJK)', 'X n''est pas parallèle au plan (IJK)');
         end;
      2: begin {droite perpendiculaire à (ABC) passant par M}
           Solution(r, 'D127');
           PassePar(r, 'M', ge_droite);
           Condition(r, cPosition, 'X;P128', Droites_PerpendiculairesAPlan,
             'X est bien perpendiculaire au plan (ABC)',
             'X n''est pas perpendiculaire au plan (ABC)');
         end;
      3: begin {intersection de (MN) et de (ABC)}
           Solution(r, 'I128');
           PointSurObjet(fig, r, 'd128', ge_droite);
           PointSurObjet(fig, r, 'P128', ge_plan);
         end;
      4: begin {droite d'intersection de (ABC) et (MNP)}
           Solution(r, 'D127');
           DroiteDansPlan(fig, r, 'P128');
           DroiteDansPlan(fig, r, 'P129');
         end;
      5: begin {plan parallèle à (ABC) passant par M}
           Solution(r, 'P127');
           PassePar(r, 'M', ge_plan);
           Condition(r, cPosition, 'X;P128', Plans_Paralleles,
             'X est bien parallèle au plan (ABC)', 'X n''est pas parallèle au plan (ABC)');
         end;
      6: begin {centre du cercle c d'axe (AB) passant par C}
           Solution(r, 'I128');
           Condition(r, cPointSur, 'X;d128', ge_droite,
             'X est bien sur l''axe (AB) du cercle', 'X n''est pas sur l''axe (AB) du cercle');
           Condition(r, cPointSur, 'X;P128', ge_plan,
             'X est bien dans le plan du cercle c', 'X n''est pas dans le plan du cercle c');
         end;
      7: begin {section de la sphère S par le plan (ABC)}
           Solution(r, 'C127');
           Condition(r, cPosition, 'X;S', Cercles_SurSphere,
             'X est bien sur la sphère S', 'X n''est pas sur la sphère S');
           Condition(r, cPosition, 'X;P128', Cercles_DansPlan,
             'X est bien dans le plan (ABC)', 'X n''est pas dans le plan (ABC)');
         end;
      8: begin {plan perpendiculaire à (AB) passant par M}
           Solution(r, 'P127');
           PassePar(r, 'M', ge_plan);
           Condition(r, cPosition, 'd128;X', Droites_PerpendiculairesAPlan,
             'X est bien perpendiculaire à (AB)', 'X n''est pas perpendiculaire à (AB)');
         end;
      9: begin {cône de sommet B circonscrit à la sphère S}
           Solution(r, 'C127');
           r.attendu := 'le cône de sommet B circonscrit à S';
         end;
      10: begin {sphère inscrite dans le cône C}
           Solution(r, 'S127');
           r.attendu := 'la sphère inscrite dans le cône C';
         end;
      11: begin {centre de la sphère S}
           Solution(r, 'I128');
           r.attendu := 'le centre de la sphère S';
         end;
      12: begin {intersection des sphères S1 et S2}
           Solution(r, 'C127');
           r.attendu := 'le cercle d''intersection des sphères S1 et S2';
           Condition(r, cPosition, 'X;S1', Cercles_SurSphere,
             'X est bien sur la sphère S1', 'X n''est pas sur la sphère S1');
           Condition(r, cPosition, 'X;S2', Cercles_SurSphere,
             'X est bien sur la sphère S2', 'X n''est pas sur la sphère S2');
         end;
      13: begin {sphère contenant les cercles c1 et c2}
           Solution(r, 'S127');
           Condition(r, cPosition, 'c1;X', Cercles_SurSphere,
             'X contient bien le cercle c1', 'X ne contient pas le cercle c1');
           Condition(r, cPosition, 'c2;X', Cercles_SurSphere,
             'X contient bien le cercle c2', 'X ne contient pas le cercle c2');
         end;
      14: begin {sphère circonscrite au tétraèdre ABCD}
           Solution(r, 'S127');
           r.attendu := 'la sphère circonscrite au tétraèdre ABCD';
           Condition(r, cPointSur, 'A;B;C;D;X', ge_sphere,
             'X passe bien par A, B, C et D', 'X ne passe pas par les quatre sommets A, B, C et D');
         end;
      15: begin {droite passant par M, sécante avec (AB) et (CD)}
           Solution(r, 'D127');
           Auxiliaire(r, 'd198 droite (AB)');
           Auxiliaire(r, 'd199 droite (CD)');
           PassePar(r, 'M', ge_droite);
           Condition(r, cPosition, 'X;d198', DeuxDroites_Secantes,
             'X coupe bien (AB)', 'X ne coupe pas (AB)');
           Condition(r, cPosition, 'X;d199', DeuxDroites_Secantes,
             'X coupe bien (CD)', 'X ne coupe pas (CD)');
         end;
      16: begin {X tel que le tétraèdre XABC soit trirectangle en X : trois angles droits}
           r.genre := ge_point;
           r.attendu := 'un point tel que le tétraèdre XABC soit trirectangle en X';
           Auxiliaire(r, 'd197 droite (XA)');
           Auxiliaire(r, 'd198 droite (XB)');
           Auxiliaire(r, 'd199 droite (XC)');
           Condition(r, cPosition, 'd197;d198', Droites_OrthogonalesADroite,
             'l''angle AXB est bien droit', 'l''angle AXB n''est pas droit');
           Condition(r, cPosition, 'd198;d199', Droites_OrthogonalesADroite,
             'l''angle BXC est bien droit', 'l''angle BXC n''est pas droit');
           Condition(r, cPosition, 'd199;d197', Droites_OrthogonalesADroite,
             'l''angle CXA est bien droit', 'l''angle CXA n''est pas droit');
         end;
      17: begin {sphère contenant le cercle c et le point M}
           Solution(r, 'S127');
           Condition(r, cPosition, 'c;X', Cercles_SurSphere,
             'X contient bien le cercle c', 'X ne contient pas le cercle c');
           PassePar(r, 'M', ge_sphere);
         end;
      18: begin {cercle de rayon 1 sur la sphère S : solutions en nombre infini}
           r.genre := ge_cercle;
           r.attendu := 'un cercle de rayon 1 situé sur la sphère S';
           Auxiliaire(r, 'K199 centre du cercle X');
           Auxiliaire(r, 'K198 point libre sur le cercle X');
           Auxiliaire(r, 'S199 sphère de centre K199 et de rayon 1 (unité de longueur Uxyz)');
           Condition(r, cPosition, 'X;S', Cercles_SurSphere,
             'X est bien sur la sphère S', 'X n''est pas sur la sphère S');
           Condition(r, cPointSur, 'K198;S199', ge_sphere,
             'X a bien pour rayon 1', 'X n''a pas pour rayon 1');
         end;
    end;
  {la solution doit être dans la figure}
  for n := 1 to r.nbSolutions do
    if Numero(fig, r.solutions[n]) = 0 then exit;
  if r.nbSolutions > 0 then
  begin
    sol := r.solutions[1];
    r.genre := fig^.OC[Numero(fig, sol)].genre;
  end
  else if r.nbConditions = 0 then exit;
  if r.attendu = '' then r.attendu := AttenduParDefaut(r.genre);
  Result := True;
end;

{ ---------- Tests ---------- }

function ConditionVraie(fig: PfigureGeospace; const c: TCondition; parValeur: Boolean): Boolean;
var tolerance: Byte;
begin
  if parValeur then tolerance := TolerancePixels else tolerance := ToleranceExacte;
  case c.genre of
    cPointSur: Result := PointSur(fig, c.donnees, c.parametre, tolerance, parValeur) = 0;
    cPosition: Result := PositionRelative(fig, c.donnees, c.parametre, tolerance, parValeur) = 0;
  else Result := False;
  end;
end;

{ X est-il une des solutions (ou vérifie-t-il toutes les conditions, sans solution) ? }
function Convient(fig: PfigureGeospace; const r: TRegle; parValeur: Boolean): Boolean;
var i: Integer; tolerance: Byte;
begin
  if parValeur then tolerance := TolerancePixels else tolerance := ToleranceExacte;
  if r.nbSolutions > 0 then
  begin
    for i := 1 to r.nbSolutions do
      if egaliteStandard(fig, 'X;' + r.solutions[i], r.genre, tolerance, parValeur) = 0 then
        exit(True);
    Result := False;
  end
  else
  begin
    for i := 1 to r.nbConditions do
      if not ConditionVraie(fig, r.conditions[i], parValeur) then exit(False);
    Result := True;
  end;
end;

{ « X passe bien par M, mais il n'est pas parallèle au plan (ABC). » : propositions énumérées
  (« A, B et C »), X remplacé par « il » quand il est déjà le sujet de la précédente }
function Diagnostic(const r: TRegle; const vraies: array of Boolean): string;
var i, nbOui, nbNon: Integer; precedentX: Boolean;
  oui, non: array[1..MaxConditions] of string;

  function Enumere(const props: array of string; nb: Integer): string;
  var j: Integer; p: string;
  begin
    Result := '';
    for j := 0 to nb - 1 do
    begin
      p := props[j];
      if precedentX and (Copy(p, 1, 2) = 'X ') then p := 'il ' + Copy(p, 3, MaxInt);
      precedentX := Copy(props[j], 1, 2) = 'X ';
      if j = nb - 1 then begin if j > 0 then Result := Result + ' et '; end
      else if j > 0 then Result := Result + ', ';
      Result := Result + p;
    end;
  end;

  function ToutesNEstPas: Boolean;
  var j: Integer;
  begin
    Result := True;
    for j := 1 to r.nbConditions do
      if Copy(r.conditions[j].non, 1, 12) <> 'X n''est pas ' then exit(False);
  end;

begin
  nbOui := 0; nbNon := 0; precedentX := False;
  for i := 1 to r.nbConditions do
    if vraies[i - 1] then begin Inc(nbOui); oui[nbOui] := r.conditions[i].oui; end
    else begin Inc(nbNon); non[nbNon] := r.conditions[i].non; end;
  if nbNon = 0 then
    Result := 'Faux : X n''est pas ' + r.attendu + '.'
  else if (nbOui = 0) and (nbNon >= 2) and ToutesNEstPas then
  begin {« X n'est ni sur la droite (SD), ni dans le plan (IJK) »}
    Result := 'Faux : X n''est ni ';
    for i := 1 to nbNon do
    begin
      if i > 1 then Result := Result + ', ni ';
      Result := Result + Copy(non[i], 13, MaxInt);
    end;
    Result := Result + '.';
  end
  else if nbOui = 0 then
    Result := 'Faux : ' + Enumere(non, nbNon) + '.'
  else
  begin
    Result := 'Faux : ' + Enumere(oui, nbOui);
    Result := Result + ', mais ' + Enumere(non, nbNon) + '.';
  end;
end;

function VerifieReponseInteresp(fig: PfigureGeospace): Boolean;
var r: TRegle; x, i: Integer; texte, nom: string;
  crees: array[1..MaxAuxiliaires] of string; nbCrees: Integer;
  vraies: array[0..MaxConditions - 1] of Boolean;
  modifiee: Boolean;
begin
  Result := True;
  if not RegleSituation(fig, r) then
  begin
    Message('La vérification de la réponse n''est pas disponible pour cette situation.');
    exit;
  end;

  x := Numero(fig, 'X');
  if x = 0 then
  begin
    texte := 'Il n''y a aucun objet nommé X';
    if Numero(fig, 'x') <> 0 then
      texte := texte + ', mais il y en a un nommé x : le nom doit être X, en majuscule.'
    else
      texte := texte + '.' + LineEnding + 'Construisez ' + r.attendu + ' et donnez-lui le nom X.';
    Message(texte);
    exit;
  end;
  if fig^.OC[x].genre <> r.genre then
  begin
    Message('X n''est pas ' + UnGenre(r.genre) + '.' + LineEnding
      + 'Supprimez X, puis construisez ' + r.attendu + ' et donnez-lui le nom X.');
    exit;
  end;
  if fig^.OC[x].HS then
  begin
    Message('X n''existe pas dans la position actuelle de la figure : '
      + 'ce ne peut pas être la réponse.');
    exit;
  end;

  {objets auxiliaires, le temps des tests (sans dessin ni message d'erreur)}
  for i := 1 to r.nbAuxiliaires do
  begin
    nom := Copy(r.auxiliaires[i], 1, Pos(' ', r.auxiliaires[i]) - 1);
    if Numero(fig, nom) <> 0 then
    begin
      Message('La vérification utilise un objet nommé ' + nom
        + ' : renommez votre objet ' + nom + ', puis recommencez.');
      exit;
    end;
  end;
  modifiee := fig^.figureModifiee;
  nbCrees := 0;
  try
    for i := 1 to r.nbAuxiliaires do
      if executeLigneTexteFigure(fig, r.auxiliaires[i], False, 1) = 0 then
      begin
        Inc(nbCrees);
        crees[nbCrees] := Copy(r.auxiliaires[i], 1, Pos(' ', r.auxiliaires[i]) - 1);
      end;

    if Convient(fig, r, False) then
      texte := 'Exact : X est bien ' + r.attendu + '.'
    else if Convient(fig, r, True) then
      texte := 'X convient dans la position actuelle de la figure, mais plus quand on déplace '
        + 'les points de la figure.' + LineEnding
        + 'Il doit être construit à partir des objets de la figure, et non placé à la main.'
    else
    begin
      for i := 1 to r.nbConditions do
        vraies[i - 1] := ConditionVraie(fig, r.conditions[i], True);
      texte := Diagnostic(r, vraies);
    end;
  finally
    for i := nbCrees downto 1 do
      executeLigneTexteFigure(fig, 'Supprimer ' + crees[i], False, 1);
    fig^.figureModifiee := modifiee;
  end;
  Message(texte);
  redessineBrutal(fig);
end;

end.
