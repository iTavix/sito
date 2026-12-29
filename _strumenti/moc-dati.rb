# Dati e immagini delle MOC, letti sulle pagine Rebrickable il 29/12/2026 (pezzi e numero MOC si ricavano già da testo e link).
# Si può rilanciare: lavora per id e NON riscrive un campo che c'è già (se iTavix lo ha cambiato dal sito, vale il suo).
# Uso: ruby _strumenti/moc-dati.rb dati/contenuti.json
require 'json'
file = ARGV[0] or abort 'manca il file'
dati = JSON.parse(File.read(file, encoding: 'UTF-8'))
due = ->(s) { {'it' => s.tr('.', ','), 'en' => s} }
NO = {'it' => 'non inclusa', 'en' => 'not included'}
MOC = {
  'dooms-fortress'     => {'misure' => due['21 × 21 × 44.5 cm']},
  'dooms-throne'       => {'misure' => due['25.6 × 20.8 × 22.7 cm'], 'minifig' => NO},
  'winter-town-hall'   => {'misure' => due['26.8 × 26.7 × 38.1 cm'], 'minifig' => {'it' => '5', 'en' => '5'}},
  'wsqk-radio'         => {'misure' => {'it' => 'Stazione 20,8 × 40 × 19,5 cm · torre 12,8 × 12,8 × 40,3 cm', 'en' => 'Station 20.8 × 40 × 19.5 cm · tower 12.8 × 12.8 × 40.3 cm'}},
  'upside-down'        => {'minifig' => {'it' => 'non inclusa', 'en' => 'not included'}},
  'fell-beast'         => {'minifig' => NO}
}
IMMAGINI = {'steam-train' => 3, 'pp-apartment' => 2, 'santas-post-office' => 1, 'cola-60282' => 3, 'upside-down' => 6, 'wsqk-radio' => 3}
trova = ->(k) { dati.find { |x| x['id'] == k } or abort "#{k}: post non trovato" }
MOC.each { |k, v| c = trova[k]; v.each { |campo, x| c[campo] ||= x } }
IMMAGINI.each { |k, n| c = trova[k]; c['imgs'] ||= [c['img']] + (2..n + 1).map { |i| format('galleria/%s/%02d.jpg', k, i) } }
File.write(file, "[\n" + dati.map { |x| '  ' + JSON.generate(x) }.join(",\n") + "\n]\n")
puts 'fatto'
