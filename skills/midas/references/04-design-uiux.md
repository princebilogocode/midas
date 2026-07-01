# 04 — Design & UI/UX (niveau pro)

Objectif : un rendu **premium, distinctif, cohérent**, pas un template générique. Si des
skills de design sont disponibles (`ui-ux-pro-max`, `frontend-design` ou équivalents),
**appelle-les** à chaque écran. Sinon, applique rigoureusement ce guide.

## Principes non négociables
- **Hiérarchie visuelle claire** : un seul message fort par section, tailles/contrastes qui
  guident l'œil. Titres display généreux, corps lisible (16-18px), interlignage aéré.
- **Espacement** : rythme vertical constant, sections respirantes (py 20-32 desktop).
- **Grille** responsive, largeur de contenu maîtrisée (conteneur centré + marges).
- **Contraste AA** minimum (texte lisible sur fond). Vérifier titres sur images (scrim).
- **Animations sobres** (framer-motion) : entrées en fondu/translation, micro-interactions
  au survol. **Respecter `prefers-reduced-motion`** (désactiver si demandé).
- **Cohérence** : une couleur d'accent, 2-3 nuances, une famille d'icônes (lucide), un jeu
  d'ombres, un rayon de bordure constant.

## Système de thème (Tailwind)
Définir des variables/couleurs à partir de la **couleur principale** du client :
- `accent` (principal), `accent-light`, `accent-dark`, `ink` (fond sombre) ou `surface`
  (fond clair), `soft` (texte clair), `muted`, `success`.
- Utilitaire **`.glass`** (glassmorphism : fond translucide + blur + bordure subtile) pour
  les cartes premium ; halo/orbe coloré flou en décor ; **grain** léger en overlay.
- Un motif de **signature de marque** simple en SVG (ex. soleil, vague, monogramme) décliné
  en favicon + filigrane hero. **Gradient sur SVG** : si le tracé est fin/droit, utiliser
  `gradientUnits="userSpaceOnUse"` (sinon le dégradé peut être invisible).

## Composants attendus
Header collant, boutons (`btn-primary`, `btn-ghost`), cartes services (image+scrim+icône),
cartes articles, timeline projet, modal devis, chips/tags, champs de formulaire soignés,
états (chargement, succès, erreur, vide), footer riche.

## Typographie
- **Display serif** (titres) + **sans-serif** (texte) + **mono** (labels/détails).
- Auto-hébergées via `@fontsource/*`. Poids limités (2-3 par police) pour la perf.

## Images & médias
- Vraies photos contextualisées (voir `06-assets-sources.md`), **traitées en WebP**,
  `loading="lazy"` (sauf hero `eager`), dimensions définies (évite le layout shift).
- Jamais d'émoji comme icône d'UI. Décorations = SVG/lucide.

## Contrôle qualité visuel
Si l'outil est disponible (Puppeteer/Chrome), **prendre des captures** desktop + mobile de
chaque page clé et corriger débordements, contrastes, alignements avant de livrer.
