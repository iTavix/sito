# Sito iTavix — galleria

Sito vetrina del brand iTavix (LEGO, Instagram @itavix_bricks). Nato come artifact su claude.ai:
https://claude.ai/artifact/NDDxWbXxkmyKw31NFoVWuF

## Struttura
- `index.html` — tutto il sito: HTML, CSS e JS in un unico file, niente build step
- `logo.png` (hero) e `logo-sm.png` (barra in alto) — logo iTavix, sfondo trasparente
- `post/*.jpg` — immagini dei post Instagram (1080×1350, JPEG q80)
- Icone: logo iTavix dell'ebook (`logo-emblema.png`, copia di `ebook/copertina/logo_itavix.png`) impaginato in `icon-sorgente.html` su fondo scuro. `icon-512.png` = render Chrome headless 512×512, poi `sips -z` per `icon-192.png` e `apple-touch-icon.png` (180); le favicon 16/32 vengono da `icon-sorgente.html#mini` (solo i quattro quadrati). `manifest.webmanifest` per la schermata Home
- Sezioni `#lego-ideas` e `#rebrickable`: i progetti sono nell'oggetto `PROFILI` (URL + testi it/en)

## Convenzioni
- Vanilla JS, nessun framework, nessun build step; font di sistema Apple con fallback Inter (Google Fonts)
- Stile iOS 27 / Liquid Glass: classe `.glass` (blur + saturate, bordo chiaro, highlight interno), raggi grandi, capsule
- Chiaro/scuro automatico con `light-dark()`; rispetta `prefers-reduced-motion` e `prefers-reduced-transparency`
- Bilingue IT/EN: testi della pagina nell'oggetto `T`, contenuti della galleria nell'array `CONTENUTI` (campi `it` e `en`)
- Su mobile (<700px) il menu diventa una tab bar in vetro in basso; i post si aprono come foglio dal basso
- Modifiche mirate: non toccare ciò che non è stato chiesto

## Aggiungere un contenuto
Aggiungi un oggetto a `CONTENUTI` con `id` unico, `tipo` (Post | LEGO Ideas | Strumento | Articolo, mostrato come "Ebook"),
`img` (obbligatoria: `post/` per i post IG, `img/` per il resto, JPEG q80), `fit:'contain'` per foto orizzontali o copertine,
`link` facoltativo e i testi `it`/`en` (`t`, `d`, `tag`). Niente immagini segnaposto: ogni scheda usa l'immagine vera del progetto.

## Chi può modificare
Il sito è statico (GitHub Pages): i visitatori non possono cambiare nulla. Si modifica solo scrivendo nel repository,
cosa che può fare solo il proprietario dell'account GitHub. La vecchia modifica testi via `claude.use('db')` è stata tolta.

## Immagini dei progetti
- Ideas: copertine dei caroselli IG (`lego_*_ig/POST_IG_con_scritte/01_cover.png`) o immagine principale della pagina Ideas
  (il CDN `ideascdn.lego.com` risponde 403 a curl senza User-Agent/Referer da browser)
- Rebrickable: `cdn.rebrickable.com/media/thumbs/mocs/<moc>/<file>/1000x800p.png` (URL letto dalla pagina dei MOC in Chrome)
- Strumenti: screenshot Chrome headless 432×540 a scala 2,5 (= 1080×1350)

## Da fare
- Post Mini Poinsettias: numero di pezzi da verificare (252 nel post, 232 sulla scatola)
