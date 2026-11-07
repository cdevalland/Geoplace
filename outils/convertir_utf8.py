#!/usr/bin/env python3
"""Conversion des sources Delphi d'origine en UTF-8 (phase 3 du portage).

Règle de décodage, établie par analyse de tous les octets non ASCII des sources :
- les chaînes, les commentaires et le reste sont en CP1252 (Windows) ;
- exception, pour les seuls fichiers hérités de DOS (FICHIERS_DOS) : dans les COMMENTAIRES, les
  octets 0x80 à 0x9F sont en CP850 (0x82 = é, 0x85 = à, 0x8A = è, 0x93 = ô…). Dans les CHAÎNES,
  ces mêmes octets sont des marqueurs internes CP1252 ('•', '†', '‡'…) et restent en CP1252.
  Ailleurs, les commentaires sont en CP1252 (EcritMath y cite '†', geTest y écrit « … ») ;
- il n'y a aucun octet non ASCII dans le code hors chaînes et commentaires (vérifié : erreur sinon).

Les fins de ligne et les octets de contrôle (#$13 dans deux chaînes) sont conservés tels quels.
Un fichier déjà en UTF-8 valide et contenant des caractères non ASCII est signalé et laissé intact.

Usage : convertir_utf8.py [--verifier] fichier...
"""
import sys


def segments(b):
    """Découpe des octets Pascal en (genre, octets) : 'code', 'str' ('...'), 'com' ({ }, (* *), //)."""
    i, n, out, start = 0, len(b), [], 0

    def push(k, a, z):
        if z > a:
            out.append((k, b[a:z]))

    while i < n:
        c = b[i]
        if c == 0x27:  # '
            j = i + 1
            while j < n:
                if b[j] == 0x27:
                    if j + 1 < n and b[j + 1] == 0x27:
                        j += 2
                        continue
                    break
                if b[j] in (0x0A, 0x0D):  # chaîne non fermée en fin de ligne
                    j -= 1
                    break
                j += 1
            push('code', start, i)
            push('str', i, j + 1)
            i = start = j + 1
        elif c == 0x7B:  # {
            j = b.find(b'}', i + 1)
            j = n - 1 if j < 0 else j
            push('code', start, i)
            push('com', i, j + 1)
            i = start = j + 1
        elif c == 0x28 and i + 1 < n and b[i + 1] == 0x2A:  # (*
            j = b.find(b'*)', i + 2)
            j = n - 2 if j < 0 else j
            push('code', start, i)
            push('com', i, j + 2)
            i = start = j + 2
        elif c == 0x2F and i + 1 < n and b[i + 1] == 0x2F:  # //
            j = i
            while j < n and b[j] not in (0x0A, 0x0D):
                j += 1
            push('code', start, i)
            push('com', i, j)
            i = start = j
        else:
            i += 1
    push('code', start, n)
    return out


FICHIERS_DOS = {'arbana.pas', 'desexp.pas', 'evana.pas', 'partiesr.pas'}


def decode_octet(x, genre, dos):
    if x < 0x80:
        return chr(x)
    if dos and genre == 'com' and x < 0xA0:
        return bytes([x]).decode('cp850')
    return bytes([x]).decode('cp1252')  # lève UnicodeDecodeError sur 0x81, 0x8D, 0x8F, 0x90, 0x9D


def convertir_pascal(b, nom):
    dos = nom.replace('\\', '/').split('/')[-1].lower() in FICHIERS_DOS
    morceaux = []
    for genre, s in segments(b):
        if genre == 'code' and any(x >= 0x80 for x in s):
            raise ValueError(f"{nom} : octet non ASCII hors chaîne et commentaire")
        morceaux.append(''.join(decode_octet(x, genre, dos) for x in s))
    return ''.join(morceaux)


def est_utf8_non_ascii(b):
    try:
        b.decode('utf-8')
    except UnicodeDecodeError:
        return False
    return any(x >= 0x80 for x in b)


def main(args):
    verifier = '--verifier' in args
    fichiers = [a for a in args if a != '--verifier']
    for nom in fichiers:
        b = open(nom, 'rb').read()
        if all(x < 0x80 for x in b):
            continue
        if est_utf8_non_ascii(b):
            print(f"déjà en UTF-8, laissé intact : {nom}")
            continue
        if nom.lower().endswith(('.pas', '.dpr', '.inc')):
            texte = convertir_pascal(b, nom)
        else:
            texte = b.decode('cp1252')
        sortie = texte.encode('utf-8')
        if verifier:
            print(f"à convertir : {nom}")
        else:
            with open(nom, 'wb') as f:
                f.write(sortie)
            print(f"converti : {nom}")


if __name__ == '__main__':
    main(sys.argv[1:])
