{ Vérifie, par la RTTI de la LCL, que chaque propriété d'une fiche Delphi (.dfm texte ou .lfm)
  existe dans la classe LCL correspondante. Liste les propriétés inconnues et les classes inconnues.
  Les fiches elles-mêmes (TFenetre...) sont vérifiées comme des TForm.
  Phase 4 du portage : sert à nettoyer les .dfm avant l'outil de conversion de Lazarus, qui
  boucle sur certaines propriétés inconnues.

  Compilation (voir outils/LISEZMOI.md) :
    fpc -Mobjfpc -Fu<lazarus>/lcl/units/x86_64-linux -Fu<lazarus>/lcl/units/x86_64-linux/nogui
        -Fu<lazarus>/components/lazutils/lib/x86_64-linux -FU<sortie> outils/verifier_proprietes_fiches.pas
  Usage : verifier_proprietes_fiches fiche1.dfm [fiche2.dfm ...]
  Sortie : une ligne « fichier<TAB>objet: Classe<TAB>propriété<TAB>INCONNUE|CLASSE INCONNUE » par problème. }
program verifier_proprietes_fiches;

{$mode objfpc}{$H+}

uses
  Interfaces, Classes, SysUtils, TypInfo,
  Forms, Controls, StdCtrls, ExtCtrls, ComCtrls, Buttons, Grids, Menus, ActnList,
  Dialogs, CheckLst, ImgList;

var
  NomFichier: string;
  NbProblemes: integer = 0;

function ClasseLCL(const NomClasse: string; Racine: boolean): TPersistentClass;
begin
  Result := GetClass(NomClasse);
  if (Result = nil) and Racine then
    Result := TForm;
end;

procedure Signaler(const Objet, Prop, Quoi: string);
begin
  WriteLn(NomFichier, #9, Objet, #9, Prop, #9, Quoi);
  Inc(NbProblemes);
end;

{ Vérifie un chemin de propriété « A.B.C » sur la classe C. }
function CheminExiste(C: TClass; const Chemin: string): boolean;
var
  Morceaux: TStringArray;
  i: integer;
  PI: PPropInfo;
begin
  Result := False;
  Morceaux := Chemin.Split('.');
  for i := 0 to High(Morceaux) do
  begin
    if C = nil then exit;
    PI := GetPropInfo(C, Morceaux[i]);
    if PI = nil then exit;
    if i < High(Morceaux) then
    begin
      if PI^.PropType^.Kind <> tkClass then exit;
      C := GetTypeData(PI^.PropType)^.ClassType;
    end;
  end;
  Result := True;
end;

procedure LireObjet(D: TAbstractObjectReader; Racine: boolean);
var
  Drapeaux: TFilerFlags;
  Position: integer;
  NomClasse, NomObjet, Prop: string;
  C: TPersistentClass;
begin
  Position := 0;
  NomClasse := '';
  NomObjet := '';
  D.BeginComponent(Drapeaux, Position, NomClasse, NomObjet);
  C := ClasseLCL(NomClasse, Racine);
  if C = nil then
    Signaler(NomObjet + ': ' + NomClasse, '', 'CLASSE INCONNUE');
  while D.NextValue <> vaNull do
  begin
    Prop := D.BeginProperty;
    if (C <> nil) and not CheminExiste(C, Prop) then
      Signaler(NomObjet + ': ' + NomClasse, Prop, 'INCONNUE');
    D.SkipValue;
  end;
  D.ReadValue; { fin des propriétés }
  while D.NextValue <> vaNull do
    LireObjet(D, False);
  D.ReadValue; { fin des enfants }
end;

procedure VerifierFichier(const F: string);
var
  Texte, Binaire: TMemoryStream;
  L: TReader;
begin
  NomFichier := F;
  Texte := TMemoryStream.Create;
  Binaire := TMemoryStream.Create;
  try
    Texte.LoadFromFile(F);
    ObjectTextToBinary(Texte, Binaire);
    Binaire.Position := 0;
    L := TReader.Create(Binaire, 4096);
    try
      L.Driver.ReadSignature;
      LireObjet(L.Driver, True);
    finally
      L.Free;
    end;
  finally
    Texte.Free;
    Binaire.Free;
  end;
end;

var
  i: integer;
begin
  RegisterClasses([TForm, TFrame, TButton, TLabel, TEdit, TMemo, TListBox, TComboBox, TCheckBox,
    TRadioButton, TGroupBox, TStaticText, TScrollBar, TPanel, TPaintBox, TImage, TBevel,
    TSplitter, TTimer, TScrollBox, TShape, TToolBar, TToolButton, TStatusBar, TTreeView,
    TListView, TPageControl, TTabSheet, TProgressBar, TTrackBar, TUpDown, TBitBtn, TSpeedButton,
    TStringGrid, TDrawGrid, TMainMenu, TPopupMenu, TMenuItem, TActionList, TAction,
    TOpenDialog, TSaveDialog, TFontDialog, TColorDialog, TCheckListBox, TImageList]);
  for i := 1 to ParamCount do
    VerifierFichier(ParamStr(i));
  WriteLn(StdErr, NbProblemes, ' problème(s)');
end.
