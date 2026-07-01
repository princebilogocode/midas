# 06 — Sourcing des assets (vraies sources, licences propres)

Jamais de placeholder gris ni d'émoji comme visuel. Utilise de **vrais assets libres**,
vérifie la licence, télécharge-les **en local** dans `apps/web/public/brand/…`, et
convertis les images en **WebP**.

## Sources d'images (photos)
- **Unsplash** — https://unsplash.com/  (API : https://unsplash.com/developers)
- **Pexels** — https://www.pexels.com/  (API : https://www.pexels.com/api/)
- **Pixabay** — https://pixabay.com/  (API : https://pixabay.com/api/docs/)
- **Vecteezy** — https://vecteezy.com/  (vecteurs/illustrations)
- **PNGTree** — https://fr.pngtree.com/free-picture

## Sources d'icônes / vecteurs / SVG
- **lucide-react** (icônes d'UI par défaut, cohérentes) — https://lucide.dev/
- **SVGRepo** — https://www.svgrepo.com/
- **Flaticon** — https://www.flaticon.com/  (attribution selon licence)
- **icones8** — https://icones8.fr/icons

## 3D (si besoin)
- **Free3D** — https://free3d.com/

## Méthode de récupération (par ordre de préférence)
1. **API officielle** avec clé (Unsplash/Pexels/Pixabay) : requête par mots-clés EN ANGLAIS,
   récupérer l'URL de l'image, la **télécharger** en local. C'est le plus fiable.
2. **Téléchargement direct** d'un fichier libre repéré (vérifier la licence/attribution).
3. **Navigateur piloté** (Puppeteer/Chrome) pour repérer et enregistrer une image libre si
   pas d'API. Respecter les conditions d'utilisation du site.
4. À défaut, **placeholder de marque** propre (SVG dégradé aux couleurs du thème) — jamais
   une image cassée.

## Règles
- Convertir en **WebP** (qualité ~80), redimensionner (héros ≤ 1600px de large).
- Nommer clairement : `brand/photos/hero.webp`, `brand/photos/service-1.webp`,
  `brand/realisations/<cas>-cover.webp`, `brand/blog/<theme>.webp`.
- **Attribution** : si la licence l'exige (Flaticon free, certaines Vecteezy), ajouter la
  mention requise (page crédits ou pied de page).
- **Cohérence visuelle** : même traitement (teinte, contraste) sur les photos d'un même bloc.
- Images **distinctes** par service et différentes du hero (pas deux fois la même photo).
- **Contenu culturellement pertinent** au marché du client (ex. contexte ouest-africain).

## CSP (production)
Si tu affiches des images depuis un CDN externe (ex. Unsplash pour les articles IA), autorise
ce domaine dans l'en-tête `Content-Security-Policy` (`img-src`). Sinon, tout doit être local.
