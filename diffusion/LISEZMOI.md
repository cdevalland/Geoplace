# Diffusion

## Linux : AppImage

Construction (depuis la racine du dépôt) :

```bash
diffusion/linux/construire-appimage.sh
```

Le script compile le programme (option `-n` pour prendre `bin/GeoplanGeospace` tel quel), télécharge à la première utilisation **linuxdeploy** et son greffon Qt (https://github.com/linuxdeploy, dans `diffusion/outils/`, ignoré par git), puis produit dans `diffusion/sortie/` les deux fichiers à diffuser :

| Fichier | Rôle |
|---|---|
| `GeoplanGeospace-x86_64.AppImage` | le programme, avec Qt6 et libQt6Pas (environ 36 Mo) ; se lance sans installation |
| `integrer-geoplangeospace.sh` | facultatif : entrée dans le menu, icône, ouverture des `.g2w`/`.g3w` par double-clic |

### Pour l'utilisateur

1. Télécharger `GeoplanGeospace-x86_64.AppImage`, le rendre exécutable (clic droit → Propriétés → Permissions, ou `chmod +x`), double-cliquer.
2. Facultatif, pour l'avoir dans le menu et ouvrir les figures par double-clic, placer `integrer-geoplangeospace.sh` à côté de l'AppImage et lancer :
   ```bash
   ./integrer-geoplangeospace.sh
   ```
   Le script copie l'AppImage dans `~/.local/share/geoplangeospace/` et ne touche qu'au compte de l'utilisateur (aucun droit d'administrateur). `./integrer-geoplangeospace.sh --retirer` défait tout. Pour une mise à jour, relancer l'intégration avec la nouvelle AppImage.

Si l'AppImage ne démarre pas sur un système ancien (Ubuntu 20.04, Debian 11), il manque `libfuse2` : l'installer (`sudo apt install libfuse2`), ou lancer `./GeoplanGeospace-x86_64.AppImage --appimage-extract-and-run`.

### Limites

- **Version de la libc** : l'AppImage fonctionne sur les systèmes au moins aussi récents que celui de la construction. Construite sous Linux Mint 22 / Ubuntu 24.04 (glibc 2.39) : Ubuntu 24.04, Linux Mint 22, Debian 13, Fedora 40 et plus récents. Pour des systèmes plus anciens, construire sur un système plus ancien.
- **X11** : le greffon Wayland de Qt n'est pas inclus ; sur un bureau Wayland, le programme passe par XWayland.
- Icône : celle de la version d'origine (32×32, logo CREEM), agrandie à 128×128.

### Vérifié (08/11/2026)

- les bibliothèques Qt, libQt6Pas et le greffon `xcb` sont pris dans l'AppImage, pas dans le système (`LD_DEBUG=libs`) ;
- relevé des valeurs calculées identique à celui de `bin/` (REFRACT, CUBE1 ; LATITUDE ne diffère que par ses restes de mémoire, voir `tests/LISEZMOI.md`) ;
- intégration et retrait dans un compte isolé : entrée de menu valide, `.G2W` reconnu comme `application/x-geoplan`, programme par défaut enregistré puis retiré.

Non vérifié : lancement sur une autre distribution que Linux Mint 22.
