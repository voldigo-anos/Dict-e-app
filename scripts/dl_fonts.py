"""Parse Google Fonts CSS and download the latin-subset woff2 files."""
import re, urllib.request, pathlib

css = pathlib.Path('/tmp/fonts.css').read_text()
blocks = re.findall(r'@font-face\s*\{[^}]*\}', css)
wanted = {}
for b in blocks:
    fam = re.search(r"font-family:\s*'([^']+)'", b).group(1)
    url = re.search(r'url\((https://[^)]+)\)', b).group(1)
    ur = re.search(r'unicode-range:\s*([^;]+);', b).group(1)
    # latin subset = contains U+0000-00FF
    if 'U+0000-00FF' in ur:
        wanted[fam] = url  # variable font: same file for all weights

outdir = pathlib.Path('/home/z/my-project/apk_analysis/decoded/assets/public/fonts')
names = {'Unbounded': 'unbounded-var-latin.woff2', 'Manrope': 'manrope-var-latin.woff2'}
for fam, url in wanted.items():
    dest = outdir / names[fam]
    urllib.request.urlretrieve(url, dest)
    print(fam, url, '->', dest, dest.stat().st_size, 'bytes')
