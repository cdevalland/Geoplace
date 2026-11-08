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

function EcritReleve(figureDuPlan: Boolean; numero: Integer; const nomFichier: string): Boolean;

implementation

uses Classes, SysUtils, GPType, GEtype;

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

end.
