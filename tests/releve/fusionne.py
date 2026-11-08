#!/usr/bin/env python3
"""Fusionne deux relevés de la version d'origine faits l'un après l'autre (tests/releve.sh reference).

Usage : fusionne.py RELEVE1 RELEVE2 SORTIE
Une valeur qui n'est pas la même dans les deux relevés dépend du hasard (objets aléatoires,
position tirée au sort…) : elle est remplacée par « * », que compare.py ne compare pas.
"""
import sys

a = open(sys.argv[1], encoding='utf-8', errors='replace').read().replace('\r', '').split('\n')
b = open(sys.argv[2], encoding='utf-8', errors='replace').read().replace('\r', '').split('\n')
sortie = []
for la, lb in zip(a, b):
    ca, cb = la.split('\t'), lb.split('\t')
    if len(ca) >= 4 and len(cb) >= 4 and ca[:3] == cb[:3] and ca[3] != cb[3]:
        va, vb = ca[3].split(), cb[3].split()
        if len(va) == len(vb):
            ca[3] = ' '.join(x if x == y else '*' for x, y in zip(va, vb))
    sortie.append('\t'.join(ca))
open(sys.argv[3], 'w', encoding='utf-8').write('\n'.join(sortie))
