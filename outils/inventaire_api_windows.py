#!/usr/bin/env python3
"""Inventaire statique des identifiants de l'API Windows utilisés par les sources (phase 5).

Principe : un identifiant des sources (hors commentaires et chaînes) est compté s'il est déclaré
dans les en-têtes Windows de FPC (rtl/win/wininc, unités windows et messages) et s'il n'est PAS
fourni par les unités multi-plateformes (LCLIntf, LCLType, LMessages, Types, et la RTL Unix).
Ce qui est fourni par la LCL compile tel quel ; le reste est à remplacer.

Usage : inventaire_api_windows.py <fpcsrc> <lazarus> fichiers.pas... > inventaire.tsv
Sortie TSV : identifiant, genre (fonction/constante/type), occurrences, nombre d'unités, unités.
"""
import re, sys, glob, os, collections

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from convertir_utf8 import segments  # lexeur Pascal (chaînes, commentaires)

IDENT = re.compile(r'[A-Za-z_][A-Za-z0-9_]*')


def code_seul(texte):
    b = texte.encode('utf-8')
    return ' '.join(s.decode('utf-8') for g, s in segments(b) if g == 'code')


def declarations(fichiers):
    """Renvoie {nom_minuscule: genre} des déclarations trouvées dans des sources Pascal."""
    d = {}
    for f in fichiers:
        try:
            t = code_seul(open(f, encoding='latin-1').read())
        except OSError:
            continue
        for m in re.finditer(r'\b(function|procedure)\s+([A-Za-z_]\w*)', t, re.I):
            d.setdefault(m.group(2).lower(), 'fonction')
        for m in re.finditer(r'(?:^|[;\s])([A-Za-z_]\w*)\s*=\s*', t):
            d.setdefault(m.group(1).lower(), 'constante/type')
        for m in re.finditer(r'\b([A-Za-z_]\w*)\s*:\s*[A-Za-z_^]', t):
            d.setdefault(m.group(1).lower(), 'champ')  # champs de records (ignorés plus bas)
    return d


def main():
    fpcsrc, lazarus, sources = sys.argv[1], sys.argv[2], sys.argv[3:]
    win = glob.glob(f'{fpcsrc}/rtl/win/wininc/*.inc') + [f'{fpcsrc}/rtl/win/windows.pp',
                                                          f'{fpcsrc}/rtl/win/messages.pp']
    multi = [f'{lazarus}/lcl/include/lclintfh.inc', f'{lazarus}/lcl/include/winapih.inc',
             f'{lazarus}/lcl/lcltype.pp', f'{lazarus}/lcl/lmessages.pp', f'{lazarus}/lcl/lclintf.pas',
             f'{fpcsrc}/rtl/objpas/types.pp', f'{fpcsrc}/rtl/objpas/sysutils/sysutilh.inc',
             f'{fpcsrc}/rtl/inc/systemh.inc', f'{fpcsrc}/rtl/objpas/classes/classesh.inc',
             f'{lazarus}/lcl/graphics.pp', f'{lazarus}/lcl/controls.pp', f'{lazarus}/lcl/forms.pp',
             f'{lazarus}/lcl/menus.pp', f'{lazarus}/lcl/clipbrd.pp', f'{lazarus}/lcl/dialogs.pp',
             f'{lazarus}/components/printers/printers.pas']
    dw = {k: v for k, v in declarations(win).items() if v != 'champ'}
    dm = declarations(multi)
    # identifiants déclarés par le projet lui-même (y compris champs et variables) : jamais comptés
    projet = declarations(sources)
    occ = collections.Counter()
    unites = collections.defaultdict(set)
    for f in sources:
        t = code_seul(open(f, encoding='utf-8').read())
        for m in IDENT.finditer(t):
            k = m.group(0).lower()
            if k in dw and k not in dm and k not in projet:
                occ[k] += 1
                unites[k].add(os.path.basename(f))
    print('identifiant\tgenre\toccurrences\tunités\tliste')
    for k, n in occ.most_common():
        u = sorted(unites[k])
        print(f"{k}\t{dw[k]}\t{n}\t{len(u)}\t{', '.join(u[:8])}{' …' if len(u) > 8 else ''}")


if __name__ == '__main__':
    main()
