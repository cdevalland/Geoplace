{ Vérification d'une figure sans intervention (portage) : pour les outils et les IA qui
  écrivent le texte d'une figure et veulent savoir si Géoplace l'accepte.

  Avec la variable d'environnement GEOPLACE_VERIFIER=rapport.txt, la figure donnée en ligne
  de commande est ouverte, les messages qui s'afficheraient dans une fenêtre (« Phrase
  incorrecte », « Mot non reconnu »…) sont écrits dans le rapport, puis le programme s'arrête :
    code 0 : figure correcte ;             code 1 : figure incorrecte, ou ouverte avec des messages ;
    code 2 : figure ou rapport illisible ; code 3 : erreur du programme.
  GEOPLACE_IMAGE=image.jpg enregistre en plus une image si la figure est correcte.
  Ne pas lui donner le nom de la figure : figure.jpg est l'image de fond de figure.g2w.
  Description complète : skill/SKILL.md. Sans la variable, cette unité ne fait rien. }
unit Verification;

{$mode objfpc}{$H+}{$J+}

interface

uses Classes;

function VerificationActive: Boolean;
{ note un message, à la place de sa fenêtre }
procedure NoteMessage(const Titre, Texte: string);
function MessagesNotes: Boolean;
{ vrai quand la fenêtre a gardé la même taille à cinq appels de suite : avant, l'image de la figure
  peut être incomplète }
function TailleStable(Largeur, Hauteur: Integer): Boolean;
{ écrit le rapport et arrête le programme ; Resume (nil possible) est ajouté à la fin }
procedure TermineVerification(Code: Integer; Resume: TStrings);
{ pendant une vérification, une erreur du programme va dans le rapport et non dans une fenêtre }
procedure DetourneErreurs;

var
  FichierVerifie: string = '';{chemin complet de la figure, donné par GfenPrin}
  DossierDepart: string = '';{dossier courant au lancement, avant la préférence Dossier}
  DerniereLigne: string = '';{phrase en cours d'exécution}

implementation

uses SysUtils, Forms, LazUTF8, LazFileUtils;

type
  TRecepteur = class
    procedure Erreur(Sender: TObject; E: Exception);
  end;

var
  Rapport: string = '';
  Messages: TStringList = nil;
  Recepteur: TRecepteur = nil;

function VerificationActive: Boolean;
begin
  Result := Rapport <> '';
end;

procedure NoteMessage(const Titre, Texte: string);
var s: string;
begin
  s := StringReplace(Texte, #13, ' ', [rfReplaceAll]);{certaines phrases n'ont que ce saut de ligne}
  s := StringReplace(StringReplace(s, #10, ' ', [rfReplaceAll]), #0, '', [rfReplaceAll]);
  while Pos('  ', s) > 0 do s := StringReplace(s, '  ', ' ', [rfReplaceAll]);
  s := Trim(s);
  if Trim(Titre) <> '' then s := Trim(Titre) + ' : ' + s;
  s := StringReplace(s, #0, '', [rfReplaceAll]);
  if Messages.IndexOf(s) < 0 then Messages.Add(s);
end;

function TailleStable(Largeur, Hauteur: Integer): Boolean;
const L: Integer = 0; H: Integer = 0; N: Integer = 0;
begin
  if (Largeur = L) and (Hauteur = H) then Inc(N) else N := 0;
  L := Largeur; H := Hauteur;
  Result := N >= 5;
end;

function MessagesNotes: Boolean;
begin
  Result := Messages.Count > 0;
end;

{ Numéros des lignes du fichier citées par un message : le moteur ne donne que le texte de la ligne }
function LignesCitees: string;
var Texte: TStringList; i, k: Integer; ligne: string;
begin
  Result := '';
  if not FileExists(FichierVerifie) then Exit;
  Texte := TStringList.Create;
  try
    try
      Texte.LoadFromFile(FichierVerifie);
      for i := 0 to Texte.Count - 1 do begin
        ligne := Trim(Texte[i]);
        if ligne = '' then Continue;
        for k := 0 to Messages.Count - 1 do
          if (Length(Messages[k]) > Length(ligne) + 3)
            and (Copy(Messages[k], Length(Messages[k]) - Length(ligne) - 2, MaxInt) = ' : ' + ligne) then begin
            if Result <> '' then Result := Result + ', ';
            Result := Result + IntToStr(i + 1);
            Break;
          end;
      end;
    except
    end;
  finally
    Texte.Free;
  end;
end;

procedure TermineVerification(Code: Integer; Resume: TStrings);
var Sortie: TStringList; lignes: string;
begin
  Sortie := TStringList.Create;
  try
    case Code of
      0: Sortie.Add('Résultat : figure correcte');
      1: Sortie.Add('Résultat : figure à corriger');
      2: Sortie.Add('Résultat : fichier illisible (extension .g2w ou .g3w attendue) : ' + FichierVerifie);
    else Sortie.Add('Résultat : erreur du programme');
    end;
    lignes := LignesCitees;
    if lignes <> '' then Sortie.Add('Ligne : ' + lignes);
    if Messages.Count > 0 then Sortie.AddStrings(Messages);
    if Resume <> nil then Sortie.AddStrings(Resume);
    try
      Sortie.SaveToFile(Rapport);
    except
      Code := 2;
    end;
  finally
    Sortie.Free;
  end;
  Halt(Code);
end;

procedure TRecepteur.Erreur(Sender: TObject; E: Exception);
begin
  NoteMessage('Erreur du programme', E.Message);
  if (DerniereLigne <> '') then NoteMessage('Phrase en cours', DerniereLigne);
  TermineVerification(3, nil);
end;

procedure DetourneErreurs;
begin
  if not VerificationActive then Exit;
  Recepteur := TRecepteur.Create;
  Application.OnException := @Recepteur.Erreur;
end;

initialization
  DossierDepart := GetCurrentDirUTF8;
  Rapport := GetEnvironmentVariableUTF8('GEOPLACE_VERIFIER');
  if Rapport <> '' then Rapport := ExpandFileName(Rapport);{avant tout changement de dossier courant}
  Messages := TStringList.Create;
  Messages.CaseSensitive := True;
finalization
  Recepteur.Free;
  Messages.Free;
end.
