#!/usr/bin/env python3
"""Extrait les curseurs des ressources Windows d'origine (phase 8 du portage).

Les curseurs personnalisés de Geoplan et Geospace (main qui glisse, main qui tourne,
crayon d'écriture…) étaient liés aux DLL par des fichiers .res Windows, que la LCL ne
lit pas sous Linux ni macOS. Ce script les convertit en fichiers .cur, rangés dans un
fichier d'inclusion Pascal (tableaux d'octets) que WinCompat.LoadCursor charge à la
première demande. Rien n'est à faire à la compilation : le fichier produit est versionné.

Usage : python3 outils/extrait_curseurs.py
Produit : src/commun/curseurs.inc
"""
import os
import struct

RACINE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SOURCES = [  # (fichier .res, curseurs à garder) ; MAIN existe dans les deux, celui de l'espace sert
    ('src/espace/gecursor.res', ['GE', 'MAIN', 'MAINPINCEE', 'MAINTOURNANTE', 'MAINPLATETOURNANTE']),
    ('src/plan/geoplan.res', ['GP', 'ECRITMATH', 'ECRITMATH0']),
]
SORTIE = os.path.join(RACINE, 'src', 'commun', 'curseurs.inc')


def ressources(chemin):
    d = open(chemin, 'rb').read()
    i, res = 0, {}
    while i + 8 <= len(d):
        taille, entete = struct.unpack_from('<II', d, i)
        h = d[i + 8:i + entete]

        def nom(b, j):
            if struct.unpack_from('<H', b, j)[0] == 0xFFFF:
                return struct.unpack_from('<H', b, j + 2)[0], j + 4
            s = ''
            while True:
                c = struct.unpack_from('<H', b, j)[0]
                j += 2
                if c == 0:
                    return s, j
                s += chr(c)
        t, j = nom(h, 0)
        n, j = nom(h, j)
        res[(t, n)] = d[i + entete:i + entete + taille]
        i = (i + entete + taille + 3) & ~3
    return res


def fichier_cur(res, nom):
    """Fichier .cur à partir d'un groupe RT_GROUP_CURSOR (12) et de ses RT_CURSOR (1)."""
    groupe = res[(12, nom)]
    _, _, n = struct.unpack_from('<HHH', groupe, 0)
    images = []
    for k in range(n):
        larg, haut, _, _, octets, ident = struct.unpack_from('<HHHHIH', groupe, 6 + 14 * k)
        donnees = res[(1, ident)]
        hx, hy = struct.unpack_from('<HH', donnees, 0)
        images.append((larg, haut // 2, hx, hy, donnees[4:]))
    entete = struct.pack('<HHH', 0, 2, len(images))
    position = 6 + 16 * len(images)
    repertoire, corps = b'', b''
    for larg, haut, hx, hy, dib in images:
        repertoire += struct.pack('<BBBBHHII', larg % 256, haut % 256, 0, 0, hx, hy, len(dib), position)
        corps += dib
        position += len(dib)
    return entete + repertoire + corps


def main():
    lignes = ['{ Curseurs de Geoplan et Geospace, extraits des ressources Windows d\'origine',
              '  par outils/extrait_curseurs.py (ne pas modifier à la main). Chaque tableau',
              '  contient un fichier .cur. }', 'const', '  NbCurseursGeoplace = %d;' % sum(len(c) for _, c in SOURCES),
              '  NomsCurseursGeoplace: array[0..NbCurseursGeoplace - 1] of string = (']
    noms, tableaux = [], []
    for chemin, curseurs in SOURCES:
        res = ressources(os.path.join(RACINE, chemin))
        for nom in curseurs:
            noms.append(nom)
            tableaux.append(fichier_cur(res, nom))
    lignes.append('    ' + ', '.join("'%s'" % n for n in noms) + ');')
    for k, octets in enumerate(tableaux):
        lignes.append('  Curseur%d: array[0..%d] of Byte = (' % (k, len(octets) - 1))
        for i in range(0, len(octets), 20):
            fin = ',' if i + 20 < len(octets) else ');'
            lignes.append('    ' + ','.join('$%02X' % b for b in octets[i:i + 20]) + fin)
    lignes.append('')
    lignes.append('function DonneesCurseurGeoplace(Numero: Integer; out Taille: Integer): Pointer;')
    lignes.append('begin')
    lignes.append('  case Numero of')
    for k, octets in enumerate(tableaux):
        lignes.append('    %d: begin Result := @Curseur%d; Taille := SizeOf(Curseur%d); end;' % (k, k, k))
    lignes.append('  else')
    lignes.append('    begin Result := nil; Taille := 0; end;')
    lignes.append('  end;')
    lignes.append('end;')
    open(SORTIE, 'w', encoding='utf-8', newline='\n').write('\n'.join(lignes) + '\n')
    print(f'{SORTIE} : {len(noms)} curseurs ({", ".join(noms)})')


if __name__ == '__main__':
    main()
