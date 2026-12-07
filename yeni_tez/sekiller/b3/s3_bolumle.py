# Şekil 3.9 (s3_model_sematik_tr.svg) çiziminden üç vektör kesit üretir.
# Bölge çokgenleri 110 dpi önizleme pikselinde tanımlıdır (1 px = 0,8732 SVG birimi).
import re, os, sys, subprocess
sys.stdout.reconfigure(encoding='utf-8')
os.chdir(os.path.dirname(os.path.abspath(__file__)))
s = open('s3_model_sematik_tr.svg', encoding='utf8').read()
vb = [float(v) for v in re.search(r'viewBox="([^"]+)"', s).group(1).split()]
W_PX = 2077.0
k = vb[2] / W_PX
ic = s[s.find('>', s.find('<svg')) + 1: s.rfind('</svg>')]

BOLGELER = {
    's3_bolum_olcum': dict(
        poly=[(0, 0), (2077, 0), (2077, 285), (1190, 285), (1190, 320), (1140, 320), (1140, 515), (620, 515), (620, 440), (0, 440)],
        bbox=(88, 0, 1480, 515)),
    's3_bolum_guc_kati': dict(
        poly=[(0, 470), (620, 470), (620, 515), (1042, 515), (1042, 700), (1025, 700), (1025, 990), (0, 990)],
        bbox=(0, 470, 1042, 990)),
    's3_bolum_suzgec_anahtarlama': dict(
        poly=[(1190, 285), (2077, 285), (2077, 990), (1025, 990), (1025, 700), (1040, 700), (1040, 600), (1140, 600), (1140, 320), (1190, 320)],
        bbox=(1025, 285, 2077, 990)),
}
def u(x, y): return (x * k + vb[0], y * k + vb[1])
for ad, b in BOLGELER.items():
    pts = ' '.join('%.1f,%.1f' % u(x, y) for x, y in b['poly'])
    x0, y0 = u(b['bbox'][0], b['bbox'][1]); x1, y1 = u(b['bbox'][2], b['bbox'][3])
    m = 4
    x0, y0, x1, y1 = x0 - m, max(y0 - m, 0), x1 + m, min(y1 + m, vb[3])
    w, h = x1 - x0, y1 - y0
    svg = ('<?xml version="1.0" encoding="UTF-8"?><svg width="%.3fmm" height="%.3fmm" viewBox="%.1f %.1f %.1f %.1f" '
           'xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink">'
           '<defs><clipPath id="bolgekesit"><polygon points="%s"/></clipPath></defs>'
           '<g clip-path="url(#bolgekesit)">%s</g></svg>') % (w * 0.264583, h * 0.264583, x0, y0, w, h, pts, ic)
    open(ad + '.svg', 'w', encoding='utf8').write(svg)
    subprocess.run([sys.executable, '-W', 'ignore', sys.argv[1], ad + '.svg', ad + '.pdf'], check=True)
    print(ad, round(w), round(h))
