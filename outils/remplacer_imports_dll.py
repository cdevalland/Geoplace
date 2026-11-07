#!/usr/bin/env python3
"""Phase 6 : remplace les imports « external dllPlan / dllEspace » par des appels directs.

Dans une unité d'importation (appli/GPEimpor.pas, espace/GPGEimpor.pas), chaque déclaration
  function F(params):type;external dllPlan;
devient une déclaration ordinaire, dont le corps (ajouté en tête de la partie implementation)
appelle F de l'unité du projet qui l'exporte (cherchée dans la partie interface des unités de
src/plan et src/espace). Les unités nécessaires sont ajoutées à un « uses » d'implémentation.

Usage : remplacer_imports_dll.py unité_d_import.pas
"""
import re, sys, os, glob

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from nettoyer_uses import masque

SRC = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'src')


def exportations():
    """{nom_minuscule: unité} des fonctions déclarées dans la partie interface des unités."""
    res = {}
    for f in glob.glob(f'{SRC}/plan/*.pas') + glob.glob(f'{SRC}/espace/*.pas'):
        t = open(f, encoding='utf-8').read()
        m = masque(t)
        i = re.search(r'\binterface\b', m, re.I)
        j = re.search(r'\bimplementation\b', m, re.I)
        if not i or not j:
            continue
        unite = re.search(r'\bunit\s+(\w+)', m, re.I).group(1)
        for d in re.finditer(r'\b(?:function|procedure)\s+(\w+)', m[i.end():j.start()], re.I):
            res.setdefault(d.group(1).lower(), unite)
    return res


def parametres(liste):
    """Noms des paramètres d'une liste « (a,b:integer;var c:x) »."""
    noms = []
    for groupe in liste.split(';'):
        if ':' not in groupe and not groupe.strip():
            continue
        avant = groupe.split(':')[0]
        avant = re.sub(r'^\s*(var|const|out)\s+', '', avant.strip(), flags=re.I)
        noms += [n.strip() for n in avant.split(',') if n.strip()]
    return noms


def traiter(chemin):
    t = open(chemin, encoding='utf-8').read()
    m = masque(t)
    exp = exportations()
    decl = re.compile(r'\b(function|procedure)\s+(\w+)\s*(\((?:[^()]*)\))?\s*(:\s*[\w^]+)?\s*;\s*'
                      r'(?:stdcall\s*;\s*)?external\s+\w+\s*;', re.I | re.S)
    corps, unites, modifs = [], set(), []
    for d in decl.finditer(m):
        genre, nom, params, retour = d.group(1), d.group(2), d.group(3) or '', d.group(4) or ''
        unite = exp.get(nom.lower())
        if unite is None:
            print(f'ATTENTION : {nom} introuvable dans plan/espace', file=sys.stderr)
            continue
        unites.add(unite)
        entete = t[d.start():d.end()]
        entete = re.sub(r'\s*(stdcall\s*;\s*)?external\s+\w+\s*;$', ';', entete, flags=re.I | re.S)
        modifs.append((d.start(), d.end(), entete))
        args = ','.join(parametres(params[1:-1])) if params else ''
        appel = f'{unite}.{nom}' + (f'({args})' if args else '')
        if genre.lower() == 'function':
            corps.append(f'{entete}\nbegin result:={appel};end;\n')
        else:
            corps.append(f'{entete}\nbegin {appel};end;\n')
    for a, z, rep in sorted(modifs, reverse=True):
        t = t[:a] + rep + t[z:]
    m = masque(t)
    imp = re.search(r'\bimplementation\b', m, re.I)
    bloc = ('\n{portage : appels directs aux unités du projet, à la place des DLL d\'origine}\n'
            f"uses {', '.join(sorted(unites))};\n\n" + '\n'.join(corps))
    # s'il existe déjà un uses d'implémentation, on y ajoute les unités
    apres = re.match(r'\s*uses\b[^;]*;', m[imp.end():], re.I | re.S)
    if apres:
        fin_uses = imp.end() + apres.end() - 1  # position du « ; »
        deja = {u.strip().lower() for u in m[imp.end():fin_uses].split('uses', 1)[1].split(',')}
        ajout = [u for u in sorted(unites) if u.lower() not in deja]
        t = t[:fin_uses] + ''.join(', ' + u for u in ajout) + t[fin_uses:]
        pos = fin_uses + sum(len(', ' + u) for u in ajout) + 1
        bloc = ('\n\n{portage : appels directs aux unités du projet, à la place des DLL d\'origine}\n'
                + '\n'.join(corps))
    else:
        pos = imp.end()
    t = t[:pos] + bloc + t[pos:]
    open(chemin, 'w', encoding='utf-8').write(t)
    print(f'{chemin} : {len(corps)} imports remplacés, unités : {", ".join(sorted(unites))}')


for c in sys.argv[1:]:
    traiter(c)
