{ Vérification de la réponse d'une situation d'Interesp (portage, touche R).

  Interesp (AID-CREEM, 2003) demandait à l'élève de construire l'objet cherché et de le nommer X,
  puis vérifiait sa réponse avec les tests du moteur de Geospace (GEEXPORT.DLL, unité geTest).
  Les messages d'Interesp ne sont connus que par les chaînes de son exécutable (Windows 3.x,
  sans sources) : ceux-ci en reprennent l'esprit.

  Situations « Intersections classiques » : la solution est dans la figure, cachée et d'accès
  interdit, sous un nom fixe :
    M127  le point d'intersection cherché (objets auxiliaires : droite d128, plan P128) ;
    D127  la droite d'intersection cherchée (objets auxiliaires : plans P128 et P129) ;
    S127  la section cherchée (polygone convexe).
  La réponse X est juste si elle est du même genre que la solution et si elle lui reste égale
  quand on fait bouger tous les objets libres de la figure (TestVAR) : un point posé à la main au
  bon endroit n'est donc pas accepté. Si X n'est égal à la solution que dans la position actuelle,
  ou s'il n'est pas sur les objets auxiliaires, le message le dit.

  La vérification ne vaut que pour la série « Intersections classiques » (dossier SerieVerifiee) :
  les « Autres intersections » ont chacune leur propre solution, parfois sous ces mêmes noms, et
  la touche R y répond que la vérification n'est pas disponible. Le texte est en français seulement, comme les situations. }
unit GEreponse;

{$mode objfpc}{$H+}

interface

uses GEtype;

{ Vérifie l'objet X de la figure et affiche le résultat. Renvoie False si la figure n'a pas de
  solution reconnue (la touche peut alors servir à autre chose). }
function VerifieReponseInteresp(fig: PfigureGeospace): Boolean;

implementation

uses SysUtils, gcconst, Geconst, geTest, GEanobj, GEDesFig, GPGEimpor;

const
  SerieVerifiee = 'Intersections classiques'; {dossier de la série, dans le dossier Interesp}
  ToleranceExacte = 0;    {égalité stricte (1E-4), pour les tests où tout bouge}
  TolerancePixels = 3;    {à 3 pixels près, pour les tests dans la position actuelle}

function Numero(fig: PfigureGeospace; const nom: string): Byte;
var i: Integer;
begin
  Result := 0;
  with fig^ do
    for i := premOC to NbOC do
      if nomOC(i) = nom then exit(i);
end;

{ définition d'un objet sans son nom : « droite (SD) » pour « d128 droite (SD) » }
function Definition(fig: PfigureGeospace; num: Byte): string;
var p: Integer;
begin
  Result := phraseObjetSansAttributs(fig, num);
  p := Pos(' ', Result);
  if p > 0 then Delete(Result, 1, p);
  Result := Trim(Result);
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
  else Result := 'un objet de ce genre';
  end;
end;

function Attendu(genre: Byte): string;
begin
  case genre of
    ge_point: Result := 'le point cherché';
    ge_droite: Result := 'la droite cherchée';
    ge_polygoneConvexe: Result := 'la section cherchée (un polygone convexe)';
  else Result := 'l''objet cherché';
  end;
end;

procedure Message(const texte: string);
begin
  GPalerte(PChar(texte), 'Vérification de la réponse', 'OK');
end;

function VerifieReponseInteresp(fig: PfigureGeospace): Boolean;
var sol, x, aux1, aux2: Byte; genre: Byte; dans1, dans2: Boolean;
  texte: string;

  { X est-il dans (sur) l'objet auxiliaire num, dans la position actuelle ? }
  function Dans(num: Byte): Boolean;
  var donnees: string;
  begin
    donnees := 'X;' + fig^.nomOC(num);
    case genre of
      ge_point:
        Result := PointSur(fig, donnees, fig^.OC[num].genre, TolerancePixels, True) = 0;
      ge_droite:
        Result := PositionRelative(fig, donnees, Droites_DansPlan, TolerancePixels, True) = 0;
    else Result := False;
    end;
  end;

  function Lieu(num: Byte): string;
  begin
    if fig^.OC[num].genre = ge_plan then Result := 'dans le ' else Result := 'sur la ';
    Result := Result + Definition(fig, num);
  end;

begin
  Result := False;
  sol := 0;
  if CompareText(ExtractFileName(ExcludeTrailingPathDelimiter(
    ExtractFileDir(fig^.nomFichierComplet))), SerieVerifiee) = 0 then
  begin
    sol := Numero(fig, 'M127');
    if sol = 0 then sol := Numero(fig, 'D127');
    if sol = 0 then sol := Numero(fig, 'S127');
  end;
  if sol = 0 then
  begin
    Message('La vérification de la réponse n''est pas disponible pour cette situation.');
    exit(True);
  end;
  Result := True;
  genre := fig^.OC[sol].genre;
  aux1 := 0; aux2 := 0;
  case genre of
    ge_point: begin aux1 := Numero(fig, 'd128'); aux2 := Numero(fig, 'P128'); end;
    ge_droite: begin aux1 := Numero(fig, 'P128'); aux2 := Numero(fig, 'P129'); end;
  end;

  x := Numero(fig, 'X');
  if x = 0 then
  begin
    texte := 'Il n''y a aucun objet nommé X';
    if Numero(fig, 'x') <> 0 then
      texte := texte + ', mais il y en a un nommé x : le nom doit être X, en majuscule.'
    else
      texte := texte + '.' + LineEnding + 'Construisez ' + Attendu(genre)
        + ' et donnez-lui le nom X.';
    Message(texte);
    exit;
  end;
  if fig^.OC[x].genre <> genre then
  begin
    Message('X n''est pas ' + UnGenre(genre) + '.' + LineEnding
      + 'Supprimez X, puis construisez ' + Attendu(genre) + ' et donnez-lui le nom X.');
    exit;
  end;
  if fig^.OC[x].HS then
  begin
    Message('X n''existe pas dans la position actuelle de la figure : '
      + 'ce ne peut pas être la réponse.');
    exit;
  end;

  {la réponse : X reste égal à la solution quand tous les objets libres bougent}
  if egaliteStandard(fig, 'X;' + fig^.nomOC(sol), genre, ToleranceExacte, False) = 0 then
    Message('Exact : X est bien ' + Attendu(genre) + '.')
  else if egaliteStandard(fig, 'X;' + fig^.nomOC(sol), genre, TolerancePixels, True) = 0 then
    Message('X est bien placé dans la position actuelle de la figure, mais il ne le reste pas '
      + 'quand on déplace les points de la figure.' + LineEnding
      + 'Il doit être construit à partir des objets de la figure, et non placé à la main.')
  else if (aux1 <> 0) and (aux2 <> 0) then
  begin
    dans1 := Dans(aux1); dans2 := Dans(aux2);
    if not dans1 and not dans2 then
      texte := 'Faux : X n''est ni ' + Lieu(aux1) + ', ni ' + Lieu(aux2) + '.'
    else if not dans1 then
      texte := 'Faux : X est bien ' + Lieu(aux2) + ', mais il n''est pas ' + Lieu(aux1) + '.'
    else if not dans2 then
      texte := 'Faux : X est bien ' + Lieu(aux1) + ', mais il n''est pas ' + Lieu(aux2) + '.'
    else
      texte := 'Faux : X n''est pas ' + Attendu(genre) + '.';
    Message(texte);
  end
  else
    Message('Faux : X n''est pas ' + Attendu(genre) + '.');
  redessineBrutal(fig);
end;

end.
