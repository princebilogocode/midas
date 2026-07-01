# 01 — Cadrage & paramètres

But : recueillir le strict nécessaire, puis figer les valeurs dans `PARAMETRES.md` à la
racine du projet. Ne bloque pas le débutant : propose des valeurs par défaut sensées et
demande seulement l'essentiel.

## Questions à poser (regroupe-les, ne noie pas l'utilisateur)
1. **Nom de l'entreprise** + raison sociale/forme (si connue).
2. **Secteur & 3 domaines d'intervention** (les 3 pôles) — le cœur. Pour chacun : titre +
   1 phrase + 4-6 sous-services + prix indicatif (ou « sur devis »).
3. **Couleur principale** (ou ambiance : « or sur fond sombre », « bleu corporate », etc.).
4. **Logo** (fichier fourni ? sinon proposer un logo texte + emblème simple).
5. **Coordonnées** : email, téléphone, adresse, ville/pays, mentions légales (RCCM/IFU…).
6. **Domaine** + type d'hébergement (cPanel mutualisé par défaut).
7. **Ampleur** : site simple, ou site + plateforme cliente complète (défaut entreprise).
8. **Réalisations** (2-4 études de cas) — sinon prévoir un bandeau « projets confidentiels ».

Si l'utilisateur ne sait pas répondre, **propose** (il valide/ajuste). Ne jamais rester bloqué.

## Modèle `PARAMETRES.md` à générer
```markdown
# Paramètres — <NOM>
- Nom / Raison sociale / Forme : …
- Slogan : …            Promesse (sous-titre hero) : …
- Ville, Pays : …
- Couleur principale : #HEX  (clair : #HEX / foncé : #HEX)  | Fond : sombre|clair
- Police titres / texte / mono : … / … / …
- Pôle 1 : titre | accroche | prix | icône(lucide) | sous-services [..]
- Pôle 2 : …
- Pôle 3 : …
- Réalisations : … (ou « 100+ projets confidentiels »)
- Email / Téléphone / Adresse / RCCM / IFU / Réseaux : …
- Domaine : …   Hébergeur : …   Email expéditeur : …
- Articles home : 3..9   Thématiques blog : [~15 thèmes liés aux pôles]
- Ampleur : site | site+plateforme
```

## Valeurs de style par défaut (si non précisé)
- Ambiance premium : **couleur principale sur fond sombre**, glassmorphism, grain léger.
- Polices : un **serif display** (titres) + un **sans-serif** (texte) + un **mono** (détails),
  toutes **auto-hébergées** via `@fontsource/*` (jamais de Google Fonts en ligne : perf + RGPD).
- Icônes : `lucide-react`. Jamais d'émoji comme icône d'UI.
