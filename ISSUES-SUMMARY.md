# 📋 Résumé des Issues GitHub - Memory Game MVC

Ce document liste toutes les issues à créer pour guider le développement du jeu Memory.

## Phase 0 : Setup (2 issues) ✅

- [x] **Issue #1** : Configuration de l'environnement (Composer, .env)
- [x] **Issue #2** : Configuration de la base de données (import SQL, test connexion)

## Phase 1 : Modèles (3 issues)

- [ ] **Issue #3** : Créer le modèle `Card`
  - Propriétés : id, imageId, isFlipped, isMatched
  - Méthodes : flip(), unflip(), setMatched(), toArray()

- [ ] **Issue #4** : Créer le modèle `Game`
  - Propriétés : cards[], playerName, difficulty, startTime, moves
  - Méthodes : initializeCards(), getCards(), incrementMoves(), isFinished(), calculateScore()

- [ ] **Issue #5** : Créer le modèle `Score`
  - Méthodes statiques : save(), getLeaderboard(), getByDifficulty()
  - Interaction avec la table `scores`

## Phase 2 : Contrôleur de jeu (4 issues)

- [ ] **Issue #6** : Créer `GameController` - Partie 1 (démarrage)
  - Méthode `start()` : afficher le formulaire de choix du niveau
  - Méthode `initialize()` : créer une nouvelle partie et la stocker en session

- [ ] **Issue #7** : Créer `GameController` - Partie 2 (affichage)
  - Méthode `play()` : afficher le plateau de jeu avec les cartes

- [ ] **Issue #8** : Créer `GameController` - Partie 3 (logique)
  - Méthode `flipCard()` : gérer le retournement d'une carte (POST)
  - Vérification des paires
  - Gestion de l'état du jeu en session

- [ ] **Issue #9** : Créer `GameController` - Partie 4 (fin de partie)
  - Détection de fin de partie
  - Calcul et sauvegarde du score
  - Affichage de la modale de fin

## Phase 3 : Contrôleur de score (1 issue)

- [ ] **Issue #10** : Créer `ScoreController`
  - Méthode `index()` : afficher le classement
  - Filtrage par difficulté
  - Pagination (optionnel)

## Phase 4 : Vues du jeu (5 issues)

- [ ] **Issue #11** : Créer la vue `game/start.php`
  - Formulaire avec pseudo et choix du niveau
  - Récupération du pseudo depuis les cookies

- [ ] **Issue #12** : Créer la vue `game/play.php`
  - Grille de cartes avec formulaires POST
  - Affichage du temps et du nombre de coups
  - Bouton "Abandonner"

- [ ] **Issue #13** : Créer la vue `game/end.php`
  - Affichage du score final
  - Options : Rejouer, Voir le classement
  - Case à cocher "Enregistrer mon score"

- [ ] **Issue #14** : Créer la vue `leaderboard/index.php`
  - Tableau des meilleurs scores
  - Filtre par difficulté
  - Lien vers "Jouer"

- [ ] **Issue #15** : Améliorer les layouts
  - Header avec navigation dynamique
  - Affichage du pseudo si connecté
  - Styles du header/footer

## Phase 5 : CSS complet (1 issue)

- [ ] **Issue #16** : Créer les styles complets
  - Grille de cartes responsive
  - Animation de flip (CSS pur)
  - Styles des formulaires
  - Mobile-first design

## Phase 6 : Routes (1 issue)

- [ ] **Issue #17** : Configurer toutes les routes
  - Ajouter toutes les routes dans `public/index.php`
  - Tester chaque route

## Phase 7 : Tests et sécurité (2 issues)

- [ ] **Issue #18** : Tests manuels complets
  - Tester tous les scénarios de jeu
  - Vérifier les cas limites
  - Tests sur mobile/tablette

- [ ] **Issue #19** : Sécurité et validation
  - Protection XSS (htmlspecialchars)
  - Validation des entrées
  - Protection CSRF (optionnel)
  - Sessions sécurisées

## Phase 8 : Améliorations (optionnel)

- [ ] **Issue #20** : Améliorations optionnelles
  - Sons au clic (optionnel)
  - Thème sombre/clair
  - Export des scores en CSV
  - Statistiques personnelles

---

**Total : 20 issues**

**Durée estimée :** 12-16 heures de développement
