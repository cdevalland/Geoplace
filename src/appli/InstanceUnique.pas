{ Instance unique de Geoplan-Geospace (portage, phase 8).

  Remplace le mutex Windows « Geoplan-Geospace » et le message envoyé à la fenêtre
  de l'instance déjà lancée (handle rangé dans le registre). Une instance lancée
  ouvre un petit serveur AdvancedIPC (unité livrée avec FPC, rien à installer) ;
  une seconde instance lui envoie le nom du fichier à ouvrir, ou un texte vide
  pour la ramener au premier plan, puis se ferme.

  AdvancedIPC communique par des fichiers du dossier temporaire de l'utilisateur :
  le serveur est propre à chaque utilisateur, et un serveur arrêté brutalement
  (plantage) ne bloque pas les lancements suivants.

  La variable d'environnement GEOPLACE_INSTANCE_UNIQUE=0 désactive le mécanisme
  (tests automatiques lancés pendant qu'une autre instance est ouverte), de même que
  GEOPLACE_VERIFIER (unité Verification). }
unit InstanceUnique;

{$mode objfpc}{$H+}

interface

function AutreInstanceActive: Boolean;
function EnvoieAAutreInstance(const Texte: string): Boolean;
procedure DemarreServeurInstance;
function LitMessageInstance(out Texte: string): Boolean;
procedure ArreteServeurInstance;

implementation

uses Classes, SysUtils, AdvancedIPC, Verification;

const
  IdentifiantServeur = 'Geoplace';
  TypeOuverture = 1;{seul type de message : fichier à ouvrir, ou vide pour activer}

var
  Serveur: TIPCServer = nil;

function MecanismeActif: Boolean;
begin
  Result := (GetEnvironmentVariable('GEOPLACE_INSTANCE_UNIQUE') <> '0') and not VerificationActive;
end;

function AutreInstanceActive: Boolean;
var
  Client: TIPCClient;
begin
  Result := False;
  if not MecanismeActif then Exit;
  Client := TIPCClient.Create(nil);
  try
    Client.ServerID := IdentifiantServeur;
    try
      Result := Client.ServerRunning;
    except
      Result := False;
    end;
  finally
    Client.Free;
  end;
end;

function EnvoieAAutreInstance(const Texte: string): Boolean;
var
  Client: TIPCClient;
  Flux: TStringStream;
begin
  Result := False;
  Client := TIPCClient.Create(nil);
  Flux := TStringStream.Create(Texte);
  try
    Client.ServerID := IdentifiantServeur;
    try
      if Client.ServerRunning then
      begin
        Client.PostRequest(TypeOuverture, Flux);
        Result := True;
      end;
    except
      Result := False;
    end;
  finally
    Flux.Free;
    Client.Free;
  end;
end;

procedure DemarreServeurInstance;
begin
  if not MecanismeActif or (Serveur <> nil) then Exit;
  Serveur := TIPCServer.Create(nil);
  try
    Serveur.ServerID := IdentifiantServeur;
    if not Serveur.StartServer then FreeAndNil(Serveur);
  except
    FreeAndNil(Serveur);{une autre instance est déjà serveur : on s'en passe}
  end;
end;

function LitMessageInstance(out Texte: string): Boolean;
var
  Flux: TStringStream;
  TypeMessage: TMessageType;
begin
  Result := False;
  Texte := '';
  if Serveur = nil then Exit;
  Flux := TStringStream.Create('');
  try
    try
      if Serveur.PeekRequest(Flux, TypeMessage) then
      begin
        Texte := Flux.DataString;
        Result := True;
      end;
    except
      Result := False;
    end;
  finally
    Flux.Free;
  end;
end;

procedure ArreteServeurInstance;
begin
  if Serveur = nil then Exit;
  try
    Serveur.StopServer;
  except
  end;
  FreeAndNil(Serveur);
end;

finalization
  ArreteServeurInstance;
end.
