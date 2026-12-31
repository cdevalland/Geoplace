# Diffusion

| Système | Fichier | Construction |
|---|---|---|
| Linux | `Geoplace-x86_64.AppImage` (+ `integrer-geoplace.sh`) | `diffusion/linux/construire-appimage.sh` |
| Windows | `Geoplace-windows.zip` | `diffusion/windows/construire-windows.sh` (sous Linux) |

Les fichiers produits sont dans `diffusion/sortie/`, les outils dans `diffusion/outils/` (tous deux ignorés par git).

## Linux : AppImage

Construction (depuis la racine du dépôt) :

```bash
diffusion/linux/construire-appimage.sh
```

Le script compile le programme (option `-n` pour prendre `bin/Geoplace` tel quel), télécharge à la première utilisation **linuxdeploy** et son greffon Qt (https://github.com/linuxdeploy, dans `diffusion/outils/`, ignoré par git), puis produit dans `diffusion/sortie/` les deux fichiers à diffuser :

| Fichier | Rôle |
|---|---|
| `Geoplace-x86_64.AppImage` | le programme, avec Qt6, libQt6Pas, GTK 3 (dialogues natifs), les exemples et les situations d'Interesp en UTF-8 (environ 42 Mo) ; se lance sans installation |
| `integrer-geoplace.sh` | facultatif : entrée dans le menu, icône, ouverture des `.g2w`/`.g3w` par double-clic |

### Pour l'utilisateur

1. Télécharger `Geoplace-x86_64.AppImage`, le rendre exécutable (clic droit → Propriétés → Permissions, ou `chmod +x`), double-cliquer.
2. Facultatif, pour l'avoir dans le menu et ouvrir les figures par double-clic, placer `integrer-geoplace.sh` à côté de l'AppImage et lancer :
   ```bash
   ./integrer-geoplace.sh
   ```
   Le script copie l'AppImage dans `~/.local/share/geoplace/` et ne touche qu'au compte de l'utilisateur (aucun droit d'administrateur). `./integrer-geoplace.sh --retirer` défait tout. Pour une mise à jour, relancer l'intégration avec la nouvelle AppImage.

Les figures d'exemple sont dans l'AppImage : menu **Fichier → Exemples…**. Elles sont en lecture seule ; une figure modifiée s'enregistre ailleurs par « Enregistrer sous ». Elles n'entrent pas dans les fichiers récents (leur chemin, dans un dossier temporaire, change à chaque lancement).

Si l'AppImage ne démarre pas sur un système ancien (Ubuntu 20.04, Debian 11), il manque `libfuse2` : l'installer (`sudo apt install libfuse2`), ou lancer `./Geoplace-x86_64.AppImage --appimage-extract-and-run`.

### Limites

- **Version de la libc** : l'AppImage fonctionne sur les systèmes au moins aussi récents que celui de la construction. Construite sous Linux Mint 22 / Ubuntu 24.04 (glibc 2.39) : Ubuntu 24.04, Linux Mint 22, Debian 13, Fedora 40 et plus récents. Pour des systèmes plus anciens, construire sur un système plus ancien.
- **X11** : le greffon Wayland de Qt n'est pas inclus ; sur un bureau Wayland, le programme passe par XWayland.
- **Dialogues d'ouverture et d'enregistrement** : ceux de GTK 3 (greffon de thème `gtk3` de Qt, inclus avec GTK). Ils sont choisis par Qt sur les bureaux GNOME, Cinnamon, MATE, Xfce… ; sur KDE, Qt affiche ses propres dialogues. Leurs boutons « Open » et « Cancel » restent en anglais, comme avec `bin/` : le programme ne charge pas les traductions de Qt.
- Icône : dessinée d'après le logo du CREEM (`logo/creem.gif`), de 16 à 256 points, par `diffusion/fabriquer-icones.py` (à relancer seulement si le logo change).

### Vérifié (08/11/2026)

- les bibliothèques Qt, libQt6Pas et le greffon `xcb` sont pris dans l'AppImage, pas dans le système (`LD_DEBUG=libs`) ;
- relevé des valeurs calculées identique à celui de `bin/` (REFRACT, CUBE1 ; LATITUDE ne diffère que par ses restes de mémoire, voir `tests/LISEZMOI.md`) ;
- intégration et retrait dans un compte isolé : entrée de menu valide, `.G2W` reconnu comme `application/x-geoplan`, programme par défaut enregistré puis retiré.

- dialogue GTK ouvert en 0,6 s dans les exemples, figure `REFRACT.G2W` ouverte ; ni le dossier mémorisé ni les fichiers récents ne pointent ensuite dans l'AppImage.

Non vérifié : lancement sur une autre distribution que Linux Mint 22.

### Dépannage : dialogues lents
Les dialogues propres à Qt (sans thème GTK) lisent `~/.config/QtProject.conf`, partagé par tous les programmes Qt du compte. Ce fichier peut grossir démesurément quand un programme Qt 5 et un programme Qt 6 l'écrivent tour à tour : un raccourci avec accent (`Téléchargements`) y est réécrit dans un mauvais codage et double de taille à chaque fois (constaté : 4 Mo). Les dialogues mettent alors plusieurs secondes à chaque clic. Remède : supprimer la ligne `shortcuts=` de ce fichier (Qt la recrée).

## Windows : zip, sans installation

Construction, sous Linux (depuis la racine du dépôt) :

```bash
diffusion/windows/construire-windows.sh
```

La première fois, le script construit le compilateur Free Pascal pour Windows 64 bits (2 à 3 minutes, à partir des sources de Free Pascal livrées avec Lazarus) et copie la configuration de Lazarus et le paquet BGRABitmap dans `diffusion/outils/` ; les fois suivantes, il ne fait que compiler (15 secondes). Voir aussi `COMPILATION.md`.

Résultat : `diffusion/sortie/Geoplace-windows.zip` (environ 8 Mo), qui contient un dossier `Geoplace` avec :

| Fichier | Rôle |
|---|---|
| `Geoplace.exe` | le programme (9 Mo), 64 bits, interface native de Windows : aucune DLL à livrer |
| `exemples/` | les figures d'exemple en UTF-8 (menu **Fichier → Exemples…**) |
| `Interesp/` | les situations d'Interesp en UTF-8, avec leurs introductions et vignettes (menu **Fichier → Jeu de recherches d'intersections…**) |
| `LISEZMOI.txt` | mode d'emploi pour l'utilisateur (`diffusion/windows/LISEZMOI.txt`) |
| `Licence_CeCILL_V2.1-fr.txt` | la licence |

### Pour l'utilisateur

Décompresser le zip où l'on veut (Documents, clé USB) et lancer `Geoplace.exe`. Le programme n'est pas signé : au premier lancement, Windows peut afficher « Windows a protégé votre ordinateur » ; cliquer sur « Informations complémentaires », puis « Exécuter quand même ». L'ouverture des figures par double-clic se règle à la main (« Ouvrir avec… », expliqué dans `LISEZMOI.txt`) ; un installateur (Inno Setup) pourra le faire plus tard.

### Corrections faites pour Windows (09/11/2026)

- **Fenêtres « mères » de Geoplan et de Geospace** (`GPfenMer`, `gefenmer`) : créées, comme dans l'original, à l'initialisation des unités, donc avant `Application.Initialize`. L'interface Windows de la LCL refuse (« Failed to create win32 control », arrêt immédiat avec le code 217). Sous Windows seulement, l'interface est initialisée juste avant. Elles ne sont pas déplacées après `Application.Initialize` : cela change l'ordre des allocations de mémoire, et le relevé Linux perdait 18 exemples identiques (restes de mémoire, voir `tests/LISEZMOI.md`).
- **Noms de figures accentués** (`Napoléon.g2w`) passés en paramètre : lus par `ParamStrUTF8` (et `GetEnvironmentVariableUTF8` pour le relevé), car `ParamStr` donne sous Windows le codage ANSI.

### Vérifié sous wine 9.0 (09/11/2026)

- lancement du `.exe` du zip, figures du plan et de l'espace, menu **Fichier → Exemples…** ;
- relevé des valeurs calculées (`tests/releve.sh portage -w`) sur les 209 exemples, alors en `cp1252` et en `utf8` : tous s'ouvrent (sauf `Pick.g2w`, trop long, comme sous Linux). Les écarts avec la version d'origine viennent tous de deux causes connues : la zone de dessin, plus haute de 6 pixels sous wine (cadre 1278×931 au lieu de 1278×925), d'où des bornes de repères différentes ; et les restes de mémoire recopiés dans certains objets (sans effet sur le dessin). Aucun écart de calcul.

Essayé sous Windows 10 par Christophe Devalland (12/2026) : le zip fonctionne, en 32 bits puis en 64 bits.
