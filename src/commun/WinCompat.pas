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
  Classes, SysUtils, Types, LCLType, LCLIntf, LMessages, Controls, Forms, Menus, Graphics, Clipbrd, StdCtrls, Printers, Math;

{ ---------- Handles [OK] ----------
  Sous Win32, THandle avait la taille des HWND/HDC/HBRUSH… Sous FPC/Unix, System.THandle est un
  LongInt (descripteur de fichier) alors que les handles de la LCL sont des pointeurs 64 bits :
  le code d'origine, qui range des handles graphiques dans des THandle, les tronquerait. }
type
  THandle = PtrUInt;

{ ---------- Messages [OK] ---------- }
{ Même disposition en mémoire que TLMessage (on peut donc passer l'un pour l'autre), avec en plus
  les champs WParamLo/Hi, LParamLo/Hi, ResultLo/Hi du TMessage de Delphi (processeurs little-endian). }
type
  TMessage = record
    Msg: Cardinal;
{$ifdef cpu64}
    UnusedMsg: Cardinal;
{$endif}
    case Integer of
      0: (WParam: WPARAM;
          LParam: LPARAM;
          Result: LRESULT);
      1: (WParamLo, WParamHi: Word;
{$ifdef cpu64}
          WParamFiller: LongWord;
{$endif}
          LParamLo, LParamHi: Word;
{$ifdef cpu64}
          LParamFiller: LongWord;
{$endif}
          ResultLo, ResultHi: Word
{$ifdef cpu64}
          ; ResultFiller: LongWord
{$endif}
          );
  end;
  PMessage = ^TMessage;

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
  Un HMENU est l'adresse d'un TMenuWin32. Les commandes choisies sont transmises à la fenêtre
  cible comme un message LM_COMMAND (identifiant, 0), en différé comme le PostMessage de Windows. }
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

{ ---------- Dessin [À REMPLACER : moteur graphique] ---------- }
{ Arc de Win32 (rectangle englobant + points de départ et d'arrivée) = RadialArc de la LCL ;
  masque Arc(DC, x, y, l, h, angle1, angle2) de LCLIntf, inutilisé ici. }
function Arc(DC: HDC; Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean;
{ Formes Win32 : tableau de TPoint passé « par valeur » (paramètre sans type), au lieu d'un PPoint. }
function Polygon(DC: HDC; const Points; Count: Integer): Boolean;
function PolyLine(DC: HDC; const Points; Count: Integer): Boolean;
function CreatePolygonRgn(const Points; Count, FillMode: Integer): HRGN;
function Chord(DC: HDC; Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean;
function SetPixel(DC: HDC; X, Y: Integer; Color: TColorRef): TColorRef;


{ ---------- Messages Windows : constantes et types [OK] ---------- }
const
  WM_SIZE = LM_SIZE;
  WM_ACTIVATE = LM_ACTIVATE;
  WM_ERASEBKGND = LM_ERASEBKGND;
  WM_KEYFIRST = LM_KEYFIRST;
  WM_KEYDOWN = LM_KEYDOWN;
  WM_KEYUP = LM_KEYUP;
  WM_CHAR = LM_CHAR;
  WM_KEYLAST = LM_KEYLAST;
  WM_COMMAND = LM_COMMAND;
  WM_TIMER = LM_TIMER;
  WM_MOUSEFIRST = LM_MOUSEFIRST;
  WM_MOUSEMOVE = LM_MOUSEMOVE;
  WM_LBUTTONDOWN = LM_LBUTTONDOWN;
  WM_LBUTTONUP = LM_LBUTTONUP;
  WM_RBUTTONDOWN = LM_RBUTTONDOWN;
  WM_RBUTTONUP = LM_RBUTTONUP;
  WM_MOUSELAST = LM_MOUSELAST;
  WM_MDIACTIVATE = $0222; { [SOUCHE] le MDI est remplacé par des onglets }
type
  TWMActivate = TLMActivate;
  TWMEraseBkgnd = TLMEraseBkgnd;

{ ---------- Fenêtres [SOUCHE] ---------- }
{ Filtre de fenêtre d'ouverture ou d'enregistrement : sous Linux et macOS, les masques (*.g2w)
  distinguent majuscules et minuscules, contrairement à Windows ; chaque masque est complété
  par ses variantes en minuscules et en majuscules (*.g2w;*.G2W). }
{ Fenêtre annexe (commentaire, rappels, dialogues, style, préférences…) : sous Windows,
  elle était fille de la zone des figures et gardait sa barre de titre. Qt retire la barre
  de toute fenêtre incrustée ; elle devient donc une fenêtre flottante, au-dessus de la
  fenêtre de Zone, à la position (Left, Top) qu'elle avait dans Zone. }
{ Renvoie le handle de la fenêtre après l'opération : sous Windows, la LCL recrée la fenêtre quand
  on change PopupParent, son handle n'est donc plus le même (voir InstalleFenetreAnnexe). }
function RendFenetreAnnexeFlottante(Fenetre, Zone: HWND): HWND;
function FiltreToutesCasses(const Filtre: string): string;
function GetDesktopWindow: HWND;
{ Le bureau n'a pas de handle sous la LCL : GetDesktopWindow renvoie 0, et ces deux versions de
  GetClientRect / GetWindowRect (qui masquent celles de LCLIntf dans les unités utilisant WinCompat)
  donnent alors le rectangle de l'écran principal, comme sous Win32. Sans cela le rectangle était
  vide : tolérance de clic nulle (GPobjcli, GEobjCli : aucun objet ne pouvait être désigné à la
  souris, fenêtre Styles, dialogues de construction, Ctrl+clic). }
function GetClientRect(AWnd: HWND; var ARect: TRect): Boolean;
function GetWindowRect(AWnd: HWND; var ARect: TRect): Integer;
function MoveWindow(AWnd: HWND; X, Y, nWidth, nHeight: Integer; bRepaint: Boolean): Boolean;
function WindowFromDC(DC: HDC): HWND;

{ ---------- Curseurs [OK] ---------- }
const
  IDC_ARROW = PChar(crArrow);
  IDC_SIZENS = PChar(crSizeNS);
  IDC_SIZEWE = PChar(crSizeWE);
  IDC_WAIT = PChar(crHourGlass);
  IDC_APPSTARTING = PChar(crAppStart);
  IDC_NO = PChar(crNo);
{ LoadCursor(0, IDC_xxx) renvoie le curseur LCL correspondant (le « nom » porte le numéro TCursor).
  LoadCursor(HInstance, 'NOM') renvoie un curseur de Geoplan ou Geospace (GE, GP, MAIN,
  MAINPINCEE, MAINTOURNANTE, MAINPLATETOURNANTE, ECRITMATH, ECRITMATH0 : fichier curseurs.inc,
  extrait des ressources d'origine ; PINCEOUVERTE, ajouté par le portage, en est dérivé). Ces curseurs sont demandés pendant l'initialisation des
  unités, avant que la LCL puisse les créer : LoadCursor rend un numéro réservé, que SetCursor
  remplace par le vrai curseur, chargé à la première utilisation. }
function LoadCursor(hInstance: THandle; lpCursorName: PChar): HCURSOR;
{ SetCursor : sous Qt, le curseur ainsi fixé s'impose à toute l'application (sous Windows, il ne
  valait que jusqu'au mouvement suivant de la souris, sauf souris capturée) ; la flèche rend donc la
  main aux curseurs propres à chaque contrôle. Sous Windows, le portage passe par Screen.Cursor
  pour obtenir le même comportement. }
function SetCursor(hCursor: HCURSOR): HCURSOR;
{ DestroyCursor : les curseurs rendus par LoadCursor sont partagés (Screen.Cursors), comme les
  curseurs des ressources sous Windows ; il ne faut pas les détruire. }
function DestroyCursor(hCursor: HCURSOR): Boolean;
{ CurseurGeoplace : numéro TCursor d'un curseur des ressources Geoplace ('MAIN', ...), à donner
  à la propriété Cursor d'un contrôle ; crDefault si le nom est inconnu. }
function CurseurGeoplace(const Nom: string): TCursor;

{ ---------- Boîtes de message ---------- }
{ MessageBox : sous Windows, celle du système. Ailleurs, MessageDlg de la LCL : la boîte native de
  Qt n'a que des boutons en anglais (les traductions de Qt ne sont pas accessibles depuis la LCL)
  et la LCL 4.8 pour Qt traite mal les boîtes sans icône (titre et texte inversés, bouton vide et
  OK au lieu de Oui/Non). Une boîte sans icône reçoit l'icône question (Oui/Non) ou information. }
function MessageBox(hWnd: HWND; lpText, lpCaption: PChar; uType: Cardinal = MB_OK): Integer;
{ TraduitDialogues : boutons (Oui, Non, Annuler...) et titres (Erreur, Avertissement...) des
  boîtes de la LCL dans la langue du programme (1 français, 2 anglais, 3 allemand, 4 italien,
  5 espagnol, comme GCconst). Appelée à chaque changement de langue. }
procedure TraduitDialogues(Langue: Integer);

{ ---------- Clavier [OK] ---------- }
function GetAsyncKeyState(vKey: Integer): SmallInt;

{ ---------- Pinceaux [OK] ---------- }
function CreateHatchBrush(fnStyle: Integer; clrref: TColorRef): HBRUSH;
function GetNearestColor(DC: HDC; Color: TColorRef): TColorRef;

{ ---------- Fichiers [À REMPLACER] ---------- }
const
  FILE_ATTRIBUTE_READONLY = faReadOnly;
function GetFileAttributes(lpFileName: PChar): LongWord;
function GetLastError: LongWord;
procedure SetLastError(dwErrCode: LongWord);
function SetCurrentDirectory(lpPathName: PChar): Boolean;
function GetTempPath(nBufferLength: LongWord; lpBuffer: PChar): LongWord;

{ ---------- Instance unique [SOUCHE : à refaire avec UniqueInstance ou un verrou] ---------- }
const
  NO_ERROR = 0;
  ERROR_ALREADY_EXISTS = 183;
{ Ne détecte jamais une autre instance : chaque lancement ouvre une nouvelle fenêtre. }
function CreateMutex(lpMutexAttributes: Pointer; bInitialOwner: Boolean; lpName: PChar): THandle;

{ ---------- Registre [SOUCHE : préférences à mettre dans un fichier] ---------- }
type
  HKEY = PtrUInt;
  PHKEY = ^HKEY;
const
  HKEY_CLASSES_ROOT = HKEY($80000000);
  HKEY_CURRENT_USER = HKEY($80000001);
  HKEY_USERS = HKEY($80000003);
  KEY_READ = $20019;
  KEY_ALL_ACCESS = $F003F;
  REG_SZ = 1;
  REG_OPTION_NON_VOLATILE = 0;
  ERROR_SUCCESS = 0;
  ERROR_FILE_NOT_FOUND = 2;
function RegOpenKey(AKey: HKEY; lpSubKey: PChar; var phkResult: HKEY): LongInt;
function RegOpenKeyEx(AKey: HKEY; lpSubKey: PChar; ulOptions: LongWord; samDesired: LongWord; var phkResult: HKEY): LongInt;
function RegCreateKeyEx(AKey: HKEY; lpSubKey: PChar; Reserved: LongWord; lpClass: PChar; dwOptions: LongWord;
  samDesired: LongWord; lpSecurityAttributes: Pointer; var phkResult: HKEY; lpdwDisposition: PLongWord): LongInt;
function RegSetValueEx(AKey: HKEY; lpValueName: PChar; Reserved: LongWord; dwType: LongWord; lpData: Pointer; cbData: LongWord): LongInt;
function RegQueryValueEx(AKey: HKEY; lpValueName: PChar; lpReserved: Pointer; lpType: PLongWord; lpData: PByte; lpcbData: PLongWord): LongInt;
function RegCloseKey(AKey: HKEY): LongInt;

{ ---------- Atomes [OK] ---------- }
type
  TAtom = Word;
function InitAtomTable(nSize: LongWord): Boolean;
function AddAtom(lpString: PChar): TAtom;
function FindAtom(lpString: PChar): TAtom;

{ ---------- Presse-papiers Windows : texte [OK], metafile [SOUCHE : copie en SVG/PNG à faire] ---------- }
const
  CF_TEXT = 1;
  CF_METAFILEPICT = 3;
type
  TMetafilePict = record
    mm, xExt, yExt: LongInt;
    hMF: THandle;
  end;
  PMetafilePict = ^TMetafilePict;
  TEnhMetaHeader = record
    iType, nSize: LongWord;
    rclBounds, rclFrame: TRect;
    szlDevice, szlMillimeters: TSize;
  end;

  { Metafile Windows émulé par un bitmap [SOUCHE : la copie vectorielle deviendra un SVG en phase 7]. }
  TMetafile = class(TBitmap)
  private
    FMMWidth, FMMHeight: Integer;
    FEnhanced: Boolean;
  public
    procedure SaveToClipboardFormat(var AFormat: Word; var AData; var APalette); reintroduce; overload;
    property MMWidth: Integer read FMMWidth write FMMWidth;
    property MMHeight: Integer read FMMHeight write FMMHeight;
    property Enhanced: Boolean read FEnhanced write FEnhanced;
  end;

  TMetafileCanvas = class
  private
    FMetafile: TMetafile;
    function GetHandle: HDC;
  public
    constructor Create(AMetafile: TMetafile; ReferenceDevice: HDC);
    property Handle: HDC read GetHandle;
  end;

  { SaveToClipboardFormat à 3 paramètres de Delphi : copie directement l'image dans le presse-papiers. }
  TAideGraphique = class helper for TGraphic
  public
    procedure SaveToClipboardFormat(var AFormat: Word; var AData; var APalette); overload;
  end;

  { SetAsHandle de Delphi : ici sans effet, la copie est faite par TMetafile.SaveToClipboardFormat. }
  TAideClipboard = class helper for TClipboard
  public
    procedure SetAsHandle(AFormat: Word; AData: PtrUInt);
  end;
function OpenClipboard(hWndNewOwner: HWND): Boolean;
function EmptyClipboard: Boolean;
function SetClipboardData(uFormat: LongWord; hMem: THandle): THandle;
function CloseClipboard: Boolean;
function CreateMetafile(lpszFile: PChar): HDC;
function CloseMetafile(DC: HDC): THandle;
function GetEnhMetaFileHeader(hemf: THandle; cbBuffer: LongWord; lpemh: Pointer): LongWord;

{ ---------- Aide [OK : pages HTML converties de l'aide WinHelp, voir WinHelp] ---------- }
const
  HELP_CONTEXT = $0001;
  HELP_QUIT = $0002;
  HELP_INDEX = $0003;
  HELP_CONTENTS = $0003;
  HELP_FINDER = $000B;
function WinHelp(AWnd: HWND; lpszHelp: PChar; uCommand: LongWord; dwData: PtrUInt): Boolean;

{ ---------- Impression d'un mémo (TRichEdit.Print d'origine) [OK] ---------- }
type
  TAideImpressionMemo = class helper for TCustomMemo
  public
    procedure Print(const Titre: string);
  end;

{ ---------- Types divers ---------- }
type
  PSZ = PChar;
  TDocInfo = record { impression Win32 ; seulement déclaré (variable inutilisée dans GPdialog) }
    cbSize: Integer;
    lpszDocName, lpszOutput, lpszDatatype: PChar;
    fwType: LongWord;
  end;

{ ---------- Octets [OK] ---------- }
function LoByte(w: Word): Byte; inline;
function HiByte(w: Word): Byte; inline;

{ ---------- Polices ---------- }
{ Courier New, police des expressions, des commentaires et de la fenêtre Styles, est livrée avec
  Windows et macOS mais pas avec Linux. Voir l'implémentation. }
function PoliceDeRemplacement(const LogFont: TLogFont): TLogFont;

implementation

uses StrUtils, Dialogs, Verification;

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

type
  { commande choisie dans un menu, à transmettre une fois le menu refermé }
  TEnvoiCommande = class
    Cible: HWND;
    Identifiant: PtrUInt;
    procedure Envoi(Data: PtrInt);
  end;

procedure TEnvoiCommande.Envoi(Data: PtrInt);
var
  Fenetre: TWinControl;
begin
  { portage : un WM_COMMAND posté avec LParam=0 est pris par la LCL Windows pour un clic
    sur un de ses propres menus, et perdu s'il n'en trouve pas. On le remet donc directement
    à la fenêtre LCL cible, ce qui marche de la même façon sous Windows, Linux et macOS. }
  Fenetre := FindControl(Cible);
  if Fenetre <> nil then
    Fenetre.Perform(LM_COMMAND, Identifiant, 0)
  else
    PostMessage(Cible, LM_COMMAND, Identifiant, 0);
  Free;
end;

procedure TMenuWin32.Clic(Sender: TObject);
var
  E: TEnvoiCommande;
begin
  if CibleCommandes = 0 then exit;
  E := TEnvoiCommande.Create;
  E.Cible := CibleCommandes;
  E.Identifiant := Identifiant;
  { différé : la commande peut détruire ce menu (fermeture de la figure, changement de
    langue), ce qui ne doit pas arriver pendant le traitement du clic sur cet élément }
  Application.QueueAsyncCall(E.Envoi, 0);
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
  { portage : le menu surgissant affiché est une copie du menu émulé (textes, états grisé
    et coché, sous-menus). Auparavant on y déplaçait les éléments du menu émulé, puis on les
    rendait et on libérait le menu à sa fermeture. Mais la LCL Windows retrouve l'élément
    cliqué dans le dernier menu surgissant affiché, qu'elle mémorise sans jamais l'oublier,
    en traitant un WM_COMMAND posté après la fermeture : sur un vrai Windows, le menu était
    déjà vidé et libéré, et le clic perdu (sous wine, l'ordre était favorable). La copie
    reste donc en vie jusqu'à l'affichage du menu suivant, et le menu émulé n'est plus touché. }
  TAfficheurMenu = class
    Popup: TPopupMenu;
    Cible: HWND;
    procedure Copie(Source, Dest: TMenuItem);
    procedure ClicCopie(Sender: TObject);
  end;

var
  AfficheurPrecedent: TAfficheurMenu = nil;

procedure TAfficheurMenu.Copie(Source, Dest: TMenuItem);
var
  i: Integer;
  S, C: TMenuItem;
begin
  for i := 0 to Source.Count - 1 do
  begin
    S := Source.Items[i];
    C := TMenuItem.Create(Popup);
    C.Caption := S.Caption;
    C.Enabled := S.Enabled;
    C.Checked := S.Checked;
    if S.Count > 0 then
      Copie(S, C)
    else if (S is TMenuWin32) and not TMenuWin32(S).EstSousMenu then
    begin
      C.Tag := PtrInt(TMenuWin32(S).Identifiant);
      C.OnClick := ClicCopie;
    end;
    Dest.Add(C);
  end;
end;

procedure TAfficheurMenu.ClicCopie(Sender: TObject);
var
  E: TEnvoiCommande;
begin
  if Cible = 0 then exit;
  E := TEnvoiCommande.Create;
  E.Cible := Cible;
  E.Identifiant := PtrUInt((Sender as TMenuItem).Tag);
  { différé : la commande peut détruire la figure ou ses menus }
  Application.QueueAsyncCall(E.Envoi, 0);
end;

function TrackPopupMenu(AMenu: HMENU; uFlags: LongWord; x, y, nReserved: Integer; AWnd: HWND; prcRect: PRect): Boolean;
var
  M: TMenuWin32;
  A, Ancien: TAfficheurMenu;
begin
  M := Menu(AMenu);
  Result := M <> nil;
  if not Result then exit;
  CibleCommandes := AWnd;
  A := TAfficheurMenu.Create;
  A.Cible := AWnd;
  A.Popup := TPopupMenu.Create(nil);
  A.Copie(M, A.Popup.Items);
  Ancien := AfficheurPrecedent;
  AfficheurPrecedent := A;
  A.Popup.PopUp(x, y);
  { le menu précédent n'est plus mémorisé par la LCL : on peut le libérer }
  if Ancien <> nil then
  begin
    Ancien.Popup.Free;
    Ancien.Free;
  end;
end;

{ ---------- Dessin ---------- }
function Arc(DC: HDC; Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean;
begin
  Result := RadialArc(DC, Left, Top, Right, Bottom, X1, Y1, X2, Y2);
end;

function Polygon(DC: HDC; const Points; Count: Integer): Boolean;
begin
  Result := LCLIntf.Polygon(DC, @Points, Count, False);
end;

function PolyLine(DC: HDC; const Points; Count: Integer): Boolean;
begin
  Result := LCLIntf.Polyline(DC, @Points, Count);
end;

function CreatePolygonRgn(const Points; Count, FillMode: Integer): HRGN;
begin
  Result := LCLIntf.CreatePolygonRgn(@Points, Count, FillMode);
end;

function Chord(DC: HDC; Left, Top, Right, Bottom, X1, Y1, X2, Y2: Integer): Boolean;
begin
  Result := RadialChord(DC, Left, Top, Right, Bottom, X1, Y1, X2, Y2);
end;

function SetPixel(DC: HDC; X, Y: Integer; Color: TColorRef): TColorRef;
var
  Stylo, Ancien: HPEN;
begin
  Stylo := CreatePen(PS_SOLID, 1, Color);
  Ancien := SelectObject(DC, Stylo);
  MoveToEx(DC, X, Y, nil);
  LineTo(DC, X + 1, Y);
  SelectObject(DC, Ancien);
  DeleteObject(Stylo);
  Result := Color;
end;

{ ---------- Fenêtres ---------- }
function RendFenetreAnnexeFlottante(Fenetre, Zone: HWND): HWND;
var
  F: TWinControl;
  Z: TWinControl;
  Origine: TPoint;
begin
  Result := Fenetre;
  F := FindControl(Fenetre);
  Z := FindControl(Zone);
  if not (F is TCustomForm) then Exit;
  with TCustomForm(F) do
  begin
    if Z <> nil then
    begin
      Origine := Z.ClientToScreen(Point(0, 0));
      SetBounds(Left + Origine.X, Top + Origine.Y, Width, Height);
      PopupParent := GetParentForm(Z);
      PopupMode := pmExplicit;{reste au-dessus de la fenêtre principale}
    end;
    if BorderStyle = bsNone then BorderStyle := bsSizeable;
    Result := Handle;
  end;
end;

function FiltreToutesCasses(const Filtre: string): string;
var
  Parties, Masques: TStringList;
  i, k: Integer;
  Liste: string;
  procedure Ajoute(const M: string);
  begin
    if (M <> '') and (Masques.IndexOf(M) < 0) then Masques.Add(M);
  end;
begin
  Parties := TStringList.Create;
  Masques := TStringList.Create;
  try
    Masques.CaseSensitive := True;
    Parties.StrictDelimiter := True;
    Parties.Delimiter := '|';
    Parties.DelimitedText := Filtre;
    for i := 0 to Parties.Count - 1 do
      if Odd(i) then
      begin
        Masques.Clear;
        Liste := Parties[i];
        for k := 1 to WordCount(Liste, [';']) do
        begin
          Ajoute(Trim(ExtractWord(k, Liste, [';'])));
          Ajoute(LowerCase(Trim(ExtractWord(k, Liste, [';']))));
          Ajoute(UpperCase(Trim(ExtractWord(k, Liste, [';']))));
        end;
        Masques.Delimiter := ';';
        Masques.StrictDelimiter := True;
        Parties[i] := Masques.DelimitedText;
      end;
    Result := '';
    for i := 0 to Parties.Count - 1 do
    begin
      if i > 0 then Result := Result + '|';
      Result := Result + Parties[i];
    end;
  finally
    Masques.Free;
    Parties.Free;
  end;
end;

{ ---------- Polices ---------- }
var
  PoliceMonoDisponible: string;{'' : pas encore cherché ; '-' : Courier New installée}

{ Courier New est livrée avec Windows et macOS mais pas avec Linux, où fontconfig la remplace
  par Liberation Mono, aux traits épais. On prend alors FreeMono, plus fine et plus proche du
  rendu d'origine, ou à défaut la police à chasse fixe du système (Monospace).
  Geoplan écrit ces textes sur une grille dont la case a la largeur lfWidth (la moitié de la
  hauteur de cellule si lfWidth=0), qui est la chasse de Courier New sous Windows ; sous Linux,
  lfWidth est ignoré. Les caractères de ces polices font 0,6 em de large : la taille est choisie
  pour qu'ils tiennent dans la case, sinon ils empiètent sur leurs voisins.
  « CourierNew » (sans espace, dans la fenêtre Styles d'origine) est traité comme Courier New :
  Windows, faute de police de ce nom, prenait une police à chasse fixe de la largeur demandée. }
function PoliceDeRemplacement(const LogFont: TLogFont): TLogFont;
var
  Largeur: Integer;
  Nom: string;
begin
  Result := LogFont;
  Nom := StrPas(LogFont.lfFaceName);
  if not (SameText(Nom, 'Courier New') or SameText(Nom, 'CourierNew')) then Exit;
  StrCopy(Result.lfFaceName, 'Courier New');
  if PoliceMonoDisponible = '' then
    if Screen.Fonts.IndexOf('Courier New') >= 0 then PoliceMonoDisponible := '-'
    else if Screen.Fonts.IndexOf('FreeMono') >= 0 then PoliceMonoDisponible := 'FreeMono'
    else PoliceMonoDisponible := 'Monospace';
  if PoliceMonoDisponible = '-' then Exit;
  StrCopy(Result.lfFaceName, PChar(PoliceMonoDisponible));
  if LogFont.lfWidth > 0 then Largeur := LogFont.lfWidth
  else if LogFont.lfHeight > 0 then Largeur := LogFont.lfHeight div 2
  else Exit;
  Result.lfHeight := -Max(1, Trunc(Largeur / 0.6));{hauteur négative : em}
  Result.lfWidth := 0;
end;

function GetDesktopWindow: HWND;
begin
  Result := 0;
end;

function GetClientRect(AWnd: HWND; var ARect: TRect): Boolean;
begin
  if AWnd = 0 then begin ARect := Rect(0, 0, Screen.Width, Screen.Height); Result := True; end
  else Result := LCLIntf.GetClientRect(AWnd, ARect);
end;

function GetWindowRect(AWnd: HWND; var ARect: TRect): Integer;
begin
  if AWnd = 0 then begin ARect := Rect(0, 0, Screen.Width, Screen.Height); Result := 1; end
  else Result := LCLIntf.GetWindowRect(AWnd, ARect);
end;

function MoveWindow(AWnd: HWND; X, Y, nWidth, nHeight: Integer; bRepaint: Boolean): Boolean;
var
  C: TWinControl;
begin
  C := FindControl(AWnd);
  Result := C <> nil;
  if Result then
    C.SetBounds(X, Y, nWidth, nHeight);
end;

function WindowFromDC(DC: HDC): HWND;
begin
  Result := 0;
end;

{ ---------- Curseurs ---------- }
{$I curseurs.inc}

const
  BaseCurseursGeoplace = $47500000; { numéros réservés rendus par LoadCursor }
  PremierCurseurGeoplace = 100;     { numéros TCursor des curseurs dans Screen.Cursors }

var
  CurseursGeoplaceCharges: Boolean = False;

procedure ChargeCurseursGeoplace;
var
  i, Taille: Integer;
  P: Pointer;
  Flux: TMemoryStream;
  Image: TCursorImage;
begin
  CurseursGeoplaceCharges := True;
  for i := 0 to NbCurseursGeoplace - 1 do
  begin
    P := DonneesCurseurGeoplace(i, Taille);
    Flux := TMemoryStream.Create;
    Image := TCursorImage.Create;
    try
      try
        Flux.WriteBuffer(P^, Taille);
        Flux.Position := 0;
        Image.LoadFromStream(Flux);
        Screen.Cursors[PremierCurseurGeoplace + i] := Image.ReleaseHandle;
      except
        Screen.Cursors[PremierCurseurGeoplace + i] := Screen.Cursors[crDefault];
      end;
    finally
      Image.Free;
      Flux.Free;
    end;
  end;
end;

function LoadCursor(hInstance: THandle; lpCursorName: PChar): HCURSOR;
var
  Nom: string;
  i: Integer;
begin
  if Abs(PtrInt(lpCursorName)) <= $FFFF then
    Exit(Screen.Cursors[TCursor(PtrInt(lpCursorName))]);
  Nom := UpperCase(StrPas(lpCursorName));
  for i := 0 to NbCurseursGeoplace - 1 do
    if NomsCurseursGeoplace[i] = Nom then
      Exit(BaseCurseursGeoplace + i);
  Result := Screen.Cursors[crDefault];
end;

{ Numéro TCursor (Screen.Cursors) d'un curseur rendu par LoadCursor ; crDefault s'il est inconnu. }
function NumeroCurseur(hCursor: HCURSOR): TCursor;
var
  c: Integer;
begin
  { crDefault d'abord : sa poignée est celle de crArrow, et Screen.Cursor = crArrow imposerait
    la flèche à tous les contrôles (curseurs propres, main du survol...) }
  if hCursor = Screen.Cursors[crDefault] then Exit(crDefault);
  for c := PremierCurseurGeoplace to PremierCurseurGeoplace + NbCurseursGeoplace - 1 do
    if Screen.Cursors[c] = hCursor then Exit(TCursor(c));
  for c := crLow to crHigh do
    if Screen.Cursors[c] = hCursor then Exit(TCursor(c));
  Result := crDefault;
end;

function SetCursor(hCursor: HCURSOR): HCURSOR;
begin
  if (hCursor >= BaseCurseursGeoplace) and (hCursor < BaseCurseursGeoplace + NbCurseursGeoplace) then
  begin
    if not CurseursGeoplaceCharges then ChargeCurseursGeoplace;
    hCursor := Screen.Cursors[PremierCurseurGeoplace + Integer(hCursor - BaseCurseursGeoplace)];
  end;
  if hCursor = Screen.Cursors[crArrow] then hCursor := Screen.Cursors[crDefault];
  {$ifdef windows}
  { Sous Windows, la LCL remet le curseur de la fenêtre (la flèche) au mouvement suivant de la
    souris : la main du déplacement d'un point n'apparaissait qu'un instant. Screen.Cursor, lui,
    reste en place jusqu'au retour à la flèche, comme le curseur fixé sous Qt. }
  Result := Screen.Cursors[Screen.Cursor];
  Screen.Cursor := NumeroCurseur(hCursor);
  {$else}
  Result := LCLIntf.SetCursor(hCursor);
  {$endif}
end;

function CurseurGeoplace(const Nom: string): TCursor;
var
  i: Integer;
begin
  if not CurseursGeoplaceCharges then ChargeCurseursGeoplace;
  for i := 0 to NbCurseursGeoplace - 1 do
    if NomsCurseursGeoplace[i] = UpperCase(Nom) then
      Exit(TCursor(PremierCurseurGeoplace + i));
  Result := crDefault;
end;

function DestroyCursor(hCursor: HCURSOR): Boolean;
begin
  Result := True;
end;

{ ---------- Boîtes de message ---------- }
function MessageBox(hWnd: HWND; lpText, lpCaption: PChar; uType: Cardinal): Integer;
{$ifndef windows}
var
  Genre: TMsgDlgType;
  Boutons: TMsgDlgButtons;
  ParDefaut: TMsgDlgBtn;
  Ordre: array[0..2] of TMsgDlgBtn;
  i, n: Integer;
{$endif}
begin
  if VerificationActive then begin { vérification sans intervention : le message va dans le rapport }
    NoteMessage(StrPas(lpCaption), StrPas(lpText));
    if uType and $0F in [MB_YESNO, MB_YESNOCANCEL] then Exit(IDNO) else Exit(IDOK);
  end;
  {$ifdef windows}
  Result := LCLIntf.MessageBox(hWnd, lpText, lpCaption, uType);
  {$else}
  case uType and $0F of { MB_TYPEMASK }
    MB_OKCANCEL:         begin Ordre[0] := mbOK;    Ordre[1] := mbCancel; n := 2; end;
    MB_ABORTRETRYIGNORE: begin Ordre[0] := mbAbort; Ordre[1] := mbRetry; Ordre[2] := mbIgnore; n := 3; end;
    MB_YESNOCANCEL:      begin Ordre[0] := mbYes;   Ordre[1] := mbNo; Ordre[2] := mbCancel; n := 3; end;
    MB_YESNO:            begin Ordre[0] := mbYes;   Ordre[1] := mbNo; n := 2; end;
    MB_RETRYCANCEL:      begin Ordre[0] := mbRetry; Ordre[1] := mbCancel; n := 2; end;
  else
    begin Ordre[0] := mbOK; n := 1; end;
  end;
  Boutons := [];
  for i := 0 to n - 1 do Include(Boutons, Ordre[i]);
  ParDefaut := Ordre[Min(n - 1, Integer((uType and $0300) shr 8))]; { MB_DEFBUTTON1..3 }
  case uType and $F0 of { MB_ICONMASK }
    MB_ICONHAND:        Genre := mtError;
    MB_ICONQUESTION:    Genre := mtConfirmation;
    MB_ICONEXCLAMATION: Genre := mtWarning;
    MB_ICONASTERISK:    Genre := mtInformation;
  else
    if uType and $0F in [MB_YESNO, MB_YESNOCANCEL] then Genre := mtConfirmation
    else Genre := mtInformation;
  end;
  { mrOk..mrNo valent IDOK..IDNO }
  Result := MessageDlg(StrPas(lpCaption), StrPas(lpText), Genre, Boutons, 0, ParDefaut);
  {$endif}
end;

function TraductionDialogue(Name, Value: AnsiString; Hash: Longint; arg: Pointer): AnsiString;
const
  Noms: array[0..12] of string = ('RSMBYES', 'RSMBNO', 'RSMBOK', 'RSMBCANCEL', 'RSMBABORT',
    'RSMBRETRY', 'RSMBIGNORE', 'RSMBCLOSE', 'RSMBHELP', 'RSMTWARNING', 'RSMTERROR',
    'RSMTINFORMATION', 'RSMTCONFIRMATION');
  Textes: array[1..5, 0..12] of string = (
    ('&Oui', '&Non', '&OK', 'Annuler', 'Abandonner', '&Réessayer', '&Ignorer', '&Fermer', '&Aide',
     'Avertissement', 'Erreur', 'Information', 'Confirmation'),
    ('', '', '', '', '', '', '', '', '', '', '', '', ''),
    ('&Ja', '&Nein', '&OK', 'Abbrechen', 'Abbruch', '&Wiederholen', '&Ignorieren', '&Schließen', '&Hilfe',
     'Warnung', 'Fehler', 'Information', 'Bestätigung'),
    ('&Sì', '&No', '&OK', 'Annulla', 'Interrompi', '&Riprova', '&Ignora', '&Chiudi', '&Aiuto',
     'Attenzione', 'Errore', 'Informazione', 'Conferma'),
    ('&Sí', '&No', '&Aceptar', 'Cancelar', 'Abortar', '&Reintentar', '&Ignorar', '&Cerrar', '&Ayuda',
     'Advertencia', 'Error', 'Información', 'Confirmación'));
var
  Langue, i: Integer;
begin
  Result := Value; { anglais : texte d'origine de la LCL }
  Langue := PtrInt(arg);
  if (Langue < 1) or (Langue > 5) then Exit;
  Name := UpperCase(Name);
  if Pos('.', Name) > 0 then Delete(Name, 1, Pos('.', Name));
  for i := 0 to High(Noms) do
    if (Name = Noms[i]) and (Textes[Langue, i] <> '') then Exit(Textes[Langue, i]);
end;

procedure TraduitDialogues(Langue: Integer);
begin
  SetUnitResourceStrings('lclstrconsts', @TraductionDialogue, Pointer(PtrInt(Langue)));
end;

{ ---------- Clavier ---------- }
function GetAsyncKeyState(vKey: Integer): SmallInt;
begin
  Result := GetKeyState(vKey);
end;

{ ---------- Pinceaux ---------- }
function CreateHatchBrush(fnStyle: Integer; clrref: TColorRef): HBRUSH;
var
  LB: TLogBrush;
begin
  LB.lbStyle := BS_HATCHED;
  LB.lbColor := clrref;
  LB.lbHatch := fnStyle;
  Result := CreateBrushIndirect(LB);
end;

function GetNearestColor(DC: HDC; Color: TColorRef): TColorRef;
begin
  Result := Color; { écran en couleurs vraies }
end;

{ ---------- Fichiers ---------- }
function GetFileAttributes(lpFileName: PChar): LongWord;
var
  a: LongInt;
begin
  a := FileGetAttr(StrPas(lpFileName));
  if a < 0 then
    Result := $FFFFFFFF
  else
    Result := a;
end;

var
  DerniereErreur: LongWord = 0;

function GetLastError: LongWord;
begin
  Result := DerniereErreur;
end;

procedure SetLastError(dwErrCode: LongWord);
begin
  DerniereErreur := dwErrCode;
end;

function CreateMutex(lpMutexAttributes: Pointer; bInitialOwner: Boolean; lpName: PChar): THandle;
begin
  DerniereErreur := NO_ERROR;
  Result := 1;
end;

function SetCurrentDirectory(lpPathName: PChar): Boolean;
begin
  Result := SetCurrentDir(StrPas(lpPathName));
end;

function GetTempPath(nBufferLength: LongWord; lpBuffer: PChar): LongWord;
begin
  StrPLCopy(lpBuffer, GetTempDir, nBufferLength - 1);
  Result := StrLen(lpBuffer);
end;

{ ---------- Registre (souche) ---------- }
function RegOpenKey(AKey: HKEY; lpSubKey: PChar; var phkResult: HKEY): LongInt;
begin
  phkResult := 0;
  Result := ERROR_FILE_NOT_FOUND;
end;

function RegOpenKeyEx(AKey: HKEY; lpSubKey: PChar; ulOptions: LongWord; samDesired: LongWord; var phkResult: HKEY): LongInt;
begin
  phkResult := 0;
  Result := ERROR_FILE_NOT_FOUND;
end;

function RegCreateKeyEx(AKey: HKEY; lpSubKey: PChar; Reserved: LongWord; lpClass: PChar; dwOptions: LongWord;
  samDesired: LongWord; lpSecurityAttributes: Pointer; var phkResult: HKEY; lpdwDisposition: PLongWord): LongInt;
begin
  phkResult := 0;
  Result := ERROR_FILE_NOT_FOUND;
end;

function RegSetValueEx(AKey: HKEY; lpValueName: PChar; Reserved: LongWord; dwType: LongWord; lpData: Pointer; cbData: LongWord): LongInt;
begin
  Result := ERROR_FILE_NOT_FOUND;
end;

function RegQueryValueEx(AKey: HKEY; lpValueName: PChar; lpReserved: Pointer; lpType: PLongWord; lpData: PByte; lpcbData: PLongWord): LongInt;
begin
  Result := ERROR_FILE_NOT_FOUND;
end;

function RegCloseKey(AKey: HKEY): LongInt;
begin
  Result := ERROR_SUCCESS;
end;

{ ---------- Atomes ---------- }
var
  Atomes: TStringList = nil;

function InitAtomTable(nSize: LongWord): Boolean;
begin
  if Atomes = nil then
    Atomes := TStringList.Create;
  Result := True;
end;

function AddAtom(lpString: PChar): TAtom;
var
  i: Integer;
begin
  InitAtomTable(0);
  i := Atomes.IndexOf(StrPas(lpString));
  if i < 0 then
    i := Atomes.Add(StrPas(lpString));
  Result := $C000 + i; { les atomes de chaînes Windows commencent à $C000 }
end;

function FindAtom(lpString: PChar): TAtom;
var
  i: Integer;
begin
  InitAtomTable(0);
  i := Atomes.IndexOf(StrPas(lpString));
  if i < 0 then
    Result := 0
  else
    Result := $C000 + i;
end;

{ ---------- Presse-papiers et metafile (souches) ---------- }
function OpenClipboard(hWndNewOwner: HWND): Boolean;
begin
  Result := True;
end;

function EmptyClipboard: Boolean;
begin
  Clipboard.Clear;
  Result := True;
end;

function SetClipboardData(uFormat: LongWord; hMem: THandle): THandle;
var
  P: PChar;
begin
  Result := 0;
  if uFormat = CF_TEXT then
  begin
    P := GlobalLock(hMem);
    if P <> nil then
    begin
      Clipboard.AsText := StrPas(P);
      GlobalFree(hMem); { sous Windows le presse-papiers devient propriétaire du bloc }
      Result := hMem;
    end;
  end;
end;

function CloseClipboard: Boolean;
begin
  Result := True;
end;

function CreateMetafile(lpszFile: PChar): HDC;
begin
  Result := 0;
end;

function CloseMetafile(DC: HDC): THandle;
begin
  Result := 0;
end;

function GetEnhMetaFileHeader(hemf: THandle; cbBuffer: LongWord; lpemh: Pointer): LongWord;
var
  H: TEnhMetaHeader;
begin
  FillChar(H, SizeOf(H), 0);
  H.szlDevice.cx := Screen.Width;
  H.szlDevice.cy := Screen.Height;
  H.szlMillimeters.cx := Round(Screen.Width / Screen.PixelsPerInch * 25.4);
  H.szlMillimeters.cy := Round(Screen.Height / Screen.PixelsPerInch * 25.4);
  if (lpemh <> nil) and (cbBuffer >= SizeOf(H)) then
    Move(H, lpemh^, SizeOf(H));
  Result := SizeOf(H);
end;

procedure TMetafile.SaveToClipboardFormat(var AFormat: Word; var AData; var APalette);
begin
  Clipboard.Assign(Self);
  AFormat := 0;
end;

constructor TMetafileCanvas.Create(AMetafile: TMetafile; ReferenceDevice: HDC);
begin
  inherited Create;
  FMetafile := AMetafile;
  if FMetafile.Width = 0 then
    FMetafile.SetSize(Max(1, FMetafile.MMWidth * Screen.PixelsPerInch div 2540),
      Max(1, FMetafile.MMHeight * Screen.PixelsPerInch div 2540));
  FMetafile.Canvas.Brush.Color := clWhite;
  FMetafile.Canvas.FillRect(0, 0, FMetafile.Width, FMetafile.Height);
end;

function TMetafileCanvas.GetHandle: HDC;
begin
  Result := FMetafile.Canvas.Handle;
end;

procedure TAideGraphique.SaveToClipboardFormat(var AFormat: Word; var AData; var APalette);
begin
  Clipboard.Assign(Self);
  AFormat := 0;
end;

procedure TAideClipboard.SetAsHandle(AFormat: Word; AData: PtrUInt);
begin
end;

{ ---------- Aide ---------- }
{ L'aide WinHelp d'origine (.hlp) est convertie en pages HTML (outils/aide), rangées dans
  aide/<nom du fichier .hlp>/ : une page par sujet, index.html (sommaire) et contextes.txt
  (numéro d'aide du programme → page). WinHelp ouvre la page dans le navigateur par défaut. }

function DossierAide: string;
var
  Base: string;
begin
  Base := ExtractFilePath(ExpandFileName(ParamStr(0)));
  { AppImage et installation Linux : ../share/geoplace/aide ; Windows : à côté de
    l'exe ; compilation dans le dépôt : bin/../aide }
  {$IFDEF DARWIN}{ application macOS : Geoplace.app/Contents/Resources/aide }
  Result := Base + '..' + PathDelim + 'Resources' + PathDelim + 'aide';
  if DirectoryExists(Result) then exit(ExpandFileName(Result));
  {$ENDIF}
  Result := Base + '..' + PathDelim + 'share' + PathDelim + 'geoplace' + PathDelim + 'aide';
  if DirectoryExists(Result) then exit(ExpandFileName(Result));
  Result := Base + 'aide';
  if DirectoryExists(Result) then exit(ExpandFileName(Result));
  Result := Base + '..' + PathDelim + 'aide';
  if DirectoryExists(Result) then exit(ExpandFileName(Result));
  Result := '';
end;

{ Dossier de l'aide demandée, sans tenir compte de la casse (les noms viennent du code
  d'origine, écrit pour Windows). '' si absent. }
function DossierDeLAide(const Racine, Nom: string): string;
var
  F: TSearchRec;
begin
  Result := '';
  if DirectoryExists(Racine + PathDelim + Nom) then
    exit(Racine + PathDelim + Nom);
  if FindFirst(Racine + PathDelim + '*', faDirectory, F) = 0 then
  try
    repeat
      if ((F.Attr and faDirectory) <> 0) and SameText(F.Name, Nom) then
        exit(Racine + PathDelim + F.Name);
    until FindNext(F) <> 0;
  finally
    FindClose(F);
  end;
end;

{ Page de l'aide associée à un numéro de contexte (contextes.txt : « numéro page.html »). }
function PageDuContexte(const Dossier: string; Numero: PtrUInt): string;
var
  Lignes: TStringList;
  i, p: Integer;
  Ligne: string;
begin
  Result := '';
  if not FileExists(Dossier + PathDelim + 'contextes.txt') then exit;
  Lignes := TStringList.Create;
  try
    Lignes.LoadFromFile(Dossier + PathDelim + 'contextes.txt');
    for i := 0 to Lignes.Count - 1 do
    begin
      Ligne := Trim(Lignes[i]);
      p := Pos(' ', Ligne);
      if (p > 1) and (Ligne[1] <> '#') and (StrToIntDef(Copy(Ligne, 1, p - 1), -1) = Int64(Numero)) then
        exit(Trim(Copy(Ligne, p + 1, MaxInt)));
    end;
  finally
    Lignes.Free;
  end;
end;

{ adresse file:// d'un chemin local (C:\x → file:///C:/x, /x → file:///x), espaces codés }
function AdresseFichier(const Chemin: string): string;
var
  i: Integer;
  c: Char;
begin
  Result := '';
  for i := 1 to Length(Chemin) do
  begin
    c := Chemin[i];
    if c = '\' then Result := Result + '/'
    else if c in [' ', '%', '#', '?'] then Result := Result + '%' + IntToHex(Ord(c), 2)
    else Result := Result + c;
  end;
  if (Result <> '') and (Result[1] = '/') then Result := 'file://' + Result
  else Result := 'file:///' + Result;
end;

function WinHelp(AWnd: HWND; lpszHelp: PChar; uCommand: LongWord; dwData: PtrUInt): Boolean;
var
  Racine, Nom, Langue, Dossier, Page: string;
begin
  Result := True;
  if uCommand = HELP_QUIT then exit;
  Nom := ChangeFileExt(ExtractFileName(StrPas(lpszHelp)), '');
  { anciens noms des aides de Geoplan (GP32) et de Geospace (GE32) }
  if SameText(Copy(Nom, 1, 4), 'GP32') then Nom := 'Geoplan' + Copy(Nom, 5, MaxInt)
  else if SameText(Copy(Nom, 1, 4), 'GE32') then Nom := 'Geospace' + Copy(Nom, 5, MaxInt);
  Racine := DossierAide;
  Dossier := '';
  if Racine <> '' then
  begin
    Dossier := DossierDeLAide(Racine, Nom);
    { langue sans aide (italien) : aide anglaise, à défaut française }
    Langue := UpperCase(Copy(Nom, Length(Nom) - 1, 2));
    if (Dossier = '') and ((Langue = 'IT') or (Langue = 'ES')) then
    begin
      Nom := Copy(Nom, 1, Length(Nom) - 2);
      Dossier := DossierDeLAide(Racine, Nom + 'EN');
      if Dossier = '' then Dossier := DossierDeLAide(Racine, Nom);
    end;
  end;
  if Dossier = '' then
  begin
    Application.MessageBox('Cette aide n''est pas disponible.', 'Aide', 0);
    exit;
  end;
  Page := '';
  if uCommand = HELP_CONTEXT then
    Page := PageDuContexte(Dossier, dwData);
  if (Page = '') or not FileExists(Dossier + PathDelim + Page) then
    Page := 'index.html';
  Page := Dossier + PathDelim + Page;
  { le fichier, sinon son adresse file:// (gestionnaire web du système) }
  if not OpenDocument(Page) then
    if not OpenURL(AdresseFichier(Page)) then
      Application.MessageBox(PChar('Le navigateur n''a pas pu être ouvert. Page de l''aide :'
        + LineEnding + Page), 'Aide', 0);
end;

{ ---------- Impression d'un mémo ---------- }
procedure TAideImpressionMemo.Print(const Titre: string);
var
  i, y, Hauteur, Marge: Integer;
begin
  Printer.Title := Titre;
  Printer.BeginDoc;
  try
    Printer.Canvas.Font.Assign(Font);
    Hauteur := Printer.Canvas.TextHeight('Hg');
    Marge := Printer.XDPI div 2; { 1,27 cm }
    y := Marge;
    for i := 0 to Lines.Count - 1 do
    begin
      if y + Hauteur > Printer.PageHeight - Marge then
      begin
        Printer.NewPage;
        y := Marge;
      end;
      Printer.Canvas.TextOut(Marge, y, Lines[i]);
      Inc(y, Hauteur);
    end;
  finally
    Printer.EndDoc;
  end;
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
