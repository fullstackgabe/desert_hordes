"""Escurece só o marrom do pelo do Anúbis (ouro, aço, olhos e contorno ficam). Usuário 28/12.
Uso: /usr/bin/python3 tools/anubis_brown.py 0.78   (parte dos PNGs atuais: rodar de novo escurece mais; o original está no git)"""
import colorsys, glob, sys
from PIL import Image
K = float(sys.argv[1])
for f in glob.glob("characters/anubis/**/*.png", recursive=True):
    im = Image.open(f).convert("RGBA"); px = im.load()
    for y in range(im.height):
        for x in range(im.width):
            r, g, b, a = px[x, y]
            h, s, v = colorsys.rgb_to_hsv(r / 255, g / 255, b / 255)
            if a and 15 <= h * 360 <= 31 and 0.48 <= s <= 0.78 and v > 0.13:
                px[x, y] = (round(r * K), round(g * K), round(b * K), a)
    im.save(f)
