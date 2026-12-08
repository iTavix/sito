// Commenti del sito iTavix — Cloudflare Worker (KV binding: "KV")
//  GET    /c?id=<post>                 elenco commenti del post [{k, n, t, d}]
//  GET    /n                           numero di commenti per post {id: n}
//  POST   /c {id, n, t, w}             nuovo commento (w = campo trappola per i bot, deve restare vuoto)
//  DELETE /c {id, k}                   elimina un commento: serve il token GitHub dell'Area riservata
//                                      (header Authorization: Bearer …) con permesso di scrittura su iTavix/sito
const ORIGINS = ['https://tavix.it', 'https://www.tavix.it', 'https://itavix.github.io'];
const REPO = 'iTavix/sito';
const MAX = 300;

function cors(origin, h = {}) {
  const ok = ORIGINS.includes(origin) || /^http:\/\/(localhost|127\.0\.0\.1)(:\d+)?$/.test(origin || '');
  return Object.assign(h, {
    'access-control-allow-origin': ok ? origin : ORIGINS[0],
    'access-control-allow-methods': 'GET,POST,DELETE,OPTIONS',
    'access-control-allow-headers': 'content-type,authorization',
    'vary': 'origin',
  });
}
const J = (data, status, origin) => new Response(JSON.stringify(data), { status: status || 200, headers: cors(origin, { 'content-type': 'application/json; charset=utf-8', 'cache-control': 'no-store' }) });
const pulisci = (s, max) => String(s || '').replace(/[\u0000-\u0009\u000B-\u001F\u007F]/g, '').replace(/\n{3,}/g, '\n\n').trim().slice(0, max);
const idOk = id => /^[A-Za-z0-9._-]{1,120}$/.test(id || '');

async function leggi(env, id) { return (await env.KV.get('c:' + id, 'json')) || []; }
async function conta(env, id, n) {
  const m = (await env.KV.get('conta', 'json')) || {};
  if (n) m[id] = n; else delete m[id];
  await env.KV.put('conta', JSON.stringify(m));
}
async function admin(req) {
  const a = req.headers.get('authorization') || '';
  if (!/^Bearer \S+$/.test(a)) return false;
  const r = await fetch('https://api.github.com/repos/' + REPO, { headers: { authorization: a, 'user-agent': 'itavix-commenti', accept: 'application/vnd.github+json' } });
  if (!r.ok) return false;
  const j = await r.json();
  return !!(j.permissions && j.permissions.push);
}

export default {
  async fetch(req, env) {
    const url = new URL(req.url), origin = req.headers.get('origin') || '';
    if (req.method === 'OPTIONS') return new Response(null, { headers: cors(origin) });
    try {
      if (url.pathname === '/n' && req.method === 'GET') return J((await env.KV.get('conta', 'json')) || {}, 200, origin);
      if (url.pathname !== '/c') return J({ err: 'not found' }, 404, origin);

      if (req.method === 'GET') {
        const id = url.searchParams.get('id');
        if (!idOk(id)) return J({ err: 'id' }, 400, origin);
        return J(await leggi(env, id), 200, origin);
      }

      const b = await req.json().catch(() => ({}));
      if (!idOk(b.id)) return J({ err: 'id' }, 400, origin);

      if (req.method === 'POST') {
        if (b.w) return J({ ok: true }, 200, origin); // bot: finge di aver salvato
        const n = pulisci(b.n, 40), t = pulisci(b.t, 1000);
        if (n.length < 2 || t.length < 2) return J({ err: 'vuoto' }, 400, origin);
        const ip = req.headers.get('cf-connecting-ip') || 'x';
        if (await env.KV.get('rl:' + ip)) return J({ err: 'presto' }, 429, origin);
        await env.KV.put('rl:' + ip, '1', { expirationTtl: 60 });
        const l = await leggi(env, b.id);
        if (l.length >= MAX) return J({ err: 'pieno' }, 400, origin);
        const c = { k: Date.now().toString(36) + crypto.getRandomValues(new Uint32Array(1))[0].toString(36), n, t, d: new Date().toISOString() };
        l.push(c);
        await env.KV.put('c:' + b.id, JSON.stringify(l));
        await conta(env, b.id, l.length);
        return J(c, 200, origin);
      }

      if (req.method === 'DELETE') {
        if (!(await admin(req))) return J({ err: 'auth' }, 403, origin);
        const l = (await leggi(env, b.id)).filter(c => c.k !== b.k);
        if (l.length) await env.KV.put('c:' + b.id, JSON.stringify(l)); else await env.KV.delete('c:' + b.id);
        await conta(env, b.id, l.length);
        return J({ ok: true }, 200, origin);
      }
      return J({ err: 'metodo' }, 405, origin);
    } catch (e) {
      return J({ err: 'server' }, 500, origin);
    }
  },
};
