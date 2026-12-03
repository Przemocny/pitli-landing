# pitli-landing

Landing produktu pitli. Jeden plik `index.html` (HTML + CSS + JS, Three.js 0.170 przez importmap z CDN). Strona na GitHub Pages z `main`.

- Logo i favicon pochodzą z aplikacji `~/Projects/pitli` (`internal/serwer/web/index.html`). Fonty: Geist, Geist Mono (jak w aplikacji) + Newsreader do nagłówków.
- Motyw jasny „Precyzja” (tło `#F0EEE9`). Kolory 3D w `:root` (`--turkus`, `--procesy`, `--agenci`…), tekstowe warianty o kontraście ≥4.5:1 z sufiksem `-t`/`-tx`.
- Sceny: sekcje `section.scena` w kolejności; slajd `#s-nazwa` (akronim) nie ma numeru logicznego, mapowanie scrolla → scena w `logika()`.
- Push na `main` publikuje stronę — za zgodą PJ.
- Grafiki (ikony, `og.png`) poprawiasz w `narzedzia/` i regenerujesz `./narzedzia/grafiki.sh`, nie edytujesz PNG. Zmiana domeny: adres w `index.html`, `robots.txt`, `sitemap.xml`, `404.html`.
