# Sito iTavix — galleria

Sito vetrina del brand iTavix (LEGO, Instagram @itavix_bricks). Nato come artifact su claude.ai:
https://claude.ai/artifact/NDDxWbXxkmyKw31NFoVWuF

## Struttura
- `index.html` — tutto il sito: HTML, CSS e JS in un unico file, niente build step
- Home: immagine casuale tra i progetti `LEGO Ideas` (funzione `eroe`, toccandola si apre il progetto); `logo.png` resta nel riquadro Chi sono, `logo-sm.png` nella barra in alto — logo iTavix, sfondo trasparente
- `post/*.jpg` — immagini dei post Instagram (1080×1350, JPEG q80)
- Icone: logo iTavix dell'ebook (`logo-emblema.png`, copia di `ebook/copertina/logo_itavix.png`) impaginato in `icon-sorgente.html` su fondo scuro. `icon-512.png` = render Chrome headless 512×512, poi `sips -z` per `icon-192.png` e `apple-touch-icon.png` (180); le favicon 16/32 vengono da `icon-sorgente.html#mini` (solo i quattro quadrati). `manifest.webmanifest` per la schermata Home

## Convenzioni
- Vanilla JS, nessun framework, nessun build step; font di sistema Apple con fallback Inter (Google Fonts)
- Stile iOS 27 / Liquid Glass: classe `.glass` (blur + saturate, bordo chiaro, highlight interno), raggi grandi, capsule
- Chiaro/scuro automatico con `light-dark()`; rispetta `prefers-reduced-motion` e `prefers-reduced-transparency`
- Bilingue IT/EN: testi della pagina nell'oggetto `T`, post della galleria in `dati/contenuti.json` (campi `it` e `en`)
- Contenuti LEGO + l'ebook "Human in the Loop" tra gli Strumenti (richiesta dell'utente 30/11/2026; il 28/11 l'ebook era stato tolto)
- Motion stile Apple (blocco MOTION nello script): titolo parola per parola, entrate a cascata con IntersectionObserver
  (classe `.rv` → `.in`, tolta dopo 2 s), logo hero che si allontana e riquadro contatti che si avvicina allo scroll.
  Nel pannello di anteprima di Claude la pagina risulta `hidden` e le transizioni restano ferme: verificare con i valori calcolati
- Struttura a pagine (richiesta dell'utente: sito con sezioni che si aprono al clic, non landing che scorre): ogni sezione è
  un `.page[data-page]` (home, galleria, lego-ideas, rebrickable, strumenti, chi-sono) mostrato in base a `location.hash` (funzione `vai`);
  la Home ha intestazione compatta + 5 riquadri (`T.tiles`, quinto campo 1 = immagine intera).
  Tutte le sezioni sono UNIFORMI (richiesta dell'utente): stessa testata `.phead` e stessa griglia di schede
  `.grid[data-tipo]` (Post | LEGO Ideas | MOC | Strumento) riempita da `render()` con i post di quel tipo.
  Il logo e ogni link interno riaprono la pagina anche se è già quella aperta. Link diretti tipo `itavix.github.io/sito/#rebrickable`
- Su mobile (<700px) il menu diventa una tab bar in vetro in basso (Home, Galleria, Ideas, MOC, Strumenti, Chi sono); i post si aprono come foglio dal basso
- Schede (`.card`) e riquadri della Home (`.tile`) in stile Apple Store (richiesta dell’utente): fondo pieno, immagine a filo in alto, fascia chiara sotto con occhiello (data · 2 tag), titolo grande in grassetto, sottotitolo grigio su una riga con i puntini (prima riga del testo). Pulsanti ovali `.btn` senza bordo. Immagini UNIFORMI (richiesta dell'utente): ogni sezione ha un solo formato di riquadro (4:5, MOC 5:4) e l'immagine lo riempie SEMPRE tutto, anche con `fit:'contain'` (che vale solo nel foglio del post): niente fondi bianchi né sfocati. Le immagini Rebrickable vanno ritagliate dai bordi bianchi (`sips -c`) prima di caricarle. Immagine del riquadro Link utili = composizione inclinata dei progetti veri (`img/link-utili.jpg`, 1200×900)
- Modifiche mirate: non toccare ciò che non è stato chiesto

## Post della galleria
`dati/contenuti.json`, un post per riga: `id` unico, `tipo` (Post | LEGO Ideas | MOC | Strumento), `img` (obbligatoria:
`post/` per i post IG, `img/` per il resto, JPEG q80), `fit:'contain'` per foto orizzontali, `imgs` facoltativo (tutte le slide di un carosello: la scheda mostra 1/N e il foglio
le fa sfogliare; `img` resta la copertina), `link` facoltativo (`btn` = {it,en} etichetta propria del pulsante; `link2` + `btn2` secondo pulsante, es. ebook: Amazon + quiz), `premio` facoltativo (nastro viola in angolo, es. "Grand Prize": su scheda, foglio e Home),
`video` facoltativo (`galleria/<id>/video-*.mp4|mov|webm`, caricato dal modulo Modifica: ultima slide del foglio, ▶ sulla scheda), testi `it`/`en` (`t`, `d`, `tag`).
`data` facoltativo (AAAA-MM-GG; per i post dell'app vale la data a inizio `id`): ogni sezione è ordinata dal più recente, i post senza data restano in fondo nell'ordine del file. Si imposta in Modifica e in Nuovo post (così si caricano post vecchi senza stravolgere l'ordine).
Niente immagini segnaposto: ogni scheda usa l'immagine vera del progetto. Il sito legge il file con `?v=` per saltare la cache di Pages.

## Link utili
Pagina `#link-utili`: post di `tipo` "Link" in `dati/contenuti.json` con `gruppo` (vota | social | kit | pab | istruzioni | download), `link`, `badge` e `img` facoltativi; `renderLink()` li mostra come elenco a gruppi (etichette in `T.lgr`), ogni riga apre il link. Presi dall'app link-in-bio itavix.github.io/links (repo iTavix/links, `config.js`), esclusi quelli già nel sito. Gruppi in colonne (CSS `columns`, niente vuoti tra le sezioni); niente più pulsante verso l'app dei link (richiesta dell'utente).
Nell'Area riservata: "＋ Nuovo link" e ✎ su ogni riga (finestra `#lk`: gruppo, titoli, descrizioni, link, etichetta; Salva/Elimina = un commit su `dati/contenuti.json`). I nuovi link vanno in fondo al loro gruppo.
Le MOC al femminile ("Le mie MOC", richiesta dell'utente).

Immagini dei link = miniature del Linktree dell'utente (linktr.ee/iTavixBricks, `img/link-<id>.jpg` 320×320); `img/link-utili.jpg` è una composizione inclinata delle stesse.

## Commenti e apertura dei post
- Foglio del post con sezione Commenti (`#cm`): Worker Cloudflare `itavix-commenti` (account Cloudflare dell'utente, sorgente `_worker/worker.js`, KV collegato come `KV`), URL in `CM_API`. Nome + testo, campo trappola `w`, 1 commento al minuto per IP. Con il token dell'Area riservata compare ✕: il Worker controlla col token che l'utente abbia scrittura su iTavix/sito. Deploy dall'editor del dashboard (pbcopy, ⌘A ⌘V, Deploy).
- Il clic su una scheda apre SEMPRE il post nel foglio dentro la pagina, anche su Mac/PC (richiesta dell'utente, 30/11/2026: niente nuove schede del browser). `?p=<id>#pagina` resta come link diretto a un post. Dal 26/12/2026 la barra mostra quel link finché il foglio è aperto (`barra()`, replaceState: non aggiunge voci alla cronologia) e il pulsante Condividi (`#lbs`) apre il menu di sistema su telefono e copia il link su computer.

## Area riservata (modifica dal sito)
Link "Area riservata" nel footer → si incolla un token GitHub fine-grained (solo repo iTavix/sito, Contents: read/write),
salvato in `localStorage` (`itavix-sito-token`) solo su quel dispositivo. Con il token ogni sezione mostra "＋ Nuovo post" (immagini dal dispositivo → JPEG 1080 → un commit Git Data API con
`galleria/<data-titolo>/NN.jpg` + scheda in cima a `dati/contenuti.json`, come l'app caroselli) e il foglio del post mostra Modifica/Elimina:
ogni azione è un commit via API contents su `dati/contenuti.json` (con `sha`: se il file è cambiato altrove → errore, ricaricare).
Nel modulo Modifica le miniature del carosello hanno ✕ (↺ per annullare): al salvataggio `imgs`/`img` si aggiornano e i file tolti si cancellano se non usati altrove; resta sempre almeno un'immagine.
Eliminando un post si cancella anche la sua immagine, se non è usata altrove (PIL_IMG, riquadri della Home, altri post).
Ordine delle schede: "↕ Ordina" in ogni sezione → si trascinano le schede (pointer events, anche col dito, scorrimento automatico ai bordi) → "Salva ordine" scrive `ord` (0,1,2…) su tutte le schede della sezione; "Per data" toglie `ord`. In `diTipo` le schede con `ord` restano dove messe, quelle senza (post nuovi o vecchi caricati dopo) entrano per data prima della prima scheda più vecchia.
I visitatori senza token non vedono nulla di tutto questo e non possono scrivere: lo impedisce GitHub.

## Immagini dei progetti
- Ideas: copertine dei caroselli IG (`lego_*_ig/POST_IG_con_scritte/01_cover.png`) o immagine principale della pagina Ideas
  (il CDN `ideascdn.lego.com` risponde 403 a curl senza User-Agent/Referer da browser)
- Rebrickable: `cdn.rebrickable.com/media/thumbs/mocs/<moc>/<file>/1000x800p.png` (URL letto dalla pagina dei MOC in Chrome)
- Strumenti: screenshot Chrome headless 432×540 a scala 2,5 (= 1080×1350)

## Da fare
- Post Mini Poinsettias: numero di pezzi da verificare (252 nel post, 232 sulla scatola)

## Pubblicazione dall'app caroselli
Le immagini nuove arrivano su Pages 1–2 minuti dopo il commit: `ripiega()` (onerror delle immagini) le prende intanto da
`raw.githubusercontent.com/iTavix/sito/main/…`, così il post appena creato si vede subito completo.
L'app itavix.github.io/instagram_carousell_creator (repo iTavix/instagram_carousell_creator) carica `pubblica-sito.js`:
nella finestra "Slide Pronte!" il pulsante "Pubblica sul sito iTavix" fa UN commit (Git Data API) con le slide in
`galleria/<data-titolo>/NN.jpg` (JPEG 1080, q .82) e la scheda in cima a `dati/contenuti.json` (stesso token dell'Area riservata).

## Google Analytics
GA4 proprietà "Sito iTavix" (account Analytics dell'utente), ID misurazione `G-47XSELL898`, fuso Repubblica Dominicana. Blocco in fondo a `index.html` (prima di `</body>`): banner di consenso bilingue `#ck` mostrato SOLO con fuso orario europeo (richiesta dell'utente; fuori Europa GA parte subito), in Europa GA caricato SOLO dopo "Accetta" (scelta in localStorage `itavix-ga`), "Cookie" nel footer riapre il banner. Page_view manuali per sezione (`/sito/<pagina>`), `send_page_view:false`; nel pannello GA la misurazione avanzata "cambi di pagina basati sulla cronologia" va tenuta spenta per non contare doppio. Chi ha il token dell'Area riservata non viene tracciato.

## Statistiche (Area riservata)
In modalità modifica il footer mostra "📊 Statistiche": foglio `#st` con i dati GA4 (proprietà 566320524) letti dal browser con l'API Analytics Data (`batchRunReports` + `runRealtimeReport`). Accesso con l'account Google dell'utente via Google Identity Services (client OAuth web del progetto Cloud `itavix-statistiche`, origini itavix.github.io, tavix.it, www.tavix.it e localhost:8796, app in modalità Test con l'utente come unico utente di prova, scope analytics.readonly): nessuna chiave nel sito, `accounts.google.com/gsi/client` si carica solo in modalità modifica. Token in sessionStorage `itavix-ga-at`. Post aperti nel foglio = page_view `/sito/<sezione>/<id>` col titolo IT (evento `itavix-post` lanciato da `show()`), così la dashboard mostra i post più aperti.

## Veste natalizia (24–31/12/2026)
Si spegne da sola il 1° gennaio 2027 (`FINE` nello script in cima a `index.html`, ora del visitatore). Prova: `?natale=1` accesa sempre, `?natale=0` spenta.
Comprende: colori invernali (`html.natale`), neve su canvas `#neve` dietro alle schede (più tenue nel tema scuro, ferma con "Riduci movimento"), cappello SVG infilato di sbieco sulla "X" del logo nella barra (scelta dell'utente: niente lucine; `logo-sm.png` resta l'originale), titolo "Buone feste…" e progetti natalizi (`NATALIZI`) nell'immagine grande della Home.
