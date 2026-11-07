#!/usr/bin/env python3
"""Phase 6 : remplace, sur des lignes données, les littéraux d'UN caractère non ASCII ('ù', '•'…)
par leur code CP1252 d'origine (#$F9, #$95…).

Pourquoi : en Delphi (CP1252) ces littéraux tenaient sur un octet et servaient souvent de codes
internes rangés dans un Char (opérateurs de l'analyseur d'expressions, marqueurs). En UTF-8 ils font
2 ou 3 octets et ne sont plus des Char. Reprendre le code CP1252 conserve exactement le
comportement d'origine tant que le caractère reste interne. Si le caractère provient d'un texte
saisi ou lu dans un fichier (désormais en UTF-8), il faudra adapter : chaque remplacement est donc
noté dans doc/litteraux-cp1252.tsv pour revue.

Usage : litteraux_cp1252.py fichier:ligne [fichier:ligne ...]   (chemins relatifs à src/)
"""
import re, sys, os

RACINE = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
JOURNAL = os.path.join(RACINE, 'doc', 'litteraux-cp1252.tsv')
LITTERAL = re.compile(r"'([^\x00-\x7f])'")


def remplacer_ligne(ligne):
    changes = []

    def rep(m):
        c = m.group(1)
        try:
            code = c.encode('cp1252')
        except UnicodeEncodeError:
            return m.group(0)
        changes.append(c)
        return f"#${code[0]:02X}"
    return LITTERAL.sub(rep, ligne), changes


def main():
    nouveau = not os.path.exists(JOURNAL)
    with open(JOURNAL, 'a', encoding='utf-8') as j:
        if nouveau:
            j.write('fichier\tligne\tcaractère\tcode\tligne modifiée\n')
        par_fichier = {}
        for arg in sys.argv[1:]:
            f, l = arg.rsplit(':', 1)
            par_fichier.setdefault(f, set()).add(int(l))
        for f, lignes in par_fichier.items():
            chemin = os.path.join(RACINE, 'src', f)
            texte = open(chemin, encoding='utf-8').read().split('\n')
            for l in sorted(lignes):
                nouvelle, changes = remplacer_ligne(texte[l - 1])
                if changes:
                    texte[l - 1] = nouvelle
                    for c in changes:
                        j.write(f"{f}\t{l}\t{c}\t#${c.encode('cp1252')[0]:02X}\t{nouvelle.strip()}\n")
            open(chemin, 'w', encoding='utf-8').write('\n'.join(texte))
            print(f'{f} : lignes {sorted(lignes)}')


main()
