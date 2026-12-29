#!/bin/bash
# Lanciato dalla GitHub Action .github/workflows/anteprime.yml a ogni modifica di dati/contenuti.json.
# Rigenera p/ e sitemap.xml, salva con un commit e chiede a Pages di pubblicare: i commit fatti col GITHUB_TOKEN
# non fanno ripartire le Action (niente cicli), ma per lo stesso motivo Pages da sola non se ne accorge.
set -u
ramo=$GITHUB_REF_NAME
pip install --quiet --break-system-packages 'pillow>=11,<13' || exit 1
git config user.name 'anteprime-bot'
git config user.email '41898282+github-actions[bot]@users.noreply.github.com'
fatto=
for giro in 1 2 3; do
  python3 _strumenti/anteprime.py && ruby _strumenti/anteprime.rb || exit 1
  git add -A p sitemap.xml
  if git diff --cached --quiet; then echo 'Niente da cambiare'; exit 0; fi
  git commit --quiet -m 'Anteprime dei link aggiornate'
  if git push --quiet origin "HEAD:$ramo"; then fatto=1; break; fi
  # nel frattempo è arrivato un altro commit: si riparte da quello
  git fetch --quiet --depth 1 origin "$ramo" && git reset --quiet --hard FETCH_HEAD
done
[ -n "$fatto" ] || exit 1
for giro in 1 2 3 4; do
  gh api -X POST "repos/$GITHUB_REPOSITORY/pages/builds" && exit 0
  sleep 10
done
exit 1
