# Portage de Geoplan-Geospace vers Lazarus / Free Pascal / LCL : état des lieux et plan de travail

*Étape 1 : analyse seule, aucune source n'a été modifiée. Rédigé le 07/11/2026.*

## 1. Ce qui a été trouvé

### Emplacements
| Élément | Chemin |
|---|---|
| Racine | `/home/chris/Programmes/Geoplace` |
| Exécutable de référence (wine) | `Éxecutables/compilés avec complexes (codage non valide)/` : `GeoplanGeospace.exe`, `geoplan.dll`, `Geospace.dll`, `gp32.dll`, `ge32.dll`, aides `.hlp` (FR/EN/DE) |
| Sources « 2008 » (avec les nombres complexes) | `Sources/gg` (exe), `Sources/gp` (plan), `Sources/ge` (espace) |
| Sources « 2004 » | `Sources/gg2004`, `Sources/gp2004`, `Sources/ge2004` |
| Exemples (UTF-8, CRLF) | `Exemples UTF8/` : 210 fichiers `.g2w`/`.g3w` (Plan, Espace, FiguresCommunicantes, `test.g2w`) |
| Licence | CeCILL v2.1 (AID-CREEM, Philippe Sérès) |

L'exe et `geoplan.dll` de `Éxecutables/` sont identiques octet pour octet à ceux de `Sources/gg` : **les sources 2008 correspondent bien à l'exécutable de référence**.

> ⚠ Pendant l'analyse, une copie Nemo « GGDelphi → Geoplace » était affichée à 99 % (fichier 680 sur 729). Attendre qu'elle soit finie avant le `git init`, et revérifier l'inventaire.

### Version et options de compilation
- **Delphi 4** (`.dof` : paquets `VCL40…`, chemin `c:\program files\borland\delphi4\Lib`), programme 32 bits.
- Options importantes : **`{$H-}`** (`string` = `ShortString` par défaut !), `{$J+}` (constantes typées modifiables), `{$R+}{$Q+}` (contrôle des débordements), `{$A+}`.
- Aucun `asm`. La variable `real` est un `Double` (comme en FPC).

### Architecture : 1 exe + 2 DLL
| Projet | Rôle | Unités `.pas` | Lignes | Fiches `.dfm` |
|---|---|---|---|---|
| `gg/GeoplanGeospace.dpr` | coquille MDI, préférences, « à propos » | 9 | 7 400 | 4 |
| `gp/geoplan.dpr` (→ `geoplan.dll`) | moteur et interface Geoplan | 68 | 55 700 | 18 |
| `ge/Geospace.dpr` (→ `Geospace.dll`) | moteur et interface Geospace | 64 | 53 500 | 13 |

- Environ **117 000 lignes**. `gp32.dpr`/`Ge32.dpr` : mêmes sources, autre nom de DLL (API destinée à Visual Basic et à Word, cf. `PeindreFenEcritMathDansWord`).
- Communication par fonctions exportées `stdcall` : l'exe importe 27 fonctions de `geoplan.dll` et 17 de `Geospace.dll` ; `Geospace.dll` importe 98 fonctions de `geoplan.dll` (`GPGEimpor.pas`). Des chaînes passent par `GlobalAlloc`/`GlobalLock`, et des fenêtres par handle (`SetParent` entre modules).
- `basetype`, `gcconst` et `baseProc` sont identiques dans les trois dossiers ; `GPbasCal.pas` de `gg` est une version plus ancienne (sans complexes).
- Les unités de chaînes (FR/EN/DE/IT/ES) représentent environ 10 600 lignes.

### Fiches et composants
- **Les 35 `.dfm` sont au format binaire** (en-tête `FF 0A 00 … TPF0`) : il faudra les passer en texte avant d'utiliser l'outil de conversion Delphi de Lazarus.
- Composants des fiches, tous standard et présents dans la LCL : TButton, TLabel, TEdit, TMemo, TListBox, TCheckListBox, TScrollBox, TPanel, TBevel, TStringGrid, TBitBtn, TToolBar/TToolButton, TImage, TImageList, TActionList, TPopupMenu, TTimer, TSaveDialog, TPrinterSetupDialog. Aucun composant tiers dans les fiches.
- Dans le code : TRichEdit (20 occurrences, **absent de la LCL**), TTreeView, TStringGrid, **TMetafile/TMetafileCanvas** (12, **absent de la LCL**), Printer, Clipboard, TJPEGImage. `uses teCanvas` (TeeChart) dans `GPexeclig.pas` semble inutilisé.
- **La fenêtre principale est MDI** (`fsMDIForm`/`fsMDIChild`, actions Cascade/Mosaïque, `WM_MDIACTIVATE`). **La LCL ne gère pas le MDI** sous GTK2.

### Dépendances à l'API Windows (occurrences)
SelectObject 139 · DeleteObject 61 · LoadCursor 29 · SetBkMode 21 · GlobalAlloc/Lock 40 · TextOut 17 · SendMessage 16 · Arc 16 · PostMessage 15 · CreateFontIndirect 15 · LineTo 14 · Set/KillTimer 23 · GetDeviceCaps 12 · PeekMessage 8 · SetWindowOrgEx 7 · SaveDC/RestoreDC 11 · WinHelp 4 · SetMapMode 3 · CreatePolygonRgn 3 · BitBlt 4 · CreateMutex (instance unique) · registre (`gpposte`, `GfenPrin`, `GPEimpor`).

On compte aussi 44 gestionnaires `message WM_…`, une vingtaine de messages privés `wm_user+…`, 545 `PChar`, environ 200 `StrPas`/`StrPCopy` et 87 `GetMem`/`FreeMem`. **Pas de mode XOR** (`SetROP2`), ce qui facilite le portage du dessin.

### Moteur graphique
- Tout le dessin passe par un **HDC global, `DCdeLaFigure`**, que l'on fait pointer selon le cas vers le bitmap de double tampon, le bitmap des traces (`CreateCompatibleDC`), un `TMetafileCanvas` (copie vers le presse-papiers) ou l'imprimante. **C'est un point d'abstraction unique : la bonne nouvelle du portage.**
- Primitives GDI brutes (`CreatePen`/`SelectObject`/`LineTo`/`Arc` à 8 paramètres/`Polygon`/`TextOut`/`CreateFontIndirect`) dans `gppredes.pas` (1 240 lignes), `GPDesFig.pas` (1 350), `GEpreDes.pas` (1 570), `GEDesFig.pas` (2 720).
- Écriture mathématique (`Arbana`, `Desexp`, `Destext`, `EcritMath`, `fenExpr`) : utilise la **police Windows « Symbol »** (lettres grecques par codes latins) et des fontes `LOGFONT`. À remapper vers l'Unicode.

### Codage des caractères : plus compliqué que de l'ISO-8859-1
- Les chaînes utilisent du **CP1252** (Windows), pas de l'ISO-8859-1 pur : les octets 0x80–0x9F servent de **marqueurs internes** (`'•'` opérateur, `'†'`/`'‡'` séparateurs de matrice, `'×'`, `'¶'`→retour ligne, `'²'`, `'µ'`, `'§'`, et `#255` comme séparateur).
- Certains fichiers (`Arbana`, `Desexp`, `evana`, `EcritMath`, `Partiesr`) ont des **commentaires de l'époque DOS en CP437/CP850** (`‚`=é, `…`=à, `Š`=è) mélangés à du CP1252 dans le même fichier.
- `GPExist.pas` (ligne 915) et `geexist.pas` (ligne 990) contiennent des octets de contrôle.
- 88 littéraux d'un seul caractère accentué, dont 28 dans des ensembles (`['…']`), 102 appels à `majuscule`/`upcase`, et des types `string[10]`/`chaine10` pour les noms : **en UTF-8, un caractère accentué occupe 2 octets**, ce qui fausse longueurs, indices et comparaisons de `Char`.
- Les fichiers de figures sont du texte français (« point d'intersection des droites… »). **L'exe d'origine lit du CP1252** : pour les tests sous wine, il faut reconvertir les exemples (`iconv -f utf8 -t cp1252`).

### Outils présents sur la machine
FPC 3.2.2, Lazarus 3.0 (widgetset GTK2 seul), wine 9.0, ImageMagick. **Absents** mais disponibles dans les dépôts : `xvfb`, `xdotool`, `lcl-qt5-3.0`. BGRABitmap n'est pas installé.

### Essai sous wine
L'exe se lance (`wine GeoplanGeospace.exe fichier.g3w`) : fenêtre « Geoplan-Geospace » de 1440×788, plus des fenêtres cachées « FenetreMereDLL ». La capture d'écran sur le bureau réel donne une image noire (compositeur), et une seconde instance renvoie le fichier à la première (mutex). **Pour des captures automatiques, il faut lancer wine sous Xvfb.**

## 2. Plan de travail par phases

### Phase 0 : décisions et outillage (½ journée)
- Trancher les points de la section 4.
- Installer `xvfb`, `xdotool` et, selon la décision, `lcl-qt5-3.0` et BGRABitmap (paquet en ligne OPM ou dépôt git, version figée).

### Phase 1 : mise sous git de la version brute (½ journée)
1. Attendre la fin de la copie en cours, puis `git init` dans `/home/chris/Programmes/Geoplace`.
2. Écrire un `.gitattributes` avec `* -text` pour **garder les octets d'origine** (CRLF, CP1252) dans le premier commit.
3. Commit 1 « Sources d'origine Delphi 4 (2004 et 2008), exécutables et exemples », sans aucune modification. Tag `origine`.
4. Ajouter un `.gitignore` pour les produits de compilation futurs (`lib/`, `*.o`, `*.ppu`, `backup/`) sans retirer les `.dcu` d'origine.

### Phase 2 : réorganisation minimale (½ journée, commit séparé)
**✅ Faite le 07/11/2026.** Arborescence obtenue :

| Chemin | Contenu |
|---|---|
| `src/commun/` | `basetype`, `gcconst`, `BaseProc` (identiques dans gg, gp et ge : une seule copie), `GPbasCal` (version de gp, identique à celle de ge) |
| `src/plan/` | ex-`Sources/gp` (Geoplan) avec `geoplan.dpr/.dof/.cfg/.res` |
| `src/espace/` | ex-`Sources/ge` (Geospace) avec `Geospace.dpr/.dof/.cfg/.res`, `gecursor.res` |
| `src/appli/` | ex-`Sources/gg` (coquille) avec `GeoplanGeospace.dpr/.dof/.cfg/.res` |
| `reference-windows/` | ex-`Éxecutables/compilés avec complexes (codage non valide)/`, avec un `LISEZMOI.md` |
| `exemples/` | ex-`Exemples UTF8/` (d'abord `exemples/utf8/`, à côté de `exemples/cp1252/`, ex-`Exemples encodage originel/`, supprimé le 12/11/2026 : les tests convertissent les figures en CP1252 à la volée) |

- **Retirés** de l'arbre, mais récupérables par `git checkout origine -- <chemin>` :
  - les sources 2004 ;
  - les projets `gp32`/`Ge32` ;
  - les `.dcu`, `.dsk`, `.GID` et `GEAnim.pas~` ;
  - les copies de l'exe et des DLL qui se trouvaient dans `Sources/gg` (identiques à `reference-windows/`) ;
  - `gg/GPbasCal.pas` (ancienne version, inutilisée par gg) ;
  - les copies des licences et des LISEZMOI dans chaque sous-dossier (identiques à celles de la racine).
- `src/plan/journal de création des options complexes.txt` : seul le nom du fichier a été recodé de Latin-1 en UTF-8.
- Le contenu de tous les fichiers déplacés est identique (renommages à 100 %). Les `.dpr` ne sont pas modifiés : leurs chemins `in '…'` ne correspondent plus à l'arborescence, ce qui est sans conséquence puisqu'un projet Lazarus unique les remplacera en phase 4.

### Phase 3 : conversion en UTF-8 (1 à 2 jours)
**✅ Faite le 07/11/2026** (commits `7d306d5` UTF-8, `278c608` LF).

- **Conversion** : script `outils/convertir_utf8.py`, appliqué à 136 fichiers.
  - Règle : CP1252 partout, sauf dans les commentaires des 4 fichiers hérités de DOS (`Arbana`, `Desexp`, `evana`, `Partiesr`), où les octets 0x80 à 0x9F sont en CP850.
  - Aucun octet non ASCII n'existait dans le code hors chaînes et commentaires.
  - Le « … » de `BaseProc.pas`, ligne 482, est resté « … » (CP1252) ; la lecture « à écrire » aurait été possible.
- **Contrôles** :
  - les 139 fichiers sont en UTF-8 valide ;
  - pour les 135 fichiers non DOS, la reconversion en CP1252 est identique à l'octet ;
  - pour les 4 fichiers DOS, les octets ASCII et le nombre de caractères sont identiques ;
  - relecture à l'œil des cas ambigus.
- **Fins de ligne** : passage en LF dans un commit à part. Aucun CR isolé ; seules les fins de ligne ont changé. `.gitattributes` impose `eol=lf` aux sources de `src/` et aux `.md`/`.py`. Le reste (binaires, `.dfm`, exemples, `.dof`/`.cfg`) reste `-text`.
- **`git blame`** : aucune configuration particulière (le fichier `.git-blame-ignore-revs` a été retiré). `git blame` attribue simplement les lignes accentuées au commit de conversion. Un clone fonctionne sans manipulation préalable, sous Linux, Windows ou macOS.
- **Restent à traiter** :
  - les **marqueurs internes** (`•†‡¶×`, `#255`), qui font maintenant 2 ou 3 octets : phase 6 ;
  - les 2 octets de contrôle `#$13` dans des chaînes de `GPExist`/`geexist` : à vérifier en phase 6 ;
  - les `.dfm`, qui sont toujours en binaire et en CP1252 : phase 4.

### Phase 4 : fiches `.dfm` → `.lfm` (1 jour)
**✅ Faite le 07/11/2026** (commits `d479f30` à `c3cbfd1`).

1. **DFM binaires → DFM texte** (`d479f30`) : `outils/dfm_binaire_vers_texte.pas` (`ObjectResourceToText`). Contrôle : texte → binaire → texte identique pour les 35 fiches.
2. **Projet Delphi unique** `src/GeoplanGeospace.dpr` (`3909950`) : union des 128 unités des trois projets, `.dof` repris de `plan`.
3. **Préparations** rendues nécessaires par l'outil de Lazarus 4.8 (`f2d7f51`, `caa91c0`, `bcebaad`) :
   - `basetype.pas` : type nommé `TOperTyp=-6..9`, car le CodeTools lève une exception sur `case Opertyp:-6..9 of` ;
   - `TRichEdit` → `TMemo` : toutes les instances étaient en `PlainText = True` ;
   - actions MDI standard → `TAction` ; `WindowMenu` retiré ;
   - propriétés Delphi inconnues de la LCL retirées des `.dfm`, l'outil bouclant jusqu'au plantage sur certaines. Ce sont `OnSelectionChange` (×6), `OnCanResize` (×2), `IsControl`, `*ScrollBar.Size/ButtonSize`, inventoriées par `outils/verifier_proprietes_fiches.pas`.
4. **Outil de conversion Delphi de Lazarus** (`75e1d65`, sortie brute ; journaux dans `doc/conversion-lazarus/`) :
   - `.lpr` et `.lpi` produits ;
   - 32 `.dfm` → `.lfm` ;
   - modifications des unités : `{$MODE Delphi}`, `Windows` → `LCLIntf, LCLType, LMessages`, `jpeg` retiré, `PrintersDlgs` ajouté, `teCanvas` mis en commentaire.
   - L'IDE a été piloté sous Xvfb + metacity avec `xdotool`.
5. **Options du projet** (`c3cbfd1`) :
   - ShortString (`{$H-}`), contrôles `{$R+}{$Q+}`, Qt6 ;
   - sortie dans `bin/` et `lib/` ;
   - définitions `-dDelphi7…` retirées.

**À reprendre en phase 6** :
- **gestionnaires à rebrancher** : `memoSelectionChange`/`MemoSelectionChange`/`Memo1SelectionChange` (GPEdit, geedit, gpeditcom, GEEditCom) et `FormCanResize` (gpeditcom, GEEditCom). La TMemo n'a pas d'`OnSelectionChange` : il faudra passer par `OnClick`/`OnKeyUp` ou un `TTimer` ;
- **actions MDI** (Cascade, Mosaïques, Fermer) à refaire avec les onglets ;
- à **vérifier à l'exécution** : lecture par la LCL des données Delphi `Bitmap` des `TImageList` (GfenPrin, Gfenetre) et `Items.Data` des `TTreeView` (GPEdit, geedit) ;
- unité `Messages` encore citée dans les `uses` : elle n'existe pas hors Windows, à remplacer par `LMessages` ;
- **fiches orphelines**, laissées en `.dfm` :
  - `appli/about.dfm` : unité `About` absente des projets d'origine ;
  - `espace/geExeclig.dfm` : classe `TExecuterLigne` absente du code ;
  - `plan/fenEditCom.dfm` : ancienne copie de `TFenEditTexMath`.

### Phase 5 : inventaire précis des points bloquants (1 jour, en parallèle de la phase 4)
**✅ Faite le 07/11/2026.** Résultat détaillé : **[doc/inventaire-points-bloquants.md](doc/inventaire-points-bloquants.md)**.

- La LCL se compile pour Qt6 ; le projet s'arrête à `basetype.pas`.
- La suite de l'inventaire est statique (`outils/inventaire_api_windows.py`) : 100 identifiants de l'API Windows non fournis par la LCL, environ 650 occurrences. Les principaux thèmes sont les messages (153), la mémoire globale (139), les menus Win32 (120), le registre (59) et le presse-papiers/metafile (37). S'y ajoutent 47 appels `windows.xxx`.
- **Aucune** conversion pointeur ↔ entier, aucun `absolute` ni `asm`.
- 75 littéraux d'un caractère non ASCII et 219 codes `#128`…`#255` sont à revoir.

Liste prévue initialement (à jour dans l'inventaire) :

| Point bloquant | Traitement proposé |
|---|---|
| 3 modules DLL et `stdcall`/`GlobalAlloc` entre eux | **un seul exécutable** ; `GPEimpor`/`GPGEimpor` deviennent des unités qui appellent directement les procédures ; chaînes Pascal au lieu de handles `GlobalAlloc` |
| MDI + `SetParent` entre modules | onglets (`TPageControl`) ou fenêtres indépendantes (décision 4.4) |
| HDC/GDI dans le moteur graphique | voir 3.2 |
| `TMetafile` (copier le dessin) | export SVG et PNG vers le presse-papiers |
| `TRichEdit` | `TMemo`, ou paquet RichMemo si la mise en forme est utile |
| `WinHelp` + `.hlp` | aide HTML (conversion des `.hlp` ou documentation en ligne) |
| Registre, `CreateMutex`, `PostMessage` vers une autre instance | `TIniFile`/`TXMLConfig` dans `GetAppConfigDir` ; instance unique via `UniqueInstance` ou un IPC simple |
| Messages `message WM_…` (souris, clavier, timer) | événements LCL `OnMouseDown`… ; messages privés `LM_USER+n` ou `Application.QueueAsyncCall` |
| Boucles `PeekMessage` (animations) | `Application.ProcessMessages` ou `TTimer` |
| Conversions pointeur ↔ `LongInt` (64 bits) | `PtrInt`/`PtrUInt` ; repérage par avertissements FPC `-vh` |
| `absolute` (10), `{$J+}`, enregistrements d'octets comptés | à vérifier ; directives `{$J+}` et `packed` si des binaires sont lus ou écrits |
| `GetNearestColor`, `SetMapMode`, `SetWindowOrgEx`, `Arc` à 8 paramètres | couche de compatibilité (3.2, étape A) |

### Phase 6 : première compilation (1 à 2 semaines)
**✅ But atteint le 07/11/2026** : `lazbuild --ws=qt6 src/GeoplanGeospace.lpi` produit `bin/GeoplanGeospace`, qui démarre, ouvre et dessine `LOSANGE.G2W` (plan) et `CUBE2.G3W` (espace). Souches et points restants : **[doc/souches.md](doc/souches.md)**.

Lancement :
```bash
bin/GeoplanGeospace exemples/Plan/Exemple1Plan/LOSANGE.G2W
```

- But : **un exécutable Linux qui se lance, ouvre un `.g2w` et l'affiche**, même imparfaitement.
- Unité `WinCompat.pas` qui fournit temporairement les fonctions manquantes (souches) afin d'avancer vite, avec un journal de chaque souche dans `TODO-portage.md`.
- Ordre : `src/commun` → moteur de calcul plan (sans interface) → dessin plan → interface plan → espace → coquille.
- **Test intermédiaire utile** : compiler le moteur de calcul seul en programme console (chargement d'une figure, calcul, export texte), avant toute interface graphique.
- Traiter ensuite les marqueurs internes et les longueurs de noms (UTF-8) : remplacer `•†‡¶#255` par des caractères de contrôle ASCII (`#1`…`#8`) et transformer les tests caractère par caractère accentué en tests de chaîne. Lecture des anciens fichiers en CP1252 : détection et conversion au chargement.

### Phase 7 : moteur graphique (2 à 4 semaines, voir 3.2)
**✅ Faite le 07/11/2026** (décisions en 4, fin).

**Compilation** (prérequis : Lazarus 4.x avec le paquet BGRABitmapPack installé) :
```bash
lazbuild --ws=qt6 src/Geoplace.lpi
```

- **`src/commun/SurfaceDessin.pas`** : classe abstraite `TSurfaceDessin`, aux opérations du GDI.
  - Fonctions de mêmes noms que le GDI sur une surface (`LineTo(DC,…)`…), en surcharge.
  - Création des crayons, pinceaux et polices : la description d'origine (`TLogPen`, `TLogBrush`, `TLogFont`) est retenue.
  - `TSurfaceHDC` transmet à un contexte LCL : imprimante, copie, fenêtres de dialogue via `SurfaceDe(Canvas.Handle)`.
- **`src/commun/SurfaceBGRA.pas`** : `TSurfaceBGRA` reproduit le GDI sur une image BGRABitmap.
  - Crayons : plein, tirets, points ; pointillés fins sans lissage, fond OPAQUE dans les intervalles.
  - Hachures : motifs 8×8 du GDI, posés au pixel près.
  - Polices `TLogFont`, origines et étendues, `SaveDC`/`RestoreDC`, découpage.
- La figure est dessinée dans une surface puis recopiée dans `bitmapAdessiner` (TBitmap utilisé par le reste du programme). Les traces ont leur propre surface.
- **Textes mis en forme** (`Destext.emessG`, `emessGStyle`) : un caractère UTF-8 est écrit d'un seul tenant, et la colonne compte les caractères et non les octets. Les accents s'affichent correctement.
- Étape intermédiaire 7a (`TSurfaceHDC` seule) : rendu identique au pixel près à celui de la phase 6.
- **Galerie de non-régression** : aucune nouvelle fenêtre d'erreur ; écart moyen 1,7 % (1,9 % avant). Hachures et pointillés identiques à l'original au pixel près. Les plus gros écarts (surfaces 3D très denses en traits fins, jusqu'à 18 %) viennent du lissage : sans lui (`GEOPLACE_ANTICRENELAGE=0`), on retrouve les valeurs d'avant.

Restent pour plus tard : la surface SVG (copie vectorielle, phase 8 avec le presse-papiers), l'affichage direct de la surface dans la fenêtre (sans recopie dans un TBitmap) et le rendu de figures sans fenêtre pour les tests.


### Phase 8 : interface et finitions (2 à 3 semaines)
**✅ Faite le 07/11/2026** (décisions en 4, fin). Aide toujours différée.

- **Onglets à la place du MDI** (`appli/GfenPrin.pas`, `appli/Gfenetre.pas`).
  - Chaque fenêtre de figure est placée, dès sa création, dans un cadre de la zone des figures. Elle ne change ensuite jamais de parent : la LCL recréerait son handle, que le moteur a déjà retenu.
  - Onglets visibles dès que deux figures sont ouvertes ; menu *Fenêtre* : *Onglets*, *Mosaïque horizontale*, *Mosaïque verticale* (chaque figure y a un en-tête, en couleur pour la figure active ; un clic dans une figure l'active).
  - *Fermer la figure active* (action standard MDI de Delphi, restée vide à la conversion) : rebranchée, raccourci Ctrl+F4.
  - Fermeture de Geoplace : chaque figure est consultée (enregistrement proposé), comme le faisait le MDI.
- **Menus de la figure fusionnés** dans la barre principale (Fichier, Créer, Piloter, Afficher, Divers, Editer, [Vues], Fenêtre, Aide, Options), comme sous Windows. `TMainMenu.Merge` de la LCL crée sous Qt une barre séparée pour une fiche intégrée : les menus de la figure active sont donc déplacés dans la barre principale, puis rendus à la figure.
- **Fenêtres annexes** (dialogues, styles, rappels, éditeur, préférences) : rattachées à la zone des figures (`zoneFiguresGeoplace`), l'équivalent de la zone client du MDI. Rattachées à la fenêtre principale, elles ne recevaient plus les clics de leurs boutons.
- **Préférences dans un fichier** au lieu du registre : `Geoplace.ini`, section `[Geoplace]`, dans le dossier de configuration de l'utilisateur (`~/.config/Geoplace/` sous Linux). Nouvelle option *Options → Lisser les traits* (anticrénelage, enregistrée). L'association des fichiers `.g2w`/`.g3w` est laissée à l'installeur (phase 10).
- **Instance unique** (`appli/InstanceUnique.pas`, AdvancedIPC de FPC) : un fichier ouvert alors que Geoplace tourne déjà est envoyé à l'instance ouverte, qui l'affiche dans un nouvel onglet. Sans fichier, une seconde instance n'est lancée que si la préférence `MultiLancement` ne vaut pas `Non` (comportement d'origine). `GEOPLACE_INSTANCE_UNIQUE=0` désactive le mécanisme (tests).
- **Impression** : `Printer4Lazarus` (livré avec Lazarus). *Configurer l'imprimante* ouvre la mise en page ; le choix de l'imprimante se fait au moment d'imprimer (fenêtre d'impression du système), car hors de Windows la mise en page ne le propose pas.
- **Copie vectorisée et image vectorielle : SVG** au lieu du métafichier EMF (`commun/SurfaceSVG.pas`). La surface SVG dérive de la surface BGRABitmap et en reprend la géométrie ; le presse-papiers reçoit le SVG (`image/svg+xml`) et une image PNG du même dessin. *Enregistrer une image* propose `.jpg` ou `.svg`.
- **Curseurs** de Geoplan et Geospace (mains, crayon d'écriture…) : extraits des ressources Windows par `outils/extrait_curseurs.py` dans `src/commun/curseurs.inc` (plus `PINCEOUVERTE`, dérivé de la main pincée par le portage), chargés par `WinCompat.LoadCursor`/`SetCursor`.
- **Galerie de non-régression** (`tests/captures.sh portage -o tests/sortie/phase8`) : aucune nouvelle fenêtre d'erreur (seul `Pick.g2w` échoue, comme l'original). Écart moyen 2,2 % (1,7 % en phase 7) : la zone des figures est plus haute qu'avec le MDI, et le moteur y centre et y met à l'échelle la figure (surtout en 3D), d'où des traits décalés de quelques pixels. `galerie.py` recherche désormais le meilleur décalage vertical pour chaque exemple. Les plus forts écarts restent ceux des surfaces 3D denses, dus au lissage.

### Phase 9 : tests de non-régression (à préparer dès la phase 1, exécution continue)
**✅ Captures d'écran en place le 07/11/2026** (voir `tests/LISEZMOI.md`).
- `tests/captures.sh` et `tests/galerie.py` ; 209 captures de référence wine versionnées dans `tests/reference/`.
- Premier passage : 50 exemples en erreur (opérateurs `µ`/`§` en UTF-8), corrigés. Il ne reste qu'`exemples/…/Pick.g2w`, en erreur aussi dans la version d'origine.
- Écarts d'image : moyenne 1,9 % ; 174 exemples sous 2 %, 20 entre 2 et 5 %, 15 au-delà. Ces écarts viennent surtout des polices, des pointillés et des textes de commentaire.
**✅ Aller-retour lecture → écriture en place le 08/11/2026** (`tests/allerretour.sh`, variable `GEOPLACE_RESAUVER`).
- Défauts du portage trouvés et corrigés :
  - la lecture CP1252 n'était pas écrite : tout fichier de l'ancienne version s'arrêtait sur un message d'erreur. `chargeTexte` lit désormais les deux codages et retire les octets NUL ;
  - `mot` (`string[80]`) comptait des octets : les textes accentués perdaient leurs dernières lettres. Il passe à 160 octets ;
  - la LCL Qt masque les exceptions de calcul, sur lesquelles le moteur compte pour déclarer un objet hors service. Une division par zéro laissait l'objet valide (« Range check error » dans Riemann, paramètres de lieux faux dans sable_L). Elles sont rétablies le temps des calculs (`GPbasCal.DebutCalcul`/`FinCalcul`).
- Défauts de l'original corrigés :
  - hachures « diagonales » et « diagonales inverses » échangées à chaque enregistrement ;
  - `cnp`/`anp` réécrits `x0np` (majuscule prise pour une variable).
- Les différences restantes sont des réécritures que fait aussi l'original (voir `tests/LISEZMOI.md`).
**✅ Relevé des valeurs calculées en place le 08/11/2026** (`tests/releve.sh`, variable `GEOPLACE_RELEVE`).
- Référence : programme Windows `tests/releve/releveref.pas` (compilateur croisé FPC i386-win32) qui charge chaque figure dans la DLL d'origine sous wine et lit ses réels en mémoire ; 209 relevés versionnés dans `tests/releve-reference/`.
- 201 exemples identiques à 10⁻⁶ près ; écarts restants : précision 80/64 bits (`REFRACT`), réels de travail, restes de mémoire dans des réels non calculés (`LATITUDE`) ; aucun n'a d'effet visible (voir `tests/LISEZMOI.md`).
- Défauts du portage trouvés et corrigés :
  - champs des objets prédéfinis non initialisés : « Range check error » aléatoire à l'ouverture de certaines figures de l'espace ;
  - un chemin relatif en ligne de commande ouvrait une figure vide (changement de dossier courant avant l'ouverture).

Plan initial :
1. **Référence wine** : script `Xvfb :99` + wine + `xdotool` (ouverture, maximisation, capture `import -window`) pour chacun des 210 exemples **reconvertis en CP1252**. Les images vont dans `tests/reference/`.
2. **Nouvelle version** : mode caché `--export-png fichier.g2w sortie.png` (et `--dump` des coordonnées calculées), sans interface graphique si le moteur de rendu le permet.
3. **Comparaison** : `compare -metric AE -fuzz 10%` d'ImageMagick, plus une **galerie HTML côte à côte** (référence, port, différence) pour l'examen visuel.
4. **Tests sans image** : chargement → sauvegarde aller-retour (texte identique), et dump numérique des objets (même valeur à 10⁻⁹ près). Pour avoir une référence numérique côté Windows, il faudrait un petit programme win32 qui appelle `geoplan.dll` (`GPExecuterTexte`, `GPTexteFigure`…) ; cela demande un compilateur croisé FPC i386-win32 (option).
5. Tests manuels guidés : construction à la souris, animation, déplacement de points libres, rotation 3D, impression, copier-coller.

### Phase 10 : diffusion
Construction Linux (AppImage ou `.deb`), Windows (Lazarus natif) et éventuellement macOS ; aide ; publication des sources (CeCILL).
- Licence et instructions de compilation : `README.md` et `COMPILATION.md` (08/11/2026).
- **Linux : AppImage** (08/11/2026) : `diffusion/linux/construire-appimage.sh` (linuxdeploy), 36 Mo, et script facultatif `integrer-geoplace.sh` (menu, icône, association `.g2w`/`.g3w`). Voir `diffusion/LISEZMOI.md`.
- AppImage complétée (08/11/2026) : dialogues natifs GTK (greffon de thème Qt `gtk3`), exemples UTF-8 inclus et menu **Fichier → Exemples…** (nouveau, `GfenPrin`), 42 Mo.
- **Windows** (09/11/2026) : compilation croisée depuis Linux, 32 bits, interface native win32, `diffusion/windows/construire-windows.sh` → zip de 3 Mo (exe de 7 Mo, exemples). Deux corrections : fenêtres mères créées avant `Application.Initialize` (refusé par l'interface Windows) et noms de fichiers accentués en paramètre (`ParamStrUTF8`). Vérifié sous wine (relevé complet) ; essayé ensuite sous Windows 10 (12/2026). Installateur Inno Setup plus tard.
- **Aide** (09/11/2026) : les 9 fichiers `.hlp` d'origine (Geoplan, Geospace, Geoplan-Geospace ; français, anglais, allemand) convertis en pages HTML dans `aide/` : décompilation par helpdeco, puis `outils/aide/hlp2html.py` (une page par sujet, sommaire, index alphabétique avec filtre, définitions en bulles, images WMF en SVG). `WinHelp` ouvre la page du numéro de contexte (`contextes.txt`) dans le navigateur par défaut ; aide anglaise pour l'italien. Incluse dans l'AppImage et le zip Windows. Le texte reste celui de 2008 (menus Windows d'origine).
- **Nom : Géoplace** (10/11/2026), pour ne pas confondre le portage avec le programme d'origine : titres, menus, messages, boîte À propos (version 2026.11.10), entrée du menu des applications ; exécutable `bin/Geoplace` (`Geoplace.exe`), paquets `Geoplace-x86_64.AppImage` et `Geoplace-windows.zip`. Inchangés : « Aide pour Geoplan-Geospace » (aide d'origine). Les noms internes suivent : projet `src/Geoplace.lpi`, préférences `~/.config/Geoplace/Geoplace.ini`, identifiant d'instance unique, et côté Linux entrée de menu, icône, types de fichiers et dossier `share` (`geoplace`).

**Ordre de grandeur total : 2 à 3 mois à temps partiel.** La phase 6 est la plus incertaine.

## 3. Stratégies recommandées

### 3.1 Un seul exécutable (fortement recommandé)
La LCL ne fonctionne pas correctement dupliquée dans plusieurs bibliothèques partagées (`.so`) avec des fiches. Fusionner exe et DLL **supprime** `GlobalAlloc`, les `stdcall`, les `SetParent` entre modules et la double instance de `TApplication`, **sans réécrire le moteur** : les procédures exportées restent des procédures Pascal, simplement appelées directement. L'API pour Visual Basic et Word (`gp32`/`ge32`) est abandonnée (décision 4.8).

### 3.2 Moteur graphique, en deux temps
**Étape A : compatibilité (obtenir vite un dessin).** La LCL fournit dans `LCLIntf` la plupart des fonctions GDI utilisées (`SelectObject`, `CreatePen`, `MoveToEx`, `LineTo`, `Polygon`, `TextOut`, `CreateFontIndirect`, `SetBkMode`, `BitBlt`, `SaveDC`/`RestoreDC`, `GetDeviceCaps`, `SetWindowOrgEx`), émulées sous GTK2 et Qt. Une petite couche ajoute le reste : `Arc` à 8 paramètres → `TCanvas.Arc` ou `RadialPie`, `SetMapMode`, régions, metafile. Le code de `gppredes`/`GEDesFig` reste presque intact.

**Étape B : abstraction (cible recommandée).** Remplacer `DCdeLaFigure: HDC` par un objet `TSurfaceDessin` (classe abstraite : crayon, pinceau, ligne, ellipse, arc, polygone, texte, police), avec plusieurs implémentations :
- **BGRABitmap pour l'écran** (recommandé) :
  - rendu **identique sur Linux, Windows et macOS** (moteur de tracé indépendant du système) ;
  - anticrénelage activable ou non : désactivé, l'aspect GDI d'origine est conservé ;
  - transparence (faces en 3D) ;
  - **rendu hors écran sans serveur X**, ce qui permet des tests de non-régression automatiques et l'export PNG.
- **TCanvas** pour l'imprimante (`Printer4Lazarus`).
- **SVG** pour « copier le dessin » et l'export vectoriel (remplace le metafile).

Comparaison des options :

| Option | Avantages | Inconvénients |
|---|---|---|
| TCanvas LCL seul | aucune dépendance | rendu différent selon GTK, Qt et Windows ; pas d'anticrénelage sous GTK2 ; tests sur images moins fiables |
| **BGRABitmap derrière une abstraction** | rendu reproductible, anticrénelage, export, tests sans affichage | dépendance externe (paquet Lazarus libre, LGPL modifiée, compatible CeCILL) |
| Cairo direct ou OpenGL | qualité, rapidité | trop éloignés du code d'origine |

Dans tous les cas, **remapper la police Symbol** vers l'Unicode (α, β, π, ∞…) avec une table dans `Destext.pas`.

### 3.3 Codage des caractères
Recommandation : **tout en UTF-8** (sources, chaînes internes, fichiers enregistrés), puisque la LCL et les exemples sont déjà en UTF-8. On garde `{$H-}` au début et on passe progressivement aux `AnsiString` (UTF-8) là où des noms ou des expressions peuvent contenir des accents. On lit les anciens fichiers en CP1252 avec détection automatique.

## 4. Décisions

### Prises (07/11/2026)
- **Base du portage : sources 2008** (avec complexes). Le sens de « codage non valide » est inconnu : à garder en tête lors des tests de la partie complexes.
- **Binaires d'origine dans git** (exe, dll, hlp, dcu), sans LFS.
- **Dépôt local** pour l'instant ; copie sur GitHub plus tard.
- **MDI remplacé par des onglets.**
- **Fins de ligne : LF pour les sources** (`.pas`, `.lpr`, `.lfm`, `.lpi`, `.inc`, `.md`), dans un commit séparé juste après le passage en UTF-8. **Exemples `.g2w`/`.g3w` laissés en CRLF.**
- **Moteur graphique : abstraction `TSurfaceDessin` + BGRABitmap pour l'écran** (anticrénelage désactivable, rendu hors écran pour les tests), TCanvas pour l'imprimante, SVG pour la copie. Démarrage possible par la compatibilité `LCLIntf`.
- **Lazarus 4.x + widgetset Qt6** dès le départ (installation hors dépôts, par exemple avec fpcupdeluxe dans un dossier séparé ; FPC 3.2.2). Livrer `libQt6Pas` avec le programme. Code sans unité propre à un widgetset.
- **Fichiers de figures : enregistrement en UTF-8 seul, sans BOM ni ligne d'en-tête supplémentaire ; lecture des deux codages (CP1252 ou UTF-8) par détection automatique.**
  - Corpus de référence pour wine : `Exemples encodage originel/` (209 fichiers en CP1252).
  - Vérifié : chaque fichier, converti de CP1252 en UTF-8, est identique à son homologue de `Exemples UTF8/` aux octets NUL près. 146 originaux contiennent des octets `#0` (l'ancien programme écrit des chaînes à zéro terminal), qui ont été retirés des versions UTF-8. La lecture doit les ignorer.
  - `test.g2w` n'existe qu'en UTF-8.
- **API des DLL `gp32`/`ge32` abandonnée** (et avec elle `geoplan.dll`/`Geospace.dll`) : un seul exécutable. Les fonctions exportées restent des procédures Pascal appelées directement. Un pilotage externe éventuel passera par la ligne de commande.
- **Aide différée** (faite le 09/11/2026, voir la phase 10).
  - Pendant le portage, `WinHelp` est remplacé par une souche qui affiche « aide non disponible » en **conservant les numéros de contexte** (28 appels `HELP_CONTEXT`, 8 `HELP_INDEX`).
  - Conversion `.hlp` → HTML plus tard, en tâche séparée : décompilation avec `helpdeco` (à compiler, sources `.rtf`/`.hpj` introuvables), puis ouverture des pages avec `OpenURL`.

- **« À l'identique » = calculs et comportement identiques.** Les tests automatiques bloquants portent sur :
  - l'aller-retour lecture puis écriture, avec un fichier identique aux octets NUL et au codage près ;
  - le relevé des valeurs calculées de chaque objet, à 10⁻⁶ près.
  
  Les images (wine contre port) servent seulement au contrôle visuel, dans une galerie HTML côte à côte, sans seuil bloquant. Une comparaison d'images avec seuil pourra être ajoutée plus tard si besoin.

**Toutes les décisions de la phase 0 sont prises** (reste l'installation des outils).

### Prises pendant la phase 7 (07/11/2026)
- **BGRABitmap installé à part** : paquet `BGRABitmapPack`, installé dans Lazarus par le gestionnaire de paquets en ligne (menu *Paquet → Gestionnaire de paquets en ligne*). Il n'est pas copié dans le dépôt. C'est la seule étape préalable à la compilation.
- **Méthode : surface à appels GDI.** Le code de dessin d'origine garde ses appels `CreatePen`, `SelectObject`, `LineTo`, `TextOut`… ; seuls ses paramètres `DC:HDC` deviennent `DC:TSurfaceDessin`.
- **Anticrénelage activé, désactivable** (préférence en phase 8 ; variable d'environnement `GEOPLACE_ANTICRENELAGE=0` en attendant).
- **Caractères en police Symbol** (préfixe `~` : lettres grecques, ∞, ∅…) : convertis en Unicode et écrits dans la police courante, car la police Symbol de Windows et son codage n'existent pas sous Linux ni macOS.

### Prises pendant la phase 8 (07/11/2026)
- **Onglets et mosaïque** : les onglets par défaut, et une mosaïque horizontale ou verticale pour voir plusieurs figures à la fois (la cascade, sans objet sans fenêtres flottantes, est remplacée par le retour aux onglets).
- **Instance unique par AdvancedIPC** (unité livrée avec FPC) plutôt que par le paquet UniqueInstance : rien de plus à installer pour compiler.
- Prises sans demander, faute d'équivalent : préférences dans un fichier `.ini` ; SVG pour la copie vectorielle ; choix de l'imprimante au moment d'imprimer.

### Prises pendant la phase 10 (08/11/2026)
- **Licence : CeCILL 2.1 conservée** (pas de passage à la GPL, qui demanderait l'accord des titulaires). Précisée dans `README.md`.
- **Linux : AppImage d'abord**, construite avec linuxdeploy (téléchargé par le script), plus un script facultatif d'intégration au bureau ; un `.deb` plus tard si besoin.
- **BGRABitmap non copié dans le dépôt** : les collègues utiliseront la version compilée ; celui qui compile (macOS par exemple) installe le paquet dans Lazarus, comme indiqué dans `COMPILATION.md`.
- **Windows : 64 bits** (27/12/2026), compilé sous Linux : calculs de la version Linux. D'abord 32 bits (09/11/2026), pour la précision (80 bits) de l'original, abandonné parce que l'arc `c5` de `REFRACT` y était « hors service ». D'abord un zip, l'installateur ensuite.
- **Changements d'interface avant diffusion** (09/11/2026) :
  - la fenêtre principale reprend la taille et la position de la fermeture précédente (80 % de l'écran au premier lancement) au lieu de s'ouvrir toujours agrandie ; les tests l'agrandissent toujours ;
  - une seule commande *Fichier → Ouvrir une figure…* (et un seul bouton, dossier simple) : Geoplan ou Geospace selon l'extension ; les préférences qui interdisent l'un des deux types restent respectées ;
  - à la fermeture d'une figure ou du programme, les fenêtres annexes (Styles, Rappels, tableau de valeurs, dialogue de construction…) sont fermées d'office ; le message d'origine ne reste que pour l'éditeur du texte de la figure, l'éditeur des commentaires et les fonctions définies par valeurs ;
  - une figure ouverte par *Fichier → Exemples* : « Enregistrer » demande un nom.
  - une croix « × » à droite du nom de chaque onglet ferme la figure (avec la proposition d'enregistrer) ; elle fait partie du titre, les croix natives de la LCL n'existant pas sous Windows.
  - Linux : les questions Oui/Non sans icône (« Voulez-vous redéfinir A ? », etc.) ne pouvaient pas être fermées : la LCL 4.8 pour Qt inverse titre et texte et remplace Oui/Non par un bouton vide et OK pour les boîtes sans icône. hors Windows, `WinCompat.MessageBox` passe donc par `MessageDlg` de la LCL (icône question pour Oui/Non, information sinon) ;
  - boutons et titres des boîtes de la LCL (Oui, Non, Annuler, Erreur, Confirmation…) dans la langue du programme : `WinCompat.TraduitDialogues`, appelée au démarrage et à chaque changement de langue, remplace les textes anglais de `lclstrconsts`. Les boîtes natives de Qt restent en anglais (ses traductions ne sont pas accessibles depuis la LCL), d'où le passage par `MessageDlg` ;
  - la molette de la souris agrandit (vers l'avant) ou réduit (vers soi) la figure, exactement comme les menus *Agrandir* et *Réduire* (5 % par cran) ; rien ne se passe si ces menus sont masqués ou désactivés ;
  - au survol d'un point que l'on peut déplacer, le curseur devient une pince ouverte : la main pincée du programme d'origine, index levé (curseur `PINCEOUVERTE` ajouté par le portage, dérivé de `MAINPINCEE` dans `outils/extrait_curseurs.py`). Seul l'index diffère et le point chaud est le même, si bien qu'au clic la pince se referme sur le point sans que la main bouge. Le test est celui du clic (`elementDeplacableSurvole` dans GPsouris/GEsouris : 5 px dans le plan, 20 px dans l'espace). Pas de main si un clic sert à autre chose : Ctrl enfoncé, fenêtre Styles ou dialogue de construction ouvert pour la figure. De même, double flèche verticale sur la cloison (double ligne entre les valeurs et la figure) et sur les bords haut et bas du cadre d'impression ou de copie, horizontale sur ses bords gauche et droit (`elementDeplacableSurvole`). Les affichages ne sont pas signalés. Correction liée sous Windows : le retour à la flèche mettait `Screen.Cursor` à `crArrow` au lieu de `crDefault`, ce qui imposait la flèche à tous les contrôles.

## 5. Risques principaux
- **Codage et ShortString** : erreurs silencieuses dans l'analyseur de phrases (longueurs, indices, `majuscule` sur les accents, marqueurs internes). C'est le risque n°1. Il est atténué par les tests aller-retour sur les 210 exemples.
- **64 bits** : conversions pointeur ↔ entier et tailles d'enregistrements, d'où des plantages possibles et peu visibles.
- **MDI et imbrication de fenêtres** : le comportement d'origine ne peut pas être reproduit tel quel.
- **Rendu** : polices (Symbol, MS Sans Serif), épaisseurs et pointillés des crayons, arcs ; les écarts visuels sont inévitables.
- **Animations et traces** : boucles `PeekMessage` et bitmaps de traces ; il faudra aussi vérifier la vitesse.
- **Outil de conversion de Lazarus 3.0** : partiel ; il reste beaucoup de corrections à la main.
- **Volume** : 117 000 lignes écrites par un seul auteur, avec peu de commentaires structurés et des identifiants en français. Le temps de compréhension est important pour `GEDesFig` et `Arbana`.
- **Copie de fichiers en cours** pendant l'analyse : l'inventaire peut évoluer.
