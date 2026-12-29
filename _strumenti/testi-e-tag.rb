# Sistema tag, titoli e testi dei post in dati/contenuti.json (29/12/2026).
# Si può rilanciare: lavora per id e tocca SOLO i post elencati, quindi i post aggiunti nel frattempo restano com'erano.
# Uso: ruby _strumenti/testi-e-tag.rb dati/contenuti.json
require 'json'
file = ARGV[0] or abort 'manca il file'
raw = File.read(file, encoding: 'UTF-8')
dati = JSON.parse(raw)

# inizio dell'id => [titolo it, titolo en, testo it, testo en]   (nil = non toccare)
TESTI = {
 '2026-12-29-lego-city-60543' => ['LEGO City 60543: la galleria del vento con l’Audi F1 in arrivo a marzo', 'LEGO City 60543 F1 Wind Tunnel with Audi F1 Race Car: coming in March',
  "274 pezzi, dai 6 anni, in uscita a marzo.\n\nCi sono un’auto da corsa F1 e una galleria del vento: l’auto si infila nella galleria per simulare il flusso d’aria con gli elementi che riproducono il vento. La postazione tecnica ha un pannello scorrevole che cambia schermata.\n\n3 personaggi inclusi: pilota Audi F1, tecnico F1 e un meccanico.\n\nFonte: buggyleaks",
  "274 pieces, ages 6+, March release.\n\nThe set includes an F1 race car and a wind tunnel: the car slides into the tunnel to simulate the airflow with wind elements. The tech booth has a sliding panel that switches between screens.\n\n3 characters included: Audi F1 driver, F1 technician and a mechanic.\n\nSource: buggyleaks"],
 '2026-12-25-lego-75494' => ['LEGO Star Wars 75494 Cloud City Ambush: aggiornamento', 'LEGO Star Wars 75494 Cloud City Ambush: update',
  "668 pezzi, dai 9 anni, in uscita il 1° aprile. Prezzo da annunciare.\n\nCon Lando, Han, Leia, Darth Vader, Boba Fett e R2-D2 in versione concept art.\n\nDue stanze collegabili tra loro: la sala da pranzo e la camera di congelamento nella grafite. Dovrebbe esserci anche un nuovo stampo per Han nella grafite.\n\nFonte: BrickTap",
  "668 pieces, ages 9+, April 1st release. Price to be announced.\n\nIncludes Lando, Han, Leia, Darth Vader, Boba Fett and concept art R2-D2.\n\nTwo connectible room modules: the dining room and the carbon freezing chamber. Said to include a new mold for Han in carbonite.\n\nSource: BrickTap"],
 '2026-12-22-lego-edition-43036' => ['LEGO Editions 43036 Lamine Yamal – Soccer Highlights: svelato ufficialmente', 'LEGO Editions 43036 Lamine Yamal – Soccer Highlights: officially revealed',
  '430 pezzi, 29,99 €, in uscita il 1° gennaio.', '430 pieces, €29.99, January 1st release.'],
 '2026-12-21-lego-67003' => ['LEGO Marvel 67003 Mech Battle, Doctor Doom vs. Thor: svelato ufficialmente', 'LEGO Marvel 67003 Mech Battle, Doctor Doom vs. Thor: officially revealed',
  '237 pezzi, 3 minifigure, 29,99 $, in uscita a gennaio.', '237 pieces, 3 minifigures, $29.99, January release.'],
 '2026-12-18-lego-50028' => ['LEGO 50028 Year of the Goat: l’omaggio svelato ufficialmente', 'LEGO 50028 Year of the Goat GWP: officially revealed',
  'In omaggio con una spesa di 70 € / 70 $ su LEGO.com, dal 21 al 31 gennaio 2027.', 'Free gift with purchase (GWP) when you spend $70 / €70 on LEGO.com, from January 21 to 31, 2027.'],
 '2026-12-15-lego-edition-43036' => ['LEGO Editions 43036 Lamine Yamal – Soccer Highlights: primo sguardo', 'LEGO Editions 43036 Lamine Yamal – Soccer Highlights: first look',
  "430 pezzi, 29,99 €, in uscita il 1° gennaio.\n\nFonte: Kohl's", "430 pieces, €29.99, January 1st release.\n\nSource: Kohl's"],
 '2026-12-12-lego-icons-lord' => ['LEGO Icons 11395 Oliphaunt Battle: lo sketch del set', 'LEGO Icons 11395 Oliphaunt Battle: a sketch of the set',
  "Dal Signore degli Anelli: 2.017 pezzi, 229,99 $, in uscita a febbraio.\n\nFonti: carter_bricks04 e brick.tap", "From The Lord of the Rings: 2,017 pieces, $229.99, February release.\n\nSources: carter_bricks04 and brick.tap"],
 '2026-12-11-lego-67003' => ['LEGO Marvel 67003 Mech Battle, Doctor Doom vs. Thor: primo sguardo', 'LEGO Marvel 67003 Mech Battle, Doctor Doom vs. Thor: first look',
  "237 pezzi, 3 minifigure, 29,99 $, in uscita a gennaio.\n\nFonte: Unibricks", "237 pieces, 3 minifigures, $29.99, January release.\n\nSource: Unibricks"],
 '2026-12-10-minifigures-lego-kung' => ['Le minifigure di Kung Fu Panda in LEGO Fortnite!', 'Kung Fu Panda minifigures in LEGO Fortnite!', 'Fonte: ashnflash', 'Source: ashnflash'],
 '2026-12-10-lego-marvel-67021' => ["LEGO Marvel 67021 Doctor Doom Collectors' Edition: svelato ufficialmente", "LEGO Marvel 67021 Doctor Doom Collectors' Edition: officially revealed",
  '1.421 pezzi, 1 minifigure esclusiva, 139,99 $, in uscita il 1° marzo.', '1,421 pieces, 1 exclusive minifigure, $139.99, March 1st release.'],
 '2026-12-09-lego-f1-43057' => ['LEGO F1 43057 Race Week Calendar 2027: svelato ufficialmente', 'LEGO F1 43057 Race Week Calendar 2027: officially revealed',
  '1.006 pezzi, 89,99 €, in uscita il 1° gennaio.', '1,006 pieces, €89.99, January 1st release.'],
 '2026-12-08-lego-ideas-update' => ['LEGO Ideas: due nuovi set in arrivo', 'LEGO Ideas: two new sets on the way',
  "21377 Sewing Machine: 1.814 pezzi, 200 $, in uscita il 1° febbraio\n21378 Amsterdam Canal: 2.524 pezzi, 200 $, in uscita il 1° marzo\n\nFonte: BrickTap", "21377 Sewing Machine: 1,814 pieces, $200, February 1st release\n21378 Amsterdam Canal: 2,524 pieces, $200, March 1st release\n\nSource: BrickTap"],
 '2026-12-07-lego-icons-11391' => ['LEGO Icons 11391 Clock Tower: svelato ufficialmente', 'LEGO Icons 11391 Clock Tower: officially revealed',
  '3.264 pezzi, 7 minifigure, 249,99 €, in uscita a gennaio.', '3,264 pieces, 7 minifigures, €249.99, January release.'],
 '2026-12-04-71056' => ['LEGO 71056 Hello Kitty & Friends: le minifigure in arrivo ad agosto 2027!', 'LEGO 71056 Hello Kitty & Friends CMF: coming in August 2027!', nil, nil],
 '2026-12-06-new-legodisney' => ['Un nuovo libro LEGO Disney in arrivo nel 2027!', 'A new LEGO Disney book has been officially unveiled for 2027!',
  "È stato svelato ufficialmente: l’uscita è prevista per il 2 settembre 2027.\n\nFonte: Imf_goat", "The book is expected to be released on September 2nd, 2027.\n\nSource: Imf_goat"],
 '2026-12-03-lego-art-31222' => ['LEGO Art 31222 Vincent van Gogh – Almond Blossom: primo sguardo', 'LEGO Art 31222 Vincent van Gogh – Almond Blossom: first look',
  "2.903 pezzi, 219,99 €, in uscita il 1° gennaio.\n\nFonte: liteninjago", "2,903 pieces, €219.99, January 1st release.\n\nSource: liteninjago"],
 '2026-12-03-lego-icons-french' => ['LEGO Icons French Bulldog Puppy: primo sguardo', 'LEGO Icons French Bulldog Puppy: first look',
  "1.417 pezzi, 139,99 $, in uscita il 1° gennaio.\n\nFonte: liteninjago", "1,417 pieces, $139.99, January 1st release.\n\nSource: liteninjago"],
 '2026-12-03-lego-f1-43057' => ['LEGO F1 43057 Race Week Calendar 2027: primo sguardo', 'LEGO F1 43057 Race Week Calendar 2027: first look',
  "1.006 pezzi, 89,99 €, in uscita il 1° gennaio.\n\nFonte: liteninjago", "1,006 pieces, €89.99, January 1st release.\n\nSource: liteninjago"],
 '2026-12-02-lego-40977' => ['LEGO 40977 Hearts of Love 2in1: svelato ufficialmente', 'LEGO 40977 Hearts of Love 2in1: officially revealed',
  '158 pezzi, 12,99 €, in uscita il 1° gennaio.', '158 pieces, €12.99, January 1st release.'],
 '2026-12-02-lego-technic-42248' => ['LEGO Technic 42248 Ferrari F80: svelato ufficialmente', 'LEGO Technic 42248 Ferrari F80: officially revealed',
  '2.689 pezzi, 269,99 €, in uscita il 1° gennaio.', '2,689 pieces, €269.99, January 1st release.'],
 '2026-12-02-some-polybags' => ['Le nuove polybag LEGO in arrivo a gennaio', 'New LEGO polybags arriving in January', nil, nil],
 '2026-12-02-two-new-lego-brickheadz' => ['Due nuovi set LEGO BrickHeadz: svelati ufficialmente', 'Two new LEGO BrickHeadz sets: officially revealed',
  "LEGO DC 40994 Batman, Robin, Batgirl e Joker: 482 pezzi, 39,99 €\nLEGO 40995 The Lord of the Rings, Heroes & Villains Figures: 530 pezzi, 39,99 €", "LEGO DC 40994 Batman, Robin, Batgirl & The Joker: 482 pieces, €39.99\nLEGO 40995 The Lord of the Rings, Heroes & Villains Figures: 530 pieces, €39.99"],
 '2026-12-02-lego-disney-43324' => ['LEGO Disney 43324 Lady and the Tramp: svelato ufficialmente', 'LEGO Disney 43324 Lady and the Tramp: officially revealed',
  '1.044 pezzi, 79,99 €, in uscita il 1° gennaio.', '1,044 pieces, €79.99, January 1st release.'],
 '2026-12-02-lego-cmf-series-30' => ['Minifigure LEGO Serie 30: svelate ufficialmente!', 'LEGO Minifigures Series 30: officially revealed!',
  "3,99 €, in uscita il 1° gennaio.\n\nSpring Elf, Kaïju, Neo Drifter, Treehouse Defender, Spa Customer, Champion Knight, Florist, Game Show Host, Bear Costume Fan, Agility Trainer, Gondolier e Cyber Samurai.", "€3.99, January 1st release.\n\nSpring Elf, Kaïju, Neo Drifter, Treehouse Defender, Spa Customer, Champion Knight, Florist, Game Show Host, Bear Costume Fan, Agility Trainer, Gondolier and Cyber Samurai."],
 '2026-12-01-lego-disney-43332' => ['LEGO Disney 43332 Zootopia, Nick e Judy da costruire: svelato ufficialmente', 'LEGO Disney 43332 Zootopia Buildable Nick & Judy: officially revealed',
  '560 pezzi, 59,99 €, in uscita il 1° marzo.', '560 pieces, €59.99, March 1st release.'],
 '2026-12-01-lego-icons-11392' => ['LEGO Icons 11392 Dune Shai-Hulud: le immagini ufficiali', 'LEGO Icons 11392 Dune Shai-Hulud: official images',
  '1.837 pezzi, 149,99 €, in uscita a gennaio 2027.', '1,837 pieces, €149.99, January 2027 release.'],
 '2026-12-01-the-new-lego-cutelings' => ['LEGO Cutelings: il nuovo tema svelato ufficialmente', 'LEGO Cutelings: the new theme is officially revealed',
  "Un tema nuovo e adorabile, con gli animali più teneri del mondo. In uscita a gennaio 2027, 19,99 € / 19,99 $ ciascuno.\n\n34101 Music Unicorn: 146 pezzi\n34102 Flower Bunny: 146 pezzi\n34103 Charlii, Trendy Cat: 135 pezzi\n34104 Adventure Puppy: 137 pezzi\n34105 Picnic Panda: 139 pezzi\n34106 Birthday Party Elephant: 149 pezzi",
  "A new and adorable theme featuring the cutest and sweetest animals in the world. January 2027 release, $19.99 / €19.99 each.\n\n34101 Music Unicorn: 146 pieces\n34102 Flower Bunny: 146 pieces\n34103 Charlii, Trendy Cat: 135 pieces\n34104 Adventure Puppy: 137 pieces\n34105 Picnic Panda: 139 pieces\n34106 Birthday Party Elephant: 149 pieces"],
 '2026-12-01-two-new-technics' => ['Due nuovi set LEGO Technic: svelati ufficialmente', 'Two new LEGO Technic sets: officially revealed',
  "In uscita a marzo.\n\n42249 Monster Jam Grave Digger Wheelie: 410 pezzi, 49,99 €\n42250 BMW M 1000 RR: 675 pezzi, 79,99 €", "March release.\n\n42249 Monster Jam Grave Digger Wheelie: 410 pieces, €49.99\n42250 BMW M 1000 RR: 675 pieces, €79.99"],
 '2026-12-01-four-new-marvel' => ['Quattro nuovi set LEGO Marvel: svelati ufficialmente', 'Four new LEGO Marvel sets: officially revealed',
  "In uscita il 1° gennaio.\n\n67001 Spider-Man vs. Demogoblin: 82 pezzi, 2 minifigure, 9,99 €\n67002 Scarlet Spider Mech vs. Lasher: 146 pezzi, 2 minifigure, 14,99 €\n67004 Epic Battle, Spider-Man vs. Green Goblin: 240 pezzi, 4 minifigure, 29,99 €\n67022 Spider-Man 3 Logo: 480 pezzi, 1 minifigure, 54,99 €",
  "January 1st release.\n\n67001 Spider-Man vs. Demogoblin: 82 pieces, 2 minifigures, €9.99\n67002 Scarlet Spider Mech vs. Lasher: 146 pieces, 2 minifigures, €14.99\n67004 Epic Battle, Spider-Man vs. Green Goblin: 240 pieces, 4 minifigures, €29.99\n67022 Spider-Man 3 Logo: 480 pieces, 1 minifigure, €54.99"],
 '2026-12-01-the-new-f1-sets' => ['I nuovi set LEGO F1: svelati ufficialmente', 'The new LEGO F1 sets: officially revealed',
  "43059 Cadillac MAC-26 F1 Car: 712 pezzi, 89,99 €\n43058 Ferrari SF-26 F1 Car: 740 pezzi, 89,99 €", "43059 Cadillac MAC-26 F1 Car: 712 pieces, €89.99\n43058 Ferrari SF-26 F1 Car: 740 pieces, €89.99"],
 '2026-11-30-some-new-lego-city' => ['Alcuni nuovi set LEGO City in arrivo a gennaio', 'Some new LEGO City sets coming in January',
  "60514 Rides, Garbage Recycling Truck: 62 pezzi, 9,99 €\n60526 F1 Alpine & Cadillac Race Cars: 99 pezzi, 19,99 €\n60527 F1 Pit Wall & Williams & Aston Martin F1 Race Cars: 528 pezzi, 59,99 €\n60528 F1 Truck with RB22, VCARB & Haas F1 Race Cars: 1.276 pezzi, 119,99 €\n60536 High Speed Electric Passenger Train: 1.205 pezzi, 179,99 €\n\nIn uscita a gennaio.\n\nFonte: liteninjago",
  "60514 Rides, Garbage Recycling Truck: 62 pieces, €9.99\n60526 F1 Alpine & Cadillac Race Cars: 99 pieces, €19.99\n60527 F1 Pit Wall & Williams & Aston Martin F1 Race Cars: 528 pieces, €59.99\n60528 F1 Truck with RB22, VCARB & Haas F1 Race Cars: 1,276 pieces, €119.99\n60536 High Speed Electric Passenger Train: 1,205 pieces, €179.99\n\nJanuary release.\n\nSource: liteninjago"],
 '2026-11-30-lego-star-wars-75464' => ["LEGO Star Wars 75464 Anakin Skywalker's Jedi Starfighter: uno sguardo più da vicino", "LEGO Star Wars 75464 Anakin Skywalker's Jedi Starfighter: a better look",
  "160 pezzi, 24,99 € / 29,99 $, in uscita il 1° gennaio.\n\nFonte: liteninjago", "160 pieces, €24.99 / $29.99, January 1st release.\n\nSource: liteninjago"],
 '2026-11-30-lego-harry-potter-76479' => ['LEGO Harry Potter 76479 Harry Meets Dobby: primo sguardo', 'LEGO Harry Potter 76479 Harry Meets Dobby: first look',
  "102 pezzi, 2 minifigure, 14,99 €, in uscita a gennaio 2027.\n\nFonte: liteninjago", "102 pieces, 2 minifigures, €14.99, January 2027 release.\n\nSource: liteninjago"],
 '2026-11-30-lego-76483' => ['LEGO Harry Potter 76483 First Year at Hogwarts Castle: primo sguardo', 'LEGO Harry Potter 76483 First Year at Hogwarts Castle: first look',
  "Dalla Pietra Filosofale: 773 pezzi, 7 minifigure, 99,99 € / 109,99 $, in uscita a gennaio 2027.\n\nFonte: liteninjago", "From the Philosopher's Stone: 773 pieces, 7 minifigures, €99.99 / $109.99, January 2027 release.\n\nSource: liteninjago"],
 '2026-11-29-lego-super-heroes-67004' => ['LEGO Marvel 67004 Epic Battle, Spider-Man vs. Green Goblin: primo sguardo', 'LEGO Marvel 67004 Epic Battle, Spider-Man vs. Green Goblin: first look',
  '240 pezzi, 4 minifigure, 29,99 $, in uscita a gennaio 2027.', '240 pieces, 4 minifigures, $29.99, January 2027 release.'],
 '2026-11-28-lego-botanicals-11518' => ['LEGO Botanicals 11518 Lovely Plants: le immagini ufficiali', 'LEGO Botanicals 11518 Lovely Plants: official images',
  "274 pezzi, 19,99 €, in uscita a gennaio 2027.\n\nFonte: liteninjago", "274 pieces, €19.99, January 2027 release.\n\nSource: liteninjago"],
 '2026-11-28-lego-brickheadz' => ['LEGO BrickHeadz: i set in arrivo a gennaio', 'LEGO BrickHeadz: the January wave',
  "40993 Hula Stitch ed Experiment 626 Stitch: 24,99 $\n40994 Batman, Robin, Batgirl e Joker: 39,99 $ (forse una confezione per i 10 anni di LEGO Batman Movie?)\n40995 Il Signore degli Anelli, con Gandalf il Bianco, Aragorn, il Re Stregone e Lurtz: 39,99 $\n\nFonte: BrickTap",
  "40993 Hula Stitch and Experiment 626 Stitch: $24.99\n40994 Batman, Robin, Batgirl and Joker: $39.99 (maybe a pack for the 10th anniversary of The LEGO Batman Movie?)\n40995 The Lord of the Rings, with Gandalf the White, Aragorn, the Witch-king and Lurtz: $39.99\n\nSource: BrickTap"],
 '2026-11-28-lego-architecture-21070' => ['LEGO Architecture 21070 Angkor Wat: in arrivo nel 2027', 'LEGO Architecture 21070 Angkor Wat: coming in 2027',
  "3.142 pezzi, 270 $, in uscita il 1° marzo.\n\nFonte: BrickTap", "3,142 pieces, $270, March 1st release.\n\nSource: BrickTap"],
 '2026-11-28-lego-icons-11392' => ['LEGO Icons 11392, il verme della sabbia di Dune: primo sguardo', 'LEGO Icons 11392, the Dune sandworm: first look',
  "1.837 pezzi, 149,99 €, in uscita a gennaio 2027.\n\nFonte: liteninjago", "1,837 pieces, €149.99, January 2027 release.\n\nSource: liteninjago"],
}

N = 'News'; M = ['Minifigure', 'Minifigures']
# inizio dell'id => tag (stringa = uguale nelle due lingue, coppia = [it, en])
TAG = {
 '2026-12-29-lego-city-60543' => [N, 'City', 'F1'],
 '2026-12-26-lego-january-2027' => [N, ['Guida', 'Guide']],
 '2026-12-26-lego-gifts-with' => [N, 'GWP', ['Guida', 'Guide']],
 '2026-12-25-lego-75494' => [N, 'Star Wars'],
 '2026-12-23-last-call' => [N, 'Star Wars', ['Guida', 'Guide']],
 '2026-12-22-lego-editions-soccer' => [N, 'Editions', M, 'Soccer'],
 '2026-12-22-lego-edition-43036' => [N, 'Editions', 'Soccer'],
 '2026-12-15-lego-edition-43036' => [N, 'Editions', 'Soccer'],
 '2026-12-21-lego-67003' => [N, 'Marvel', 'Doom'],
 '2026-12-11-lego-67003' => [N, 'Marvel', 'Doom'],
 '2026-12-12-lego-icons-lord' => [N, 'Icons', ['Il Signore degli Anelli', 'The Lord of the Rings']],
 '2026-12-11-lego-si-riprende' => [N, 'LEGOLAND', 'Gardaland'],
 '2026-12-10-il-destino' => [N, 'Marvel', 'Doom', M],
 '2026-12-10-minifigures-lego-kung' => [N, 'Fortnite', M],
 '2026-12-10-lego-marvel-67021' => [N, 'Marvel', 'Doom'],
 '2026-12-08-sweet-french' => ['MOC', ['Natale', 'Christmas'], 'Free'],
 '2026-12-07-lego-icons-11391' => [N, 'Icons'],
 '2026-12-04-71056' => [N, 'Hello Kitty', M],
 '2026-12-03-lego-art-31222' => [N, 'Art'],
 '2026-12-02-two-new-lego-brickheadz' => [N, 'BrickHeadz', 'DC', ['Il Signore degli Anelli', 'The Lord of the Rings']],
 '2026-12-02-lego-cmf-series-30' => [N, M],
 '2026-12-01-the-new-lego-cutelings' => [N, 'Cutelings'],
 '2026-12-01-four-new-marvel' => [N, 'Marvel'],
 '2026-11-30-lego-harry-potter-76479' => [N, 'Harry Potter'],
 '2026-11-30-lego-76483' => [N, 'Harry Potter'],
 '2026-11-29-lego-super-heroes' => [N, 'Marvel'],
 'poinsettias' => [N, 'GWP', 'Botanicals', 'Insiders'],
 'dune' => [N, 'Icons', 'Dune'],
 # MOC
 'dooms-fortress' => ['MOC', 'Marvel', ['Istruzioni', 'Instructions']],
 'dooms-throne' => ['MOC', 'Marvel', ['Istruzioni', 'Instructions']],
 'pp-apartment' => ['MOC', 'Marvel', ['Istruzioni', 'Instructions']],
 'winter-town-hall' => ['MOC', ['Natale', 'Christmas'], ['Istruzioni', 'Instructions']],
 'steam-train' => ['MOC', ['Natale', 'Christmas'], ['Istruzioni', 'Instructions']],
 'santas-post-office' => ['MOC', ['Natale', 'Christmas'], ['Istruzioni', 'Instructions']],
}
# sostituzioni puntuali: id => [[lingua, campo, prima, dopo], ...]   (pezzi letti sulle pagine Rebrickable il 29/12/2026)
PUNTI = {
 'steam-train' => [['it','d','decorazioni di Natale. MOC','decorazioni di Natale. 342 pezzi. MOC'],['en','d','Christmas decorations. MOC','Christmas decorations. 342 pieces. MOC']],
 'pp-apartment' => [['it','d','scale antincendio. MOC','scale antincendio. 802 pezzi. MOC'],['en','d','fire escapes. MOC','fire escapes. 802 pieces. MOC']],
 'santas-post-office' => [['it','d','girano intorno. MOC','girano intorno. 1.783 pezzi. MOC'],['en','d','running around it. MOC','running around it. 1,783 pieces. MOC']],
 'upside-down' => [['it','d','nel Sottosopra. Una','nel Sottosopra. 1.446 pezzi. Una'],['en','d','in the Upside Down. A','in the Upside Down. 1,446 pieces. A']],
 'winter-town-hall' => [['it','d','2549 pezzi','2.549 pezzi']],
}
trova = ->(k) { v = dati.select { |x| k =~ /^\d/ ? x['id'].start_with?(k) : x['id'] == k }; abort "#{k}: #{v.size} post" unless v.size == 1; v[0] }
TESTI.each { |k, (ti, te, di, de)| c = trova[k]; c['it']['t'] = ti if ti; c['en']['t'] = te if te; c['it']['d'] = di if di; c['en']['d'] = de if de }
TAG.each { |k, l| c = trova[k]; c['it']['tag'] = l.map { |g| Array(g)[0] }; c['en']['tag'] = l.map { |g| Array(g)[-1] } }
PUNTI.each { |k, l| c = trova[k]; l.each { |g, f, a, b| next if c[g][f].include?(b); abort "#{k}: testo non trovato" unless c[g][f].include?(a); c[g][f] = c[g][f].sub(a, b) } }

# titolo italiano tagliato a metà ("…Collectors' Edit"): titolo corto, il resto in testa al testo
c = trova['2026-12-10-il-destino']
if c['it']['t'].size > 60
  c['it']['t'] = "Destino non se n'è mai andato"
  c['en']['t'] = 'Doom never left'
  c['it']['d'] = "Cinque minifigure LEGO Doctor Doom in sette set, dal Daily Bugle del 2013 alla nuovissima Collectors' Edition.\n\n" + c['it']['d']
  c['en']['d'] = "Five LEGO Doctor Doom minifigures across seven sets, from 2013's Daily Bugle to the brand-new Collectors' Edition.\n\n" + c['en']['d']
end
# Sweet French Cart: il testo italiano era ripetuto due volte e rimandava alla "biografia" di Instagram; qui il link c'è già
c = trova['2026-12-08-sweet-french']
c['it']['d'] = "Aggiungi un po' di fascino francese al tuo Villaggio d'Inverno con questo dolce carretto: tenda a strisce verdi e bianche, vetrina piena di dolci e la minifigure del venditore.\n\nIl Sweet French Cart è in omaggio per chi acquista le istruzioni della Winter Town Hall. Il download contiene le istruzioni digitali per costruire il carretto."
c['en']['d'] = "Add a little French charm to your Winter Village with this sweet street cart: a green-and-white striped canopy, a display full of treats and a friendly vendor minifigure.\n\nThe Sweet French Cart is a complimentary gift for anyone who buys the Winter Town Hall building instructions. The download contains the digital building instructions for the cart."

# stesso formato del sito: un post per riga
File.write(file, "[\n" + dati.map { |x| '  ' + JSON.generate(x) }.join(",\n") + "\n]\n")
puts 'fatto'
