import re, sys, subprocess, os, pymupdf
sys.stdout.reconfigure(encoding='utf-8')
svg, pdf = sys.argv[1], sys.argv[2]
s = open(svg, encoding='utf8').read()
w = float(re.search(r'width="([\d.]+)mm"', s).group(1)); h = float(re.search(r'height="([\d.]+)mm"', s).group(1))
body = s[s.find('<svg'):]
htm = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'svg2pdf_tmp.html')
open(htm, 'w', encoding='utf8').write(
    '<!doctype html><html><head><meta charset="utf-8"><style>@page{size:%.3fmm %.3fmm;margin:0}'
    'html,body{margin:0;padding:0}svg{display:block;width:%.3fmm;height:%.3fmm}</style></head><body>%s</body></html>' % (w, h, w, h, body))
tmp = pdf + '.tmp.pdf'
subprocess.run([r'C:\Program Files\Google\Chrome\Application\chrome.exe', '--headless=new', '--disable-gpu',
                '--no-pdf-header-footer', '--print-to-pdf=' + os.path.abspath(tmp), 'file:///' + htm.replace('\\', '/')],
               check=True, capture_output=True, timeout=120)
d = pymupdf.open(tmp)
print('sayfa', d.page_count, d[0].rect)
out = pymupdf.open(); out.insert_pdf(d, from_page=0, to_page=0); out.save(pdf, garbage=4, deflate=True)
d.close(); os.remove(tmp)
print('ok', pdf)
