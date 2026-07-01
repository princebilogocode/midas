# 02 — Architecture & stack (éprouvée)

Contrainte : tourner sur **hébergement mutualisé cPanel (PHP 8 + MySQL)**. Donc **pas de
Node/Postgres côté serveur**. Le front est une SPA statique, le back en PHP.

## Arborescence du monorepo
```
<projet>/
  apps/web/            # Front React + Vite + TS + Tailwind (SPA)
    public/brand/      # logo, photos, icons, og-image
    src/
      components/  sections/  pages/  lib/  styles/  content/
  api/                 # Backend PHP (API publique + contrôleurs)
    config/config.example.php   # (le vrai config.php est git-ignoré)
    lib/  controllers/  scripts/  uploads/
    index.php
  admin/               # Back-office PHP (rendu serveur, ?page=)
    pages/  views/  bootstrap.php  index.php
  db/                  # schema.sql, platform.sql, seeds
  deploy/              # .htaccess.public, sitemap.php, package script, guides
  .gitignore
```

## Front — dépendances (versions stables)
`react`, `react-dom`, `react-router-dom`, `@tanstack/react-query`, `react-helmet-async`,
`framer-motion`, `lucide-react`, `tailwindcss`, `postcss`, `autoprefixer`, `vite`,
`@vitejs/plugin-react`, `vite-plugin-pwa`, et **polices auto-hébergées** `@fontsource/*`.

`vite.config.ts` clés : `base:'/'`, alias `@`→`src` (via `fileURLToPath`), `VitePWA({
registerType:'autoUpdate', workbox:{ navigateFallbackDenylist:[/^\/api/,/^\/admin/] } })`,
`build.rollupOptions.output.manualChunks` (vendor/motion) pour la perf.

## Back — librairies maison (`api/lib/`)
- `Config` (lit `config.php`), `Database` (PDO singleton, charset utf8mb4),
- `Http` (JSON, CORS same-origin, en-têtes sécurité), `Validator`, `RateLimiter`,
- `Mailer` (mail() natif ou SMTP), `Sanitizer` (allow-list HTML), `Slug`,
- `ImageProcessor` (upload → **WebP** via GD, redimensionnement), `Upload` (allow-list
  d'extensions : jpg/png/webp/gif/pdf/mp3/m4a/ogg/webm/wav),
- `AiPublisher` (génération d'articles multi-fournisseurs avec fallback).

## Routage
- **Front** : `react-router-dom` (history). `.htaccess` renvoie tout ce qui n'est pas un
  fichier/API/admin vers `index.html` (fallback SPA).
- **API** : `api/index.php` = front controller, découpe l'URL en segments, route vers les
  contrôleurs. Endpoints : `/services`, `/projets`, `/articles`, `/articles/{slug}`,
  `/content`, `/leads` (POST), `/comments`, `/messages`, `/projects…`, `/auth/{action}`.
- **Admin** : `admin/index.php` route via `?page=…` vers `admin/pages/*.php`.

## Sessions
- Admin : nom de session dédié (ex. `<NOM>_ADMIN`), cookie path `/admin`.
- Client : nom dédié (ex. `<NOM>_COLLAB`), cookie path `/`. Le front appelle l'API avec
  `credentials:'include'` pour les routes authentifiées et pour le devis (connexion auto).

## Base de données (tables)
Site : `users`, `articles`, `projets`, `services`, `service_items`, `leads`, `media`,
`site_content`, `comments`, `rate_limits`.
Plateforme : `roles`, `collaborators`, `projects`, `project_updates`, `conversations`,
`messages`, `attachments`, `notifications`.
IA : `ai_settings`, `ai_providers`, `ai_topics`, `ai_logs`.

> Variante « site simple » : garder `users`, `articles`, `projets`, `services`,
> `service_items`, `leads`, `site_content`, `comments`, `rate_limits` ; sauter la plateforme.
