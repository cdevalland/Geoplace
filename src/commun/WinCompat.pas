{ WinCompat : couche de compatibilité PROVISOIRE avec l'API Windows (phase 6 du portage).

  Rôle : permettre au code d'origine de compiler hors Windows en fournissant les fonctions,
  constantes et types de l'API Windows que la LCL ne fournit pas (inventaire :
  doc/inventaire-points-bloquants.md).

  Chaque élément est classé :
    [OK]      équivalent fidèle, peut rester ;
    [SOUCHE]  ne fait rien ou presque : comportement à reprendre (voir doc/souches.md) ;
    [À REMPLACER] fonctionne, mais le code appelant devra utiliser directement la LCL.

  Objectif à terme : vider cette unité. }
unit WinCompat;

{$mode delphi}{$H+}

interface

uses
  Classes, SysUtils, Types, LCLType, LCLIntf, LMessages, Controls, Forms, Menus;

{ ---------- Messages [OK] ---------- }
type
  TMessage = TLMessage;

{ ---------- Mémoire globale (héritage des échanges entre DLL) [À REMPLACER] ---------- }
const
  GMEM_FIXED = $0000;
  GMEM_MOVEABLE = $0002;
  GMEM_DISCARDABLE = $0100;
  GMEM_ZEROINIT = $0040;
  GHND = GMEM_MOVEABLE or GMEM_ZEROINIT;
  GPTR = GMEM_FIXED or GMEM_ZEROINIT;

{ Les handles sont de petits entiers (indices d'une table) : le code d'origine les range dans
  des LongInt, ce qui ne tiendrait pas avec de vrais pointeurs 64 bits. }
function GlobalAlloc(uFlags: LongWord; dwBytes: PtrUInt): THandle;
function GlobalLock(hMem: THandle): Pointer;
function GlobalUnlock(hMem: THandle): Boolean;
function GlobalFree(hMem: THandle): THandle;
function GlobalSize(hMem: THandle): PtrUInt;

{ ---------- Boîtes de message et son [À REMPLACER] ---------- }
const
  MB_TASKMODAL = $00002000;

procedure MessageBeep(uType: LongWord);


{ ---------- Boucle de messages Windows [SOUCHE] ---------- }
function GetMessage(var lpMsg: TMsg; AWnd: HWND; wMsgFilterMin, wMsgFilterMax: LongWord): Boolean;
function TranslateMessage(const lpMsg: TMsg): Boolean;
function DispatchMessage(const lpMsg: TMsg): LongInt;
function GetInputState: Boolean;

{ ---------- Fichiers et système [À REMPLACER] ---------- }
function GetModuleHandle(lpModuleName: PChar): THandle;
function GetModuleFileName(hModule: THandle; lpFilename: PChar; nSize: LongWord): LongWord;
function GetWindowsDirectory(lpBuffer: PChar; uSize: LongWord): LongWord;
function GetCurrentDirectory(nBufferLength: LongWord; lpBuffer: PChar): LongWord;

{ ---------- Repères du contexte de dessin [À REMPLACER : moteur graphique] ---------- }
function OffsetWindowOrgEx(DC: HDC; nX, nY: Integer; var Points: TPoint): Boolean;
function OffsetViewportOrgEx(DC: HDC; nX, nY: Integer; var Points: TPoint): Boolean;

{ ---------- Menus Win32 par handle, émulés sur TMenuItem [OK, à garder] ----------
  Un HMENU est l'adresse d'un TMenuWin32. Les commandes choisies sont envoyées à la fenêtre
  cible par PostMessage(cible, LM_COMMAND, identifiant, 0), comme sous Windows. }
type
  TMenuWin32 = class(TMenuItem)
  public
    Identifiant: PtrUInt;
    EstSousMenu: Boolean;
    procedure Clic(Sender: TObject);
  end;

function CreatePopupMenu: HMENU;
function CreateMenu: HMENU;
function DestroyMenu(AMenu: HMENU): Boolean;
function IsMenu(AMenu: HMENU): Boolean;
function AppendMenu(AMenu: HMENU; uFlags: LongWord; uIDNewItem: PtrUInt; lpNewItem: PChar): Boolean;
function InsertMenu(AMenu: HMENU; uPosition, uFlags: LongWord; uIDNewItem: PtrUInt; lpNewItem: PChar): Boolean;
function ModifyMenu(AMenu: HMENU; uPosition, uFlags: LongWord; uIDNewItem: PtrUInt; lpNewItem: PChar): Boolean;
function DeleteMenu(AMenu: HMENU; uPosition, uFlags: LongWord): Boolean;
function GetMenuItemCount(AMenu: HMENU): Integer;
function GetMenuItemID(AMenu: HMENU; nPos: Integer): LongWord;
function GetSubMenu(AMenu: HMENU; nPos: Integer): HMENU;
function GetMenuString(AMenu: HMENU; uIDItem: LongWord; lpString: PChar; nMaxCount: Integer; uFlag: LongWord): Integer;
function EnableMenuItem(AMenu: HMENU; uIDEnableItem, uEnable: LongWord): Integer;
function CheckMenuItem(AMenu: HMENU; uIDCheckItem, uCheck: LongWord): LongWord;
function TrackPopupMenu(AMenu: HMENU; uFlags: LongWord; x, y, nReserved: Integer; AWnd: HWND; prcRect: PRect): Boolean;

const
  TPM_RIGHTALIGN = $0008;
  TPM_BOTTOMALIGN = $0020;

{ ---------- Octets [OK] ---------- }
function LoByte(w: Word): Byte; inline;
function HiByte(w: Word): Byte; inline;

implementation

{ ---------- Mémoire globale ---------- }
type
  TBlocGlobal = record
    P: Pointer;
    Taille: PtrUInt;
  end;

var
  Blocs: array of TBlocGlobal;

function GlobalAlloc(uFlags: LongWord; dwBytes: PtrUInt): THandle;
var
  i: Integer;
begin
  i := 1; { le handle 0 signifie « échec » }
  while (i < Length(Blocs)) and (Blocs[i].P <> nil) do
    Inc(i);
  if i >= Length(Blocs) then
    SetLength(Blocs, i + 16);
  Blocs[i].P := AllocMem(dwBytes + 1); { mis à zéro, + 1 pour un zéro terminal de sécurité }
  Blocs[i].Taille := dwBytes;
  Result := i;
end;

function GlobalLock(hMem: THandle): Pointer;
begin
  if (hMem > 0) and (hMem < THandle(Length(Blocs))) then
    Result := Blocs[hMem].P
  else
    Result := nil;
end;

function GlobalUnlock(hMem: THandle): Boolean;
begin
  Result := True;
end;

function GlobalFree(hMem: THandle): THandle;
begin
  Result := 0;
  if (hMem > 0) and (hMem < THandle(Length(Blocs))) and (Blocs[hMem].P <> nil) then
  begin
    FreeMem(Blocs[hMem].P);
    Blocs[hMem].P := nil;
    Blocs[hMem].Taille := 0;
  end
  else
    Result := hMem;
end;

function GlobalSize(hMem: THandle): PtrUInt;
begin
  if (hMem > 0) and (hMem < THandle(Length(Blocs))) then
    Result := Blocs[hMem].Taille
  else
    Result := 0;
end;


{ ---------- Boucle de messages ---------- }
function GetMessage(var lpMsg: TMsg; AWnd: HWND; wMsgFilterMin, wMsgFilterMax: LongWord): Boolean;
begin
  FillChar(lpMsg, SizeOf(lpMsg), 0);
  Application.ProcessMessages;
  Result := True;
end;

function TranslateMessage(const lpMsg: TMsg): Boolean;
begin
  Result := False;
end;

function DispatchMessage(const lpMsg: TMsg): LongInt;
begin
  Result := 0;
end;

function GetInputState: Boolean;
begin
  Result := False;
end;

{ ---------- Fichiers et système ---------- }
function GetModuleHandle(lpModuleName: PChar): THandle;
begin
  Result := 1;
end;

function GetModuleFileName(hModule: THandle; lpFilename: PChar; nSize: LongWord): LongWord;
var
  s: string;
begin
  s := Application.ExeName;
  StrPLCopy(lpFilename, s, nSize - 1);
  Result := StrLen(lpFilename);
end;

function GetWindowsDirectory(lpBuffer: PChar; uSize: LongWord): LongWord;
var
  s: string;
begin
  s := ExcludeTrailingPathDelimiter(GetAppConfigDir(False));
  StrPLCopy(lpBuffer, s, uSize - 1);
  Result := StrLen(lpBuffer);
end;

function GetCurrentDirectory(nBufferLength: LongWord; lpBuffer: PChar): LongWord;
begin
  StrPLCopy(lpBuffer, GetCurrentDir, nBufferLength - 1);
  Result := StrLen(lpBuffer);
end;

{ ---------- Repères ---------- }
function OffsetWindowOrgEx(DC: HDC; nX, nY: Integer; var Points: TPoint): Boolean;
var
  P: TPoint;
begin
  GetWindowOrgEx(DC, @P);
  Points := P;
  Result := SetWindowOrgEx(DC, P.X + nX, P.Y + nY, nil);
end;

function OffsetViewportOrgEx(DC: HDC; nX, nY: Integer; var Points: TPoint): Boolean;
var
  P: TPoint;
begin
  GetViewPortOrgEx(DC, @P);
  Points := P;
  Result := SetViewPortOrgEx(DC, P.X + nX, P.Y + nY, nil);
end;

{ ---------- Menus Win32 ---------- }
var
  MenusValides: TFPList = nil;
  CibleCommandes: HWND = 0;

function Menu(h: HMENU): TMenuWin32;
begin
  if (h <> 0) and (MenusValides <> nil) and (MenusValides.IndexOf(Pointer(h)) >= 0) then
    Result := TMenuWin32(Pointer(h))
  else
    Result := nil;
end;

procedure TMenuWin32.Clic(Sender: TObject);
begin
  if CibleCommandes <> 0 then
    PostMessage(CibleCommandes, LM_COMMAND, Identifiant, 0);
end;

function NouveauMenu(SousMenu: Boolean): TMenuWin32;
begin
  if MenusValides = nil then
    MenusValides := TFPList.Create;
  Result := TMenuWin32.Create(nil);
  Result.EstSousMenu := SousMenu;
  MenusValides.Add(Result);
end;

function CreatePopupMenu: HMENU;
begin
  Result := HMENU(Pointer(NouveauMenu(True)));
end;

function CreateMenu: HMENU;
begin
  Result := HMENU(Pointer(NouveauMenu(True)));
end;

procedure Oublier(M: TMenuItem);
var
  i: Integer;
begin
  for i := 0 to M.Count - 1 do
    Oublier(M.Items[i]);
  if MenusValides <> nil then
    MenusValides.Remove(M);
end;

function DestroyMenu(AMenu: HMENU): Boolean;
var
  M: TMenuWin32;
begin
  M := Menu(AMenu);
  Result := M <> nil;
  if not Result then exit;
  Oublier(M);
  if M.Parent <> nil then
    M.Parent.Remove(M);
  M.Free;
end;

function IsMenu(AMenu: HMENU): Boolean;
begin
  Result := Menu(AMenu) <> nil;
end;

{ Crée ou prépare l'élément décrit par uFlags/uIDNewItem/lpNewItem. }
function Element(uFlags: LongWord; uIDNewItem: PtrUInt; lpNewItem: PChar): TMenuWin32;
begin
  if (uFlags and MF_POPUP) <> 0 then
  begin
    Result := Menu(uIDNewItem);
    if Result = nil then
      Result := NouveauMenu(True);
  end
  else
  begin
    Result := NouveauMenu(False);
    Result.Identifiant := uIDNewItem;
    Result.OnClick := Result.Clic;
  end;
  if (uFlags and MF_SEPARATOR) <> 0 then
    Result.Caption := '-'
  else if lpNewItem <> nil then
    Result.Caption := StrPas(lpNewItem);
  Result.Enabled := (uFlags and (MF_GRAYED or MF_DISABLED)) = 0;
  Result.Checked := (uFlags and MF_CHECKED) <> 0;
end;

{ Trouve l'élément désigné par position ou par identifiant (recherche récursive). }
function Trouver(M: TMenuItem; uPosition, uFlags: LongWord; out Parent: TMenuItem): TMenuWin32;
var
  i: Integer;
  S: TMenuItem;
begin
  Result := nil;
  Parent := M;
  if M = nil then exit;
  if (uFlags and MF_BYPOSITION) <> 0 then
  begin
    if Integer(uPosition) < M.Count then
      Result := TMenuWin32(M.Items[uPosition]);
    exit;
  end;
  for i := 0 to M.Count - 1 do
  begin
    S := M.Items[i];
    if (S is TMenuWin32) and not TMenuWin32(S).EstSousMenu and (TMenuWin32(S).Identifiant = uPosition) then
    begin
      Result := TMenuWin32(S);
      exit;
    end;
    if S.Count > 0 then
    begin
      Result := Trouver(S, uPosition, uFlags, Parent);
      if Result <> nil then exit;
      Parent := M;
    end;
  end;
end;

function AppendMenu(AMenu: HMENU; uFlags: LongWord; uIDNewItem: PtrUInt; lpNewItem: PChar): Boolean;
var
  M: TMenuWin32;
begin
  M := Menu(AMenu);
  Result := M <> nil;
  if Result then
    M.Add(Element(uFlags, uIDNewItem, lpNewItem));
end;

function InsertMenu(AMenu: HMENU; uPosition, uFlags: LongWord; uIDNewItem: PtrUInt; lpNewItem: PChar): Boolean;
var
  M: TMenuWin32;
  Avant: TMenuWin32;
  Parent: TMenuItem;
  Index: Integer;
begin
  M := Menu(AMenu);
  Result := M <> nil;
  if not Result then exit;
  Avant := Trouver(M, uPosition, uFlags, Parent);
  if Avant = nil then
  begin
    M.Add(Element(uFlags, uIDNewItem, lpNewItem));
    exit;
  end;
  Index := Parent.IndexOf(Avant);
  Parent.Insert(Index, Element(uFlags, uIDNewItem, lpNewItem));
end;

function ModifyMenu(AMenu: HMENU; uPosition, uFlags: LongWord; uIDNewItem: PtrUInt; lpNewItem: PChar): Boolean;
var
  E: TMenuWin32;
  Parent: TMenuItem;
begin
  E := Trouver(Menu(AMenu), uPosition, uFlags, Parent);
  Result := E <> nil;
  if not Result then exit;
  if (uFlags and MF_POPUP) = 0 then
    E.Identifiant := uIDNewItem;
  if (uFlags and MF_SEPARATOR) <> 0 then
    E.Caption := '-'
  else if lpNewItem <> nil then
    E.Caption := StrPas(lpNewItem);
  E.Enabled := (uFlags and (MF_GRAYED or MF_DISABLED)) = 0;
  E.Checked := (uFlags and MF_CHECKED) <> 0;
end;

function DeleteMenu(AMenu: HMENU; uPosition, uFlags: LongWord): Boolean;
var
  E: TMenuWin32;
  Parent: TMenuItem;
begin
  E := Trouver(Menu(AMenu), uPosition, uFlags, Parent);
  Result := E <> nil;
  if not Result then exit;
  Parent.Remove(E);
  Oublier(E);
  E.Free;
end;

function GetMenuItemCount(AMenu: HMENU): Integer;
var
  M: TMenuWin32;
begin
  M := Menu(AMenu);
  if M = nil then
    Result := -1
  else
    Result := M.Count;
end;

function GetMenuItemID(AMenu: HMENU; nPos: Integer): LongWord;
var
  M: TMenuWin32;
begin
  Result := $FFFFFFFF;
  M := Menu(AMenu);
  if (M = nil) or (nPos < 0) or (nPos >= M.Count) then exit;
  if not TMenuWin32(M.Items[nPos]).EstSousMenu then
    Result := TMenuWin32(M.Items[nPos]).Identifiant;
end;

function GetSubMenu(AMenu: HMENU; nPos: Integer): HMENU;
var
  M: TMenuWin32;
begin
  Result := 0;
  M := Menu(AMenu);
  if (M = nil) or (nPos < 0) or (nPos >= M.Count) then exit;
  if TMenuWin32(M.Items[nPos]).EstSousMenu then
    Result := HMENU(Pointer(M.Items[nPos]));
end;

function GetMenuString(AMenu: HMENU; uIDItem: LongWord; lpString: PChar; nMaxCount: Integer; uFlag: LongWord): Integer;
var
  E: TMenuWin32;
  Parent: TMenuItem;
  s: string;
begin
  Result := 0;
  if (lpString <> nil) and (nMaxCount > 0) then
    lpString^ := #0;
  E := Trouver(Menu(AMenu), uIDItem, uFlag, Parent);
  if E = nil then exit;
  s := E.Caption;
  if s = '-' then s := '';
  if (lpString <> nil) and (nMaxCount > 0) then
    StrPLCopy(lpString, s, nMaxCount - 1);
  Result := Length(s);
end;

function EnableMenuItem(AMenu: HMENU; uIDEnableItem, uEnable: LongWord): Integer;
var
  E: TMenuWin32;
  Parent: TMenuItem;
begin
  Result := -1;
  E := Trouver(Menu(AMenu), uIDEnableItem, uEnable, Parent);
  if E = nil then exit;
  if E.Enabled then Result := MF_ENABLED else Result := MF_GRAYED;
  E.Enabled := (uEnable and (MF_GRAYED or MF_DISABLED)) = 0;
end;

function CheckMenuItem(AMenu: HMENU; uIDCheckItem, uCheck: LongWord): LongWord;
var
  E: TMenuWin32;
  Parent: TMenuItem;
begin
  Result := $FFFFFFFF;
  E := Trouver(Menu(AMenu), uIDCheckItem, uCheck, Parent);
  if E = nil then exit;
  if E.Checked then Result := MF_CHECKED else Result := MF_UNCHECKED;
  E.Checked := (uCheck and MF_CHECKED) <> 0;
end;

type
  TAfficheurMenu = class
    Popup: TPopupMenu;
    Source: TMenuItem;
    procedure Fermeture(Sender: TObject);
  end;

procedure TAfficheurMenu.Fermeture(Sender: TObject);
begin
  { remettre les éléments dans leur menu d'origine, une fois la commande envoyée }
  while Popup.Items.Count > 0 do
  begin
    Source.Add(Popup.Items[0]);
  end;
  Application.ReleaseComponent(Popup);
  Free;
end;

function TrackPopupMenu(AMenu: HMENU; uFlags: LongWord; x, y, nReserved: Integer; AWnd: HWND; prcRect: PRect): Boolean;
var
  M: TMenuWin32;
  A: TAfficheurMenu;
begin
  M := Menu(AMenu);
  Result := M <> nil;
  if not Result then exit;
  CibleCommandes := AWnd;
  A := TAfficheurMenu.Create;
  A.Source := M;
  A.Popup := TPopupMenu.Create(nil);
  while M.Count > 0 do
  begin
    A.Popup.Items.Add(M.Items[0]);
  end;
  A.Popup.OnClose := A.Fermeture;
  A.Popup.PopUp(x, y);
end;

{ ---------- Son ---------- }
procedure MessageBeep(uType: LongWord);
begin
  Beep;
end;

{ ---------- Octets ---------- }
function LoByte(w: Word): Byte;
begin
  Result := Byte(w);
end;

function HiByte(w: Word): Byte;
begin
  Result := Byte(w shr 8);
end;

end.
