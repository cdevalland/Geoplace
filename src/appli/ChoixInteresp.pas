{ Fenêtre de choix d'une situation d'Interesp (portage, menu Fichier → Jeu de recherches
  d'intersections).

  Reprend le fonctionnement du programme Interesp (AID-CREEM, 2003) : pour chaque série de
  situations, un texte d'introduction, puis, après « Suite », les vignettes des situations ;
  un clic sur une vignette ouvre la situation.

  Tout est lu dans le dossier Interesp livré avec le programme, rien n'est compilé dans
  l'exécutable (un texte se corrige, une vignette se remplace sans recompiler) :
    Interesp/<série>/Introduction.txt     texte d'introduction (UTF-8) : première ligne = titre,
                                          paragraphes séparés par une ligne vide, le dernier
                                          (« Appuyez sur le bouton SUITE… ») en couleur ;
    Interesp/<série>/SituationNN.g3w      les situations ;
    Interesp/<série>/vignettes/SituationNN.png   la vignette de chacune (même nom).
  Une série est un sous-dossier qui contient des figures ; une figure sans vignette a une case
  avec son nom. Les séries sont dans l'ordre d'Interesp (« Intersections classiques » d'abord),
  les autres sous-dossiers ensuite, par ordre alphabétique.

  Le texte des situations n'existe qu'en français : seuls les boutons sont traduits. }
unit ChoixInteresp;

{$mode objfpc}{$H+}

interface

{ Affiche la fenêtre de choix. Renvoie False si le dossier ne contient aucune série (l'appelant
  ouvre alors le dialogue de fichiers) ; sinon True, avec dans nom la situation choisie, ou ''
  si la fenêtre a été fermée sans choix. langue : constante de GCconst (Francais, Anglais…). }
function ChoisirSituationInteresp(const dossier: string; langue: Word; out nom: string): Boolean;

implementation

uses Classes, SysUtils, Math, Forms, Controls, Graphics, StdCtrls, ExtCtrls, ComCtrls,
  LCLType, GCconst, BGRABitmap, BGRABitmapTypes;

const
  SerieEnTete = 'Intersections classiques';
  LargeurVignette = 200; HauteurVignette = 165; {taille des vignettes d'Interesp, en pixels}
  Ecart = 8;

type
  { Case d'une vignette. L'image est lue et dessinée par BGRABitmap, et non par un TImage : sous
    Windows, après l'affichage de vignettes PNG par des TImage, les figures ouvertes ensuite ne
    prenaient plus la taille de leur fenêtre (constaté sous wine). }
  TVignette = class(TGraphicControl)
  private
    FImage: TBGRABitmap;
  protected
    procedure Paint; override;
  public
    destructor Destroy; override;
    function Charge(const fichier: string): Boolean;
    property OnClick;
  end;

  TSerie = class
    dossier, titre, introduction, invitation: string;
    figures: TStringList;
    constructor Create(const unDossier: string);
    destructor Destroy; override;
  end;

  TFenetreInteresp = class(TForm)
  private
    FSeries: TList;
    FLangue: Word;
    FOnglets: TTabControl;
    FIntro: TScrollBox;
    FTitre, FTexte, FInvitation: TLabel;
    FGrille: TScrollBox;
    FCases: TList;
    FBoutonPage, FBoutonFermer: TButton;
    FConsigne: TLabel;
    FIntroAffichee: Boolean;
    procedure AfficheSerie;
    procedure AfficheIntroduction(oui: Boolean);
    procedure PlaceCases(Sender: TObject);
    procedure OngletChange(Sender: TObject);
    procedure BoutonPageClick(Sender: TObject);
    procedure CaseClick(Sender: TObject);
    procedure TouchePressee(Sender: TObject; var Key: Word; Shift: TShiftState);
    function Traduit(const fr, en, de, it: string): string;
  public
    choix: string;
    constructor CreerPour(series: TList; langue: Word);
    destructor Destroy; override;
  end;

var
  serieMemorisee: string = '';       {série affichée à la dernière fermeture}
  introductionsLues: TStringList = nil; {séries dont l'introduction a été lue (« Suite »)}

function EchelleEcran(n: Integer): Integer;
begin
  Result := MulDiv(n, Screen.PixelsPerInch, 96);
end;

{ TVignette }

function TVignette.Charge(const fichier: string): Boolean;
begin
  FreeAndNil(FImage);
  try
    FImage := TBGRABitmap.Create(fichier);
  except
    FreeAndNil(FImage);
  end;
  Result := FImage <> nil;
end;

destructor TVignette.Destroy;
begin
  FImage.Free;
  inherited Destroy;
end;

procedure TVignette.Paint;
var l, h: Integer; r: TRect;
begin
  if FImage = nil then exit;
  if (FImage.Width = Width) and (FImage.Height = Height) then
    FImage.Draw(Canvas, 0, 0, True)
  else
  begin {proportions gardées (écran à plus de 96 ppp)}
    l := Width; h := MulDiv(FImage.Height, Width, FImage.Width);
    if h > Height then begin h := Height; l := MulDiv(FImage.Width, Height, FImage.Height); end;
    r := Bounds((Width - l) div 2, (Height - h) div 2, l, h);
    FImage.Draw(Canvas, r, True);
  end;
end;

{ TSerie }

constructor TSerie.Create(const unDossier: string);
var texte: TStringList; i: Integer; para, ligne: string; paragraphes: TStringList;
    info: TSearchRec; ext: string;
begin
  dossier := unDossier;
  titre := ExtractFileName(ExcludeTrailingPathDelimiter(unDossier));
  figures := TStringList.Create;
  figures.Sorted := True;
  if FindFirst(IncludeTrailingPathDelimiter(dossier) + '*', faAnyFile, info) = 0 then
  try
    repeat
      ext := LowerCase(ExtractFileExt(info.Name));
      if ((info.Attr and faDirectory) = 0) and ((ext = '.g3w') or (ext = '.g2w')) then
        figures.Add(info.Name);
    until FindNext(info) <> 0;
  finally
    FindClose(info);
  end;
  if not FileExists(IncludeTrailingPathDelimiter(dossier) + 'Introduction.txt') then exit;
  texte := TStringList.Create;
  paragraphes := TStringList.Create;
  try
    texte.LoadFromFile(IncludeTrailingPathDelimiter(dossier) + 'Introduction.txt');
    if (texte.Count > 0) and (Trim(texte[0]) <> '') then
    begin
      titre := Trim(texte[0]);
      if Copy(titre, 1, 3) = #$EF#$BB#$BF then Delete(titre, 1, 3); {BOM UTF-8}
    end;
    para := '';
    for i := 1 to texte.Count - 1 do
    begin
      ligne := TrimRight(texte[i]);
      if ligne = '' then
      begin
        if para <> '' then paragraphes.Add(para);
        para := '';
      end
      else if para = '' then para := ligne
      else para := para + ' ' + Trim(ligne);
    end;
    if para <> '' then paragraphes.Add(para);
    if paragraphes.Count > 1 then
    begin
      invitation := paragraphes[paragraphes.Count - 1];
      paragraphes.Delete(paragraphes.Count - 1);
    end;
    introduction := '';
    for i := 0 to paragraphes.Count - 1 do
    begin
      if i > 0 then introduction := introduction + LineEnding + LineEnding;
      introduction := introduction + paragraphes[i];
    end;
  finally
    paragraphes.Free;
    texte.Free;
  end;
end;

destructor TSerie.Destroy;
begin
  figures.Free;
  inherited Destroy;
end;

{ TFenetreInteresp }

function TFenetreInteresp.Traduit(const fr, en, de, it: string): string;
begin
  case FLangue of
    Anglais: Result := en;
    Allemand: Result := de;
    Italien: Result := it;
  else Result := fr;
  end;
end;

constructor TFenetreInteresp.CreerPour(series: TList; langue: Word);
var bas: TPanel; i, n: Integer;
begin
  inherited CreateNew(nil);
  FSeries := series;
  FLangue := langue;
  FCases := TList.Create;
  Caption := Traduit('Jeu de recherches d''intersections', 'Intersection search game',
    'Schnittsuchspiel', 'Gioco di ricerca delle intersezioni');
  Position := poMainFormCenter;
  BorderIcons := [biSystemMenu, biMaximize];
  KeyPreview := True;
  OnKeyDown := @TouchePressee;
  {trois colonnes de vignettes, trois rangées si l'écran le permet}
  ClientWidth := Min(3 * EchelleEcran(LargeurVignette) + 4 * EchelleEcran(Ecart) + 30,
    Screen.WorkAreaWidth - 40);
  ClientHeight := Min(3 * EchelleEcran(HauteurVignette + Ecart) + EchelleEcran(Ecart) + 100,
    Screen.WorkAreaHeight - 60);
  Constraints.MinWidth := EchelleEcran(LargeurVignette + 60);
  Constraints.MinHeight := EchelleEcran(300);

  bas := TPanel.Create(Self);
  bas.Parent := Self;
  bas.Align := alBottom;
  bas.BevelOuter := bvNone;
  bas.AutoSize := True;
  bas.BorderSpacing.Around := EchelleEcran(6);

  FBoutonFermer := TButton.Create(Self);
  FBoutonFermer.Parent := bas;
  FBoutonFermer.Align := alRight;
  FBoutonFermer.AutoSize := True;
  FBoutonFermer.Caption := Traduit('Fermer', 'Close', 'Schließen', 'Chiudi');
  FBoutonFermer.ModalResult := mrCancel;
  FBoutonFermer.Cancel := True;

  FBoutonPage := TButton.Create(Self);
  FBoutonPage.Parent := bas;
  FBoutonPage.Align := alLeft;
  FBoutonPage.AutoSize := True;
  FBoutonPage.Constraints.MinWidth := EchelleEcran(110);
  FBoutonPage.OnClick := @BoutonPageClick;

  FConsigne := TLabel.Create(Self);
  FConsigne.Parent := bas;
  FConsigne.Align := alClient;
  FConsigne.Alignment := taCenter;
  FConsigne.Layout := tlCenter;
  FConsigne.Font.Color := clOlive;
  FConsigne.Caption := Traduit('Cliquez sur la situation de votre choix.',
    'Click on the situation of your choice.', 'Klicken Sie auf die gewünschte Situation.',
    'Fate clic sulla situazione scelta.');

  FOnglets := TTabControl.Create(Self);
  FOnglets.Parent := Self;
  FOnglets.Align := alClient;
  for i := 0 to FSeries.Count - 1 do
    FOnglets.Tabs.Add(ExtractFileName(ExcludeTrailingPathDelimiter(TSerie(FSeries[i]).dossier)));
  FOnglets.OnChange := @OngletChange;

  FIntro := TScrollBox.Create(Self);
  FIntro.Parent := FOnglets;
  FIntro.Align := alClient;
  FIntro.BorderStyle := bsNone;
  FIntro.HorzScrollBar.Visible := False;
  FIntro.VertScrollBar.Tracking := True;
  FIntro.Color := clWindow;
  FIntro.ChildSizing.LeftRightSpacing := EchelleEcran(14);
  FIntro.ChildSizing.TopBottomSpacing := EchelleEcran(10);

  FTitre := TLabel.Create(Self);
  FTitre.Parent := FIntro;
  FTitre.Align := alTop;
  FTitre.WordWrap := True;
  FTitre.Font.Color := clRed;
  FTitre.Font.Style := [fsBold];
  FTitre.Font.Height := -EchelleEcran(17);
  FTitre.BorderSpacing.Bottom := EchelleEcran(12);

  FTexte := TLabel.Create(Self);
  FTexte.Parent := FIntro;
  FTexte.Align := alTop;
  FTexte.Top := 1000;
  FTexte.WordWrap := True;
  FTexte.Font.Color := clWindowText;
  FTexte.Font.Height := -EchelleEcran(15);

  FInvitation := TLabel.Create(Self);
  FInvitation.Parent := FIntro;
  FInvitation.Align := alTop;
  FInvitation.Top := 2000;
  FInvitation.WordWrap := True;
  FInvitation.Font.Color := clOlive;
  FInvitation.Font.Height := -EchelleEcran(15);
  FInvitation.BorderSpacing.Top := EchelleEcran(14);

  FGrille := TScrollBox.Create(Self);
  FGrille.Parent := FOnglets;
  FGrille.Align := alClient;
  FGrille.BorderStyle := bsNone;
  FGrille.HorzScrollBar.Visible := False;
  FGrille.VertScrollBar.Tracking := True;
  FGrille.VertScrollBar.Increment := EchelleEcran(HauteurVignette div 3);
  FGrille.Color := clWindow;
  FGrille.OnResize := @PlaceCases;

  n := 0;
  for i := 0 to FSeries.Count - 1 do
    if TSerie(FSeries[i]).dossier = serieMemorisee then n := i;
  FOnglets.TabIndex := n;
  AfficheSerie;
end;

destructor TFenetreInteresp.Destroy;
begin
  FCases.Free;
  inherited Destroy;
end;

procedure TFenetreInteresp.AfficheSerie;
var serie: TSerie; i: Integer; img: TVignette; pan: TPanel; vignette: string;
    commande: TControl;
begin
  serie := TSerie(FSeries[FOnglets.TabIndex]);
  serieMemorisee := serie.dossier;
  FTitre.Caption := serie.titre;
  FTexte.Caption := serie.introduction;
  FInvitation.Caption := serie.invitation;
  FInvitation.Visible := serie.invitation <> '';
  FGrille.DisableAutoSizing;
  try
    for i := FCases.Count - 1 downto 0 do TControl(FCases[i]).Free;
    FCases.Clear;
    FGrille.VertScrollBar.Position := 0;
    for i := 0 to serie.figures.Count - 1 do
    begin
      vignette := IncludeTrailingPathDelimiter(serie.dossier) + 'vignettes' + PathDelim
        + ChangeFileExt(serie.figures[i], '.png');
      commande := nil;
      if FileExists(vignette) then
      begin
        img := TVignette.Create(Self);
        if img.Charge(vignette) then commande := img else FreeAndNil(img);
      end;
      if commande = nil then
      begin
        pan := TPanel.Create(Self);
        pan.Caption := ChangeFileExt(serie.figures[i], '');
        pan.Color := clWindow;
        pan.BevelOuter := bvNone;
        pan.BorderStyle := bsSingle;
        commande := pan;
      end;
      commande.Width := EchelleEcran(LargeurVignette);
      commande.Height := EchelleEcran(HauteurVignette);
      commande.Cursor := crHandPoint;
      commande.Hint := serie.figures[i];
      commande.ShowHint := True;
      commande.Tag := i;
      if commande is TVignette then TVignette(commande).OnClick := @CaseClick
      else TPanel(commande).OnClick := @CaseClick;
      commande.Parent := FGrille;
      FCases.Add(commande);
    end;
  finally
    FGrille.EnableAutoSizing;
  end;
  PlaceCases(nil);
  {l'introduction d'une série n'est montrée d'office qu'à la première visite}
  AfficheIntroduction((serie.introduction <> '')
    and ((introductionsLues = nil) or (introductionsLues.IndexOf(serie.dossier) < 0)));
end;

procedure TFenetreInteresp.AfficheIntroduction(oui: Boolean);
var serie: TSerie;
begin
  serie := TSerie(FSeries[FOnglets.TabIndex]);
  FIntroAffichee := oui;
  FIntro.Visible := oui;
  FGrille.Visible := not oui;
  FConsigne.Visible := not oui;
  if oui then
    FBoutonPage.Caption := Traduit('Suite', 'Next', 'Weiter', 'Avanti') + ' >'
  else
  begin
    FBoutonPage.Caption := '< ' + Traduit('Introduction', 'Introduction', 'Einführung',
      'Introduzione');
    if introductionsLues = nil then
    begin
      introductionsLues := TStringList.Create;
      introductionsLues.Sorted := True;
    end;
    if introductionsLues.IndexOf(serie.dossier) < 0 then introductionsLues.Add(serie.dossier);
  end;
  FBoutonPage.Enabled := serie.introduction <> '';
  if Visible then
    if oui then FBoutonPage.SetFocus else FGrille.SetFocus;
end;

procedure TFenetreInteresp.PlaceCases(Sender: TObject);
var colonnes, l, h, e, marge, i: Integer;
begin
  if FCases.Count = 0 then exit;
  l := EchelleEcran(LargeurVignette);
  h := EchelleEcran(HauteurVignette);
  e := EchelleEcran(Ecart);
  colonnes := Max(1, (FGrille.ClientWidth - e) div (l + e));
  marge := Max(e, (FGrille.ClientWidth - colonnes * (l + e) + e) div 2);
  for i := 0 to FCases.Count - 1 do
    TControl(FCases[i]).SetBounds(marge + (i mod colonnes) * (l + e)
      - FGrille.HorzScrollBar.Position,
      e + (i div colonnes) * (h + e) - FGrille.VertScrollBar.Position, l, h);
end;

procedure TFenetreInteresp.OngletChange(Sender: TObject);
begin
  AfficheSerie;
end;

procedure TFenetreInteresp.BoutonPageClick(Sender: TObject);
begin
  AfficheIntroduction(not FIntroAffichee);
end;

procedure TFenetreInteresp.CaseClick(Sender: TObject);
var serie: TSerie;
begin
  serie := TSerie(FSeries[FOnglets.TabIndex]);
  choix := IncludeTrailingPathDelimiter(serie.dossier) + serie.figures[TControl(Sender).Tag];
  ModalResult := mrOk;
end;

procedure TFenetreInteresp.TouchePressee(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_RETURN) and FIntroAffichee and FBoutonPage.Enabled then
  begin
    AfficheIntroduction(False);
    Key := 0;
  end;
end;

{ ChoisirSituationInteresp }

function ChoisirSituationInteresp(const dossier: string; langue: Word; out nom: string): Boolean;
var series: TList; noms: TStringList; info: TSearchRec; serie: TSerie; i: Integer;
    fenetre: TFenetreInteresp;
begin
  nom := '';
  Result := False;
  if dossier = '' then exit;
  series := TList.Create;
  noms := TStringList.Create;
  try
    noms.Sorted := True;
    if FindFirst(IncludeTrailingPathDelimiter(dossier) + '*', faDirectory, info) = 0 then
    try
      repeat
        if ((info.Attr and faDirectory) <> 0) and (info.Name <> '.') and (info.Name <> '..') then
          noms.Add(info.Name);
      until FindNext(info) <> 0;
    finally
      FindClose(info);
    end;
    i := noms.IndexOf(SerieEnTete);
    if i >= 0 then
    begin
      noms.Sorted := False;
      noms.Move(i, 0);
    end;
    for i := 0 to noms.Count - 1 do
    begin
      serie := TSerie.Create(IncludeTrailingPathDelimiter(dossier) + noms[i]);
      if serie.figures.Count > 0 then series.Add(serie) else serie.Free;
    end;
    if series.Count = 0 then exit;
    Result := True;
    fenetre := TFenetreInteresp.CreerPour(series, langue);
    try
      if fenetre.ShowModal = mrOk then nom := fenetre.choix;
    finally
      fenetre.Free;
    end;
  finally
    for i := 0 to series.Count - 1 do TSerie(series[i]).Free;
    series.Free;
    noms.Free;
  end;
end;

finalization
  introductionsLues.Free;
end.
