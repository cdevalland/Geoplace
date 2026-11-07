# Inventaire des points bloquants (phase 5)

*Établi le 07/11/2026 à partir de la sortie de l'outil de conversion (commit `c3cbfd1`).*

## 1. Première compilation

`lazbuild --ws=qt6 src/GeoplanGeospace.lpi` (Lazarus 4.8, FPC 3.2.2) :

- **La LCL se compile sans erreur pour Qt6** : l'environnement est donc prêt.
- **Le projet s'arrête à la première unité, `commun/basetype.pas`**, qui produit 6 erreurs :
  - un ensemble de caractères contenant des lettres accentuées (`['é','è',…]`), qui font maintenant 2 octets en UTF-8 ;
  - `TPoint`, qui venait de l'unité `Windows` (il faut ajouter `Types`).
- Avec ces deux points contournés dans une copie jetable, **`commun/BaseProc.pas` produit 50 erreurs**, toutes liées à l'API Windows : boucle de messages, `MessageBeep`, `MB_TASKMODAL`, `GlobalAlloc`, menus par handle, `GetModuleFileName`…

FPC s'arrêtant unité par unité, la suite de l'inventaire est **statique**. L'outil `outils/inventaire_api_windows.py` compare les identifiants des sources (hors commentaires et chaînes) aux déclarations de l'unité `Windows` de FPC, puis retire ceux que fournissent les unités multi-plateformes : `LCLIntf`, `LCLType`, `LMessages`, `Types`, `Graphics`, `Forms`, `Menus`, `Clipbrd`, `Printers`…

## 2. Unités introuvables hors Windows

| Unité | Occurrences | Traitement |
|---|---|---|
| `Messages` | 68 unités | à retirer (`LMessages` est déjà ajouté par l'outil) |
| `Windows` | dans les `uses` de `about.pas` seulement, hors projet. Ailleurs, **47 appels qualifiés `windows.xxx` dans 17 unités** : `setParent` (13), `setActiveWindow` (8), `getParent` (6), `TPoint` (5), `getClientRect` (5), `getWindowRect` (3), `setFocus` (2), `clientToScreen` (2), `screenToClient`, `ptInRect`, `getCursorPos` | retirer le préfixe `windows.` (ces fonctions existent dans `LCLIntf`/`Types`, sauf `SetParent`/`GetParent`, à supprimer avec le passage aux onglets) |

Toutes les autres unités citées (`FileCtrl`, `ToolWin`, `StdActns`, `PrintersDlgs`, `Grids`, `CheckLst`…) existent dans la LCL.

## 3. API Windows non fournie par la LCL : 100 identifiants, environ 650 occurrences

| Thème | Occurrences | Identifiants (occurrences) | Traitement proposé |
|---|---|---|---|
| **Messages Windows** | 153 | `TMessage` (133), `TWMActivate` (4), `TWMEraseBkgnd` (2), `WM_ACTIVATE`, `WM_MDIACTIVATE`, `WM_ERASEBKGND`, `WM_MOUSEFIRST/LAST`, `WM_KEYFIRST/LAST`, `GetMessage`/`TranslateMessage`/`DispatchMessage`/`GetInputState` (boucle dans `BaseProc`) | `TMessage` → `TLMessage` ; constantes `WM_…` → `LM_…` ; la boucle de messages devient `Application.ProcessMessages` |
| **Mémoire globale** | 139 | `GlobalAlloc` (28), `GlobalLock` (33), `GlobalUnlock` (36), `GlobalFree` (9), `GMEM_…` (33) | héritage de l'échange de chaînes entre DLL : chaînes Pascal ou `GetMem`/`FreeMem`, sans handles |
| **Menus Win32 par handle** | 120 | `AppendMenu` (32), `GetMenuItemCount` (19), `CreatePopupMenu` (14), `GetSubMenu` (9), `DeleteMenu` (8), `EnableMenuItem` (7), `GetMenuString` (6), `CheckMenuItem` (5), `InsertMenu`, `GetMenuItemID`, `ModifyMenu`, `IsMenu`, `DestroyMenu`, `TrackPopupMenu`, `TPM_…` | **chantier important** : les menus des figures (`gpmenu`, `GEmenu`, `gpatome`, `geatome`) sont construits avec l'API Win32. À réécrire avec `TMenuItem`/`TPopupMenu` de la LCL, derrière une petite unité qui garde les mêmes noms d'appel |
| **Registre** | 59 | `RegCreateKeyEx`, `RegSetValueEx`, `RegQueryValueEx`, `RegOpenKey(Ex)`, `RegCloseKey`, `HKEY_…`, `KEY_…`, `REG_SZ` (`GfenPrin`, `GPEimpor`, `gpposte`) | préférences dans un `TIniFile` ou `TXMLConfig` sous `GetAppConfigDir` ; les associations de fichiers (`HKEY_CLASSES_ROOT`) relèvent de l'installeur |
| **Fichiers, système** | 40 | `MB_TASKMODAL` (18), `GetDesktopWindow` (5), `GetFileAttributes` (3), `GetLastError`, `SetCurrentDirectory`, `MessageBeep`, `MoveWindow`, `GetModuleFileName`, `GetModuleHandle`, `GetWindowsDirectory`, `GetCurrentDirectory`, `GetTempPath`, `DeleteFile` | équivalents directs de `SysUtils`/`LazFileUtils`/LCL (`Application.ExeName`, `GetTempDir`, `FileExists`, `Beep`…) |
| **Presse-papiers et metafile** | 37 | `OpenClipboard`/`EmptyClipboard`/`SetClipboardData`/`CloseClipboard` (5 de chaque), `CreateMetafile`/`CloseMetafile` (5), `CF_METAFILEPICT`, `TEnhMetaHeader`… (`gpatome`, `fenEditExpr`, `fenEditTM`, `GPtexFig`, `getexfig`, `GPDesFig`, `GEDesFig`) | `Clipboard` de la LCL ; copie du dessin en SVG et PNG à la place du metafile (moteur graphique) |
| **Dessin GDI non fourni** | 22 | `CreateHatchBrush` (10, styles de remplissage), `GetNearestColor`, `OffsetWindowOrgEx`, `OffsetViewportOrgEx`, `WindowFromDC`, impression (`EndDoc`, `TDocInfo`, `PHYSICALOFFSETX/Y`) | dans la couche `TSurfaceDessin` (hachures BGRABitmap) ; impression avec `Printer` de la LCL |
| **Curseurs** | 21 | `IDC_ARROW` (10), `IDC_SIZENS`, `IDC_WAIT`, `IDC_SIZEWE`, `IDC_APPSTARTING`, `IDC_NO` | `crArrow`, `crSizeNS`, `crHourGlass`… de la LCL |
| **Clavier** | 17 | `GetAsyncKeyState` (`gpposte`, `GEposte`, `gpsouris`, `gesouris`) | `GetKeyState` de `LCLIntf`, ou l'état `Shift` des événements souris et clavier |
| **Aide** | 12 | `WinHelp` (4), `HELP_INDEX` (8) | souche « aide non disponible » (décision prise) |
| **Atomes** | 9 | `AddAtom`, `FindAtom`, `InitAtomTable`, `TAtom` (`gpatome`, `geatome`) | table de chaînes ordinaire (`TStringList`) |
| **Divers** | 17 | `LoByte`/`HiByte` (16), `PSZ` | `Lo`/`Hi` de Pascal (`ncb`, compté par l'outil, est en fait une variable locale de `Partiesr`) |

**Fonctions de dessin fournies par la LCL** : elles compilent telles quelles, mais leur rendu est à vérifier, puis elles seront remplacées par `TSurfaceDessin`.
- Les plus utilisées : `SelectObject` (203), `Rectangle` (140), `Arc` (106, **8 paramètres** : signature à vérifier), `GetStockObject` (93), `LineTo` (90), `DeleteObject` (90), `CreatePen` (64), `Polygon` (62), `SetBkMode` (54).
- Les autres : `SetTimer`/`KillTimer` (62), `SetCursor`/`LoadCursor` (64), `TextOut` (26), `GetDeviceCaps` (24), `SetTextColor` (23), `CreateFontIndirect` (15), `CreateBrushIndirect` (12), `BitBlt` (12), `SetCapture`/`ReleaseCapture` (20), `SaveDC`/`RestoreDC` (12), `Pie` (6), `SetWindowOrgEx` (5), `SetMapMode` (3), `CreatePolygonRgn` (1).

## 4. Points de langage et de codage

| Point | Ampleur | Traitement |
|---|---|---|
| **Littéraux d'un seul caractère non ASCII** (`'é'`, `'•'`, `'†'`, `'‡'`, `'¶'`, `'×'`…), devenus 2 ou 3 octets en UTF-8 | 75 dans 12 unités, dont les ensembles `[…]` de `basetype` | le compilateur les signale tous (types incompatibles avec `Char`). Marqueurs internes → caractères de contrôle ASCII ; tests de lettres accentuées → comparaisons de chaînes |
| **Codes `#128`…`#255`** au sens CP1252 (`#255` séparateur, `#128`, `#227`, `#251`…) | 219 dans 18 unités | les séparateurs internes (`#255`) peuvent rester s'ils ne sortent jamais dans un fichier ou à l'écran ; ceux qui représentent un caractère affiché sont à réécrire en UTF-8. Revue au cas par cas |
| **Chaînes avec caractères non ASCII** | 2 858 dans 31 unités (surtout les fichiers de langues) | correctes en UTF-8 ; à vérifier là où l'on compte des longueurs (`string[10]`, `chaine10`, `copy`, `length`) |
| **Gestionnaires `message WM_…`** | 39 dans 10 unités | `message LM_…` (souris, clavier, timer) ou événements LCL |
| **`PostMessage`/`SendMessage`** (dont messages privés `wm_user+…`) | 68 dans 36 unités | fonctionnent dans la LCL vers un contrôle de la même application ; à vérifier un par un, en remplaçant éventuellement par `Application.QueueAsyncCall` |
| **Manipulation directe de handles** (`.Handle`) | 70 dans 28 unités | à revoir avec la suppression des DLL (fenêtres passées par handle) |
| **`PeekMessage`/`ProcessMessages`** (animations) | 10 dans 7 unités | `Application.ProcessMessages` |
| Conversions pointeur ↔ `LongInt`, `absolute`, `asm` | **aucune** dans le code | rien à faire (bonne nouvelle pour le 64 bits) |

## 5. Déjà relevé pendant la phase 4
- Gestionnaires d'événements devenus orphelins :
  - `…SelectionChange` des anciens `TRichEdit` (GPEdit, geedit, gpeditcom, GEEditCom) ;
  - `FormCanResize` (gpeditcom, GEEditCom).
- Actions MDI (Cascade, Mosaïques, Fermer) à refaire avec les onglets.
- Lecture par la LCL des données Delphi des `TImageList` (`Bitmap`) et des `TTreeView` (`Items.Data`) : à vérifier à l'exécution.

## 6. Architecture : une seule application au lieu de 3 modules
Ce point n'est pas vu par le compilateur à ce stade, mais il est structurant :
- `appli/GPEimpor.pas` et `espace/GPGEimpor.pas` déclarent des fonctions `external 'Geoplan.dll'`/`'Geospace.dll'` (27 + 17 + 98 déclarations), qui ne seront pas trouvées à l'édition de liens. Il faut les remplacer par des appels directs aux unités du projet.
- Les deux « fenêtres mères » (`GPfenMer`, `GEfenMer`) et les `SetParent` entre modules disparaissent avec le passage aux onglets.

## 7. Ordre de traitement proposé pour la phase 6
1. **Unités** : retirer `Messages`/`Windows`, ajouter `Types` là où il manque.
2. **Couche de compatibilité `WinCompat.pas`** (provisoire) : mémoire globale, curseurs, `LoByte`/`HiByte`, `MB_TASKMODAL`, `MessageBeep`, fichiers. Ce sont des remplacements simples, qui permettent d'avancer vite dans la compilation.
3. **Messages** : `TMessage` → `TLMessage`, `WM_` → `LM_`, boucle de messages.
4. **Imports des DLL** → appels directs (`GPEimpor`, `GPGEimpor`).
5. **Littéraux UTF-8** signalés par le compilateur.
6. **Registre** → fichier de préférences.
7. **Menus Win32** → `TMenuItem` : le plus gros morceau, à faire unité par unité.
8. Presse-papiers, metafile, aide, atomes, clavier.

Le moteur graphique (`TSurfaceDessin` + BGRABitmap) vient ensuite (phase 7). D'ici là, les fonctions de dessin émulées par `LCLIntf` doivent suffire pour un premier affichage.
