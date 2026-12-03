# pitli · landing

Landing pitli (**P**rocess **I**n **T**echnology, **L**ayered **I**ntelligence): jedna strona, izometryczne sceny 3D (Three.js z CDN), scroll prowadzi kamerę.

- Całość w `index.html`, bez builda i zależności.
- Podstrona `jak-to-dziala/index.html`: dwa procesy pracy z pitli (A: mapowanie i rundy, B: innowacje) w tym samym stylu. Ma własną kopię silnika scen, więc poprawkę silnika nanosi się w obu plikach.
- Podgląd lokalny: `hv index.html` albo dowolny serwer statyczny.
- Publikacja: GitHub Pages z gałęzi `main`, katalog główny. Adres: https://przemocny.github.io/pitli-landing/

## SEO i grafiki

- Meta, Open Graph, Twitter Card, JSON-LD i kanoniczny adres w `<head>` `index.html`. Przy zmianie domeny podmień adres `przemocny.github.io/pitli-landing` w `index.html`, `robots.txt`, `sitemap.xml` i `404.html`.
- Ikony (`favicon.ico`, `favicon.svg`, `apple-touch-icon.png`, `icon-*.png`) i `og.png` generuje `./narzedzia/grafiki.sh` (Chrome + Pillow). Źródła: `narzedzia/ikona.html`, `narzedzia/og.html`. Plików wynikowych nie poprawia się ręcznie.

## Do uzupełnienia

- Adres w przycisku demo (`mailto:kontakt@example.com`) to zaślepka.
- Liczby, pytania i tickety w scenach to przykłady.
