# Souches et points à reprendre après la première compilation (phase 6)

*État au 07/11/2026 (commit de fin de phase 6). L'exécutable démarre et affiche des figures du plan et de l'espace. Les éléments ci-dessous compilent, mais leur comportement n'est pas encore celui d'origine.*

![Figure du plan](captures/phase6-plan-losange.png) ![Figure de l'espace](captures/phase6-espace-cube.png)

## 1. Souches de `src/commun/WinCompat.pas`

Les éléments sont marqués `[SOUCHE]` dans le code.

| Élément | Comportement actuel | À faire |
|---|---|---|
| Registre (`RegCreateKeyEx`, `RegSetValueEx`, `RegQueryValueEx`…) | échoue toujours : aucune préférence n'est lue ni enregistrée | préférences dans un fichier (`TIniFile`/`TXMLConfig` sous `GetAppConfigDir`) ; associations `.g2w`/`.g3w` confiées à l'installeur |
| Instance unique (`CreateMutex`) | ne détecte jamais une autre instance | `UniqueInstance` ou un verrou, avec passage du fichier à ouvrir |
| Metafile (`TMetafile`, `TMetafileCanvas`, `CreateMetafile`) | « copie vectorisée » = image bitmap | surface SVG pour la copie et l'export (phase 8, avec le presse-papiers) |
| `OpenClipboard`/`SetClipboardData` | seul `CF_TEXT` est réellement copié | via le presse-papiers de la LCL |
| Boucle `GetMessage`/`DispatchMessage` (`PurgeClavierSouris`) | un `Application.ProcessMessages` | vérifier les animations et la purge clavier/souris |
| `WM_MDIACTIVATE` | jamais envoyé | disparaît avec les onglets |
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
  - la fenêtre de commentaire est trop grande et recouvre la figure.
  - **Reste à vérifier** : les calculs de largeur faits avec `length` (octets) dans `Arbana` et `Desexp` pour des expressions contenant des lettres accentuées.
- ✅ phase 7 : **pointillés** (arêtes cachées en 3D) en gris clair sous Qt ; ils sont maintenant noirs et nets (motif du GDI, sans lissage).
- **Menus de la figure** : sous wine, ils s'ajoutent à la barre principale (Créer, Piloter, Afficher, Divers, Editer…) ; dans le portage, un seul menu reste dans la fenêtre de figure. Le menu principal est à fusionner avec les onglets.
- **Lettres grecques** (police Symbol) : correctes dans le portage, alors que wine affiche des carrés (police Symbol absente).
- **Chemins** : les traitements de noms de fichiers cherchant `'\'` sont passés à `PathDelim` (`gpcharge`, `GEcharge`, `GPtexFig`, `getexfig`, `Gfenetre`, `GfenPrin`, `BaseProc`). Un chemin écrit avec `\` **dans un fichier de figure** (figures liées, images de fond) n'est pas encore converti.
- **`THandle`** est redéfini en `PtrUInt` dans WinCompat (handles graphiques 64 bits). WinCompat est placé **en fin de `uses`** dans chaque unité, pour que ses définitions l'emportent sur `Classes`/`SysUtils`.
- **ShortString** : `{$H-}{$P+}` dans chaque unité, comme le projet Delphi d'origine.
- **Fenêtre de figure** : elle s'ouvre trop petite (environ 300×300). Le MDI est encore là : Qt6 le gère de façon minimale. Il sera remplacé par des onglets (décision prise).
- **Événements à rebrancher** : `…SelectionChange` (anciens `TRichEdit`) et `FormCanResize` (GPEdit, geedit, gpeditcom, GEEditCom).
- **Avertissements du compilateur** à examiner (11), dont `lo/hi(dword)` et des résultats de fonction non affectés.
- **Débogage** : `$R+`/`$Q+` sont actifs. Une erreur de bornes ouvre une boîte « Range check error » ; sous `gdb`, `break fpc_rangeerror` donne la ligne fautive.
