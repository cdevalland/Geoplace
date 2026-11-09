#!/usr/bin/env python3
"""Conversion de l'aide WinHelp (.hlp) de Geoplan-Geospace en pages HTML.

Usage : hlp2html.py DOSSIER_DECOMPILE DOSSIER_SORTIE

DOSSIER_DECOMPILE contient ce que produit helpdeco à partir d'un fichier .hlp
(NOM.rtf, NOM.hpj, images bm*.wmf), voir convertir-aide.sh. DOSSIER_SORTIE reçoit :
  - une page HTML par sujet, nommée d'après son identifiant de contexte (en minuscules) ;
  - index.html : le sujet « sommaire » (CONTENTS= du .hpj) ;
  - motscles.html : l'index alphabétique (mots-clés K des sujets) ;
  - contextes.txt : « numéro fichier.html » pour chaque numéro de la section [MAP],
    c'est-à-dire les numéros d'aide utilisés par le programme ;
  - images/ : les images, converties de WMF en SVG (wmf2svg, paquet libwmf).

Le RTF de helpdeco suit les conventions WinHelp : sujets séparés par \\page, notes
« # » (identifiants), « $ » (titre), « K » (mots-clés), « + » (ordre de feuilletage) ;
un texte doublement souligné suivi d'un texte caché est un saut vers le sujet nommé
par le texte caché, un texte souligné simplement est une fenêtre surgissante ;
« {bmc fichier} » insère une image.
"""

import base64
import html
import os
import re
import shutil
import struct
import subprocess
import sys
import unicodedata

# ---------------------------------------------------------------- libellés
LIBELLES = {
    'fr': {'sommaire': 'Sommaire', 'index': 'Index', 'prec': '◀ Précédent',
           'suiv': 'Suivant ▶', 'titre_index': 'Index alphabétique', 'fermer': 'Fermer'},
    'en': {'sommaire': 'Contents', 'index': 'Index', 'prec': '◀ Previous',
           'suiv': 'Next ▶', 'titre_index': 'Alphabetical index', 'fermer': 'Close'},
    'de': {'sommaire': 'Inhalt', 'index': 'Index', 'prec': '◀ Zurück',
           'suiv': 'Weiter ▶', 'titre_index': 'Stichwortverzeichnis', 'fermer': 'Schließen'},
}

# police Symbol (codage Adobe Symbol) vers Unicode, pour les caractères usuels
SYMBOL = {
    0x22: '∀', 0x24: '∃', 0x27: '∋', 0x2A: '∗', 0x2D: '−', 0x40: '≅',
    0x41: 'Α', 0x42: 'Β', 0x43: 'Χ', 0x44: 'Δ', 0x45: 'Ε', 0x46: 'Φ', 0x47: 'Γ', 0x48: 'Η',
    0x49: 'Ι', 0x4A: 'ϑ', 0x4B: 'Κ', 0x4C: 'Λ', 0x4D: 'Μ', 0x4E: 'Ν', 0x4F: 'Ο', 0x50: 'Π',
    0x51: 'Θ', 0x52: 'Ρ', 0x53: 'Σ', 0x54: 'Τ', 0x55: 'Υ', 0x56: 'ς', 0x57: 'Ω', 0x58: 'Ξ',
    0x59: 'Ψ', 0x5A: 'Ζ', 0x5C: '∴', 0x5E: '⊥', 0x60: '‾',
    0x61: 'α', 0x62: 'β', 0x63: 'χ', 0x64: 'δ', 0x65: 'ε', 0x66: 'φ', 0x67: 'γ', 0x68: 'η',
    0x69: 'ι', 0x6A: 'ϕ', 0x6B: 'κ', 0x6C: 'λ', 0x6D: 'μ', 0x6E: 'ν', 0x6F: 'ο', 0x70: 'π',
    0x71: 'θ', 0x72: 'ρ', 0x73: 'σ', 0x74: 'τ', 0x75: 'υ', 0x76: 'ϖ', 0x77: 'ω', 0x78: 'ξ',
    0x79: 'ψ', 0x7A: 'ζ', 0x7E: '∼',
    0xA1: 'ϒ', 0xA2: '′', 0xA3: '≤', 0xA4: '⁄', 0xA5: '∞', 0xA6: 'ƒ', 0xA7: '♣', 0xA8: '♦',
    0xA9: '♥', 0xAA: '♠', 0xAB: '↔', 0xAC: '←', 0xAD: '↑', 0xAE: '→', 0xAF: '↓',
    0xB0: '°', 0xB1: '±', 0xB2: '″', 0xB3: '≥', 0xB4: '×', 0xB5: '∝', 0xB6: '∂', 0xB7: '•',
    0xB8: '÷', 0xB9: '≠', 0xBA: '≡', 0xBB: '≈', 0xBC: '…', 0xBF: '↵',
    0xC0: 'ℵ', 0xC1: 'ℑ', 0xC2: 'ℜ', 0xC3: '℘', 0xC4: '⊗', 0xC5: '⊕', 0xC6: '∅', 0xC7: '∩',
    0xC8: '∪', 0xC9: '⊃', 0xCA: '⊇', 0xCB: '⊄', 0xCC: '⊂', 0xCD: '⊆', 0xCE: '∈', 0xCF: '∉',
    0xD0: '∠', 0xD1: '∇', 0xD5: '∏', 0xD6: '√', 0xD7: '⋅', 0xD8: '¬', 0xD9: '∧', 0xDA: '∨',
    0xDB: '⇔', 0xDC: '⇐', 0xDD: '⇑', 0xDE: '⇒', 0xDF: '⇓', 0xE0: '◊', 0xE1: '〈',
    0xE5: '∑', 0xF1: '〉', 0xF2: '∫',
}

ETAT_CAR = dict(b=False, i=False, ul=False, uldb=False, v=False, cf=0, fs=24, f=0,
                scaps=False, strike=False, up=False)


def nom_fichier(ctx):
    """Nom de page pour un identifiant de contexte (WinHelp ignore la casse)."""
    return re.sub(r'[^a-z0-9._-]', '_', ctx.lower()) + '.html'


def decode_cp1252(octet):
    return bytes([octet]).decode('cp1252', errors='replace')


# ---------------------------------------------------------------- lecture du RTF
JETON = re.compile(rb"\\([a-zA-Z]+)(-?\d+)? ?|\\'([0-9a-fA-F]{2})|\\(.)|([{}])|([^\\{}\r\n]+)|[\r\n]+",
                   re.S)


def jetons(donnees):
    for m in JETON.finditer(donnees):
        if m.group(1) is not None:
            yield ('mot', m.group(1).decode(), int(m.group(2)) if m.group(2) else None)
        elif m.group(3) is not None:
            yield ('hex', int(m.group(3), 16), None)
        elif m.group(4) is not None:
            yield ('sym', m.group(4).decode('latin-1'), None)
        elif m.group(5) is not None:
            yield ('groupe', m.group(5).decode(), None)
        elif m.group(6) is not None:
            yield ('texte', m.group(6), None)


class Sujet:
    def __init__(self):
        self.notes = {}        # marque → liste de valeurs
        self.blocs = []        # paragraphes et tableaux
        self.numero = 0


class Lecteur:
    """Construit la liste des sujets à partir du RTF de helpdeco."""

    def __init__(self, donnees):
        self.polices = {}
        self.couleurs = []
        self.sujets = []
        self.lire(donnees)

    # -- en-tête
    def lire_entete(self, liste):
        # table des polices et des couleurs, lues sur le texte brut
        brut = liste.decode('cp1252', errors='replace')
        for m in re.finditer(r'\{\\f(\d+)\\f[a-z]+ ([^;}]*);?\}', brut):
            self.polices[int(m.group(1))] = m.group(2).strip()
        m = re.search(r'\{\\colortbl;?(.*?)\}', brut)
        self.couleurs = [None]
        if m:
            for c in m.group(1).split(';'):
                r = re.search(r'\\red(\d+)', c)
                g = re.search(r'\\green(\d+)', c)
                b = re.search(r'\\blue(\d+)', c)
                if r and g and b:
                    self.couleurs.append('#%02x%02x%02x' % (int(r.group(1)), int(g.group(1)), int(b.group(1))))

    def lire(self, donnees):
        self.lire_entete(donnees[:donnees.find(b'\\pard')] if b'\\pard' in donnees else donnees[:20000])
        pile = []
        car = dict(ETAT_CAR)
        par = self.nouveau_par()
        sujet = Sujet()
        self.sujet = sujet
        self.par = par
        self.tableau = None
        self.cellule = None
        self.cible = None          # texte caché en cours (cible d'un lien)
        sauter = 0                 # profondeur d'un groupe ignoré (fonttbl, colortbl, stylesheet…)
        note = None                # note en cours de lecture : [marque, texte]
        marque = None
        debut_groupe = False
        profondeur = 0
        for genre, val, param in jetons(donnees):
            if genre == 'groupe':
                if val == '{':
                    pile.append((dict(car), note is not None))
                    profondeur += 1
                    debut_groupe = True
                    if sauter:
                        sauter += 1
                    continue
                # fin de groupe
                profondeur -= 1
                if sauter:
                    sauter -= 1
                    if pile:
                        car, _ = pile.pop()
                    continue
                ancien, dans_note = pile.pop() if pile else (dict(ETAT_CAR), False)
                if note is not None and not dans_note:
                    # fin du groupe \footnote
                    texte = note[1].strip()
                    if note[0]:
                        sujet.notes.setdefault(note[0], []).append(texte)
                    note = None
                self.fin_cible_si(car, ancien)
                car = ancien
                debut_groupe = False
                continue
            if sauter:
                continue
            if genre == 'mot':
                if debut_groupe and val in ('fonttbl', 'colortbl', 'stylesheet', 'info'):
                    sauter = 1
                    car, _ = pile.pop()
                    pile.append((car, False))
                    debut_groupe = False
                    continue
                if debut_groupe and val == 'footnote':
                    note = [marque, '']
                    marque = None
                    debut_groupe = False
                    continue
                if debut_groupe and val == 'up' and param is None and note is None:
                    car['_marque'] = True
                    debut_groupe = False
                    continue
                debut_groupe = False
                if note is not None:
                    if val == 'up':
                        car['_marque'] = True
                    continue
                self.mot(val, param, car)
                if val == 'page':
                    self.fin_par(car)
                    self.fin_tableau()
                    if sujet.notes or self.contenu_utile(sujet):
                        self.sujets.append(sujet)
                    sujet = Sujet()
                    self.sujet = sujet
                continue
            debut_groupe = False
            # texte
            if genre == 'hex':
                texte = decode_cp1252(val) if not self.est_symbol(car) else SYMBOL.get(val, decode_cp1252(val))
            elif genre == 'sym':
                texte = {'~': '\u00a0', '-': '', '_': '\u2011', '{': '{', '}': '}', '\\': '\\'}.get(val, '')
            else:
                octets = val
                if self.est_symbol(car):
                    texte = ''.join(SYMBOL.get(o, decode_cp1252(o)) for o in octets)
                else:
                    texte = octets.decode('cp1252', errors='replace')
            if note is not None:
                if car.get('_marque'):
                    continue  # la marque répétée dans la note
                note[1] += texte
                continue
            if car.get('_marque'):
                marque = texte.strip()
                continue
            self.texte(texte, car)
        self.fin_par(car)
        self.fin_tableau()
        if sujet.notes or self.contenu_utile(sujet):
            self.sujets.append(sujet)

    @staticmethod
    def contenu_utile(sujet):
        """Vrai si le sujet a autre chose que des paragraphes vides."""
        for bloc in sujet.blocs:
            if 'tableau' in bloc:
                return True
            for it in bloc['items']:
                if 'texte' not in it or it['texte'].strip():
                    return True
        return False

    def est_symbol(self, car):
        return self.polices.get(car['f'], '').lower().startswith('symbol')

    # -- paragraphes
    def nouveau_par(self):
        return {'qc': False, 'qr': False, 'li': 0, 'fi': 0, 'intbl': False, 'items': []}

    def mot(self, val, param, car):
        par = self.par
        if val == 'plain':
            self.fin_cible_si(car, ETAT_CAR)
            for k, v in ETAT_CAR.items():
                car[k] = v
        elif val in ('b', 'i', 'ul', 'uldb', 'v', 'scaps', 'strike'):
            nouveau = param != 0
            if val == 'v' and car['v'] and not nouveau:
                self.fin_cible()
            if val in ('ul', 'uldb') and nouveau is False:
                pass
            car[val] = nouveau
        elif val == 'ulnone':
            car['ul'] = car['uldb'] = False
        elif val == 'cf':
            car['cf'] = param or 0
        elif val == 'fs':
            car['fs'] = param or 24
        elif val == 'f':
            car['f'] = param or 0
        elif val == 'pard':
            self.fin_cible()
            # un \pard en cours de paragraphe garde le contenu déjà lu
            par['qc'] = par['qr'] = False
            par['li'] = par['fi'] = 0
            par['intbl'] = False
        elif val == 'qc':
            par['qc'] = True
        elif val == 'qr':
            par['qr'] = True
        elif val == 'li':
            par['li'] = param or 0
        elif val == 'fi':
            par['fi'] = param or 0
        elif val == 'intbl':
            par['intbl'] = True
        elif val == 'par':
            self.fin_par(car)
        elif val == 'line':
            self.ajoute({'br': True})
        elif val == 'tab':
            self.ajoute({'tab': True})
        elif val == 'trowd':
            self.fin_cible()
            if self.tableau is None:
                self.tableau = {'lignes': [], 'ligne': [], 'largeurs': []}
            self.tableau['largeurs'] = []
        elif val == 'cellx':
            if self.tableau is not None:
                self.tableau['largeurs'].append(param or 0)
        elif val == 'cell':
            self.fin_par(car, force_cellule=True)
            if self.tableau is not None:
                self.tableau['ligne'].append(self.cellule or [])
            self.cellule = None
        elif val == 'row':
            if self.tableau is not None:
                self.tableau['lignes'].append((self.tableau['ligne'], list(self.tableau['largeurs'])))
                self.tableau['ligne'] = []

    def ajoute(self, item):
        if self.cible is not None:
            self.fin_cible()
        self.par['items'].append(item)

    def texte(self, texte, car):
        if car['v']:
            self.cible = (self.cible or '') + texte
            return
        if self.cible is not None:
            self.fin_cible()
        style = {k: car[k] for k in ('b', 'i', 'ul', 'uldb', 'cf', 'fs', 'scaps', 'strike')}
        style['mono'] = 'courier' in self.polices.get(car['f'], '').lower()
        items = self.par['items']
        if items and 'texte' in items[-1] and items[-1]['style'] == style:
            items[-1]['texte'] += texte
        else:
            items.append({'texte': texte, 'style': style})

    def fin_cible_si(self, avant, apres):
        if avant.get('v') and not apres.get('v'):
            self.fin_cible()

    def fin_cible(self):
        """Le texte caché qui vient d'être lu désigne la cible des textes soulignés qui le précèdent."""
        if self.cible is None:
            return
        cible = self.cible.strip()
        self.cible = None
        items = self.par['items']
        k = len(items)
        while k > 0 and 'texte' in items[k - 1] and (items[k - 1]['style']['ul'] or items[k - 1]['style']['uldb']):
            k -= 1
        lien = items[k:]
        if not lien:
            return
        popup = not any(it['style']['uldb'] for it in lien)
        del items[k:]
        items.append({'lien': cible, 'popup': popup, 'items': lien})

    def fin_par(self, car, force_cellule=False):
        self.fin_cible()
        par = self.par
        dans_tableau = par['intbl'] or force_cellule
        bloc = {k: par[k] for k in ('qc', 'qr', 'li', 'fi')}
        bloc['items'] = par['items']
        par['items'] = []
        if dans_tableau and self.tableau is not None:
            if self.cellule is None:
                self.cellule = []
            if bloc['items'] or not force_cellule:
                self.cellule.append(bloc)
            return
        self.fin_tableau()
        self.sujet.blocs.append(bloc)

    def fin_tableau(self):
        if self.tableau is not None:
            if self.tableau['ligne']:
                self.tableau['lignes'].append((self.tableau['ligne'], list(self.tableau['largeurs'])))
            if self.tableau['lignes']:
                self.sujet.blocs.append({'tableau': self.tableau['lignes']})
            self.tableau = None
            self.cellule = None


# ---------------------------------------------------------------- images
def taille_wmf(chemin):
    """Taille d'affichage (pixels à 96 ppp) d'après l'en-tête « placeable » du WMF."""
    with open(chemin, 'rb') as f:
        d = f.read(22)
    if len(d) == 22 and struct.unpack('<I', d[:4])[0] == 0x9AC6CDD7:
        g, h, dr, b, pouce = struct.unpack('<hhhhH', d[6:16])
        if pouce:
            return max(1, round(abs(dr - g) / pouce * 96)), max(1, round(abs(b - h) / pouce * 96))
    return None


def texte_svg(brut):
    """Décode le SVG de wmf2svg, qui recopie les octets du texte du WMF tels quels :
    police Symbol → Unicode par la table SYMBOL, autres polices en CP1252."""
    def texte(m):
        symbol = b'font-family:Symbol' in m.group(1)
        contenu = m.group(2)
        morceaux = re.split(rb'(&[a-zA-Z#0-9]+;)', contenu)
        sortie = []
        for morceau in morceaux:
            if morceau.startswith(b'&') and morceau.endswith(b';'):
                sortie.append(morceau.decode('ascii'))
            elif symbol:
                sortie.append(''.join(SYMBOL.get(o, decode_cp1252(o)) for o in morceau))
            else:
                try:
                    sortie.append(morceau.decode('utf-8'))
                except UnicodeDecodeError:
                    sortie.append(morceau.decode('cp1252', errors='replace'))
        debut = m.group(1).decode('utf-8', errors='replace')
        if symbol:
            debut = debut.replace('font-family:Symbol', 'font-family:serif')
        return (debut + '>' + ''.join(sortie) + '</text>').encode('utf-8')
    brut = re.sub(rb'(<text\b[^>]*)>(.*?)</text>', texte, brut, flags=re.S)
    return brut.decode('utf-8', errors='replace')


def convertit_image(source, dossier_images, nom):
    """WMF → SVG autonome (les bitmaps éventuels sont intégrés). Renvoie (fichier, largeur, hauteur)."""
    base = os.path.splitext(nom)[0]
    cible = os.path.join(dossier_images, base + '.svg')
    taille = taille_wmf(source)
    travail = os.path.join(dossier_images, '_' + base)
    os.makedirs(travail, exist_ok=True)
    svg_brut = os.path.join(travail, base + '.svg')
    subprocess.run(['wmf2svg', '-o', svg_brut, source], cwd=travail, check=True,
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    svg = texte_svg(open(svg_brut, 'rb').read())
    # wmf2svg écrit les bitmaps à côté (base-1.png…) : on les intègre en data URI
    def integre(m):
        fichier = os.path.join(travail, m.group(2))
        if os.path.exists(fichier):
            donnees = base64.b64encode(open(fichier, 'rb').read()).decode()
            return '%s="data:image/png;base64,%s"' % (m.group(1), donnees)
        return m.group(0)
    svg = re.sub(r'(xlink:href)="([^"]+\.png)"', integre, svg)
    svg = re.sub(r'\s*sodipodi:absref="[^"]*"', '', svg)
    svg = re.sub(r'\s*xmlns:sodipodi="[^"]*"', '', svg)
    svg = re.sub(r'<!DOCTYPE[^>]*>', '', svg, flags=re.S)
    m = re.search(r'<svg\s+width="([\d.]+)"\s+height="([\d.]+)"', svg)
    if m:
        l, h = m.group(1), m.group(2)
        svg = svg.replace(m.group(0), '<svg xmlns="http://www.w3.org/2000/svg" '
                          'xmlns:xlink="http://www.w3.org/1999/xlink" viewBox="0 0 %s %s" '
                          'preserveAspectRatio="none" width="%s" height="%s"' % (l, h, l, h), 1)
        if taille is None:
            taille = (round(float(l)), round(float(h)))
    open(cible, 'w', encoding='utf-8').write(svg)
    shutil.rmtree(travail, ignore_errors=True)
    return os.path.basename(cible), taille


# ---------------------------------------------------------------- écriture HTML
class Ecrivain:
    def __init__(self, lecteur, dossier_source, dossier_sortie, langue, titre_aide, contenu):
        self.l = lecteur
        self.source = dossier_source
        self.sortie = dossier_sortie
        self.lang = langue
        self.lib = LIBELLES[langue]
        self.titre_aide = titre_aide
        self.images = {}
        self.inconnus = set()
        # identifiants → fichiers
        self.fichiers = {}
        for n, s in enumerate(lecteur.sujets):
            ids = [x for x in s.notes.get('#', []) if x]
            s.ids = ids
            s.fichier = nom_fichier(ids[0]) if ids else 'sujet%d.html' % n
            for x in ids:
                self.fichiers.setdefault(x.lower(), s.fichier)
        self.contenu = contenu
        if contenu and contenu.lower() in self.fichiers:
            # le sommaire devient index.html
            ancien = self.fichiers[contenu.lower()]
            for k, v in list(self.fichiers.items()):
                if v == ancien:
                    self.fichiers[k] = 'index.html'
            for s in lecteur.sujets:
                if s.fichier == ancien:
                    s.fichier = 'index.html'
        elif lecteur.sujets:
            lecteur.sujets[0].fichier = 'index.html'
        self.par_fichier = {s.fichier: s for s in lecteur.sujets}

    def cible(self, texte):
        """(fichier, popup_autorisé) pour une cible de lien WinHelp, ou None."""
        t = texte.strip()
        if not t or t.startswith('!'):
            return None  # macro
        t = t.lstrip('%*')
        fichier_ext = None
        if '@' in t:
            t, fichier_ext = t.split('@', 1)
        if '>' in t:
            t = t.split('>', 1)[0]
        if fichier_ext:
            dossier = os.path.splitext(os.path.basename(fichier_ext.strip()))[0]
            return '../%s/%s' % (dossier, nom_fichier(t))
        f = self.fichiers.get(t.lower())
        if f is None:
            self.inconnus.add(t)
        return f

    def image(self, nom):
        if nom not in self.images:
            source = os.path.join(self.source, nom)
            if not os.path.exists(source):
                self.images[nom] = None
            else:
                os.makedirs(os.path.join(self.sortie, 'images'), exist_ok=True)
                self.images[nom] = convertit_image(source, os.path.join(self.sortie, 'images'), nom)
        return self.images[nom]

    def html_texte(self, texte):
        sortie = []
        pos = 0
        for m in re.finditer(r'\{(bm[clr])t? ([^}]+)\}', texte):
            sortie.append(html.escape(texte[pos:m.start()], quote=False))
            img = self.image(m.group(2).strip())
            if img:
                fichier, taille = img
                classe = {'bmc': 'img-c', 'bml': 'img-g', 'bmr': 'img-d'}[m.group(1)]
                # tailles en em : les images étaient faites pour un texte de 10 points
                # (13,33 pixels à 96 ppp) ; elles suivent ainsi la taille du texte
                dims = (' width="%d" height="%d" style="width:%.2fem;height:%.2fem"'
                        % (taille[0], taille[1], taille[0] / 13.33, taille[1] / 13.33)) if taille else ''
                sortie.append('<img class="%s" src="images/%s"%s alt="">' % (classe, fichier, dims))
            pos = m.end()
        sortie.append(html.escape(texte[pos:], quote=False))
        return ''.join(sortie)

    def html_items(self, items, popups):
        sortie = []
        for it in items:
            if 'br' in it:
                sortie.append('<br>')
            elif 'tab' in it:
                sortie.append('<span class="tab"></span>')
            elif 'lien' in it:
                interieur = self.html_items(it['items'], popups)
                f = self.cible(it['lien'])
                if f is None:
                    sortie.append(interieur)
                elif it['popup'] and not f.startswith('../'):
                    popups.add(f)
                    sortie.append('<a class="surgissant" href="%s" data-surgissant="%s">%s</a>'
                                  % (f, f, interieur))
                else:
                    sortie.append('<a href="%s">%s</a>' % (f, interieur))
            else:
                st = it['style']
                t = self.html_texte(it['texte'])
                styles = []
                if st['fs'] and st['fs'] != 20:
                    styles.append('font-size:%.2fem' % (st['fs'] / 20))
                c = st['cf']
                if c and c < len(self.l.couleurs) and self.l.couleurs[c] and not (st['ul'] or st['uldb']):
                    if self.l.couleurs[c] not in ('#000000',):
                        styles.append('color:%s' % self.l.couleurs[c])
                if st['scaps']:
                    styles.append('font-variant:small-caps')
                if st['strike']:
                    styles.append('text-decoration:line-through')
                if st['mono']:
                    t = '<code>%s</code>' % t
                if st['i']:
                    t = '<i>%s</i>' % t
                if st['b']:
                    t = '<b>%s</b>' % t
                if styles:
                    t = '<span style="%s">%s</span>' % (';'.join(styles), t)
                sortie.append(t)
        return ''.join(sortie)

    def html_par(self, bloc, popups):
        contenu = self.html_items(bloc['items'], popups)
        styles = []
        if bloc['qc']:
            styles.append('text-align:center')
        elif bloc['qr']:
            styles.append('text-align:right')
        if bloc['li']:
            styles.append('margin-left:%dpx' % round(bloc['li'] / 15))
        if bloc['fi'] and not bloc['qc']:
            styles.append('text-indent:%dpx' % round(bloc['fi'] / 15))
        attr = ' style="%s"' % ';'.join(styles) if styles else ''
        if not contenu.strip():
            return '<p class="vide"%s>&nbsp;</p>' % attr
        return '<p%s>%s</p>' % (attr, contenu)

    def html_blocs(self, blocs, popups):
        sortie = []
        for bloc in blocs:
            if 'tableau' in bloc:
                lignes = []
                for cellules, largeurs in bloc['tableau']:
                    tds = []
                    precedent = 0
                    for n, cel in enumerate(cellules):
                        larg = ''
                        if n < len(largeurs):
                            larg = ' style="width:%dpx"' % max(0, round((largeurs[n] - precedent) / 15))
                            precedent = largeurs[n]
                        tds.append('<td%s>%s</td>' % (larg, ''.join(self.html_par(p, popups) for p in cel)))
                    lignes.append('<tr>%s</tr>' % ''.join(tds))
                sortie.append('<div class="tableau"><table>%s</table></div>' % ''.join(lignes))
            else:
                sortie.append(self.html_par(bloc, popups))
        return '\n'.join(sortie)

    def titre(self, s):
        t = (s.notes.get('$') or [''])[0]
        return t or self.titre_aide

    def page(self, titre, corps, prec=None, suiv=None, popups_html=''):
        nav = ['<a href="index.html">%s</a>' % self.lib['sommaire'],
               '<a href="motscles.html">%s</a>' % self.lib['index']]
        if prec:
            nav.append('<a href="%s">%s</a>' % (prec, self.lib['prec']))
        if suiv:
            nav.append('<a href="%s">%s</a>' % (suiv, self.lib['suiv']))
        return ('<!doctype html>\n<html lang="%s">\n<head>\n<meta charset="utf-8">\n'
                '<meta name="viewport" content="width=device-width, initial-scale=1">\n'
                '<title>%s</title>\n<link rel="stylesheet" href="../commun/aide.css">\n'
                '<script src="../commun/aide.js" defer></script>\n</head>\n<body>\n'
                '<nav class="barre"><span class="nom-aide">%s</span>%s</nav>\n'
                '<main>\n%s\n</main>\n%s</body>\n</html>\n'
                % (self.lang, html.escape(titre), html.escape(self.titre_aide), ' '.join(nav), corps,
                   popups_html))

    def ecrit(self):
        os.makedirs(self.sortie, exist_ok=True)
        # ordre de feuilletage (+) : séquences « groupe:numéro »
        sequences = {}
        for s in self.l.sujets:
            for b in s.notes.get('+', []):
                if ':' in b:
                    g, n = b.rsplit(':', 1)
                    sequences.setdefault(g, []).append((n, s))
        voisins = {}
        for g, liste in sequences.items():
            liste.sort(key=lambda x: x[0])
            for k, (_, s) in enumerate(liste):
                voisins[s.fichier] = (liste[k - 1][1].fichier if k > 0 else None,
                                      liste[k + 1][1].fichier if k + 1 < len(liste) else None)
        corps_sujets = {}
        popups_sujets = {}
        for s in self.l.sujets:
            popups = set()
            corps_sujets[s.fichier] = self.html_blocs(s.blocs, popups)
            popups_sujets[s.fichier] = popups
        for s in self.l.sujets:
            popups_html = ''
            if popups_sujets[s.fichier]:
                parts = []
                for f in sorted(popups_sujets[s.fichier]):
                    if f in corps_sujets:
                        parts.append('<div class="contenu-surgissant" data-page="%s">%s</div>'
                                     % (f, corps_sujets[f]))
                popups_html = ('<div id="surgissants" hidden data-fermer="%s">\n%s\n</div>\n'
                               % (self.lib['fermer'], '\n'.join(parts)))
            prec, suiv = voisins.get(s.fichier, (None, None))
            open(os.path.join(self.sortie, s.fichier), 'w', encoding='utf-8').write(
                self.page(self.titre(s), corps_sujets[s.fichier], prec, suiv, popups_html))
        self.ecrit_index()

    def ecrit_index(self):
        mots = {}
        for s in self.l.sujets:
            for k in s.notes.get('K', []):
                for mot in k.split(';'):
                    mot = mot.strip()
                    if mot:
                        mots.setdefault(mot, []).append(s)
        def cle(m):
            return unicodedata.normalize('NFD', m.lower()).encode('ascii', 'ignore').decode()
        lignes = []
        for mot in sorted(mots, key=cle):
            sujets = []
            for s in mots[mot]:
                if s not in sujets:
                    sujets.append(s)
            if len(sujets) == 1:
                lignes.append('<li><a href="%s">%s</a></li>' % (sujets[0].fichier, html.escape(mot)))
            else:
                sous = ''.join('<li><a href="%s">%s</a></li>' % (s.fichier, html.escape(self.titre(s)))
                               for s in sujets)
                lignes.append('<li>%s<ul>%s</ul></li>' % (html.escape(mot), sous))
        corps = ('<h1>%s</h1>\n<p><input type="search" id="filtre-index" placeholder="…" '
                 'aria-label="%s"></p>\n<ul class="index">\n%s\n</ul>'
                 % (self.lib['titre_index'], self.lib['titre_index'], '\n'.join(lignes)))
        open(os.path.join(self.sortie, 'motscles.html'), 'w', encoding='utf-8').write(
            self.page(self.lib['titre_index'], corps))


def lit_hpj(chemin):
    texte = open(chemin, encoding='cp1252', errors='replace').read()
    titre = re.search(r'^TITLE=(.*)$', texte, re.M)
    contenu = re.search(r'^CONTENTS=(.*)$', texte, re.M)
    carte = []
    m = re.search(r'\[MAP\](.*?)(?:\n\[|\Z)', texte, re.S)
    if m:
        for ligne in m.group(1).splitlines():
            p = ligne.split()
            if len(p) >= 2 and re.fullmatch(r'-?\d+|0x[0-9a-fA-F]+', p[1]):
                carte.append((p[0], int(p[1], 0)))
    return (titre.group(1).strip() if titre else ''), (contenu.group(1).strip() if contenu else ''), carte


def main():
    if len(sys.argv) != 3:
        print(__doc__)
        sys.exit(1)
    source, sortie = os.path.abspath(sys.argv[1]), os.path.abspath(sys.argv[2])
    rtf = [f for f in os.listdir(source) if f.lower().endswith('.rtf')]
    hpj = [f for f in os.listdir(source) if f.lower().endswith('.hpj')]
    if len(rtf) != 1 or len(hpj) != 1:
        sys.exit('il faut un seul .rtf et un seul .hpj dans ' + source)
    nom = os.path.splitext(rtf[0])[0]
    langue = 'en' if nom.upper().endswith('EN') else 'de' if nom.upper().endswith('DE') else 'fr'
    titre, contenu, carte = lit_hpj(os.path.join(source, hpj[0]))
    lecteur = Lecteur(open(os.path.join(source, rtf[0]), 'rb').read())
    if os.path.isdir(sortie):
        shutil.rmtree(sortie)
    e = Ecrivain(lecteur, source, sortie, langue, titre or nom, contenu)
    e.ecrit()
    manquants = []
    with open(os.path.join(sortie, 'contextes.txt'), 'w', encoding='utf-8') as f:
        f.write('# numéro d\'aide du programme → page (section [MAP] de %s.hpj)\n' % nom)
        for ctx, numero in sorted(carte, key=lambda x: x[1]):
            fichier = e.fichiers.get(ctx.lower())
            if fichier is None:
                manquants.append(ctx)
                continue
            f.write('%d %s\n' % (numero, fichier))
    print('%s : %d sujets, %d images, %d contextes%s%s' % (
        nom, len(lecteur.sujets), sum(1 for v in e.images.values() if v), len(carte),
        ', contextes sans sujet : ' + ' '.join(sorted(set(manquants))) if manquants else '',
        ', liens sans cible : ' + ' '.join(sorted(e.inconnus)) if e.inconnus else ''))


if __name__ == '__main__':
    main()
