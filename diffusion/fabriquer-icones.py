#!/usr/bin/env python3
"""Fabrique les icônes de Géoplace à partir de logo/creem.gif.

    diffusion/fabriquer-icones.py

À relancer seulement si le logo change (Python avec Pillow et numpy) ; les fichiers produits
sont dans le dépôt, compiler Géoplace ne demande donc pas ce script :
  diffusion/linux/geoplace.png (256 points) et geoplace-16.png à geoplace-128.png ;
  src/Geoplace.res : l'icône du programme (toutes les tailles), le reste est conservé.
"""
import io
import struct
from pathlib import Path

import numpy as np
from PIL import Image, ImageFilter

RACINE = Path(__file__).resolve().parent.parent
TAILLES = (16, 24, 32, 48, 64, 128, 256)
RT_ICON, RT_GROUP_ICON = 3, 14


def logo():
    """Le logo centré dans un carré de 256 points, contour lissé (le GIF n'a pas de demi-transparence)."""
    source = Image.open(RACINE / "logo/creem.gif").convert("RGBA")
    source = source.crop(source.getbbox())
    carre = Image.new("RGBA", (256, 256))
    carre.paste(source, ((256 - source.width) // 2, (256 - source.height) // 2))
    pixels = np.array(carre).astype(float)
    opaque = pixels[..., 3] > 0
    # couleurs prolongées de 3 points au-delà du bord, pour que le lissage n'y mêle pas de blanc
    couleurs, connu = pixels[..., :3] * opaque[..., None], opaque.copy()
    for _ in range(3):
        somme, nombre = np.zeros_like(couleurs), np.zeros(connu.shape)
        for dy in (-1, 0, 1):
            for dx in (-1, 0, 1):
                somme += np.roll(couleurs * connu[..., None], (dy, dx), (0, 1))
                nombre += np.roll(connu, (dy, dx), (0, 1))
        nouveau = ~connu & (nombre > 0)
        couleurs[nouveau] = somme[nouveau] / nombre[nouveau][:, None]
        connu |= nouveau
    alpha = Image.fromarray((opaque * 255).astype("uint8")).resize((2048, 2048), Image.NEAREST)
    alpha = alpha.filter(ImageFilter.GaussianBlur(8)).point(lambda v: 255 if v > 127 else 0)
    alpha = np.array(alpha.resize((256, 256), Image.BOX))
    return Image.fromarray(np.dstack([couleurs, alpha]).clip(0, 255).astype("uint8"), "RGBA")


def reduire(image, taille):
    if taille == image.width:
        return image
    x = np.array(image).astype(float) / 255
    x[..., :3] *= x[..., 3:]
    plans = [np.array(Image.fromarray(x[..., i].astype("float32")).resize((taille, taille), Image.LANCZOS))
             for i in range(4)]
    alpha = plans[3].clip(0, 1)
    rvb = [np.where(alpha > 1 / 255, p / np.maximum(alpha, 1 / 255), 0).clip(0, 1) for p in plans[:3]]
    resultat = Image.fromarray((np.dstack(rvb + [alpha]) * 255 + .5).astype("uint8"), "RGBA")
    if taille <= 48:  # petites tailles un peu accentuées
        net = resultat.convert("RGB").filter(ImageFilter.UnsharpMask(.6, 60, 0))
        net.putalpha(resultat.getchannel("A"))
        resultat = net
    return resultat


def image_windows(image):
    """Une image d'icône Windows : PNG en 256 points, bitmap 32 bits et masque pour les autres."""
    t = image.width
    if t == 256:
        flux = io.BytesIO()
        image.save(flux, "PNG", optimize=True)
        return flux.getvalue()
    pixels = np.array(image)[::-1]
    ligne = (t + 31) // 32 * 4
    masque = np.zeros((t, ligne * 8), "uint8")
    masque[:, :t] = pixels[..., 3] == 0
    masque = np.packbits(masque, axis=1).tobytes()
    entete = struct.pack("<IiiHHIIiiII", 40, t, 2 * t, 1, 32, 0, t * t * 4 + len(masque), 0, 0, 0, 0)
    return entete + pixels[..., [2, 1, 0, 3]].tobytes() + masque


def ressource(type_, nom, donnees, indicateurs, langue):
    def ident(v):
        return struct.pack("<HH", 0xFFFF, v) if isinstance(v, int) else (v + "\0").encode("utf-16le")
    noms = ident(type_) + ident(nom)
    noms += b"\0" * (-len(noms) % 4)
    entete = noms + struct.pack("<IHHII", 0, indicateurs, langue, 0, 0)
    return struct.pack("<II", len(donnees), len(entete) + 8) + entete + donnees + b"\0" * (-len(donnees) % 4)


def remplacer_icone(chemin, images):
    """Remplace l'icône du fichier .res ; les autres ressources sont recopiées telles quelles."""
    ancien, p, garde, langue = chemin.read_bytes(), 0, [], 0
    while p < len(ancien):
        taille, entete = struct.unpack_from("<II", ancien, p)
        fin = p + entete + taille
        fin += -fin % 4
        marque, type_ = struct.unpack_from("<HH", ancien, p + 8)
        if marque == 0xFFFF and type_ in (RT_ICON, RT_GROUP_ICON):
            langue = struct.unpack_from("<H", ancien, p + entete - 10)[0]
        else:
            garde.append(ancien[p:fin].ljust(fin - p, b"\0"))
        p = fin
    groupe, icones = struct.pack("<HHH", 0, 1, len(images)), []
    for n, image in enumerate(images, 1):
        donnees, t = image_windows(image), image.width % 256
        groupe += struct.pack("<BBBBHHIH", t, t, 0, 0, 1, 32, len(donnees), n)
        icones.append(ressource(RT_ICON, n, donnees, 0x1010, langue))
    icones.append(ressource(RT_GROUP_ICON, "MAINICON", groupe, 0x1030, langue))
    chemin.write_bytes(garde[0] + b"".join(icones) + b"".join(garde[1:]))  # garde[0] : en-tête du format


maitre = logo()
images = [reduire(maitre, t) for t in TAILLES]
for image in images:
    suffixe = "" if image.width == 256 else f"-{image.width}"
    image.save(RACINE / f"diffusion/linux/geoplace{suffixe}.png", optimize=True)
remplacer_icone(RACINE / "src/Geoplace.res", images)
