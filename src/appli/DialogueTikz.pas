{ Fenêtres de la commande Editer → Copier la figure en TikZ (portage) : une première demande la
  taille du dessin et s'il faut commenter le code ; une seconde montre le code obtenu, avec un
  bouton qui le copie dans le presse-papiers, prêt à être collé dans un document LaTeX.

  Les réponses sont gardées dans les préférences (propriété Tikz) pour la fois suivante. }
unit DialogueTikz;

{$mode objfpc}{$H+}

interface

uses TikzCommun;

{ Demande les options. largeur, hauteur : partie visible de la figure, en unités du repère (Roxy, ou Rxyz dans l'espace).
  Renvoie False si l'utilisateur annule. }
function DemandeOptionsTikz(largeur, hauteur: Double; espace: Boolean; langue: Word; out options: TOptionsTikz): Boolean;

{ Montre le code et permet de le copier. }
procedure AfficheCodeTikz(const code: string; langue: Word);

{ Texte de l'article de menu }
function IntituleMenuTikz(langue: Word): string;

implementation

uses Classes, SysUtils, Forms, Controls, Graphics, StdCtrls, ExtCtrls, Clipbrd, LCLIntf, LCLType,
  GCconst, GPEimpor;

const
  LargeurMin = 1; LargeurMax = 40; {largeur du dessin, en cm}

type
  TFenetreOptions = class(TForm)
  private
    FLangue: Word;
    FLargeur, FHauteur: Double;
    FUnite, FImposer: TRadioButton;
    FTexteUnite, FTexteLargeur, FTaille: TLabel;
    FSaisieUnite, FSaisieLargeur: TEdit;
    FCommenter: TCheckBox;
    FBoutonOK: TButton;
    procedure Change(Sender: TObject);
    procedure SaisieEntree(Sender: TObject);
    function LargeurVoulue(out cm: Double): Boolean;
  public
    constructor CreerPour(largeur, hauteur: Double; espace: Boolean; langue: Word);
    procedure LitOptions(out options: TOptionsTikz);
  end;

  TFenetreCode = class(TForm)
  private
    FLangue: Word;
    FCode: TMemo;
    FBoutonCopier: TButton;
    procedure Copie(Sender: TObject);
  public
    constructor CreerPour(const code: string; langue: Word);
  end;

function EchelleEcran(n: Integer): Integer;
begin
  Result := MulDiv(n, Screen.PixelsPerInch, 96);
end;

function Traduit(langue: Word; const fr, en, de, it: string): string;
begin
  case langue of
    Anglais: Result := en;
    Allemand: Result := de;
    Italien: Result := it;
  else Result := fr;
  end;
end;

function IntituleMenuTikz(langue: Word): string;
begin
  Result := Traduit(langue, 'Copier la figure en Ti&kZ (LaTeX)...', 'Copy figure as Ti&kZ (LaTeX)...',
    'Figur als Ti&kZ (LaTeX) kopieren...', 'Copiare la figura in Ti&kZ (LaTeX)...');
end;

{ nombre positif, avec une virgule ou un point }
function LitNombre(const texte: string; out valeur: Double): Boolean;
var code: Integer;
begin
  Val(StringReplace(Trim(texte), ',', '.', []), valeur, code);
  Result := (code = 0) and (valeur > 0);
end;

{ partie n (à partir de 0) d'un texte dont les parties sont séparées par ; }
function Partie(const texte: string; n: Integer): string;
var parties: TStringArray;
begin
  parties := texte.Split([';']);
  if n < Length(parties) then Result := parties[n] else Result := '';
end;

{ rangée de boutons au bas d'une fenêtre }
function RangeeBoutons(fenetre: TForm): TPanel;
begin
  Result := TPanel.Create(fenetre);
  Result.Parent := fenetre;
  Result.Align := alBottom;
  Result.BevelOuter := bvNone;
  Result.AutoSize := True;
  Result.BorderSpacing.Around := EchelleEcran(8);
end;

function AjouteBouton(rangee: TPanel; const intitule: string; rang: Integer): TButton;
begin
  Result := TButton.Create(rangee.Owner);
  Result.Parent := rangee;
  Result.Align := alRight;
  Result.Left := rang * 1000; {le rang le plus grand est le plus à droite}
  Result.AutoSize := True;
  Result.Constraints.MinWidth := EchelleEcran(90);
  Result.BorderSpacing.Left := EchelleEcran(8);
  Result.Caption := intitule;
end;

{ ---------- options ---------- }

constructor TFenetreOptions.CreerPour(largeur, hauteur: Double; espace: Boolean; langue: Word);
var
  memorise: string;
  rangee: TPanel;
  marge, haut: Integer;
  bouton: TButton;
  essai: Double;

  function Texte(const s: string; retrait: Integer): TLabel;
  begin
    Result := TLabel.Create(Self);
    Result.Parent := Self;
    Result.SetBounds(marge + retrait, haut, EchelleEcran(440), EchelleEcran(20));
    Result.Caption := s;
  end;

  function Choix(const s: string; coche: Boolean): TRadioButton;
  begin
    Result := TRadioButton.Create(Self);
    Result.Parent := Self;
    Result.Left := marge;
    Result.Top := haut;
    Result.Caption := s;
    Result.Checked := coche;
    haut := haut + EchelleEcran(28);
  end;

  { zone de saisie à droite de son texte }
  function Saisie(aCoteDe: TLabel; const valeur: string): TEdit;
  begin
    Result := TEdit.Create(Self);
    Result.Parent := Self;
    Result.Width := EchelleEcran(70);
    Result.AnchorSideLeft.Control := aCoteDe;
    Result.AnchorSideLeft.Side := asrRight;
    Result.BorderSpacing.Left := EchelleEcran(8);
    Result.AnchorSideTop.Control := aCoteDe;
    Result.AnchorSideTop.Side := asrCenter;
    Result.Anchors := [akLeft, akTop];
    Result.Text := valeur;
    haut := haut + EchelleEcran(36);
  end;

  function OuDefaut(const s, defaut: string): string;
  begin
    if LitNombre(s, essai) then Result := s else Result := defaut;
  end;

begin
  inherited CreateNew(nil);
  FLangue := langue;
  FLargeur := largeur;
  FHauteur := hauteur;
  memorise := LitProprieteGeoplace('Tikz');
  marge := EchelleEcran(14);
  haut := marge;
  BorderStyle := bsDialog;
  Position := poMainFormCenter;
  Caption := Traduit(langue, 'Copier la figure en TikZ', 'Copy figure as TikZ',
    'Figur als TikZ kopieren', 'Copiare la figura in TikZ');

  with Texte(Traduit(langue,
    'C''est la partie visible de la figure qui est exportée. Pour n''en exporter qu''une partie, '
      + 'choisissez d''abord « Limiter l''image » dans le menu Editer, puis déplacez les bords du cadre.',
    'The visible part of the figure is exported. To export only a part of it, first choose '
      + '"Limit picture" in the Edit menu, then move the edges of the frame.',
    'Der sichtbare Teil der Figur wird exportiert. Um nur einen Teil zu exportieren, wählen Sie '
      + 'zuerst „Bild einschränken“ im selben Menü und verschieben Sie dann die Ränder des Rahmens.',
    'Viene esportata la parte visibile della figura. Per esportarne solo una parte, scegliete '
      + 'prima «Limitare l''immagine» nello stesso menu, poi spostate i bordi della cornice.'), 0) do
  begin
    AutoSize := False;
    WordWrap := True;
    Height := EchelleEcran(56);
  end;
  haut := haut + EchelleEcran(64);

  FUnite := Choix(Traduit(langue, 'Utiliser l''unité de la figure', 'Use the unit of the figure',
    'Einheit der Figur verwenden', 'Usare l''unità della figura'), Partie(memorise, 0) <> 'largeur');
  FTexteUnite := Texte(Traduit(langue, 'Longueur en cm d''une unité (repère Roxy) :',
    'Length in cm of one unit (Roxy frame):', 'Länge einer Einheit in cm (Roxy):',
    'Lunghezza in cm di un''unità (Roxy):'), EchelleEcran(24));
  if espace then FTexteUnite.Caption := StringReplace(FTexteUnite.Caption, 'Roxy', 'Rxyz', []);
  FSaisieUnite := Saisie(FTexteUnite, OuDefaut(Partie(memorise, 1), '1'));

  FImposer := Choix(Traduit(langue, 'Imposer la largeur du dessin', 'Set the width of the drawing',
    'Breite der Zeichnung festlegen', 'Imporre la larghezza del disegno'), Partie(memorise, 0) = 'largeur');
  FTexteLargeur := Texte(Traduit(langue, 'Largeur en cm (%d à %d) :', 'Width in cm (%d to %d):',
    'Breite in cm (%d bis %d):', 'Larghezza in cm (da %d a %d):'), EchelleEcran(24));
  FTexteLargeur.Caption := Format(FTexteLargeur.Caption, [LargeurMin, LargeurMax]);
  FSaisieLargeur := Saisie(FTexteLargeur, OuDefaut(Partie(memorise, 2), '15'));

  FTaille := Texte('', 0);
  haut := haut + EchelleEcran(30);

  FCommenter := TCheckBox.Create(Self);
  FCommenter.Parent := Self;
  FCommenter.SetBounds(marge, haut, EchelleEcran(300), EchelleEcran(22));
  FCommenter.Caption := Traduit(langue, 'Commenter le code', 'Comment the code',
    'Code kommentieren', 'Commentare il codice');
  FCommenter.Checked := Partie(memorise, 3) <> 'non';
  haut := haut + EchelleEcran(34);

  rangee := RangeeBoutons(Self);
  FBoutonOK := AjouteBouton(rangee, 'OK', 0);
  FBoutonOK.Default := True;
  FBoutonOK.ModalResult := mrOk;
  bouton := AjouteBouton(rangee, Traduit(langue, 'Annuler', 'Cancel', 'Abbrechen', 'Annulla'), 1);
  bouton.Cancel := True;
  bouton.ModalResult := mrCancel;

  FBoutonOK.TabOrder := 0;
  rangee.TabOrder := 10;
  ClientWidth := EchelleEcran(468);
  ClientHeight := haut + EchelleEcran(48);

  FUnite.OnChange := @Change;
  FImposer.OnChange := @Change;
  FSaisieUnite.OnChange := @Change;
  FSaisieLargeur.OnChange := @Change;
  FSaisieUnite.OnEnter := @SaisieEntree;
  FSaisieLargeur.OnEnter := @SaisieEntree;
  Change(nil);
  if FImposer.Checked then ActiveControl := FSaisieLargeur else ActiveControl := FSaisieUnite;
end;

{ entrer dans une zone de saisie choisit l'option correspondante }
procedure TFenetreOptions.SaisieEntree(Sender: TObject);
begin
  if Sender = FSaisieUnite then FUnite.Checked := True else FImposer.Checked := True;
end;

function TFenetreOptions.LargeurVoulue(out cm: Double): Boolean;
begin
  if FUnite.Checked then
  begin
    Result := LitNombre(FSaisieUnite.Text, cm);
    if Result then cm := cm * FLargeur;
  end
  else Result := LitNombre(FSaisieLargeur.Text, cm);
end;

{ montre la taille obtenue ; OK n'est possible que si elle convient }
procedure TFenetreOptions.Change(Sender: TObject);
var
  cm: Double;
  correct: Boolean;
begin
  correct := LargeurVoulue(cm);
  if correct then
  begin
    FTaille.Caption := Format(Traduit(FLangue, 'Taille du dessin : %.1f cm × %.1f cm',
      'Size of the drawing: %.1f cm × %.1f cm', 'Größe der Zeichnung: %.1f cm × %.1f cm',
      'Dimensioni del disegno: %.1f cm × %.1f cm'), [cm, cm * FHauteur / FLargeur]);
    correct := (cm >= LargeurMin - 1E-6) and (cm <= LargeurMax + 1E-6);
    if not correct then
      FTaille.Caption := FTaille.Caption + ' ' + Format(Traduit(FLangue,
        '(largeur possible : %d à %d cm)', '(possible width: %d to %d cm)',
        '(mögliche Breite: %d bis %d cm)', '(larghezza possibile: da %d a %d cm)'), [LargeurMin, LargeurMax]);
  end
  else FTaille.Caption := Traduit(FLangue, 'Entrez un nombre positif.', 'Enter a positive number.',
    'Geben Sie eine positive Zahl ein.', 'Inserite un numero positivo.');
  if correct then FTaille.Font.Color := clDefault else FTaille.Font.Color := clRed;
  FBoutonOK.Enabled := correct;
end;

procedure TFenetreOptions.LitOptions(out options: TOptionsTikz);
const
  modes: array[Boolean] of string = ('largeur', 'unite');
  ouiNon: array[Boolean] of string = ('non', 'oui');
begin
  LargeurVoulue(options.LargeurCm);
  options.Commentaires := FCommenter.Checked;
  EnregistreProprieteGeoplace('Tikz', modes[FUnite.Checked] + ';' + Trim(FSaisieUnite.Text) + ';'
    + Trim(FSaisieLargeur.Text) + ';' + ouiNon[FCommenter.Checked]);
end;

function DemandeOptionsTikz(largeur, hauteur: Double; espace: Boolean; langue: Word; out options: TOptionsTikz): Boolean;
var fenetre: TFenetreOptions;
begin
  options := Default(TOptionsTikz);
  fenetre := TFenetreOptions.CreerPour(largeur, hauteur, espace, langue);
  try
    Result := fenetre.ShowModal = mrOk;
    if Result then fenetre.LitOptions(options);
  finally
    fenetre.Free;
  end;
end;

{ ---------- code ---------- }

constructor TFenetreCode.CreerPour(const code: string; langue: Word);
var
  rangee: TPanel;
  bouton: TButton;
  consigne: TLabel;
begin
  inherited CreateNew(nil);
  FLangue := langue;
  Caption := Traduit(langue, 'Code TikZ de la figure', 'TikZ code of the figure',
    'TikZ-Code der Figur', 'Codice TikZ della figura');
  Position := poMainFormCenter;
  BorderIcons := [biSystemMenu, biMaximize];
  ClientWidth := EchelleEcran(720);
  ClientHeight := EchelleEcran(480);
  Constraints.MinWidth := EchelleEcran(360);
  Constraints.MinHeight := EchelleEcran(200);

  consigne := TLabel.Create(Self);
  consigne.Parent := Self;
  consigne.Align := alTop;
  consigne.WordWrap := True;
  consigne.BorderSpacing.Around := EchelleEcran(8);
  consigne.Caption := Traduit(langue,
    'À coller dans un document LaTeX dont le préambule contient \usepackage{tikz}.',
    'Paste into a LaTeX document whose preamble contains \usepackage{tikz}.',
    'In ein LaTeX-Dokument einfügen, dessen Präambel \usepackage{tikz} enthält.',
    'Da incollare in un documento LaTeX il cui preambolo contiene \usepackage{tikz}.');

  rangee := RangeeBoutons(Self);
  FBoutonCopier := AjouteBouton(rangee, Traduit(langue, 'Copier le code', 'Copy the code',
    'Code kopieren', 'Copiare il codice'), 0);
  FBoutonCopier.OnClick := @Copie;
  FBoutonCopier.Default := True;
  bouton := AjouteBouton(rangee, Traduit(langue, 'Fermer', 'Close', 'Schließen', 'Chiudere'), 1);
  bouton.Cancel := True;
  bouton.ModalResult := mrCancel;

  FCode := TMemo.Create(Self);
  FCode.Parent := Self;
  FCode.Align := alClient;
  FCode.BorderSpacing.Left := EchelleEcran(8);
  FCode.BorderSpacing.Right := EchelleEcran(8);
  FCode.WordWrap := False;
  FCode.ScrollBars := ssAutoBoth;
  FCode.ReadOnly := True;
  FCode.Font.Name := {$IFDEF WINDOWS}'Courier New'{$ELSE}{$IFDEF DARWIN}'Menlo'{$ELSE}'Monospace'{$ENDIF}{$ENDIF};
  FCode.Lines.Text := code;
  FCode.SelStart := 0;
  ActiveControl := FBoutonCopier;
end;

procedure TFenetreCode.Copie(Sender: TObject);
begin
  Clipboard.AsText := FCode.Lines.Text;
  FBoutonCopier.Caption := Traduit(FLangue, 'Code copié', 'Code copied', 'Code kopiert', 'Codice copiato');
end;

procedure AfficheCodeTikz(const code: string; langue: Word);
var fenetre: TFenetreCode;
begin
  fenetre := TFenetreCode.CreerPour(code, langue);
  try
    fenetre.ShowModal;
  finally
    fenetre.Free;
  end;
end;

end.
