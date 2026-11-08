# Souches et points à reprendre après la première compilation (phase 6)

*État au 07/11/2026 (commit de fin de phase 6). L'exécutable démarre et affiche des figures du plan et de l'espace. Les éléments ci-dessous compilent, mais leur comportement n'est pas encore celui d'origine.*

![Figure du plan](captures/phase6-plan-losange.png) ![Figure de l'espace](captures/phase6-espace-cube.png)

## 1. Souches de `src/commun/WinCompat.pas`

Les éléments sont marqués `[SOUCHE]` dans le code.

| Élément | Comportement actuel | À faire |
|---|---|---|
| Registre (`RegCreateKeyEx`, `RegSetValueEx`, `RegQueryValueEx`…) | ✅ phase 8 : les préférences de Geoplace sont dans `GeoplanGeospace.ini` (`GPEimpor`) ; le registre ne sert plus qu'à `gpposte` (page d'accueil d'Internet Explorer, sans objet) | associations `.g2w`/`.g3w` confiées à l'installeur (phase 10) |
| Instance unique (`CreateMutex`) | ✅ phase 8 : `appli/InstanceUnique.pas` (AdvancedIPC) ; `CreateMutex` n'est plus appelé | — |
| Metafile (`TMetafile`, `TMetafileCanvas`, `CreateMetafile`) | ✅ phase 8 : copie vectorisée et image `.svg` par `SurfaceSVG` ; reste `hmetadessin` (non appelée) | — |
| `OpenClipboard`/`SetClipboardData` | seul `CF_TEXT` est réellement copié | via le presse-papiers de la LCL |
| Boucle `GetMessage`/`DispatchMessage` (`PurgeClavierSouris`) | un `Application.ProcessMessages` | vérifier les animations et la purge clavier/souris |
| `WM_MDIACTIVATE` | jamais envoyé ; l'activation passe par `Gfenetre_surActivation` (phase 8) | gestionnaire à supprimer |
| `WinHelp` | message « aide non disponible » | aide HTML (décision : différée) |
| `GetDesktopWindow`, `WindowFromDC` | renvoient 0 | à supprimer avec la suppression des `SetParent` |

**Fonctionnent mais devront disparaître** (`[À REMPLACER]`) :
- la mémoire globale (`GlobalAlloc`…) ;
- les fonctions de fichiers ;
- les repères du contexte de dessin (`OffsetWindowOrgEx`…) ;
- les primitives Win32 `Arc`, `Chord`, `Polygon`, `PolyLine`, `SetPixel`. Depuis la phase 7, le dessin des figures passe par `TSurfaceDessin` ; elles ne servent plus qu'aux fenêtres de dialogue (aperçus des styles).

**À garder** : l'émulation des menus Win32 (`AppendMenu`, `TrackPopupMenu`…) et `TMessage`. Le menu contextuel des figures reste à tester (clic droit, commandes).

## 2. Codage : littéraux remplacés par leur code CP1252
`doc/litteraux-cp1252.tsv` (31 remplacements) :
- `²` ×9, `µ` ×4, `•` ×4, `×` ×4, `§` ×3, `ù` ×2, `Æ` ×2, `ò`, `ó`, `Ç`.
- Les codes **internes** à l'analyseur d'expressions (`ù`, `ò`, `ó`, `•`, `×`, `Æ`, `Ç`) gardent le comportement d'origine.
- **À vérifier en priorité** : `²`, `µ`, `§`. S'ils proviennent d'un texte saisi ou d'un fichier, désormais en UTF-8 (2 octets), la comparaison avec le code CP1252 sur un octet échoue. Exemple : `x²` tapé dans une expression.
- Les caractères affichés (`×` dans une formule) doivent être reconvertis en UTF-8 au moment du dessin.

Le marqueur `¶` (retour à la ligne dans les textes) est traité comme `#13#10` dans `BaseProc.isoleLigne`, `Arbana` et `Desexp`.

## 3. Points relevés pendant la mise au point

**Révélés par les tests de non-régression** (`tests/sortie/galerie.html`) :
- **Textes mis en forme** (commentaires, rappels : `Destext`, `EcritMath`) :
  - ✅ phase 7 : les lettres accentuées s'affichaient `??` (texte dessiné octet par octet) ; corrigé dans `Destext.emessG`/`emessGStyle` ;
  - ✅ phase 8 : la fenêtre de commentaire se place en haut de la figure, à la même taille que sous wine.
  - **Reste à vérifier** : les calculs de largeur faits avec `length` (octets) dans `Arbana` et `Desexp` pour des expressions contenant des lettres accentuées.
- ✅ phase 7 : **pointillés** (arêtes cachées en 3D) en gris clair sous Qt ; ils sont maintenant noirs et nets (motif du GDI, sans lissage).
- ✅ phase 8 : **menus de la figure** fusionnés dans la barre principale, comme sous wine.
- **Lettres grecques** (police Symbol) : correctes dans le portage, alors que wine affiche des carrés (police Symbol absente).
- **Chemins** : les traitements de noms de fichiers cherchant `'\'` sont passés à `PathDelim` (`gpcharge`, `GEcharge`, `GPtexFig`, `getexfig`, `Gfenetre`, `GfenPrin`, `BaseProc`). Un chemin écrit avec `\` **dans un fichier de figure** (figures liées, images de fond) n'est pas encore converti.
- **`THandle`** est redéfini en `PtrUInt` dans WinCompat (handles graphiques 64 bits). WinCompat est placé **en fin de `uses`** dans chaque unité, pour que ses définitions l'emportent sur `Classes`/`SysUtils`.
- **ShortString** : `{$H-}{$P+}` dans chaque unité, comme le projet Delphi d'origine.
- ✅ phase 8 : **fenêtre de figure** dans un onglet, à la taille de la zone des figures.
- **Événements à rebrancher** : `…SelectionChange` (anciens `TRichEdit`) et `FormCanResize` (GPEdit, geedit, gpeditcom, GEEditCom).
- **Avertissements du compilateur** à examiner (11), dont `lo/hi(dword)` et des résultats de fonction non affectés.
- **Débogage** : `$R+`/`$Q+` sont actifs. Une erreur de bornes ouvre une boîte « Range check error » ; sous `gdb`, `break fpc_rangeerror` donne la ligne fautive.

## 4. Points relevés pendant la phase 8
- **Curseurs** : sous Qt, `SetCursor` impose le curseur à toute l'application jusqu'au suivant ; la flèche (`IDC_ARROW`) rend la main aux curseurs des contrôles. Un curseur de figure peut donc rester affiché hors de la figure tant que le code d'origine ne remet pas la flèche. Les mains du plan (`MAIN`, `MAINPINCEE` de `geoplan.res`) sont remplacées par celles de l'espace, presque identiques.
- **Impression** : vérifiée jusqu'à la fenêtre de choix de l'imprimante (aucune impression réelle pendant les essais) ; la figure est imprimée comme image, comme dans l'original. À essayer sur papier.
- **Fenêtre de dialogue de Qt en anglais** (impression, mise en page) : charger la traduction de Qt selon la langue choisie.
- **Fenêtres annexes flottantes** (commentaire, rappels, dialogues, style, préférences…) : sous Windows, elles étaient filles de la zone des figures et gardaient leur barre de titre ; Qt retire la barre de toute fenêtre incrustée (on ne pouvait plus fermer le commentaire, ni donc quitter). Elles sont désormais de vraies fenêtres, ouvertes au même endroit et maintenues au-dessus de la fenêtre principale (`WinCompat.RendFenetreAnnexeFlottante`) ; on peut les sortir de la fenêtre principale.
- ✅ **Icônes de la barre d'outils** : la conversion `.dfm` → `.lfm` les avait mélangées (Delphi les range sur 4 colonnes) et privées de leur masque (fond noir). Liste d'images reconstruite à partir de l'image et du masque d'origine (`GfenPrin.dfm` du commit de la phase 2). Les icônes des boutons inactifs ne sont pas encore grisées.
- **Compilation** : FPC ne recompile pas une unité quand seul son `.lfm` a changé ; après une modification de fiche, utiliser `lazbuild -B` (ou modifier le `.pas`).

