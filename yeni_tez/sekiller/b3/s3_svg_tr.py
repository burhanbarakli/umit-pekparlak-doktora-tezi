import re, os, sys, html
from PIL import ImageFont
sys.stdout.reconfigure(encoding='utf-8')
os.chdir(r'C:\CODES\ümit abi')
SRC = 'dosyalar/06_UMIT_ABIDEN_GELENLER/2026-11-09_q3q4_sekiller_kimlik/sematik3.svg'
OUT = 'yeni_tez/sekiller/b3/s3_model_sematik_tr.svg'
os.makedirs(os.path.dirname(OUT), exist_ok=True)
s = open(SRC, encoding='utf8').read()

FONTS = {}
def width(txt, size):
    if size not in FONTS:
        FONTS[size] = ImageFont.truetype(r'C:\Windows\Fonts\arial.ttf', size)
    return FONTS[size].getlength(txt)

# metin -> (yeni metin, hizalama) ; hizalama: c = merkez sabit, r = sağ uç sabit
MAP = {
    'S1': ('Q1', 'c'), 'S2': ('Q2', 'c'), 'S3': ('Q3', 'c'), 'S4': ('Q4', 'c'),
    'cosfi': ('cos φ', 'c'), 'Grid1': ('Şebeke', 'c'), 'CL1': ('L2', 'c'),
    'L1 Core Loss Rp': ('L1 çekirdek kaybı Rp', 'c'),
    'EMC Core Loss R1_1': ('EMC çekirdek kaybı R1_1', 'c'),
    'EMC Core Loss R1_2': ('EMC çekirdek kaybı R1_2', 'c'),
    'EMC Core Loss R2_1': ('EMC çekirdek kaybı R2_1', 'c'),
    'EMC Core Loss R2_2': ('EMC çekirdek kaybı R2_2', 'c'),
    'EMC Common Mode Choke S1': ('EMC ortak mod bobini 1', 'c'),
    'EMC Common Mode Choke S3': ('EMC ortak mod bobini 2', 'c'),
    'DC Source R': ('DA kaynak direnci', 'r'),
    'DC Blocking Diode': ('DA engelleme diyodu', 'r'),
    'DC Güç': ('DA güç', 'c'),
    'AC Akım RMS': ('AA akım RMS', 'c'), 'AC Akım THD': ('AA akım THD', 'c'),
    'AC Aktif Güç': ('AA aktif güç', 'c'), 'AC Reaktif Güç': ('AA reaktif güç', 'c'),
    'AC Gerilim THD2': ('AA gerilim THD', 'c'),
    'Power': ('Güç', 'c'), 'Measurement': ('ölçümü', 'c'),
    'Sensor': ('sensörü', 'c'), 'Sensor1': ('sensörü', 'c'),
    'ANAHTARLAMA': ('Anahtarlama', 'c'),
    'Röle kontak direnci': ('Röle kontak direnci', 'c'),
}
degisen = []

def gruplar():
    # her <g ...> ... </g> içindeki <text> öğeleri (gruplar iç içe değil, düz dizilim)
    return list(re.finditer(r'<g ([^>]*)>((?:<text[^>]*>[^<]*</text>)+)</g>', s))

parcalar = []; tasinan = []; son = 0
for g in gruplar():
    attrs, body = g.group(1), g.group(2)
    tx = re.search(r'matrix\(1,0,0,1,([-\d.]+),([-\d.]+)\)', attrs)
    gx, gy = (float(tx.group(1)), float(tx.group(2))) if tx else (0, 0)
    texts = re.findall(r'(<text([^>]*)>([^<]*)</text>)', body)
    ham = [html.unescape(t[2]) for t in texts]
    yeni_body = body; sil = False; degisti = False
    for full, ta, content in texts:
        c = html.unescape(content).strip()
        size = float(re.search(r'font-size="([\d.]+)"', ta).group(1))
        x = float(re.search(r' x="([-\d.]+)"', ta).group(1))
        if c == 'Continuous':
            if 'fill="#000000"' in ta:          # Güç ölçümü bloğunun içindeki mod yazısı: V/P uçlarıyla çakışıyor
                yeni_body = yeni_body.replace(full, ''); degisti = True; degisen.append(('sil', c, gx, gy)); continue
            yeni, hz = 'Sürekli', 'c'          # powergui bloğu
        elif c == 'Current':
            yeni = 'DA akım' if gy < 550 else 'AA akım'; hz = 'c'
        elif c in MAP:
            yeni, hz = MAP[c]
        else:
            continue
        w0 = width(c, size); w1 = width(yeni, size)
        x1 = x + (w0 - w1) / 2 if hz == 'c' else x + (w0 - w1)
        ta1 = re.sub(r' textLength="[\d.]+"', '', ta)
        ta1 = re.sub(r' x="[-\d.]+"', ' x="%.3f"' % x1, ta1)
        yeni_body = yeni_body.replace(full, '<text%s>%s</text>' % (ta1, html.escape(yeni, quote=False)))
        degisti = True; degisen.append((c, yeni, round(gx + x1, 1), gy, round(gx + x1 + w1, 1)))
    if degisti:
        attrs1 = re.sub(r'clip-path="url\(#[^)]*\)"', 'clip-path="none"', attrs)
        yeni_body = yeni_body.replace('<text ', '<text class="ad" ')
        parcalar.append(s[son:g.start()]); tasinan.append('<g %s>%s</g>' % (attrs1, yeni_body)); son = g.end()
parcalar.append(s[son:])
s = ''.join(parcalar)
k = s.rfind('</g>')
s = s[:k] + ''.join(tasinan) + s[k:]

# Uzun etiketler tellerin üstünden geçtiğinde okunur kalsın diye beyaz hale (yalnız 3+ karakterli adlar)
s = s.replace('<defs>', '<style>text.ad{paint-order:stroke;stroke:#ffffff;stroke-width:3px;stroke-linejoin:round}</style><defs>', 1)

# Sol kenardaki uzayan etiketler için görüntü alanını genişlet
minx = min(d[2] for d in degisen if d[0] != 'sil')
pay = max(0, -minx + 6)
if pay:
    s = re.sub(r'viewBox="0 0 ([\d.]+) ([\d.]+)"', lambda m: 'viewBox="%.1f 0 %.1f %s"' % (-pay, float(m.group(1)) + pay, m.group(2)), s, count=1)
    s = re.sub(r'width="([\d.]+)mm"', lambda m: 'width="%.3fmm"' % (float(m.group(1)) * (1794 + pay) / 1794), s, count=1)
maxx = max(d[4] for d in degisen if d[0] != 'sil')
W0 = 1794 + pay
sag = max(0, maxx + 6 - 1794)
if sag:
    s = re.sub(r'viewBox="([-\d.]+) 0 ([\d.]+) ([\d.]+)"', lambda m: 'viewBox="%s 0 %.1f %s"' % (m.group(1), float(m.group(2)) + sag, m.group(3)), s, count=1)
    s = re.sub(r'width="([\d.]+)mm"', lambda m: 'width="%.3fmm"' % (float(m.group(1)) * (W0 + sag) / W0), s, count=1)
print('sag', sag)
open(OUT, 'w', encoding='utf8').write(s)
for d in degisen: print(d)
print('pay', pay, 'adet', len(degisen))
