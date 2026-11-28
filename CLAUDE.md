# Sito iTavix — galleria

Sito vetrina del brand iTavix (LEGO, Instagram @itavix_bricks). Nato come artifact su claude.ai:
https://claude.ai/artifact/NDDxWbXxkmyKw31NFoVWuF

## Struttura
- `index.html` — tutto il sito: HTML, CSS e JS in un unico file, niente build step
- `logo.png` (hero) e `logo-sm.png` (barra in alto) — logo iTavix, sfondo trasparente
- `post/*.jpg` — immagini dei post Instagram (1080×1350, JPEG q80)

## Convenzioni
- Vanilla JS, nessun framework, nessun build step; font di sistema Apple con fallback Inter (Google Fonts)
- Stile iOS 27 / Liquid Glass: classe `.glass` (blur + saturate, bordo chiaro, highlight interno), raggi grandi, capsule
- Chiaro/scuro automatico con `light-dark()`; rispetta `prefers-reduced-motion` e `prefers-reduced-transparency`
- Bilingue IT/EN: testi della pagina nell'oggetto `T`, contenuti della galleria nell'array `CONTENUTI` (campi `it` e `en`)
- Su mobile (<700px) il menu diventa una tab bar in vetro in basso; i post si aprono come foglio dal basso
- Modifiche mirate: non toccare ciò che non è stato chiesto

## Aggiungere un contenuto
Aggiungi un oggetto a `CONTENUTI` con `id` unico, `tipo` (Post | LEGO Ideas | Strumento | Articolo),
`img` (es. `post/nome.jpg`) oppure `colori` per l'anteprima disegnata, e i testi `it`/`en` (`t`, `d`, `tag`).

## Nota sulla modifica dei testi dal sito
Il pulsante "Modifica" usa `claude.use('db')`, che esiste solo dentro gli artifact di claude.ai.
Fuori da lì (file locale, GitHub Pages) la funzione si spegne da sola e il sito mostra i testi di `CONTENUTI`.
Per pubblicare su GitHub Pages i testi vanno modificati direttamente in `CONTENUTI`.

## Da fare
- Schede LEGO Ideas, Strumenti e Articoli: testi e anteprime ancora di esempio
- Post Mini Poinsettias: numero di pezzi da verificare (252 nel post, 232 sulla scatola)
