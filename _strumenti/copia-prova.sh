#!/bin/zsh
# Copia di prova servita in locale (senza Google Analytics, così le prove non finiscono nelle statistiche)
P=${1:?cartella di prova}
rsync -a --delete --exclude .git --exclude _strumenti --exclude _worker "${0:A:h:h}/" "$P/"
perl -pi -e "s/if \(attivo \|\| get\('itavix-sito-token'\)\) return;/return;/" "$P/index.html"
