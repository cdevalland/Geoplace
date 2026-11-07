# Exécutables Windows de référence

Ce dossier s'appelait à l'origine `Éxecutables/compilés avec complexes (codage non valide)/`.
Le sens de « codage non valide » est inconnu : il faudra y penser lors des tests de la partie complexes.

- `GeoplanGeospace.exe`, `geoplan.dll` et `Geospace.dll` sont identiques à ceux compilés à partir des sources 2008
  (qui se trouvaient dans `Sources/gg`). Ils servent de référence sous wine pour les tests de non-régression.
- `gp32.dll` et `ge32.dll` : anciens noms des mêmes DLL (API abandonnée dans le portage).
- `*.hlp` : aide WinHelp (FR, EN, DE), lisible avec `wine winhlp32`.

Les figures à ouvrir avec cette version sont celles de `exemples/cp1252/` : cette version lit du CP1252, pas de l'UTF-8.
