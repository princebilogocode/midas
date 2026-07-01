# 07 — SEO complet & responsive

## SEO technique
- **`react-helmet-async`** : `title`, `meta description`, Open Graph + Twitter, `canonical`
  par page. Titres uniques et descriptifs (50-60 car.), descriptions 150-160 car.
- **JSON-LD** : `Organization` (accueil), `BreadcrumbList` (pages internes), `FAQPage`
  (FAQ), `BlogPosting` (articles).
- **`sitemap.php`** dynamique servi via `/sitemap.xml` (`.htaccess` réécrit) : pages
  statiques + **services** (`/services/<slug>`) + **articles publiés** (`published_at<=NOW()`).
- **`robots.txt`** (autorise tout + lien sitemap ; bloque `/admin`, `/api`).
- **URLs propres** (slugs), redirection **www→non-www** et **HTTP→HTTPS** (.htaccess).
- **Perf = SEO** : images WebP + lazy, polices auto-hébergées, code-splitting (chunks),
  cache long sur assets fingerprintés, HTML/SW non mis en cache.
- **PWA** (`vite-plugin-pwa`, `registerType:'autoUpdate'`) : manifest + icônes 192/512/
  maskable, thème couleur.

## Contenu SEO
- 1 mot-clé principal par page/article (titre, H1, 1er paragraphe, 1-2 H2, méta).
- Maillage interne (services ↔ réalisations ↔ blog ↔ contact).
- Images avec `alt` descriptifs. Textes réels, jamais dupliqués.
- Blog alimenté régulièrement (stock initial + IA) = fraîcheur = référencement rapide.

## Responsive (mobile-first)
- Concevoir d'abord pour mobile, puis breakpoints `sm/md/lg/xl`.
- **Aucun débordement horizontal** : conteneurs `max-w`, `overflow-x` maîtrisé, titres qui
  passent à la ligne (`text-balance`, `break-words` si besoin).
- Cibles tactiles ≥ 44px, menu mobile accessible (aria-expanded, focus).
- Tester **réellement** : mesurer la largeur du document (Puppeteer `document.scrollWidth`
  vs viewport) sur 360-390px et sur desktop. Ne pas se fier à une seule capture
  `--headless --screenshot` (artefacts possibles).
- Grilles qui s'empilent, images fluides (`w-full h-auto object-cover`), tableaux scrollables.

## Accessibilité (bonus SEO)
Landmarks (`header/main/footer/nav`), `aria-label`, contraste AA, focus visible, `alt`,
`prefers-reduced-motion`, lien « aller au contenu ».
