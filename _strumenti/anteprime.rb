# Pagine per l'anteprima dei link condivisi: p/<id>/index.html (italiano) e p/<id>/en/index.html (inglese), più sitemap.xml.
# Ogni pagina ha copertina, titolo e testo per WhatsApp, Facebook, iMessage… e porta subito al post vero (?p=<id>#sezione).
# La lancia la GitHub Action .github/workflows/anteprime.yml a ogni modifica di dati/contenuti.json; non modificare a mano la cartella p/.
# Uso: ruby _strumenti/anteprime.rb        (dalla cartella del sito)
require 'json'
require 'cgi'
require 'fileutils'
SITO = 'https://tavix.it/'
PAG = {'Post' => 'galleria', 'LEGO Ideas' => 'lego-ideas', 'MOC' => 'rebrickable', 'Strumento' => 'strumenti'}
SENZA = {'it' => 'Su iTavix: MOC, progetti LEGO Ideas e novità dal mondo LEGO.', 'en' => 'On iTavix: MOCs, LEGO Ideas projects and news from the LEGO world.'}
VAI = {'it' => 'Apri il post su tavix.it', 'en' => 'Open the post on tavix.it'}
h = ->(s) { CGI.escapeHTML(s.to_s) }
riassunto = lambda do |s|
  s = s.to_s.gsub(/\s+/, ' ').strip
  s.size <= 200 ? s : s[0, 200].sub(/\s+\S*\z/, '').sub(/[\s,;:.–-]+\z/, '') + '…'
end
Dir.chdir(File.expand_path('..', __dir__))
post = JSON.parse(File.read('dati/contenuti.json', encoding: 'UTF-8')).select { |c| PAG[c['tipo']] && c['id'].to_s =~ /\A[A-Za-z0-9][A-Za-z0-9._-]*\z/ }
FileUtils.mkdir_p('p')
(Dir.children('p') - post.map { |c| c['id'] }).each { |v| FileUtils.rm_rf(File.join('p', v)) }

post.each do |c|
  id = c['id']
  fatta = Dir["p/#{id}/*.jpg"].min            # immagine larga 1200×630, preparata da anteprime.py
  img = SITO + (fatta || c['img'])
  %w[it en].each do |l|
    x = c[l] || c['it']
    dir = "p/#{id}" + (l == 'en' ? '/en' : '')
    FileUtils.mkdir_p(dir)
    vero = "?p=#{id}##{PAG[c['tipo']]}"
    testo = riassunto[x['d']]
    testo = SENZA[l] if testo.empty?
    pagina = <<~H
      <!DOCTYPE html>
      <html lang="#{l}">
      <head>
      <meta charset="utf-8">
      <meta name="viewport" content="width=device-width, initial-scale=1">
      <title>#{h[x['t']]} · iTavix</title>
      <meta name="description" content="#{h[testo]}">
      <meta property="og:site_name" content="iTavix">
      <meta property="og:type" content="article">
      <meta property="og:locale" content="#{l == 'en' ? 'en_GB' : 'it_IT'}">
      <meta property="og:title" content="#{h[x['t']]}">
      <meta property="og:description" content="#{h[testo]}">
      <meta property="og:url" content="#{SITO}#{dir}/">
      <meta property="og:image" content="#{h[img]}">
      <meta property="og:image:alt" content="#{h[x['t']]}">
      #{fatta ? %(<meta property="og:image:width" content="1200">\n<meta property="og:image:height" content="630">\n) : ''}<meta name="twitter:card" content="summary_large_image">
      <link rel="canonical" href="#{SITO}?p=#{id}">
      <link rel="icon" type="image/png" sizes="32x32" href="/favicon-32.png">
      <link rel="apple-touch-icon" sizes="180x180" href="/apple-touch-icon.png">
      <script>
      try { if (document.referrer && new URL(document.referrer).host !== location.host) sessionStorage.setItem('itavix-ref', document.referrer); } catch (e) {}
      location.replace('/?p=#{id}' + (location.search ? '&' + location.search.slice(1) : '') + '##{PAG[c['tipo']]}');
      </script>
      <style>:root{color-scheme:light dark}body{margin:0;background:light-dark(#f2f2f7,#000);color:light-dark(#1d1d1f,#f5f5f7);font:17px/1.5 -apple-system,system-ui,sans-serif}main{max-width:560px;margin:0 auto;padding:24px}img{width:100%;border-radius:20px}a{color:inherit;font-weight:600}</style>
      </head>
      <body><main><noscript><img src="/#{h[c['img']]}" alt=""><h1>#{h[x['t']]}</h1><p>#{h[testo]}</p></noscript><p><a href="/#{h[vero]}">#{VAI[l]}</a></p></main></body>
      </html>
    H
    file = "#{dir}/index.html"
    File.write(file, pagina) unless File.exist?(file) && File.read(file, encoding: 'UTF-8') == pagina
  end
end

giorno = ->(c) { c['data'] || c['id'][/\A\d{4}-\d\d-\d\d/] }
righe = ["  <url><loc>#{SITO}</loc></url>"] + post.map { |c| "  <url><loc>#{SITO}?p=#{c['id']}</loc>#{giorno[c] ? "<lastmod>#{giorno[c]}</lastmod>" : ''}</url>" }
File.write('sitemap.xml', %(<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n#{righe.join("\n")}\n</urlset>\n))
puts "#{post.size} post"
