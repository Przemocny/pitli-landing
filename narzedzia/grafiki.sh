#!/bin/bash
# Generuje grafiki strony: ikony PNG/ICO, obraz Open Graph. Uruchom z korzenia repo: ./narzedzia/grafiki.sh
# Wymaga: Google Chrome, python3 z Pillow. Wynik nadpisuje pliki w korzeniu repo.
set -e
CH="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
R=$(cd "$(dirname "$0")/.." && pwd); N="$R/narzedzia"; T=$(mktemp -d)
zrzut() { perl -e 'alarm 90; exec @ARGV' "$CH" --headless=new --hide-scrollbars --default-background-color=00000000 --user-data-dir="$T/prof" --use-angle=swiftshader --enable-unsafe-swiftshader --virtual-time-budget=${VT:-3000} --force-device-scale-factor=${DSF:-1} --window-size=$2,$3 --screenshot="$4" "$1" >/dev/null 2>&1; }

# ikony: render 512 px (okno większe, bo headless Chrome ma minimalną szerokość), potem przycięcie i skalowanie
for w in plain pelna maska; do zrzut "file://$N/ikona.html?$w" 800 800 "$T/$w.png"; done
python3 - "$T" "$R" <<'PY'
import sys; from PIL import Image; T,R=sys.argv[1:]
w=lambda n: Image.open(f'{T}/{n}.png').convert('RGBA').crop((0,0,512,512))
p=w('plain'); p.save(f'{R}/favicon.ico', sizes=[(16,16),(32,32),(48,48)])
f=w('pelna')
for n,r in [('apple-touch-icon',180),('icon-192',192),('icon-512',512)]: f.convert('RGB').resize((r,r),Image.LANCZOS).save(f'{R}/{n}.png',optimize=True)
w('maska').convert('RGB').save(f'{R}/icon-maskable-512.png',optimize=True)
PY

# Open Graph: render sceny 03 bez interfejsu, potem karta z tekstem
python3 - "$R" "$N" <<'PY'
import sys; R,N=sys.argv[1:]
s=open(R+'/index.html').read()
s=s.replace('function celS() {','function celS() { if (window.__S != null) return window.__S;',1)
s=s.replace('</head>','<style>section.scena,header,.etykiety,svg#strzalki,nav,.nitka,#stany,.os,footer{visibility:hidden!important}</style><script>window.__S=4</script></head>',1)
open(R+'/_og.html','w').write(s)
PY
VT=6000 DSF=2 zrzut "file://$R/_og.html" 1200 630 "$N/og-scena.png"; rm -f "$R/_og.html"
VT=4000 zrzut "file://$N/og.html" 1200 630 "$T/og.png"
python3 -c "from PIL import Image; Image.open('$T/og.png').convert('RGB').save('$R/og.png', optimize=True)"
rm -rf "$T"; echo "gotowe: favicon.ico, apple-touch-icon.png, icon-192/512.png, icon-maskable-512.png, og.png"
