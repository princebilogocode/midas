# 09 — Déploiement & mise en ligne

Cible principale : **cPanel mutualisé (PHP 8 + MySQL)**. Fonctionne aussi sur tout hébergeur
PHP. Produire un guide `DEPLOIEMENT.md` clair pour l'utilisateur.

## 1. Packaging
Construire le front puis assembler `public_html` = `dist/*` (racine) + `admin/` + `api/` +
`.htaccess` + `sitemap.php`, et produire un **.zip**. Utilise `templates/package.sh` (bash)
ou `templates/package.ps1` (Windows). Le zip **n'inclut jamais** `node_modules`, `src`, ni
de secrets hors `config.php` (qui, lui, contient les identifiants de PROD — ne pas versionner).

## 2. Base de données
1. cPanel → MySQL Databases → créer base + utilisateur + mot de passe (tous privilèges).
2. Reporter ces identifiants **uniquement** dans `api/config/config.php` (copié de
   `config.example.php`) + générer un `app_secret` aléatoire.
3. phpMyAdmin → **Importer** (onglet Importer, PAS coller de gros SQL dans l'onglet SQL) :
   `schema.sql`, puis `platform.sql`, puis les **seeds** (services, articles). Fournir un
   `deploy.sql` combiné **idempotent** (voir pièges §10) pour un import unique et ré-exécutable.

## 3. Fichiers
Gestionnaire de fichiers → dossier du domaine (`public_html/` ou `public_html/<domaine>/`) →
téléverser le zip → **Extraire** (écraser) → supprimer le zip → **Ctrl+F5** au premier accès.

## 4. Compte admin
Terminal cPanel : `php api/scripts/create-admin.php` (email + mot de passe ; hash non versionné).

## 5. HTTPS
AutoSSL (cPanel → SSL/TLS Status). Le `.htaccess` force déjà HTTPS + www→non-www + HSTS.

## 6. Emails
Activer **SPF + DKIM** (Email Deliverability → Repair). Indispensable pour les identifiants
du compte auto-créé, notifications, réponses. Sinon basculer `mail.transport` sur `smtp`.

## 7. IA auto-blog (optionnel)
Admin → IA : coller une/des clé(s) (Claude/OpenAI/DeepSeek/Qwen/GLM) + activer ; clé Unsplash
pour les images. Cron cPanel 3×/jour (chemin PHP via `which php`), heures ajustées au fuseau
du serveur. Bouton « Publier maintenant » pour tester.

## 8. Recette finale (à faire tester à l'utilisateur)
Accueil (articles + CTA compte + Espace client) · une page service détaillée · devis →
email identifiants → connexion auto → changement mdp · messagerie client↔admin · projet
soumis↔validé · un article IA publié · `sitemap.xml`, `robots.txt`, HTTPS.

## 9. Alternatives d'hébergement
- **VPS / serveur PHP** : déposer le même `public_html`, servir via Apache/Nginx + PHP-FPM.
- **Local (démo)** : voie Docker de `08-…` (PHP + MySQL + phpMyAdmin) + `npm run dev`.
Le front étant statique et l'API en PHP, tout hébergeur PHP+MySQL convient.
