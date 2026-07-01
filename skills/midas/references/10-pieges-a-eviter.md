# 10 — Pièges à éviter (leçons apprises → zéro erreur)

Lis ceci AVANT de coder. Ce sont des bugs réels déjà rencontrés en production. Les éviter
d'entrée = un site opérationnel dès la première exécution.

## Front / build
- **Alias `@` + `node:url`** : dans `vite.config.ts`, importer
  `import { fileURLToPath, URL } from 'node:url'` et
  `alias: { '@': fileURLToPath(new URL('./src', import.meta.url)) }`. Créer `vite-env.d.ts`
  (`/// <reference types="vite/client" />`) pour `import.meta.env`.
- **Pas de project references TS** inutiles qui cassent le build ; garder un `tsconfig` simple.
- **PWA** : `registerType:'autoUpdate'` + ne PAS mettre `index.html`/`sw.js`/manifest en
  cache long (sinon l'utilisateur voit une **vieille version**). En cas de « rien n'a changé
  après déploiement » → c'est le **service worker / cache** : Ctrl+F5, et vérifier autoUpdate.
- **Toujours** relancer `npm run build` après les modifs front avant de packager (ne pas
  livrer un `dist` périmé).

## SVG / visuels
- **Dégradé invisible sur SVG** (rayons, lignes droites, favicon) : passer le gradient en
  `gradientUnits="userSpaceOnUse"` (le mode `objectBoundingBox` échoue sur tracés fins/droits).
- **Deux fois la même image** (hero = image d'un service) : attribuer des visuels **distincts**.
- **GD ne décode pas certains WebP** (VP8X) côté PHP : pour vérifier une image, contrôler les
  entêtes `RIFF/WEBP` plutôt que de la re-décoder ; les navigateurs, eux, l'affichent.

## Backend PHP
- **Router** : tester `!empty($segments) && $segments[0] === 'x'` (pas d'accès à un index
  inexistant ; attention au `?? false` mal placé).
- **Upload audio** : les MediaRecorder produisent des MIME variables ; garder l'extension en
  allow-list et **désactiver l'exécution PHP** dans `uploads/`, sans bloquer sur le MIME audio.
- **Sessions séparées** admin vs client (noms + chemins de cookie différents).
- **Connexion auto au devis** : le `fetch` front DOIT envoyer `credentials:'include'`, et
  l'API démarrer la session AVANT toute sortie. La création de compte est en **try/catch**
  (ne jamais faire échouer l'enregistrement du lead).
- **Config** : `api/config/config.php` git-ignoré ; fournir `config.example.php`.

## SQL / base de données
- **Ne jamais coller un fichier `.md` dans phpMyAdmin.** Importer les vrais `.sql` via
  l'onglet **Importer** (fichier), surtout si volumineux.
- **Échapper les antislashs ET les apostrophes** dans les littéraux SQL générés (contenu
  d'articles avec du code, chemins Windows, regex) : `\` → `\\` et `'` → `''`. Sinon insertions
  corrompues ou erreurs.
- **BOM UTF-8** en tête de fichiers JSON générés par des sous-agents : le retirer avant
  `JSON.parse` (`if (txt.charCodeAt(0)===0xFEFF) txt=txt.slice(1)`).
- **Migrations idempotentes** : `CREATE TABLE IF NOT EXISTS`, `INSERT … ON DUPLICATE KEY
  UPDATE`. Pour les `ALTER TABLE ADD COLUMN`, prévoir une **variante sans ALTER** si les
  colonnes existent déjà (erreur `#1060 champ déjà utilisé`) — fournir un `*-data.sql`.
- **DELETE multi-tables** : préférer une **sous-requête** (`DELETE FROM t WHERE fk IN (SELECT
  id FROM autre WHERE …)`) plutôt que la syntaxe `DELETE a FROM a JOIN b` (plus portable).
- **Publication échelonnée d'articles** : `statut='publie'` + `published_at` échelonné, filtre
  API `published_at <= NOW()`. Démarrer le planning **dans le passé récent** pour que du
  contenu soit **visible dès l'import** (sinon « rien ne s'affiche » si le planning démarre
  demain). Aucun cron nécessaire pour ce drip.

## Contenu / génération
- **90 articles via sous-agents** : donner à chaque agent des sujets distincts + les règles
  anti-IA (§05) + un **schéma JSON strict** + un **chemin de fichier** de sortie. Assembler
  ensuite (dédupe des slugs, calcul du temps de lecture, dates échelonnées, images par
  catégorie). Valider chaque JSON (BOM, complétude) avant l'assemblage.
- **CSP images** : si les articles IA pointent vers Unsplash, autoriser `images.unsplash.com`
  dans `img-src` (sinon images bloquées).

## PowerShell / OS (Windows)
- Éviter `Remove-Item $var` (peut être bloqué par le sandbox) : préférer
  `[System.IO.File]::Delete($path)` / `[System.IO.Directory]::…`.
- Ne pas lancer PowerShell avec `-ExecutionPolicy Bypass` (bloqué) : exécuter les étapes
  inline. Zip via `System.IO.Compression.ZipFile::CreateFromDirectory`.

## Git
- Jamais de signature IA (`Co-Authored-By`, « Generated with… »). Message = description du
  changement. Ne pas modifier l'identité git ; si absente, **demander**.
