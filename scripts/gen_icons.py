"""Génère la nouvelle identité visuelle de Dictée (édition Christus).
Icônes launcher (legacy + adaptive) et splash screens, thème « Nuit d'Abyssinie ».
"""
import io, os
import cairosvg
from PIL import Image, ImageDraw, ImageFilter, ImageFont

RES = '/home/z/my-project/apk_analysis/decoded/res'
PUB = '/home/z/my-project/apk_analysis/decoded/assets/public'

AMBER1, AMBER2 = '#FFC554', '#FF6B3D'
VIOLET = '#7C5CFF'
IVORY = '#F3EFE7'
DARK1, DARK2 = '#1D1533', '#0D0B14'

# ---------------------------------------------------------------- SVG source
GRAD = f'''<defs>
<linearGradient id="bg" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="{DARK1}"/><stop offset="1" stop-color="{DARK2}"/></linearGradient>
<linearGradient id="am" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="{AMBER1}"/><stop offset="1" stop-color="{AMBER2}"/></linearGradient>
<radialGradient id="vio" cx="0.12" cy="0.08" r="0.65"><stop offset="0" stop-color="{VIOLET}" stop-opacity="0.55"/><stop offset="1" stop-color="{VIOLET}" stop-opacity="0"/></radialGradient>
<radialGradient id="amb" cx="0.88" cy="0.95" r="0.6"><stop offset="0" stop-color="{AMBER1}" stop-opacity="0.30"/><stop offset="1" stop-color="{AMBER1}" stop-opacity="0"/></radialGradient>
</defs>'''

# Icône complète (512) — micro ambre + arcs sonores violets
MIC = '''
<rect x="216" y="112" width="80" height="148" rx="40" fill="url(#am)"/>
<path d="M176 216 v18 a80 80 0 0 0 160 0 v-18" fill="none" stroke="url(#am)" stroke-width="22" stroke-linecap="round"/>
<path d="M256 322 v46" stroke="{iv}" stroke-width="22" stroke-linecap="round"/>
<path d="M198 384 h116" stroke="{iv}" stroke-width="22" stroke-linecap="round"/>
<path d="M148 150 a120 120 0 0 1 30 -52" fill="none" stroke="{v}" stroke-width="14" stroke-linecap="round" opacity="0.85"/>
<path d="M364 150 a120 120 0 0 0 -30 -52" fill="none" stroke="{v}" stroke-width="14" stroke-linecap="round" opacity="0.85"/>
<path d="M128 196 a150 150 0 0 1 8 -56" fill="none" stroke="{v}" stroke-width="10" stroke-linecap="round" opacity="0.45"/>
<path d="M384 196 a150 150 0 0 0 -8 -56" fill="none" stroke="{v}" stroke-width="10" stroke-linecap="round" opacity="0.45"/>'''

ICON_SVG = f'''<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512">{GRAD}
<rect width="512" height="512" rx="115" fill="url(#bg)"/>
<rect width="512" height="512" rx="115" fill="url(#vio)"/>
<rect width="512" height="512" rx="115" fill="url(#amb)"/>
<rect x="9" y="9" width="494" height="494" rx="106" fill="none" stroke="#3A3153" stroke-width="4" opacity="0.7"/>
{MIC.format(iv=IVORY, v=VIOLET)}
</svg>'''

ICON_ROUND_SVG = ICON_SVG.replace('rx="115"', 'rx="256"').replace('rx="106"', 'rx="240"')

# Adaptive : background plein fond + glyph central (zone sûre ~40 %)
AD_BG_SVG = f'''<svg xmlns="http://www.w3.org/2000/svg" width="108" height="108" viewBox="0 0 108 108">{GRAD}
<rect width="108" height="108" fill="url(#bg)"/>
<rect width="108" height="108" fill="url(#vio)"/>
<rect width="108" height="108" fill="url(#amb)"/>
</svg>'''

AD_FG_SVG = f'''<svg xmlns="http://www.w3.org/2000/svg" width="108" height="108" viewBox="0 0 108 108">
<defs><linearGradient id="am" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="{AMBER1}"/><stop offset="1" stop-color="{AMBER2}"/></linearGradient></defs>
<rect x="46" y="27" width="16" height="30" rx="8" fill="url(#am)"/>
<path d="M36 54 v3 a18 18 0 0 0 36 0 v-3" fill="none" stroke="url(#am)" stroke-width="6.5" stroke-linecap="round"/>
<path d="M54 66 v7" stroke="{IVORY}" stroke-width="6.5" stroke-linecap="round"/>
<path d="M43 77 h22" stroke="{IVORY}" stroke-width="6.5" stroke-linecap="round"/>
<path d="M31 42 a26 26 0 0 1 6 -11" fill="none" stroke="{VIOLET}" stroke-width="3.5" stroke-linecap="round" opacity="0.9"/>
<path d="M77 42 a26 26 0 0 0 -6 -11" fill="none" stroke="{VIOLET}" stroke-width="3.5" stroke-linecap="round" opacity="0.9"/>
</svg>'''

def render(svg, w, h=None):
    return cairosvg.svg2png(bytestring=svg.encode(), output_width=w, output_height=h or w)

def save(svg, path, w):
    png = render(svg, w)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, 'wb') as f:
        f.write(png)
    print('écrit', path, w)

# ---------------------------------------------------------------- launcher PNGs
DPI = {'ldpi': 0.75, 'mdpi': 1, 'hdpi': 1.5, 'xhdpi': 2, 'xxhdpi': 3, 'xxxhdpi': 4}
for dpi, s in DPI.items():
    d = f'{RES}/mipmap-{dpi}'
    save(ICON_SVG, f'{d}/ic_launcher.png', round(48 * s))
    save(ICON_ROUND_SVG, f'{d}/ic_launcher_round.png', round(48 * s))
    save(AD_BG_SVG, f'{d}/ic_launcher_background.png', round(108 * s))
    save(AD_FG_SVG, f'{d}/ic_launcher_foreground.png', round(108 * s))

# Favicon webview : SVG textuel (même design)
with open(f'{PUB}/icon.svg', 'w') as f:
    f.write(ICON_SVG.replace('width="512" height="512"', 'width="34" height="34" viewBox="0 0 512 512"'))
print('écrit', f'{PUB}/icon.svg')

# ---------------------------------------------------------------- Splash (PIL)
F_HEAD = '/tmp/fonts/unbounded-var.ttf'
F_BODY = '/tmp/fonts/manrope-var.ttf'

def font(path, size, weight=None):
    f = ImageFont.truetype(path, size)
    if weight:  # variable font : on fixe l'épaisseur
        try:
            f.set_variation_by_axes([weight])
        except Exception:
            pass
    return f

def splash(w, h):
    im = Image.new('RGB', (w, h), DARK2)
    dr = ImageDraw.Draw(im)
    # dégradé vertical
    for y in range(h):
        t = y / h
        r = int(0x1D + (0x0D - 0x1D) * t); g = int(0x15 + (0x0B - 0x15) * t); b = int(0x33 + (0x14 - 0x33) * t)
        dr.line([(0, y), (w, y)], fill=(r, g, b))
    # halos
    glow = Image.new('RGB', (w, h), (0, 0, 0))
    gd = ImageDraw.Draw(glow)
    s = min(w, h)
    gd.ellipse([-s*0.55, -s*0.45, s*0.5, s*0.35], fill=(90, 66, 190))
    gd.ellipse([w - s*0.5, h - s*0.5, w + s*0.6, h + s*0.4], fill=(150, 95, 40))
    glow = glow.filter(ImageFilter.GaussianBlur(s * 0.12))
    im = Image.blend(im, Image.blend(im, glow, 0.75), 0.55)
    dr = ImageDraw.Draw(im)

    unit = min(w, h)
    # icône centrée
    ic = Image.open(io.BytesIO(render(ICON_SVG, round(unit * 0.34)))).convert('RGBA')
    ix, iy = (w - ic.width) // 2, round(h * 0.24)
    im.paste(ic, (ix, iy), ic)

    cx, cy = w // 2, iy + ic.height + round(unit * 0.10)
    f_title = font(F_HEAD, round(unit * 0.115), weight=800)
    tb = dr.textbbox((0, 0), 'Dictée', font=f_title)
    dr.text((cx - (tb[2] - tb[0]) / 2 - tb[0], cy), 'Dictée', font=f_title, fill=IVORY)
    cy += (tb[3] - tb[1]) + round(unit * 0.055)

    f_tag = font(F_BODY, round(unit * 0.048), weight=600)
    tag = 'Entraîne-toi · Progresse · Réussis'
    tb2 = dr.textbbox((0, 0), tag, font=f_tag)
    dr.text((cx - (tb2[2] - tb2[0]) / 2 - tb2[0], cy), tag, font=f_tag, fill=(166, 159, 184))
    cy += (tb2[3] - tb2[1]) + round(unit * 0.045)

    f_ed = font(F_HEAD, round(unit * 0.038), weight=600)
    ed = 'ÉDITION CHRISTUS'
    tb3 = dr.textbbox((0, 0), ed, font=f_ed)
    # pilule ambre
    px, py = cx - (tb3[2] - tb3[0]) / 2, cy
    pad_x, pad_y = round(unit * 0.045), round(unit * 0.022)
    dr.rounded_rectangle([px - pad_x, py - pad_y, px + (tb3[2] - tb3[0]) + pad_x, py + (tb3[3] - tb3[1]) + pad_y + tb3[1] - tb3[1]],
                         radius=round(unit * 0.04), fill=(255, 180, 58))
    dr.text((px - tb3[0], py), ed, font=f_ed, fill=(27, 21, 38))
    return im

SPLASHES = {
    'drawable/splash.png': (320, 480),
    'drawable-port-ldpi': (240, 320), 'drawable-port-mdpi': (320, 480), 'drawable-port-hdpi': (480, 800),
    'drawable-port-xhdpi': (720, 1280), 'drawable-port-xxhdpi': (960, 1600), 'drawable-port-xxxhdpi': (1280, 1920),
    'drawable-land-ldpi': (320, 240), 'drawable-land-mdpi': (480, 320), 'drawable-land-hdpi': (800, 480),
    'drawable-land-xhdpi': (1280, 720), 'drawable-land-xxhdpi': (1600, 960), 'drawable-land-xxxhdpi': (1920, 1280),
}
for sub, (w, h) in SPLASHES.items():
    im = splash(w, h)
    for d in ({'drawable'} if sub == 'drawable/splash.png' else {sub, sub + '-night'}):
        p = f'{RES}/{d}/splash.png'
        os.makedirs(os.path.dirname(p), exist_ok=True)
        im.save(p)
        print('écrit', p, im.size)

# ---------------------------------------------------------------- colors.xml
import re
cp = f'{RES}/values/colors.xml'
c = open(cp).read()
c = c.replace('<color name="ic_launcher_background">#ffffffff</color>', '<color name="ic_launcher_background">#14101F</color>')
c = c.replace('<color name="colorAccent">#ffff4081</color>', '<color name="colorAccent">#FFB43A</color>')
c = c.replace('<color name="colorPrimary">#ff3f51b5</color>', '<color name="colorPrimary">#FFB43A</color>')
c = c.replace('<color name="colorPrimaryDark">#ff303f9f</color>', '<color name="colorPrimaryDark">#14101F</color>')
open(cp, 'w').write(c)
print('colors.xml mis à jour')
print('TERMINÉ')
