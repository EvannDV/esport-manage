# Esport Club Tycoon

Manager esport réaliste (idle / tycoon), jouable directement dans le navigateur.
Tout tient dans **un seul fichier** : `index.html` (HTML + CSS + JavaScript, sans dépendance ni build).
Il est prévu pour être hébergé (par exemple sur GitHub Pages) et nécessite un projet Supabase.

## Configuration Supabase (une seule fois)
1. Crée un projet sur https://supabase.com.
2. Dans **SQL Editor**, exécute `supabase/schema.sql` (table `saves` + règles de sécurité RLS).
3. Dans **Authentication → URL Configuration**, mets l'adresse du site comme **Site URL** (ex. `https://evanndv.github.io/esport-manage/`) et ajoute-la aux **Redirect URLs**.
4. Dans `index.html`, `SUPABASE_URL` et `SUPABASE_ANON_KEY` sont déjà renseignés pour le projet du jeu (à changer seulement si tu utilises un autre projet) (Project Settings → API, clé **anon / publishable** uniquement, jamais la clé `service_role`).

Seul le jeton de connexion Supabase est conservé dans le navigateur ; la partie elle-même n'existe que dans le cloud.

## Le jeu en bref
- **6 vrais jeux** : League of Legends, Rocket League, Valorant, Counter-Strike 2, EA SPORTS FC, Street Fighter 6, avec leurs vrais rôles (Top/Jungle/Mid/ADC/Support, Entry/AWPer/IGL…).
- **Vrai circuit** par jeu : Division 2 → ligue nationale (LFL, VCL France, RLCS Open…) → ligue élite (LEC, VCT EMEA, ESL Pro League, RLCS Europe…), puis l'international (MSI, VCT Masters, Majors CS2, RLCS Major, EVO…) et les championnats du monde (Worlds, VCT Champions, RLCS World Championship, Capcom Cup…).
- **Temps réel, 1 jour de jeu = 1 vrai jour** (heure locale) : chaque jour, entraînement + **scrim à 14:00**, **2e scrim à 17:00**, et pendant les splits **un match officiel tous les 2 jours à 20:00**. Impossible d'accélérer ou de sauter un match : on progresse petit à petit. Le monde continue hors connexion (résumé « Pendant ton absence » au retour ; au-delà de 14 jours, le club est mis en sommeil, et on ne fait jamais faillite en étant absent).
- **Saison de 8 semaines** : pré-saison/mercato (1 semaine), split de printemps (7 journées + playoffs), événement international, split d'été, Worlds, intersaison. Classements, montées et relégations.
- **Matchs avec une vraie part de hasard** : forme du jour de chaque équipe, variance map par map, BO1 à BO7. Même la meilleure équipe du monde peut tomber en quart de finale.
- **Packs** : les premiers joueurs de chaque section sortent d'un pack de départ (cartes Bronze / Argent / Or / Élite). Tous les recrutements suivants passent par le mercato.
- **Mercato aux enchères** : ~60 agents libres par jeu, filtrables. Tu proposes salaire, durée, prime et place de titulaire ; les clubs rivaux surenchérissent pendant 3 jours ; le joueur choisit selon l'argent **et** l'attractivité de ta structure (notoriété, locaux, matériel, division, coach…).
- **Contrats** qui expirent, prolongations, demandes d'augmentation, offres de rachat, retraites.
- **Joueurs et staff réalistes** : visage illustré unique pour chaque joueur, coach, manager, chef et psy ; prénoms et noms selon la nationalité ; champions / agents / voitures / personnages favoris ; traits de caractère (Travailleur, Leader, Streamer né, Clutch, Tilt facile, Zen, Talent brut) avec de vrais effets.
- **À distance, puis au local** : au début, chaque joueur joue de chez lui avec son matériel perso. Une fois un local loué (sous-sol → appartement → gaming house → bureaux → campus), il vient jouer sur un poste du club : cohésion plus rapide, coach et loisirs à 100 %.
- **Setups personnalisés par joueur** : PC ou console selon le jeu, composants (processeur, carte graphique, RAM, SSD, boîtier), écran, souris, clavier ou manette / stick arcade, casque, bureau, chaise, éclairage. Vrais produits et vraies marques (NVIDIA, AMD, Intel, BenQ ZOWIE, Logitech, Razer, Wooting, Secretlab, Herman Miller, IKEA, Elgato…) aux prix réels, avec marché, stock, revente et pannes.
- **Marché illustré** : chaque produit a son illustration (carte graphique, processeur, écran avec sa fréquence, souris, clavier, manette, stick arcade, chaise, bureau, lampe…) aux couleurs de sa marque.
- **Immobilier** : 15 biens au choix dans plusieurs villes (Lille, Nantes, Lyon, Bordeaux, Paris, Aix, Marseille…), chacun avec ses avantages et ses défauts (prix, loyer, postes, ambiance, visibilité, fibre incluse).
- **Aménagement du local** : décoration, isolation acoustique, studio de stream, salle d'analyse vidéo, chambres, boutique du club ; il suit le club quand il déménage.
- **Gestion** : entraînement (mode Auto recommandé), moral, fatigue, burnout, cohésion, coachs, manager, loisirs, sponsors, merch, prêt bancaire.
- **Facile à prendre en main** : conseiller du club, guide « Premiers pas », compte à rebours avant le prochain match, infobulles « ? ».
- **Interface mobile dédiée** : sur téléphone, barre du haut compacte (club, trésorerie, prochain match et compte à rebours), barre d'onglets en bas de l'écran, sections secondaires repliables, mercato en cartes avec filtres et tri repliés, fenêtres en panneaux du bas. Toutes les options du jeu restent accessibles.
- **Comptes en ligne (Supabase)** : connexion obligatoire, progression sauvegardée en continu dans le cloud et retrouvée sur n'importe quel appareil. Sans connexion Internet, le jeu se met en pause.

Joueurs, clubs adverses et marques sponsors sont fictifs.
