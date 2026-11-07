{ Conversion d'une fiche Delphi .dfm binaire en .dfm texte (phase 4 du portage).
  Compilation : fpc -FUlib outils/dfm_binaire_vers_texte.pas
  Usage : dfm_binaire_vers_texte entree.dfm sortie.dfm }
program dfmtxt;
{$mode objfpc}{$H+}
uses Classes, SysUtils;
var src, dst: TFileStream;
begin
  src := TFileStream.Create(ParamStr(1), fmOpenRead);
  dst := TFileStream.Create(ParamStr(2), fmCreate);
  try
    ObjectResourceToText(src, dst);
  finally
    src.Free; dst.Free;
  end;
end.
