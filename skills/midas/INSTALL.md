# Installer & utiliser le skill MIDAS

**MIDAS** est un skill Claude Code : il crée un site vitrine + plateforme d'entreprise,
opérationnel dès la première exécution.

## Installer le skill
Choisis l'une de ces options :

1. **Skill personnel (tous tes projets)** — copie le dossier `midas/` dans :
   - Windows : `%USERPROFILE%\.claude\skills\midas\`
   - macOS/Linux : `~/.claude/skills/midas/`

2. **Skill de projet (un dépôt précis)** — copie `midas/` dans `.claude/skills/midas/` à la
   racine du projet.

3. **Via un marketplace** — si tu publies ce dossier dans un dépôt GitHub, les autres pourront
   l'ajouter avec `/plugin marketplace add <owner/repo>` puis l'installer.

Le dossier doit contenir `SKILL.md` à sa racine (c'est le fichier lu par Claude Code).

## Vérifier
Dans Claude Code, tape `/` : le skill `midas` doit apparaître. Sa description contient les
déclencheurs (« crée un site », « site vitrine entreprise », « site + plateforme »…).

## Utiliser
Ouvre Claude Code dans un dossier vide (nouveau projet) et écris par exemple :

> « Crée le site + la plateforme de mon entreprise. Nom : … Secteur : … Mes 3 pôles : … »

MIDAS pose les questions minimales, installe l'environnement manquant (Node/PHP/Docker),
échafaude le projet, construit le site + la plateforme + le blog, source de vraies images,
rédige sans tics d'IA, optimise le SEO et le responsive, puis aide au déploiement.

## Contenu du dossier
```
midas/
  SKILL.md                     # point d'entrée (workflow + règles d'or)
  INSTALL.md                   # ce fichier
  references/                  # le savoir-faire détaillé (lu au besoin)
    01-intake-parametres.md    05-redaction-anti-ia.md    09-deploiement.md
    02-architecture-stack.md   06-assets-sources.md       10-pieges-a-eviter.md
    03-fonctionnalites.md      07-seo-responsive.md
    04-design-uiux.md          08-environnement-install.md
  templates/                   # fichiers prêts à copier dans le projet généré
    config.example.php  gitignore.txt  htaccess.public.txt  uploads.htaccess.txt
    docker-compose.yml  Dockerfile.php  package.sh  package.ps1
```

---
**Auteur : Prince BILOGO** · +226 73 80 38 73 · iconedor.com · contact@iconedor.com
