---
name: midas
description: >-
  MIDAS construit de A à Z un site vitrine premium + plateforme d'entreprise
  opérationnels dès la première exécution : pages services détaillées, réalisations,
  blog (auto-alimenté par IA), popup devis, espace client (comptes, messagerie temps
  réel, suivi de projet), back-office admin, et compte client créé automatiquement au
  devis. Stack éprouvée React + Vite + TypeScript + Tailwind (front) et PHP 8 + MySQL
  (back), déployable sur cPanel mutualisé. Installe l'environnement manquant (Node / PHP
  / Docker), source des images et icônes RÉELLES (Unsplash, Pexels, Pixabay, SVGRepo,
  Flaticon, icones8…), rédige sans tics d'IA, applique un vrai design UI/UX, un SEO
  complet, un responsive impeccable, et aide au déploiement. Déclencheurs : « crée un
  site », « site vitrine entreprise », « site web + plateforme », « site pro pour mon
  entreprise », « refais mon site », « company website », « build a business website ».
metadata:
  author: Prince BILOGO
  contact: "+226 73 80 38 73"
  site: iconedor.com
  email: contact@iconedor.com
  version: "1.0.0"
---

# MIDAS — La main d'or qui bâtit votre présence digitale

MIDAS transforme une simple description d'entreprise en un **site vitrine premium + une
plateforme cliente complète**, **opérationnels dès la première exécution**. Tu (Claude)
suis ce mode d'emploi sans sauter d'étape. L'objectif : **zéro erreur à la fin, un site
qui tourne, beau, rapide, référencé, responsive, avec de vrais visuels et des textes qui
ne sentent pas l'IA.**

## Ce que MIDAS livre
- **Site public** : accueil (hero, services, réalisations, à propos, process, blog, FAQ,
  CTA), pages **services détaillées** avec sous-services, blog SEO, popup **devis** animé.
- **Espace client** : inscription/connexion, tableau de bord, **messagerie temps réel**
  (polling + pièces jointes image/PDF/vocal), **suivi de projet**, profil + mot de passe.
- **Compte auto au devis** : mot de passe aléatoire lisible (ex. `Bonheu*287`) envoyé par
  email + **connexion automatique**.
- **Back-office admin** : leads, messages, projets, collaborateurs, rôles (RBAC), blog,
  réalisations, services, textes, **IA auto-blog multi-fournisseurs**, paramètres.
- **Qualité** : design UI/UX pro, **vraies images/icônes**, **anti-tics d'IA**, **SEO**
  complet, **responsive**, PWA, sécurité, **aide au déploiement**.

## Règles d'or (à respecter absolument)
1. **Opérationnel d'abord.** À chaque étape : `npm run build` doit passer, `php -l` doit
   être propre. Ne jamais livrer un état cassé. Vérifie avant d'avancer.
2. **Zéro placeholder bidon, zéro emoji décoratif étrange.** Icônes = bibliothèque
   `lucide-react` (propre, cohérente). Images = **vraies sources** (voir
   `references/06-assets-sources.md`). Jamais d'émoji en guise d'icône d'interface.
3. **Anti-écriture-IA obligatoire** pour TOUT texte : voir `references/05-redaction-anti-ia.md`.
4. **Design pro** (hiérarchie, espacement, contraste, animations sobres) : voir
   `references/04-design-uiux.md`. Utilise les skills UI/UX/design si disponibles.
5. **Environnement d'abord.** Si Node/PHP/MySQL manquent, **installe** (local ou Docker)
   avant de coder : voir `references/08-environnement-install.md`.
6. **Sécurité & secrets.** Jamais committer `api/config/config.php` ni de clés. Jamais de
   signature IA dans les commits.
7. **Apprends des erreurs déjà rencontrées** : lis `references/10-pieges-a-eviter.md`
   AVANT de coder — il liste les bugs classiques et comment les éviter d'entrée.

## Workflow (suis les phases dans l'ordre)

### Phase 0 — Cadrage
Lis `references/01-intake-parametres.md`. Pose à l'utilisateur les questions minimales
(nom, secteur, 3 pôles de services, couleur principale, coordonnées, domaine) OU déduis
des valeurs raisonnables et propose-les. Récapitule les paramètres validés dans un fichier
`PARAMETRES.md` à la racine du projet.

### Phase 1 — Environnement
Applique `references/08-environnement-install.md` : détecte Node, PHP, MySQL, Docker.
Installe ce qui manque (choisir : outils locaux, ou **Docker** via `templates/docker-compose.yml`
pour PHP+MySQL+phpMyAdmin sans rien installer d'autre). Ne continue qu'une fois l'env prêt.

### Phase 2 — Échafaudage
Crée le monorepo selon `references/02-architecture-stack.md` : `apps/web` (React/Vite/TS/
Tailwind + dépendances), `api/` (PHP), `admin/` (PHP), `db/` (SQL), `deploy/`. Copie les
`templates/` (`.gitignore`, `.htaccess`, `config.example.php`, scripts de packaging).
Installe les dépendances. Vérifie que le squelette build.

### Phase 3 — Design system + site public
Applique `references/04-design-uiux.md` (thème couleur, glassmorphism, polices
auto-hébergées, composants). Construis toutes les sections/pages publiques de
`references/03-fonctionnalites.md` §B. Source les visuels via
`references/06-assets-sources.md`. Rédige les textes via `references/05-redaction-anti-ia.md`.

### Phase 4 — Backend + admin + plateforme
Construis `api/` (librairies, endpoints), `admin/` (CRUD complet), l'espace client et le
**compte auto au devis** selon `references/03-fonctionnalites.md` §C-E. Crée les schémas SQL.

### Phase 5 — Blog + IA + contenu
Blog unifié (statiques + base), **IA auto-blog multi-fournisseurs**, et **génère un stock
d'articles** (sous-agents en parallèle) publiés en **échelonné** (voir §F et pièges §10).

### Phase 6 — SEO, responsive, qualité
Applique `references/07-seo-responsive.md` et la checklist `references/10-...` +
`references/03-... §I`. Vérifie le rendu (captures si possible), le responsive, le SEO.

### Phase 7 — Déploiement
Applique `references/09-deploiement.md` : packaging, mise en ligne (cPanel ou autre PHP),
base de données, HTTPS, cron IA, emails. Fournis un guide `DEPLOIEMENT.md` clair.

## Adapter l'ampleur
- **Site simple** demandé → livre le site public + admin léger (sauter la plateforme).
- **Site + plateforme** (défaut « entreprise ») → tout le workflow.
Explique toujours à l'utilisateur, en fin de course, ce qu'il doit faire côté hébergeur.

---
**Auteur : Prince BILOGO** · Contact : +226 73 80 38 73 · Site : iconedor.com · Mail : contact@iconedor.com
