---
name: progressive-web-app
description: >-
  Implementa Progressive Web Apps (PWA) completas e instaláveis: Web App Manifest,
  Service Worker com cache offline (App Shell, cache-first/network-first/stale-while-revalidate),
  prompt de instalação, suporte a notificações push com VAPID e checklist de auditoria
  Lighthouse. Use quando o pedido envolver PWA, service worker, manifest.json, Web App Manifest,
  Workbox, "adicionar à tela inicial", suporte offline, estratégias de cache ou push notifications.
tags:
  - pwa
  - progressive-web-app
  - service-worker
  - web-manifest
  - workbox
  - offline-first
  - cache
  - push-notifications
  - vapid
  - frontend
  - mobile
tools:
  - Read
  - Write
  - Edit
  - Bash
---

# Progressive Web App (PWA)

## Visão Geral — 3 pilares obrigatórios

Toda PWA precisa dos três pilares juntos; faltando um, o navegador não considera o app instalável:

1. **HTTPS** — obrigatório em produção (Service Worker, Manifest avançado e Push só funcionam em contexto seguro). Exceção: `http://localhost` (e `127.0.0.1`) é tratado como seguro para desenvolvimento.
2. **Web App Manifest** (`manifest.json`) — identidade, ícones, `display: standalone` e metadados de instalação.
3. **Service Worker** (`sw.js`) — proxy programável entre app e rede: pré-cache do App Shell, estratégias de `fetch` e suporte offline.

## Quando Usar / Triggers

Use esta skill quando o usuário mencionar ou pedir:

- PWA / Progressive Web App
- Service Worker / `sw.js` / `navigator.serviceWorker`
- Manifesto web / `manifest.json` / `display: standalone`
- Workbox / `workbox-sw.js` / precaching
- "Adicionar à tela inicial" / instalação do app / `beforeinstallprompt`
- Suporte offline / Cache API / estratégias de cache
- Notificações push / Web Push / chaves VAPID / `PushManager`
- Auditoria PWA no Lighthouse

## Checklist de Entregas

| Arquivo | Obrigatório | Papel |
|---|---|---|
| `index.html` | sim | link do manifest, `theme-color`, meta tags iOS/Safari |
| `manifest.json` | sim | identidade, ícones, `display: standalone`, screenshots |
| `sw.js` | sim | ciclo de vida (install/activate) e estratégias de fetch |
| `app.js` | sim | registro do SW e captura do prompt de instalação |
| `offline.html` | sim | fallback exibido quando HTML falha sem rede |

Considere-os no mínimo cinco arquivos entregues; não entregue só o manifest "e o resto depois".

## Etapa 1 — `manifest.json`

```json
{
  "name": "Meu App",
  "short_name": "MeuApp",
  "start_url": "/",
  "scope": "/",
  "display": "standalone",
  "background_color": "#ffffff",
  "theme_color": "#0f766e",
  "icons": [
    { "src": "/icons/icon-192.png", "sizes": "192x192", "type": "image/png", "purpose": "any maskable" },
    { "src": "/icons/icon-512.png", "sizes": "512x512", "type": "image/png", "purpose": "any maskable" }
  ],
  "screenshots": [
    { "src": "/screenshots/home-wide.png", "sizes": "1280x720", "type": "image/png", "form_factor": "wide" }
  ]
}
```

Regras:
- `display: "standalone"` (ou `minimal-ui`/`fullscreen`) — sem isso não há sensação de app instalado.
- Ícones `192x192` e `512x512` com `purpose: "any maskable"` (o conteúdo seguro deve ficar na zona central ~80%).
- `screenshots` com `form_factor: "wide"` (e opcionalmente `narrow` para celular) melhora o diálogo de instalação no Chrome/Android.
- `start_url` e `scope` coerentes com o diretório onde a PWA será servida.

## Etapa 2 — `index.html`

No `<head>`:

```html
<link rel="manifest" href="/manifest.json" />
<meta name="theme-color" content="#0f766e" />
<meta name="viewport" content="width=device-width, initial-scale=1" />

<!-- iOS / Safari -->
<meta name="apple-mobile-web-app-capable" content="yes" />
<meta name="apple-mobile-web-app-status-bar-style" content="default" />
<meta name="apple-mobile-web-app-title" content="MeuApp" />
<link rel="apple-touch-icon" href="/icons/apple-touch-icon-180.png" />
```

Notas:
- `<meta name="mobile-web-app-capable" content="yes">` pode acompanhar o legado `apple-mobile-web-app-capable`.
- iOS ignora `manifest.json` para ícone na tela inicial: exija `apple-touch-icon` (180x180 recomendado, PNG sem transparência).
- `apple-mobile-web-app-status-bar-style`: `default` (barra opaca) ou `black-translucent` (conteúdo ocupa a área da status bar).

## Etapa 3 — `app.js`

```js
if ('serviceWorker' in navigator) {
  window.addEventListener('load', () => {
    navigator.serviceWorker.register('/sw.js').catch((err) => {
      console.error('Falha ao registrar o Service Worker:', err);
    });
  });
}

let deferredPrompt = null;
const installButtons = document.querySelectorAll('[data-install-pwa]');

window.addEventListener('beforeinstallprompt', (event) => {
  event.preventDefault(); // impede o mini-infobar automático
  deferredPrompt = event;
  installButtons.forEach((btn) => (btn.hidden = false));
});

installButtons.forEach((btn) =>
  btn.addEventListener('click', async () => {
    if (!deferredPrompt) return;
    deferredPrompt.prompt();
    const { outcome } = await deferredPrompt.userChoice;
    console.log('Instalação:', outcome); // 'accepted' | 'dismissed'
    deferredPrompt = null;
    installButtons.forEach((b) => (b.hidden = true));
  })
);

window.addEventListener('appinstalled', () => {
  deferredPrompt = null;
  installButtons.forEach((btn) => (btn.hidden = true));
  console.log('PWA instalada');
});
```

- Registre `'/sw.js'` no escopo correto (raiz do site ou base path da PWA; use `{ scope: '/' }` se necessário).
- O evento `beforeinstallprompt` só dispara em navegadores compatíveis (Chrome/Edge/Android); trate o botão como progressivo (oculto por padrão).

## Etapa 4 — `sw.js`

```js
const CACHE_VERSION = 'v1';
const STATIC_CACHE = `static-${CACHE_VERSION}`;
const PAGES_CACHE = `pages-${CACHE_VERSION}`;
const API_CACHE = `api-${CACHE_VERSION}`;

const APP_SHELL = [
  '/',
  '/index.html',
  '/offline.html',
  '/app.js',
  '/manifest.json',
  '/icons/icon-192.png',
  '/icons/icon-512.png',
];

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(STATIC_CACHE)
      .then((cache) => cache.addAll(APP_SHELL))
      .then(() => self.skipWaiting())
  );
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys()
      .then((keys) => Promise.all(
        keys
          .filter((key) => key !== STATIC_CACHE && key !== PAGES_CACHE && key !== API_CACHE)
          .map((key) => caches.delete(key))
      ))
      .then(() => self.clients.claim())
  );
});

const cacheFirst = async (request) => {
  const cached = await caches.match(request);
  if (cached) return cached;
  const response = await fetch(request);
  if (response.ok) {
    const cache = await caches.open(STATIC_CACHE);
    cache.put(request, response.clone());
  }
  return response;
};

const networkFirst = async (request) => {
  try {
    const response = await fetch(request);
    if (response.ok) {
      const cache = await caches.open(PAGES_CACHE);
      cache.put(request, response.clone());
    }
    return response;
  } catch {
    const cached = await caches.match(request);
    return cached || caches.match('/offline.html');
  }
};

const staleWhileRevalidate = async (request) => {
  const cache = await caches.open(API_CACHE);
  const cached = await cache.match(request);
  const network = fetch(request)
    .then((response) => {
      if (response.ok) cache.put(request, response.clone());
      return response;
    })
    .catch(() => cached);
  return cached || network;
};

self.addEventListener('fetch', (event) => {
  const { request } = event;
  if (request.method !== 'GET') return;

  const url = new URL(request.url);
  if (url.origin !== self.location.origin) return; // evita respostas opacas

  if (url.pathname.startsWith('/api/')) {
    event.respondWith(staleWhileRevalidate(request));
    return;
  }

  if (request.mode === 'navigate' || request.headers.get('accept')?.includes('text/html')) {
    event.respondWith(networkFirst(request));
    return;
  }

  event.respondWith(cacheFirst(request));
});
```

Pontos-chave:
- **Versionamento**: `CACHE_VERSION` deve ser incrementado a cada deploy que altere assets (cache-busting).
- **`install`**: pré-cache do App Shell + `skipWaiting()` para ativar a nova versão sem esperar todas as abas fecharem.
- **`activate`**: apaga caches de versões antigas + `clients.claim()` para controlar páginas já abertas.
- **Estratégias**:
  - `cacheFirst` → assets estáticos (CSS, JS, fontes, imagens).
  - `networkFirst` → navegação/HTML, com fallback para `offline.html` quando a rede falha e não há cópia.
  - `staleWhileRevalidate` → `/api/`: responde rápido do cache e revalida em segundo plano.
- Nunca cachear requisições não-GET nem respostas cross-origin opacas.

## Complementos de Produção

### Web Push (opcional) — chaves VAPID

1. Gere o par de chaves VAPID no servidor (ex.: `npx web-push generate-vapid-keys`) e guarde a privada em segredo; a pública vai para o front.
2. No `app.js`, após o registro do SW, assine com `registration.pushManager.subscribe({ userVisibleOnly: true, applicationServerKey: urlBase64ToUint8Array(VAPID_PUBLIC_KEY) })` e envie a subscription ao backend.
3. No `sw.js`, trate `push` (`self.addEventListener('push', ...)` -> `self.registration.showNotification(...)`) e `notificationclick`.
4. Sempre exiba notificação visível em resposta a push (`userVisibleOnly: true`).
5. Push exige HTTPS e permissão explícita do usuário (`Notification.requestPermission()` disparado por ação do usuário).

### iOS / Safari — particularidades

- Instalação **manual**: Compartilhar → "Adicionar à Tela de Início"; `beforeinstallprompt` não existe no WebKit.
- O ícone vem de `apple-touch-icon` (não do manifest); use `apple-mobile-web-app-*` para o modo standalone.
- **Limpeza de cache**: o WebKit pode expulsar caches e dados de Service Worker após ~7 dias sem uso (ITP/7-day cap) — não dependa de cache persistente para dados críticos; revalide sempre que possível.
- Notificações push no iOS exigem PWA instalada (iOS 16.4+) e permissão do usuário.
- Evite `display: fullscreen` no iOS; prefira `standalone`.

### HTTPS

- Service Worker, manifest avançado, Push e APIs de hardware exigem contexto seguro.
- Exceção: `http://localhost` e `http://127.0.0.1` para desenvolvimento.
- Em produção, sirva tudo em HTTPS com HSTS e sem conteúdo misto (nenhum recurso http://).

### Cache-busting no deploy

- Ao publicar nova versão, altere `CACHE_VERSION` (ou gere hash do build) para forçar a substituição dos caches antigos.
- Em assets com hash no nome (ex.: Vite/webpack), o pré-cache deve conter os hashes atuais; evite servir `index.html` eternamente do cache (`networkFirst` na navegação).

### Respostas opacas (cross-origin)

- Requisições `no-cors` para outra origem retornam `type: "opaque"`, status `0` e corpo ilegível; `response.ok` é `false`.
- Nunca cacheie respostas opacas (podem "envenenar" o cache ou ser rejeitadas); filtre por `url.origin === self.location.origin` ou valide `response.type === 'basic'`.
- Fontes/CDNs cross-origin: prefira modo CORS com cabeçalhos `Access-Control-Allow-Origin` ou deixe o próprio navegador cachear via HTTP cache.

### Atalho com Workbox

Em vez de escrever estratégias à mão:

```js
// sw.js com Workbox (CDN ou bundler)
importScripts('https://storage.googleapis.com/workbox-cdn/releases/7.0.0/workbox-sw.js');

workbox.precaching.precacheAndRoute(self.__WB_MANIFEST || ['/index.html', '/offline.html']);

workbox.routing.registerRoute(
  ({ request }) => request.destination === 'image' || request.destination === 'style' || request.destination === 'script',
  new workbox.strategies.CacheFirst({ cacheName: 'static-v1' })
);

workbox.routing.registerRoute(
  ({ request }) => request.mode === 'navigate',
  new workbox.strategies.NetworkFirst({
    cacheName: 'pages-v1',
    fallback: '/offline.html',
  })
);

workbox.routing.registerRoute(
  ({ url }) => url.pathname.startsWith('/api/'),
  new workbox.strategies.StaleWhileRevalidate({ cacheName: 'api-v1' })
);
```

- Em build com Vite/Workbox, use `workbox-build`/`vite-plugin-pwa` para injetar o precache manifest e o service worker gerado; mantenha `skipWaiting`/`clientsClaim` conforme a estratégia de update.

### Checklist Pré-Lançamento

- [ ] HTTPS ativo em produção (sem conteúdo misto); `localhost` apenas em dev.
- [ ] `manifest.json` válido: `name`, `short_name`, `start_url`, `scope`, `display: standalone`, ícones 192/512 `any maskable`, screenshots `wide`.
- [ ] `index.html` com `link rel="manifest"`, `theme-color` e `apple-mobile-web-app-*` + `apple-touch-icon`.
- [ ] `sw.js` registrado sem erro no console; escopo cobre as rotas da PWA.
- [ ] `install` pré-cacheia o App Shell e chama `skipWaiting`; `activate` limpa caches antigos e chama `clients.claim`.
- [ ] Estratégias corretas: estáticos `cacheFirst`, HTML `networkFirst` com fallback `offline.html`, `/api/` `staleWhileRevalidate`.
- [ ] `offline.html` acessível com rede desligada (testar no DevTools -> Network -> Offline).
- [ ] `CACHE_VERSION` bumpado no deploy; respostas opacas cross-origin não cacheadas.
- [ ] Botão de instalação exibido apenas quando `beforeinstallprompt` disparar; `appinstalled` tratado.
- [ ] **Auditoria Lighthouse PWA** (Chrome DevTools -> Lighthouse -> categoria PWA/Aplicável) sem erros bloqueantes; verificar instalabilidade e ícones.
- [ ] iOS: testar "Adicionar à Tela de Início" (Safari), ícone, modo standalone e ausência de overflow/scroll estranho.
- [ ] Push (se usado): chaves VAPID configuradas, permissão solicitada por ação do usuário, handler `push`/`notificationclick` testado.

## Referências e Instalação via CLI

Não sobrescreva a versão customizada em pt-BR deste arquivo. Para instalar as versões upstream como referência paralela:

```bash
npx -y skills add artubss/SKILLS-CLAUDE-CODE --skill progressive-web-app --agent claude-code
npx skillfish add secondsky/claude-skills progressive-web-app
```

- `artubss/SKILLS-CLAUDE-CODE` — versão PT-BR (Security Audit A).
- `secondsky/claude-skills` — versão publicada no MCP Market.
