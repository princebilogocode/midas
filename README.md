<div align="center">

# ✦ MIDAS

### La main d'or qui bâtit votre présence digitale

**Un skill [Claude Code](https://claude.com/claude-code) qui construit, de A à Z, un site vitrine premium + une plateforme d'entreprise — opérationnels dès la première exécution.**

Conçu par **[ICONEDOR SARL](https://iconedor.com)** · Ouagadougou, Burkina Faso
Page de présentation : **https://iconedor.com/midas**

</div>

---

## Pourquoi MIDAS

La plupart des générateurs s'arrêtent à une maquette. **MIDAS livre un produit en ligne** : un site que vos visiteurs parcourent et une plateforme que vos clients utilisent vraiment. Vous décrivez votre entreprise, il s'occupe du reste — jusqu'à la mise en ligne.

- **Opérationnel du premier coup.** Chaque étape est vérifiée (build front, lint PHP) avant d'avancer.
- **De vrais visuels, pas d'émoji en guise d'icône.** Images sourcées sur Unsplash, Pexels, Pixabay, SVGRepo, Flaticon, icones8…
- **Des textes qui sonnent humain.** Rédaction sans tics d'IA, calibrée pour convertir.
- **Design pro, SEO complet, responsive au millimètre.** Il fait appel aux compétences UI/UX.
- **Il installe l'environnement manquant** (Node, PHP, Docker) si vous n'avez rien.
- **Il connaît déjà les pièges** rencontrés en production et les évite au lieu de les redécouvrir.

## Ce qu'il livre

| Domaine | Contenu |
|--------|---------|
| **Site public** | Accueil, pages **services détaillées** + sous-services, réalisations, blog SEO, FAQ, **popup devis** animé |
| **Espace client** | Inscription/connexion, **messagerie temps réel** (image, PDF, vocal), **suivi de projet**, profil |
| **Compte auto au devis** | Mot de passe aléatoire envoyé par email + **connexion automatique** |
| **Back-office admin** | Leads, messages, projets, collaborateurs, rôles (RBAC), blog, services, **IA auto-blog**, paramètres |
| **Blog + IA** | Stock d'articles échelonnés + IA **multi-fournisseurs** (Claude, OpenAI, DeepSeek, Qwen, GLM) |
| **Qualité** | SEO, PWA, responsive, sécurité (CSRF, anti-spam), images WebP, **aide au déploiement** |

**Stack éprouvée :** React + Vite + TypeScript + Tailwind (front) · PHP 8 + MySQL (back) · déployable sur cPanel mutualisé.

## Installation

### Méthode 1 — Skill personnel (recommandé)
Copiez le dossier `skills/midas/` de ce dépôt dans votre répertoire Claude :

```bash
# Windows
%USERPROFILE%\.claude\skills\midas

# macOS / Linux
~/.claude/skills/midas
```

### Méthode 2 — Via le marketplace Claude Code
Dans Claude Code :

```text
/plugin marketplace add princebilogocode/midas
/plugin install midas
```

Vérifiez avec `/plugin` (ou tapez `/` : le skill `midas` doit apparaître).

## Utilisation

Ouvrez Claude Code dans un dossier vide et écrivez, par exemple :

> « Crée le site + la plateforme de mon entreprise. Nom : … · Secteur : … · Mes 3 pôles : … »

MIDAS pose les questions minimales, installe l'environnement, échafaude le projet, construit le site + la plateforme + le blog, source de vraies images, rédige sans tics d'IA, optimise le SEO et le responsive, puis vous guide pour la mise en ligne.

## Contenu du dépôt

```
skills/midas/
  SKILL.md                     # point d'entrée (workflow en 7 phases + règles d'or)
  INSTALL.md                   # guide d'installation
  references/                  # le savoir-faire détaillé, lu au besoin
    01-intake-parametres.md    05-redaction-anti-ia.md    09-deploiement.md
    02-architecture-stack.md   06-assets-sources.md       10-pieges-a-eviter.md
    03-fonctionnalites.md      07-seo-responsive.md
    04-design-uiux.md          08-environnement-install.md
  templates/                   # fichiers prêts à copier dans le projet généré
    config.example.php  gitignore.txt  htaccess.public.txt  uploads.htaccess.txt
    docker-compose.yml  Dockerfile.php  package.sh  package.ps1
```

Le fichier **`references/10-pieges-a-eviter.md`** est le cœur de la fiabilité : il consigne les erreurs réelles (cache PWA, échappement SQL, planning des articles, connexion auto…) pour les éviter d'entrée.

---

## À propos d'ICONEDOR SARL

**[ICONEDOR](https://iconedor.com)** est une agence tech basée à **Ouagadougou (Burkina Faso)**. Nous concevons des **logiciels sur mesure**, **automatisons par l'IA** et accompagnons les entreprises d'Afrique de l'Ouest dans leur transformation digitale.

- **Automatisation & IA** — agents, chatbots, RAG, marketing piloté par l'IA
- **Logiciels sur mesure** — applications web et mobiles, plateformes métier
- **Conseil digital** — audit, feuille de route, formation

📍 Ouagadougou, Burkina Faso · 🌐 **[iconedor.com](https://iconedor.com)** · ✉️ contact@iconedor.com · 📞 +226 73 80 38 73

## Auteur

**Prince BILOGO** — ICONEDOR SARL
📞 +226 73 80 38 73 · ✉️ contact@iconedor.com · 🌐 [iconedor.com](https://iconedor.com)

## Licence

[MIT](LICENSE) © 2026 Prince BILOGO / ICONEDOR SARL. Utilisation libre. Une mention d'ICONEDOR est appréciée.
