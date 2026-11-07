#!/usr/bin/env python3
"""Galerie de comparaison référence (wine) / portage (phase 9).

Lit tests/reference/*.png et tests/sortie/portage/*.png (produits par tests/captures.sh), calcule pour
chaque exemple une image de différence et un taux de pixels différents (zone de la figure seulement,
sous les barres de menus et d'outils, dont la hauteur diffère d'une version à l'autre), puis écrit
tests/sortie/galerie.html, trié du plus différent au moins différent.

Le taux n'est qu'un indicateur pour orienter l'examen visuel : les polices et le tracé des pointillés
diffèrent forcément (décision : « à l'identique » = calculs et comportement, pas le rendu au pixel).

Usage : python3 tests/galerie.py
Prérequis : ImageMagick (convert, compare).
"""
import os, subprocess, html, csv

ICI = os.path.dirname(os.path.abspath(__file__))
REF = os.path.join(ICI, 'reference')
PORT = os.path.join(ICI, 'sortie', 'portage')
DIFF = os.path.join(ICI, 'sortie', 'diff')
SORTIE = os.path.join(ICI, 'sortie', 'galerie.html')

# Haut de la zone de figure dans chaque capture (1280x1024), mesuré sur LOSANGE.G2W et CUBE2.G3W.
HAUT_REF, HAUT_PORT, HAUTEUR = 101, 107, 900


def etat(dossier):
    d = {}
    f = os.path.join(dossier, 'etat.tsv')
    if os.path.exists(f):
        for ligne in csv.reader(open(f, encoding='utf-8'), delimiter='\t'):
            if len(ligne) >= 2 and ligne[0] != 'exemple':
                d[ligne[0].replace('/', '__') + '.png'] = ligne[1].strip()
    return d


def taux(ref, port, diff):
    """Pourcentage de pixels différents (tolérance de couleur 20 %) dans la zone de figure."""
    a, b = diff + '.a.png', diff + '.b.png'
    subprocess.run(['convert', ref, '-crop', f'1280x{HAUTEUR}+0+{HAUT_REF}', '+repage', a], check=True)
    subprocess.run(['convert', port, '-crop', f'1280x{HAUTEUR}+0+{HAUT_PORT}', '+repage', b], check=True)
    r = subprocess.run(['compare', '-metric', 'AE', '-fuzz', '20%', a, b, diff],
                       capture_output=True, text=True)
    os.remove(a); os.remove(b)
    try:
        n = float(r.stderr.split()[0])
    except (ValueError, IndexError):
        return None
    return 100.0 * n / (1280 * HAUTEUR)


def main():
    os.makedirs(DIFF, exist_ok=True)
    noms = sorted(set(f for f in os.listdir(REF) if f.endswith('.png')) |
                  set(f for f in os.listdir(PORT) if f.endswith('.png')))
    eref, eport = etat(REF), etat(PORT)
    lignes = []
    for nom in noms:
        r, p, d = os.path.join(REF, nom), os.path.join(PORT, nom), os.path.join(DIFF, nom)
        t = taux(r, p, d) if os.path.exists(r) and os.path.exists(p) else None
        lignes.append((t if t is not None else 101.0, nom, t))
    lignes.sort(reverse=True)

    out = ['<!doctype html><html lang="fr"><head><meta charset="utf-8">',
           '<title>Geoplan-Geospace : référence et portage</title>',
           '<style>body{font-family:sans-serif;margin:16px}table{border-collapse:collapse}'
           'td,th{border:1px solid #ccc;padding:4px;vertical-align:top}img{width:420px}'
           '.alerte{color:#b00;font-weight:bold}</style></head><body>',
           '<h1>Geoplan-Geospace : version Windows (wine) et portage Lazarus</h1>',
           f'<p>{len(noms)} exemples, triés du plus différent au moins différent. '
           'Taux = pixels différents dans la zone de figure (tolérance de couleur 20 %) : '
           'simple indicateur, les polices et les pointillés diffèrent forcément.</p>',
           '<table><tr><th>Exemple</th><th>Référence (wine)</th><th>Portage</th><th>Différence</th></tr>']
    for _, nom, t in lignes:
        exemple = html.escape(nom[:-4].replace('__', '/'))
        info = 'manquant' if t is None else f'{t:.1f} %'
        alertes = [f'référence : {eref[nom]}' for _ in [0] if eref.get(nom)] + \
                  [f'portage : {eport[nom]}' for _ in [0] if eport.get(nom)]
        al = ''.join(f'<div class="alerte">{html.escape(a)}</div>' for a in alertes)

        def img(chemin, rel):
            return f'<a href="{rel}"><img src="{rel}" loading="lazy"></a>' if os.path.exists(chemin) else '—'
        out.append(f'<tr><td><b>{exemple}</b><br>{info}{al}</td>'
                   f'<td>{img(os.path.join(REF, nom), "../reference/" + nom)}</td>'
                   f'<td>{img(os.path.join(PORT, nom), "portage/" + nom)}</td>'
                   f'<td>{img(os.path.join(DIFF, nom), "diff/" + nom)}</td></tr>')
    out.append('</table></body></html>')
    open(SORTIE, 'w', encoding='utf-8').write('\n'.join(out))
    print(f'{SORTIE} : {len(noms)} exemples')


if __name__ == '__main__':
    main()
