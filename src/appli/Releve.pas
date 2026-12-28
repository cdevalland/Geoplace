{ Relevé des valeurs calculées d'une figure (portage, phase 9, tests de non-régression).

  Écrit, pour chaque objet de la figure, son genre, s'il est hors service et ses réels
  calculés (tableau CR). Le même relevé est fait par la version Windows d'origine avec
  tests/releve/releveref.pas ; tests/releve.sh compare les deux.

  Format : « Cadre<tab>largeur<tab>hauteur » (zone de la figure en pixels, dont dépendent
  les bornes des repères), « NbOC<tab>n », puis une ligne par objet :
    numéro<tab>genre<tab>HS (0 ou 1)<tab>réels séparés par des espaces<tab>nom
  (le nom n'existe que dans le relevé du portage). }
unit Releve;

{$mode objfpc}{$H+}

interface

uses Classes;

function EcritReleve(figureDuPlan: Boolean; numero: Integer; const nomFichier: string): Boolean;
{ Résumé lisible pour la vérification d'une figure (unité Verification) : coordonnées des points,
  valeurs numériques, objets qui n'existent pas dans la position actuelle. }
function ResumeFigure(figureDuPlan: Boolean; numero: Integer): TStringList;

implementation

uses SysUtils, GPType, GEtype, gcconst;

function Nombre(x: Double): string;
var fs: TFormatSettings;
begin
  fs := DefaultFormatSettings;
  fs.DecimalSeparator := '.';
  Result := FloatToStrF(x, ffGeneral, 17, 0, fs);
end;

function EcritReleve(figureDuPlan: Boolean; numero: Integer; const nomFichier: string): Boolean;
var sortie: TStringList; i, k: Integer; ligne: string;
begin
  Result := False;
  sortie := TStringList.Create;
  try
    if figureDuPlan then
      with GPType.TableDesFigures[numero]^ do begin
        sortie.Add('Cadre'#9 + IntToStr(largCadre) + #9 + IntToStr(hautCadre));
        sortie.Add('NbOC'#9 + IntToStr(NbOC));
        for i := 1 to NbOC do with OC[i] do begin
          ligne := IntToStr(i) + #9 + IntToStr(genre) + #9 + IntToStr(Ord(HS)) + #9;
          for k := 0 to NoCR - 1 do begin
            if k > 0 then ligne := ligne + ' ';
            ligne := ligne + Nombre(CR[NuCR + k]);
          end;
          sortie.Add(ligne + #9 + nomOC(i));
        end;
      end
    else
      with GEtype.TableDesFigures[numero]^ do begin
        sortie.Add('Cadre'#9 + IntToStr(largCadre) + #9 + IntToStr(hautCadre));
        sortie.Add('NbOC'#9 + IntToStr(NbOC));
        for i := 1 to NbOC do with OC[i] do begin
          ligne := IntToStr(i) + #9 + IntToStr(genre) + #9 + IntToStr(Ord(HS)) + #9;
          for k := 0 to NoCR - 1 do begin
            if k > 0 then ligne := ligne + ' ';
            ligne := ligne + Nombre(CR[NuCR + k]);
          end;
          sortie.Add(ligne + #9 + nomOC(i));
        end;
      end;
    sortie.SaveToFile(nomFichier);
    Result := True;
  finally
    sortie.Free;
  end;
end;

function ResumeFigure(figureDuPlan: Boolean; numero: Integer): TStringList;
var absents: string; i: Integer; xmin, xmax, ymin, ymax: Double;

  function Arrondi(x: Double): string;
  var fs: TFormatSettings;
  begin
    fs := DefaultFormatSettings;
    fs.DecimalSeparator := '.';
    Result := FormatFloat('0.#####', x, fs);
    if Result = '-0' then Result := '0';
  end;

  procedure Objet(const nom: string; genre: Integer; absent: Boolean; const v: array of Double);
  var ligne: string; k: Integer;
  begin
    if absent then begin
      if nom <> '' then absents := absents + ', ' + nom;
      Exit;
    end;
    if (nom = '') or (Length(v) = 0) or not (genre in [ge_point, ge_scalaire]) then Exit;
    for k := 0 to High(v) do if Abs(v[k]) > 1e12 then Exit;
    if genre = ge_scalaire then ligne := nom + ' = ' + Arrondi(v[0])
    else begin
      ligne := nom + ' (';
      for k := 0 to High(v) do begin
        if k > 0 then ligne := ligne + ' ; ';
        ligne := ligne + Arrondi(v[k]);
      end;
      ligne := ligne + ')';
      if figureDuPlan and ((v[0] < xmin) or (v[0] > xmax) or (v[1] < ymin) or (v[1] > ymax)) then
        ligne := ligne + ' hors du cadre';
    end;
    Result.Add('  ' + ligne);
  end;

begin
  Result := TStringList.Create;
  absents := '';
  Result.Add('Points et valeurs :');
  if figureDuPlan then
    with GPType.TableDesFigures[numero]^ do begin
      with OC[4] do begin{Roxy : bornes de la fenêtre après le repère}
        xmin := CR[NuCR + 6]; xmax := CR[NuCR + 7]; ymin := CR[NuCR + 8]; ymax := CR[NuCR + 9];
      end;
      for i := GPType.premOC to NbOC do with OC[i] do
        if (genre = ge_point) and (NoCR >= 2) then Objet(nomOC(i), genre, HS, [CR[NuCR], CR[NuCR + 1]])
        else if (genre = ge_scalaire) and (NoCR >= 1) then Objet(nomOC(i), genre, HS, [CR[NuCR]])
        else Objet(nomOC(i), genre, HS, []);
      Result.Insert(0, 'Fenêtre : x de ' + Arrondi(xmin) + ' à ' + Arrondi(xmax)
        + ', y de ' + Arrondi(ymin) + ' à ' + Arrondi(ymax));
    end
  else
    with GEtype.TableDesFigures[numero]^ do
      for i := GEtype.premOC to NbOC do with OC[i] do
        if (genre = ge_point) and (NoCR >= 3) then Objet(nomOC(i), genre, HS, [CR[NuCR], CR[NuCR + 1], CR[NuCR + 2]])
        else if (genre = ge_scalaire) and (NoCR >= 1) then Objet(nomOC(i), genre, HS, [CR[NuCR]])
        else Objet(nomOC(i), genre, HS, []);
  if absents <> '' then
    Result.Insert(0, 'Objets qui n''existent pas dans cette position : ' + Copy(absents, 3, MaxInt));
end;

end.
