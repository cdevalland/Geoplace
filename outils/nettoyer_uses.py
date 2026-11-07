#!/usr/bin/env python3
"""Phase 6, étape 1 : nettoyage des clauses uses et des appels qualifiés « windows. ».

- retire les unités Windows et Messages (absentes hors Windows) des clauses uses ;
- là où l'outil de conversion a mis « LCLIntf, LCLType, LMessages », ajoute « Types, WinCompat »
  (TPoint/TRect viennent de Types ; WinCompat = compatibilité provisoire, src/commun/WinCompat.pas) ;
- supprime le préfixe « windows. » devant les appels (les fonctions viennent alors de LCLIntf,
  Types ou WinCompat).
Ne touche ni aux commentaires ni aux chaînes.

Usage : nettoyer_uses.py fichier.pas ...
"""
import re, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from convertir_utf8 import segments


def masque(texte):
    """Texte où commentaires et chaînes sont remplacés par des espaces (positions conservées)."""
    morceaux = []
    for genre, s in segments(texte.encode('utf-8')):
        t = s.decode('utf-8')
        morceaux.append(t if genre == 'code' else re.sub(r'[^\n]', ' ', t))
    return ''.join(morceaux)


def traiter(texte):
    m = masque(texte)
    modifs = []  # (début, fin, remplacement)
    for u in re.finditer(r'\buses\b(.*?);', m, re.I | re.S):
        a, z = u.start(1), u.end(1)
        clause_m = m[a:z]
        # éléments de la clause, avec leurs positions
        elements = [(x.start() + a, x.end() + a, x.group(0)) for x in re.finditer(r'[^,]+', clause_m)]
        noms = [re.sub(r'\s+in\s+.*', '', e[2].strip(), flags=re.I | re.S).lower() for e in elements]
        a_retirer = [i for i, n in enumerate(noms) if n in ('windows', 'messages')]
        for i in reversed(a_retirer):
            deb, fin, _ = elements[i]
            if i > 0:  # retirer avec la virgule qui précède
                deb = elements[i - 1][1]
            elif len(elements) > 1:  # premier élément : retirer avec la virgule qui suit
                fin = elements[i + 1][0]
            modifs.append((deb, fin, ''))
        if 'lmessages' in noms and 'wincompat' not in noms:
            i = noms.index('lmessages')
            ajout = ', WinCompat' if 'types' in noms else ', Types, WinCompat'
            modifs.append((elements[i][1], elements[i][1], ajout))
    for q in re.finditer(r'\bwindows\s*\.\s*', m, re.I):
        modifs.append((q.start(), q.end(), ''))
    for deb, fin, rep in sorted(modifs, reverse=True):
        texte = texte[:deb] + rep + texte[fin:]
    return texte


for f in sys.argv[1:]:
    t = open(f, encoding='utf-8').read()
    n = traiter(t)
    if n != t:
        open(f, 'w', encoding='utf-8').write(n)
        print('modifié :', f)
