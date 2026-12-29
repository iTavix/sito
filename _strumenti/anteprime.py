# Immagini larghe 1200×630 per le anteprime dei link: la copertina intera al centro, le slide vicine più scure ai lati.
# (WhatsApp e Facebook tagliano le copertine verticali: così il titolo si legge sempre, anche nel riquadro quadrato.)
# Il nome del file dipende dalle immagini usate: si rifà solo ciò che è cambiato e le app non mostrano una copia vecchia.
# La lancia la GitHub Action (Pillow non c'è sul Mac). Uso: python3 _strumenti/anteprime.py
import hashlib, json, os, re
from PIL import Image, ImageEnhance, ImageOps, ImageStat

VERSIONE = b'1'
W, H = 1200, 630
os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))

def apri(p):
    im = Image.open(p)
    im = ImageOps.exif_transpose(im).convert('RGB')
    k = min(H / im.height, W / im.width)
    return im.resize((round(im.width * k), round(im.height * k)), Image.LANCZOS)

nuove = 0
for c in json.load(open('dati/contenuti.json', encoding='utf-8')):
    pid = str(c.get('id', ''))
    if c.get('tipo') not in ('Post', 'LEGO Ideas', 'MOC', 'Strumento') or not re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9._-]*', pid):
        continue
    altre = [p for p in c.get('imgs') or [] if p != c.get('img')]
    usate = [p for p in [c.get('img')] + altre[:2] if p and os.path.isfile(p)]
    if not usate or usate[0] != c.get('img'):
        continue
    d = hashlib.sha1(VERSIONE)
    for p in usate:
        d.update(open(p, 'rb').read())
    cart, nome = os.path.join('p', pid), d.hexdigest()[:10] + '.jpg'
    vecchie = [f for f in os.listdir(cart) if f.endswith('.jpg')] if os.path.isdir(cart) else []
    if nome not in vecchie:
        try:
            cop = apri(usate[0])
            medio = ImageStat.Stat(cop).mean
            tela = Image.new('RGB', (W, H), tuple(round(v * .16) for v in medio))
            x, y = (W - cop.width) // 2, (H - cop.height) // 2
            lati = [apri(p) for p in usate[1:]]
            if len(lati) == 1:
                lati *= 2
            for k, im in enumerate(lati):      # destra = slide 2, sinistra = slide 3
                im = ImageEnhance.Brightness(im).enhance(.42)
                tela.paste(im, (x + cop.width + 6 if k == 0 else x - 6 - im.width, (H - im.height) // 2))
            tela.paste(cop, (x, y))
            os.makedirs(cart, exist_ok=True)
            tela.save(os.path.join(cart, nome), quality=80, optimize=True, progressive=True)
            nuove += 1
        except Exception as e:                 # immagine illeggibile: resta la copertina com'è, il resto va avanti
            print('saltata', pid, e)
            continue
    for f in vecchie:
        if f != nome:
            os.remove(os.path.join(cart, f))
print(nuove, 'immagini nuove')
