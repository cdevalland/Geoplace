#!/usr/bin/env python3
"""Compare le relevé du portage à celui de la version d'origine (tests/releve.sh).

Usage : compare.py REFERENCE PORTAGE ECARTS
Code de sortie : 0 identique (à 1e-6 près), 1 écarts (détail dans ECARTS), 2 relevé illisible.
Écrit sur la sortie standard un résumé d'une ligne.

Un réel noté « * » dans la référence dépend du hasard et n'est pas comparé.
Un réel est identique si |a-b| <= 1e-6 * max(1, |a|, |b|). Les réels d'un objet hors service
(dans les deux versions) ne comptent pas : le moteur les laisse dans un état quelconque.
"""
import math
import sys

TOLERANCE = 1e-6


def lit(chemin):
    objets, nboc, cadre = {}, None, None
    for ligne in open(chemin, encoding='utf-8', errors='replace'):
        c = ligne.rstrip('\r\n').split('\t')
        if c[0] == 'Cadre':
            cadre = tuple(c[1:3])
            continue
        if c[0] == 'NbOC':
            nboc = int(c[1])
            continue
        if len(c) < 4:
            continue
        vals = [None if v == '*' else float(v) for v in c[3].split()]  # * : dépend du hasard
        objets[int(c[0])] = (int(c[1]), c[2] == '1', vals, c[4] if len(c) > 4 else '')
    return cadre, nboc, objets


def egaux(a, b):
    if a is None:
        return True
    if math.isnan(a) or math.isnan(b):
        return math.isnan(a) and math.isnan(b)
    if math.isinf(a) or math.isinf(b):
        return a == b
    return abs(a - b) <= TOLERANCE * max(1.0, abs(a), abs(b))


def main():
    ref, port, sortie = sys.argv[1:4]
    try:
        c_ref, n_ref, o_ref = lit(ref)
        c_port, n_port, o_port = lit(port)
    except (OSError, ValueError) as e:
        print(f'relevé illisible : {e}')
        return 2
    ecarts = []
    if c_ref != c_port:  # les bornes des repères en dépendent : tout le relevé serait faussé
        ecarts.append(f'cadre de la figure : original {"x".join(c_ref or ())}, portage {"x".join(c_port or ())}')
    if n_ref != n_port:
        ecarts.append(f'nombre d\'objets : original {n_ref}, portage {n_port}')
    for i in sorted(set(o_ref) & set(o_port)):
        g_r, hs_r, v_r, _ = o_ref[i]
        g_p, hs_p, v_p, nom = o_port[i]
        quoi = f'{i} {nom}'
        if g_r != g_p:
            ecarts.append(f'{quoi} : genre {g_r} / {g_p}')
            continue
        if hs_r != hs_p:
            ecarts.append(f'{quoi} : hors service {"oui" if hs_r else "non"} / {"oui" if hs_p else "non"}')
            continue
        if hs_r:
            continue
        if len(v_r) != len(v_p):
            ecarts.append(f'{quoi} : {len(v_r)} réels / {len(v_p)}')
            continue
        diff = [k for k in range(len(v_r)) if not egaux(v_r[k], v_p[k])]
        if diff:
            ecarts.append(f'{quoi} : réels {",".join(str(k + 1) for k in diff)} : '
                          + ' ; '.join(f'{v_r[k]!r} / {v_p[k]!r}' for k in diff))
    with open(sortie, 'w', encoding='utf-8') as f:
        if ecarts:
            f.write('objet : original / portage\n' + '\n'.join(ecarts) + '\n')
    if ecarts:
        print(f'{len(ecarts)} objets')
        return 1
    return 0


if __name__ == '__main__':
    sys.exit(main())
