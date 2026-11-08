# Compiler Geoplan-Geospace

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
lazbuild --ws=qt6 src/GeoplanGeospace.lpi
```

Le programme est produit dans `bin/GeoplanGeospace`. On peut aussi ouvrir `src/GeoplanGeospace.lpi` dans Lazarus et faire **Exécuter → Construire**.

## Windows et macOS

Le projet est réglé pour l'interface Qt6. La construction sous Windows et sous macOS **n'a pas encore été essayée** ; ces instructions seront complétées quand elle le sera.

- **macOS** : installer Lazarus, BGRABitmap (comme ci-dessus), Qt6 et `libQt6Pas` (framework livré avec les sources de Lazarus, dossier `lcl/interfaces/qt6/cbindings`). Puis `lazbuild --ws=qt6 src/GeoplanGeospace.lpi`. On peut aussi essayer l'interface native : `--ws=cocoa`.
- **Windows** : installer Lazarus et BGRABitmap, puis `lazbuild --ws=win32 src/GeoplanGeospace.lpi` (interface native de Windows, sans Qt à livrer).

## Tests

Les tests de non-régression (aller-retour des fichiers, relevé des valeurs calculées, captures) sont décrits dans [tests/LISEZMOI.md](tests/LISEZMOI.md).
