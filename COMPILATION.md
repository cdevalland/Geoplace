# Compiler Géoplace

La plupart des utilisateurs n'ont pas besoin de compiler : ils prennent la version déjà construite. Ce qui suit sert à ceux qui veulent modifier le programme ou le construire pour un système sans version prête (macOS par exemple).

## Ce qu'il faut

| Outil | Version | Remarque |
|---|---|---|
| Lazarus | 4.x (essayé avec 4.8) | avec Free Pascal 3.2.2 |
| Paquet **BGRABitmapPack** | 11.6 ou plus récent | à installer dans Lazarus, voir ci-dessous |
| Paquet Printer4Lazarus | livré avec Lazarus | rien à faire |
| Qt6 et `libQt6Pas` | Qt 6.2 ou plus récent | Linux et macOS ; interface du programme |

BGRABitmap n'est pas copié dans ce dépôt : c'est la **seule étape à faire avant la première compilation**.

## Installer BGRABitmap dans Lazarus (une fois)

1. Ouvrir Lazarus.
2. Menu **Paquet → Gestionnaire de paquets en ligne…**
3. Chercher **BGRABitmap**, cocher le paquet, cliquer sur **Installer**.
4. Accepter la reconstruction de Lazarus, qui redémarre.

Sans l'IDE, on peut aussi télécharger BGRABitmap (https://github.com/bgrabitmap/bgrabitmap) et l'enregistrer auprès de Lazarus :

```bash
lazbuild --add-package-link chemin/vers/bgrabitmap/bgrabitmap/bgrabitmappack.lpk
```

## Linux

Les dépôts des distributions ont souvent une version de Lazarus trop ancienne (3.0 dans Ubuntu 24.04). Prendre les paquets `.deb` (ou `.rpm`) de Lazarus 4.x sur https://www.lazarus-ide.org, rubrique *Download* : `fpc-laz`, `fpc-src` et `lazarus-project`. Puis installer `libQt6Pas`, par la distribution (Ubuntu 24.04 ou plus récent, Debian 13) ou par le paquet de la même page de téléchargement :

```bash
sudo apt install libqt6pas6-dev
```

Puis, depuis la racine du dépôt :

```bash
lazbuild --ws=qt6 src/Geoplace.lpi
```

Le programme est produit dans `bin/Geoplace`. On peut aussi ouvrir `src/Geoplace.lpi` dans Lazarus et faire **Exécuter → Construire**.

## Windows, depuis Linux (compilation croisée)

La version Windows diffusée se construit sous Linux, sans rien télécharger :

```bash
diffusion/windows/construire-windows.sh
```

Le script construit une fois le compilateur Free Pascal pour Windows 64 bits à partir des sources de Free Pascal installées avec Lazarus (paquet `fpc-src`, `/usr/share/fpcsrc`), copie la configuration de Lazarus et le paquet BGRABitmap dans `diffusion/outils/` (la configuration de l'utilisateur n'est pas modifiée), compile le programme avec l'interface native de Windows (`--ws=win32`, sans Qt à livrer) et produit `diffusion/sortie/Geoplace-windows.zip`. Détails dans le script et dans [diffusion/LISEZMOI.md](diffusion/LISEZMOI.md).

**64 bits** : tous les Windows actuels l'acceptent (Windows 11 n'existe qu'en 64 bits), et les calculs sont ceux de la version Linux. Le programme a d'abord été diffusé en 32 bits, pour garder les réels de 80 bits de la version d'origine ; cette précision différente rendait un arc de `REFRACT.G2W` « hors service » (voir [tests/LISEZMOI.md](tests/LISEZMOI.md)). Un Windows 32 bits ne peut pas lancer cette version.

## Windows, sous Windows

Pas encore essayé. Installer Lazarus 4.x et BGRABitmap, puis `lazbuild --ws=win32 --cpu=x86_64 src/Geoplace.lpi` (`win32` est le nom de l'interface, aussi en 64 bits ; ou, dans Lazarus, choisir l'interface win32 dans les options du projet).

## macOS

Pas encore essayé. Installer Lazarus, BGRABitmap (comme ci-dessus), Qt6 et `libQt6Pas` (framework livré avec les sources de Lazarus, dossier `lcl/interfaces/qt6/cbindings`). Puis `lazbuild --ws=qt6 src/Geoplace.lpi`. On peut aussi essayer l'interface native : `--ws=cocoa`.

## Tests

Les tests de non-régression (aller-retour des fichiers, relevé des valeurs calculées, captures) sont décrits dans [tests/LISEZMOI.md](tests/LISEZMOI.md).
