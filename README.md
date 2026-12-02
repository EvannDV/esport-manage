# Esport Club Tycoon

Jeu de gestion idle / tycoon d'un club esport, jouable directement dans le navigateur.
Tout tient dans **un seul fichier** : `index.html` (HTML + CSS + JavaScript, sans dépendance ni build).

## Lancer le jeu
Ouvre `index.html` dans un navigateur récent (double-clic suffit).

## Contenu
- **Comptes multiples** : création de compte (pseudo + mot de passe/PIN), connexion rapide par profil, sauvegarde indépendante par compte dans le `localStorage`, export/import (fichier `.json` ou code), réinitialisation, déconnexion avec sauvegarde.
- **Temps** : jours / semaines / saisons / années, pause, x1, x2, x3 (raccourcis Espace, 1, 2, 3).
- **Économie** : streaming, merch, sponsors, cashprizes, transferts ; salaires, staff, loyer, électricité/Internet, entretien, prêt bancaire. Faillite après 28 jours dans le rouge.
- **Locaux** : du sous-sol chez maman au campus esport géant (équipes, postes et espaces de loisirs limités).
- **Loisirs** : machine à café, coin console, salle de sport, chef, psychologue, capsules de sieste (3 niveaux chacun).
- **Boutique** : 9 catégories de matériel × 5 gammes (Récup → Ultra-Hype RGB) avec performance, confort et fiabilité, plus l'infrastructure (Internet, électricité, climatisation).
- **Équipes** : 5 jeux (FPS Tactique, MOBA, Battle Royale, Jeu de Combat, Simulation Sportive), mercato, renégociation de salaire, repos, coachs et manager.
- **Compétitions** : focus d'équipe (entraînement, scrims, streaming, repos), Coupe Régionale → National → Major → Worlds, matchs simulés en direct selon skill, stratégie, matériel, ping, moral et fatigue.
- **Événements aléatoires**, boîte de réception (augmentations, offres de transfert), objectifs récompensés, graphiques financiers.

Note : le mot de passe est haché localement mais ne protège que contre un accès occasionnel ; les données restent dans le navigateur.
