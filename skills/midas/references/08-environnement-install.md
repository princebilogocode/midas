# 08 — Environnement de dev (détecter & installer)

Un débutant n'a peut-être rien d'installé. **Détecte, puis installe le manquant** avant de
coder. Propose deux voies : **outils locaux** (rapide pour le front) ou **Docker** (recommandé
pour PHP+MySQL sans rien salir).

## 1. Détection
Exécute et interprète :
```bash
node -v        # Node.js (18+ requis)
npm -v
php -v         # PHP 8+ (facultatif en local : sert surtout à `php -l`)
docker -v      # Docker (pour la voie conteneurisée)
git --version
```

## 2. Node.js + npm (obligatoire pour le front)
- **Windows** : `winget install OpenJS.NodeJS.LTS` (ou nvm-windows :
  https://github.com/coreybutler/nvm-windows). 
- **macOS** : `brew install node` (ou `nvm install --lts`).
- **Linux** : nvm (https://github.com/nvm-sh/nvm) puis `nvm install --lts`.
Vérifie `node -v` ≥ 18.

## 3. Voie A — Docker (recommandée pour le back)
Si Docker est présent (sinon Docker Desktop : https://www.docker.com/products/docker-desktop/),
utilise `templates/docker-compose.yml` : il lève **PHP 8 (Apache) + MySQL 8 + phpMyAdmin**.
```bash
docker compose up -d      # api/admin servis en PHP, MySQL + phpMyAdmin dispos
```
Le front tourne à part en `npm run dev` (Vite), qui proxifie `/api` vers le conteneur PHP.
Avantage : aucun PHP/MySQL à installer sur la machine, environnement identique partout.

## 4. Voie B — Outils locaux (sans Docker)
- **PHP 8** : Windows → https://windows.php.net/download/ (activer `pdo_mysql`, `gd`,
  `fileinfo`, `curl`, `mbstring` dans `php.ini`) ; macOS `brew install php` ; Linux
  `apt install php php-mysql php-gd php-curl php-mbstring`.
- **MySQL/MariaDB** : local (MySQL Community / MariaDB) OU simplement pointer vers la base
  de l'hébergeur pour les tests d'intégration.
- Pour un aperçu tout-en-un débutant : XAMPP/Laragon (Windows), MAMP (macOS).

## 5. PHP portable pour le lint (astuce)
Si installer PHP est lourd, télécharge un **PHP portable** juste pour `php -l` (vérif de
syntaxe) : décompresse et appelle `./php/php.exe -l fichier.php`. Ça suffit à garantir
qu'aucun fichier PHP n'a d'erreur de syntaxe avant déploiement.

## 6. Git + GitHub
- Configurer l'identité **sans jamais l'inventer** : si `git config user.name/user.email`
  est vide, **demander** à l'utilisateur. 
- Dépôt **privé** recommandé. Ne jamais committer `api/config/config.php` ni les `.zip`.

## 7. Règle d'or
**Ne commence pas à coder tant que `node -v` ne répond pas** (et, pour le back, tant que la
voie Docker ou locale n'est pas opérationnelle). Explique clairement à l'utilisateur ce qui
a été installé et comment relancer l'environnement.
