---
name: "Issue #6 - GameController - Démarrage"
about: Créer GameController avec les méthodes start() et initialize()
title: "[CONTROLLER] GameController - Démarrage de partie"
labels: controller, phase-2
assignees: ''
---

## 📋 Objectif

Créer `GameController` avec les méthodes pour démarrer une nouvelle partie.

## 🎯 Méthodes à implémenter

1. **start()** : Afficher le formulaire de choix du niveau
2. **initialize()** : Créer la partie et la stocker en session

## 💡 Code

Créer `app/Controllers/GameController.php` :

```php
<?php

namespace App\Controllers;

use Core\BaseController;
use App\Models\Game;

class GameController extends BaseController
{
    /**
     * Affiche le formulaire de démarrage
     * Route : GET /game/start
     */
    public function start(): void
    {
        // Récupérer le pseudo depuis les cookies (s'il existe)
        $savedPseudo = $_COOKIE['player_name'] ?? '';

        $this->render('game/start', [
            'title' => 'Nouvelle Partie',
            'savedPseudo' => $savedPseudo
        ]);
    }

    /**
     * Initialise une nouvelle partie
     * Route : POST /game/initialize
     */
    public function initialize(): void
    {
        // Récupérer les données POST
        $playerName = trim($_POST['player_name'] ?? '');
        $difficulty = $_POST['difficulty'] ?? 'medium';

        // Validation
        if (empty($playerName) || strlen($playerName) < 3) {
            header('Location: /game/start');
            exit;
        }

        // Valider la difficulté
        if (!in_array($difficulty, ['easy', 'medium', 'hard'])) {
            $difficulty = 'medium';
        }

        // Sauvegarder le pseudo dans un cookie (7 jours)
        setcookie('player_name', $playerName, time() + (7 * 24 * 3600), '/');

        // Créer une nouvelle partie
        $game = new Game($playerName, $difficulty);
        $game->initializeCards();

        // Stocker en session
        $_SESSION['current_game'] = serialize($game);

        // Rediriger vers le jeu
        header('Location: /game/play');
        exit;
    }
}
```

## ✅ Checklist

- [ ] Fichier `app/Controllers/GameController.php` créé
- [ ] Méthode `start()` implémentée
- [ ] Méthode `initialize()` implémentée
- [ ] Validation des données POST
- [ ] Cookie du pseudo configuré
- [ ] Session du jeu initialisée

---

**Prochaine étape :** Issue #7 - GameController (Affichage)
