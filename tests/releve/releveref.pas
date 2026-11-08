{ Relevé des valeurs calculées par la version Windows d'origine (phase 9).

  Petit programme Windows 32 bits, lancé sous wine : il charge une figure dans
  geoplan.dll ou Geospace.dll (reference-windows/), puis lit dans la mémoire de la
  DLL les réels calculés de chaque objet et écrit le relevé, au même format que
  l'option de relevé du portage (variable GEOPLACE_RELEVE, unité Releve).

  Les DLL n'exportent pas de fonction qui renvoie ces valeurs : les adresses de la
  table des figures et la place des champs (OC, CR, HS) ont été lues dans le code
  compilé des DLL (désassemblage de GPValeurScalaireDouble et de CR1, voir
  tests/LISEZMOI.md). Elles ne valent que pour ces DLL précises.

  Compilation (compilateur croisé FPC i386-win32, utile seulement pour régénérer
  les relevés de référence, qui sont versionnés) :
    ppcross386 -Twin32 -O1 tests/releve/releveref.pas
  Usage :
    wine releveref.exe plan|espace DOSSIER_DLL FIGURE SORTIE [LARGEUR HAUTEUR]
  LARGEUR x HAUTEUR : cadre de la figure en pixels, 1278 x 925 par défaut (celui du portage
  maximisé dans l'écran virtuel 1280 x 1024 des tests). }
program releveref;

{$mode objfpc}{$H+}

uses Windows, SysUtils, Classes;

type
  {creeFigureGPPourFenetreExterne / creeFigureGEPourFenetreExterne : la création utilisée par
   GeoplanGeospace.exe ; convention « register » de Delphi, que FPC i386 reproduit}
  TCreeFig = function(Hote: HWND; NomComplet: PChar; CouleurFond: COLORREF): Integer; register;
  TRepeint = procedure(NumFig: Integer; DC: HDC); register;
  TDisposition = record
    NomDll, NomCreation, NomRepeint: string;
    AdresseTable: PtrUInt;  {adresse (base 400000) qui contient l'adresse de la table des figures}
    DecalageTable: Integer; {la figure n est à table + 4*n + DecalageTable}
    BaseOC, BaseCR, PlaceHS: PtrUInt;
  end;

const
  TailleOC = 44;
  Plan: TDisposition = (NomDll: 'geoplan.dll'; NomCreation: 'creeFigureGPPourFenetreExterne'; NomRepeint: 'repeintFigureGPparNumero';
    AdresseTable: $5CAC3C; DecalageTable: -4; BaseOC: $E5F4; BaseCR: $1C4; PlaceHS: 38);
  Espace: TDisposition = (NomDll: 'Geospace.dll'; NomCreation: 'creeFigureGEPourFenetreExterne'; NomRepeint: 'repeintFigureGEparNumero';
    AdresseTable: $5848F8; DecalageTable: 0; BaseOC: $9304; BaseCR: $26C; PlaceHS: 34);

function Nombre(x: Double): string;
var fs: TFormatSettings;
begin
  fs := DefaultFormatSettings;
  fs.DecimalSeparator := '.';
  Result := FloatToStrF(x, ffGeneral, 17, 0, fs);
end;

var
  D: TDisposition;
  Module: HMODULE;
  Cree: TCreeFig;
  Repeint: TRepeint;
  DC: HDC;
  Msg: TMsg;
  Fin: DWORD;
  Hote: HWND;
  NomFig: AnsiString;
  Largeur, Hauteur: Integer;
  Rect: TRect;
  Num, i, k: Integer;
  Table, Fig, Obj: PByte;
  NbOC, NoCR: Byte;
  NuCR: Word;
  Ligne: string;
  Sortie: TStringList;
begin
  if ParamCount < 4 then begin
    WriteLn('usage : releveref plan|espace DOSSIER_DLL FIGURE SORTIE');
    Halt(2);
  end;
  if ParamStr(1) = 'espace' then D := Espace else D := Plan;
  SetCurrentDirectory(PChar(ParamStr(2)));{Geospace.dll a besoin de geoplan.dll}
  Module := LoadLibrary(PChar(IncludeTrailingPathDelimiter(ParamStr(2)) + D.NomDll));
  if Module = 0 then begin WriteLn('DLL introuvable'); Halt(3); end;
  Pointer(Cree) := GetProcAddress(Module, PChar(D.NomCreation));
  Pointer(Repeint) := GetProcAddress(Module, PChar(D.NomRepeint));

  NomFig := ParamStr(3);{chemin au format Windows (avec des \), comme le passe GeoplanGeospace.exe}
  Largeur := StrToIntDef(ParamStr(5), 1278);
  Hauteur := StrToIntDef(ParamStr(6), 925);

  {fenêtre hôte sans bord : sa zone cliente, c'est-à-dire le cadre de la figure, fait exactement
   Largeur x Hauteur pixels (les bornes des repères en dépendent)}
  Hote := CreateWindow('STATIC', 'releve', WS_POPUP, 0, 0, Largeur, Hauteur, 0, 0, HInstance, nil);
  GetClientRect(Hote, Rect);
  Num := Cree(Hote, PChar(NomFig), RGB(255, 255, 255));
  if Num <= 0 then begin WriteLn('figure non créée'); Halt(4); end;
  {un premier dessin, comme GeoplanGeospace.exe à l'affichage de la fenêtre : certains réels
   (pas des courbes, intervalles…) ne sont calculés qu'au dessin}
  DC := GetDC(Hote);
  Repeint(Num, DC);
  ReleaseDC(Hote, DC);
  {puis les messages et minuteries de la DLL pendant 1,5 s (exécution différée, commandes lancées
   à l'ouverture…), comme le portage qui fait son relevé quand la figure est ouverte et affichée}
  Fin := GetTickCount + 1500;
  while GetTickCount < Fin do begin
    while PeekMessage(Msg, 0, 0, 0, PM_REMOVE) do begin
      TranslateMessage(Msg);
      DispatchMessage(Msg);
    end;
    Sleep(10);
  end;

  Table := PPointer(Module + D.AdresseTable - $400000)^;
  Fig := PPointer(Table + 4 * Num + D.DecalageTable)^;
  NbOC := Fig^;
  Sortie := TStringList.Create;
  Sortie.Add('Cadre'#9 + IntToStr(Rect.Right - Rect.Left) + #9 + IntToStr(Rect.Bottom - Rect.Top));
  Sortie.Add('NbOC'#9 + IntToStr(NbOC));
  for i := 1 to NbOC do begin
    Obj := Fig + D.BaseOC + TailleOC * i;
    NoCR := Obj[4];
    NuCR := PWord(Obj + 6)^;
    Ligne := IntToStr(i) + #9 + IntToStr(Obj[0]) + #9 + IntToStr(Ord(Obj[D.PlaceHS] <> 0)) + #9;
    for k := 0 to NoCR - 1 do begin
      if k > 0 then Ligne := Ligne + ' ';
      Ligne := Ligne + Nombre(PDouble(Fig + D.BaseCR + 8 * (NuCR + k))^);
    end;
    Sortie.Add(Ligne);
  end;
  Sortie.SaveToFile(ParamStr(4));
  Sortie.Free;
  Halt(0);{sans détruire la figure : la DLL n'a pas de boucle de messages ici}
end.
