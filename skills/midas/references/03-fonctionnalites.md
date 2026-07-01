# 03 — Fonctionnalités à livrer (spécification)

## B. Site public
1. **Header** collant : logo, nav (Services, Réalisations, Blog, Contact), lien **Espace
   client**, bouton **Demander un devis** (ouvre le popup). Menu mobile animé + accessible.
2. **Hero** : eyebrow, grand titre display, promesse, 2 CTA, réassurance, visuel photo
   en cadre verre + cartes flottantes animées (framer-motion).
3. **Services** : 3 pôles en cartes (image réelle + icône lucide + accroche) → lien vers
   la **page détaillée** `/services/<slug>` (contenu riche + sous-services + CTA).
4. **Réalisations à la une** (+ bandeau « 100+ projets confidentiels » si activé).
5. **À propos** + **Process** (étapes).
6. **Le journal** : N derniers articles (N réglable en admin), fusion statiques + base.
7. **CTA « Créer un compte »** (bénéfices de l'espace client).
8. **FAQ** (≥ 7 Q/R) + JSON-LD `FAQPage`. **Bandeau CTA** final. **Footer** complet.
9. **Popup devis** : modal premium animé (focus-trap, ESC, scroll-lock). Champs nom,
   entreprise, email, téléphone, budget, besoin + **honeypot**. Soumission → §D.
10. Pages **Services**, **Réalisations**, **Blog**+**Article**, **Contact**, **Mentions
    légales**, **Confidentialité**, **404**.

## C. Espace client (`/compte`)
- Inscription / Connexion (session dédiée, honeypot, rate-limit).
- Tableau de bord (aperçu projets + messages).
- **Messagerie** : polling AJAX (`?since=`), envoi texte + pièces jointes (image, PDF,
  **vocal** via MediaRecorder, fichiers). Affichage côté client et admin.
- **Suivi de projet** : soumettre → statuts soumis → validé → attente paiement → payé →
  en cours → en revue → livré (timeline + progression %). Paiement Mobile Money manuel.
- **Profil** : infos + **changement de mot de passe**.
- Garde d'authentification (redirection connexion).

## D. Compte client automatique au devis (clé)
À la soumission d'un devis, si l'email n'a pas de compte :
1. création d'un compte avec **mot de passe aléatoire lisible** (`Bonheu*287`, `Soleil.542`) ;
2. **email des identifiants** (email + mot de passe + lien + invitation à le changer) ;
3. **connexion automatique** + CTA « Accéder à mon espace » ;
4. compte déjà existant → aucune recréation ;
5. la création ne doit JAMAIS faire échouer l'enregistrement du lead (try/catch).

## E. Back-office admin (`/admin`)
Login haché, CSRF partout, sessions séparées. Sidebar :
Tableau de bord · Demandes (leads) · Messages (réponse par messagerie ET email) · Projets
clients (valider, devis, statut) · Collaborateurs · **Rôles & permissions (RBAC)** · Blog
(éditeur riche, image→WebP, **date de publication programmable** + badge « Programmé »,
SEO) · Réalisations · **Services** (CRUD pôles + **upload image** + **sous-services**) ·
Textes de la home · **IA — Auto-blog** · **Paramètres** (hub). Notifications internes.

## F. IA — Auto-blog (multi-fournisseurs)
- Table `ai_providers` préremplie **Claude / OpenAI / DeepSeek / Qwen / GLM** (types
  `anthropic` | `openai` | `compatible`). Coller une ou plusieurs clés + activer ; **fallback**
  automatique par priorité.
- `ai_settings` : activation, **prompt système**, source images (Unsplash + clé), nb/jour,
  horaires. `ai_topics` : réservoir de sujets. `ai_logs` : journal.
- Génération → HTML assaini → article publié (`source='ia'`) + image + log.
- **Cron** cPanel 3×/jour (dont un **tutoriel IA open-source**). Bouton « Publier maintenant ».
- **Stock d'articles au démarrage** : générer un lot (ex. 90) via **sous-agents parallèles**
  (≈15 agents × 6 articles), assembler un **seed SQL idempotent** (`ON DUPLICATE KEY UPDATE`)
  à **publication échelonnée** démarrant **dans le passé récent** (contenu visible dès
  l'import, puis 3/jour). Voir pièges §10 pour l'échappement SQL et le planning.

## G. Emails transactionnels
Confirmation de lead, **identifiants du compte auto-créé**, bienvenue, notifications admin,
réponses admin, mises à jour projet. Templates HTML sobres aux couleurs de la marque.
Activer SPF/DKIM en prod.

## I. Définition de « terminé » (Definition of Done)
- `npm run build` vert ; `php -l` propre sur tous les .php.
- Rendu vérifié : accueil, une page service détaillée, blog, espace client, admin.
- Parcours testé : devis → email identifiants → connexion auto → changement mdp ; message
  client↔admin ; projet soumis↔validé ; un article IA publié.
- SEO (sitemap, robots, JSON-LD, metas), **responsive** (mobile/desktop), PWA `autoUpdate`.
- Aucun secret committé ; guide de déploiement fourni.
