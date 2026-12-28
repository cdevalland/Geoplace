# Géoplace

Géoplace est le portage, par Christophe Devalland ([www.cmath.xyz](https://www.cmath.xyz)), de Geoplan-Geospace, logiciel de géométrie interactive, plane (Geoplan) et dans l'espace (Geospace), de l'Association pour l'Innovation Didactique (AID-CREEM, http://www.aid-creem.org/ ; contributeur : Philippe Sérès). Le portage, vers Lazarus et Free Pascal pour Linux, Windows et macOS, part des sources Delphi de 2008. Il porte un autre nom pour ne pas être confondu avec le programme d'origine.

Les nouveautés par rapport à Geoplan-Geospace sont décrites dans [Présentation de Géoplace](<Présentation de Géoplace.md>).

## Licence

Geoplan-Geospace est un logiciel libre régi par la **licence CeCILL version 2.1**, dont le texte est dans [Licence_CeCILL_V2.1-fr.txt](Licence_CeCILL_V2.1-fr.txt) (aussi sur https://cecill.info).

Les titulaires des droits restent ceux de la version d'origine : l'Association pour l'Innovation Didactique. Les en-têtes d'origine (`licence.txt`, `license.txt`, `LISEZMOI.txt`, `README.txt`, conservés tels quels) indiquent « licence CeCILL » sans numéro de version ; l'article 12.3 du contrat permet la diffusion sous une version ultérieure, ici la 2.1. Les modifications du portage sont diffusées sous la même licence.

La licence CeCILL est compatible avec la GNU GPL (article 5.3.4).

## Installer

**[Télécharger la dernière version](https://github.com/cdevalland/Geoplace/releases/latest)**

- **Linux** (64 bits) : [Geoplace-x86_64.AppImage](https://github.com/cdevalland/Geoplace/releases/latest/download/Geoplace-x86_64.AppImage), à rendre exécutable puis à lancer.
- **Windows** (64 bits) : [Geoplace-windows.zip](https://github.com/cdevalland/Geoplace/releases/latest/download/Geoplace-windows.zip), à décompresser, puis lancer `Geoplace.exe`.
- **Mac** à puce Apple (M1 ou plus récent) : [version d'essai](https://github.com/cdevalland/Geoplace/releases/tag/v2026.12.28-macos-essai1), pas encore validée. **Testeurs bienvenus** : la page explique l'installation, l'autorisation au premier lancement et les essais à faire.

Aucune installation n'est nécessaire. Détails (systèmes compatibles, intégration au menu, premier lancement) : [diffusion/LISEZMOI.md](diffusion/LISEZMOI.md).

## Créer des figures avec une IA

Le dossier [skill](skill/SKILL.md) apprend à une IA à écrire une figure Géoplace d'après une demande en français. Donner à l'IA ce lien, puis décrire la figure voulue :

<https://raw.githubusercontent.com/cdevalland/Geoplace/main/skill/SKILL.md>

## Compiler

Voir [COMPILATION.md](COMPILATION.md). Une seule étape préalable : installer le paquet BGRABitmap dans Lazarus.

## Avancement du portage

Voir [PLAN_portage_Geoplan-Geospace.md](PLAN_portage_Geoplan-Geospace.md).
