# 📋 Templates d'Issues Complètes - Memory Game MVC

Ce fichier contient tous les templates d'issues restantes à créer.

## Issues créées ✅

- [x] Issue #1 : Configuration environnement
- [x] Issue #2 : Configuration BDD
- [x] Issue #3 : Modèle Card
- [x] Issue #4 : Modèle Game
- [x] Issue #5 : Modèle Score
- [x] Issue #6 : GameController (Démarrage)

## Issues à créer manuellement 📝

### Issue #7 - GameController (Affichage et logique flip)

**Fichier** : `07-gamecontroller-play.md`

```markdown
---
name: "Issue #7 - GameController - Affichage et logique"
about: Implémenter play() et flipCard()
title: "[CONTROLLER] GameController - Jeu et logique flip"
labels: controller, phase-2
---

## Méthodes à implémenter

### play() - Afficher le plateau

```php
public function play(): void
{
    // Vérifier qu'une partie existe
    if (!isset($_SESSION['current_game'])) {
        header('Location: /game/start');
        exit;
    }

    // Récupérer la partie
    $game = unserialize($_SESSION['current_game']);

    // Passer les données à la vue
    $this->render('game/play', [
        'title' => 'Memory Game',
        'game' => $game,
        'cards' => $game->getCards(),
        'moves' => $game->getMoves(),
        'duration' => $game->getDuration()
    ]);
}
```

### flipCard() - Retourner une carte (POST)

```php
public function flipCard(): void
{
    if (!isset($_SESSION['current_game'])) {
        header('Location: /game/start');
        exit;
    }

    $game = unserialize($_SESSION['current_game']);
    $cardId = (int) ($_POST['card_id'] ?? -1);

    // Récupérer la carte
    $card = $game->getCardById($cardId);
    if (!$card || $card->isMatched()) {
        header('Location: /game/play');
        exit;
    }

    // Retourner la carte
    $card->flip();

    // Compter les cartes retournées non-matched
    $flippedCards = array_filter($game->getCards(), function($c) {
        return $c->isFlipped() && !$c->isMatched();
    });

    // Si 2 cartes retournées
    if (count($flippedCards) === 2) {
        $game->incrementMoves();

        // Vérifier si c'est une paire
        $cards = array_values($flippedCards);
        if ($cards[0]->getImageId() === $cards[1]->getImageId()) {
            // Paire trouvée !
            $cards[0]->setMatched();
            $cards[1]->setMatched();
        } else {
            // Pas une paire : cacher après affichage
            // (on laisse visibles pour ce tour, elles seront cachées au prochain coup)
        }
    }

    // Si plus de 2 cartes retournées : cacher toutes les non-matched
    if (count($flippedCards) > 2) {
        foreach ($game->getCards() as $c) {
            if ($c->isFlipped() && !$c->isMatched()) {
                $c->unflip();
            }
        }
        // Retourner la nouvelle carte
        $card->flip();
    }

    // Sauvegarder en session
    $_SESSION['current_game'] = serialize($game);

    // Vérifier si la partie est terminée
    if ($game->isFinished()) {
        // Sauvegarder le score
        $score = $game->calculateScore();
        Score::save(
            $game->getPlayerName(),
            $score,
            $game->getDuration(),
            $game->getMoves(),
            $game->getDifficulty()
        );

        // Stocker le score pour l'affichage
        $_SESSION['final_score'] = $score;

        // Supprimer la partie en cours
        unset($_SESSION['current_game']);

        header('Location: /game/end');
        exit;
    }

    header('Location: /game/play');
    exit;
}
```

### end() - Afficher la fin de partie

```php
public function end(): void
{
    $finalScore = $_SESSION['final_score'] ?? 0;

    $this->render('game/end', [
        'title' => 'Partie terminée !',
        'score' => $finalScore
    ]);

    // Nettoyer la session
    unset($_SESSION['final_score']);
}
```
```

---

### Issue #8 - ScoreController

**Fichier** : `08-scorecontroller.md`

```markdown
---
name: "Issue #8 - ScoreController"
about: Créer le contrôleur pour le classement
title: "[CONTROLLER] ScoreController"
labels: controller, phase-3
---

## Code

```php
<?php

namespace App\Controllers;

use Core\BaseController;
use App\Models\Score;

class ScoreController extends BaseController
{
    public function index(): void
    {
        // Récupérer le filtre de difficulté
        $difficulty = $_GET['difficulty'] ?? 'all';

        // Récupérer les scores
        if ($difficulty === 'all') {
            $scores = Score::getLeaderboard(20);
        } else {
            $scores = Score::getByDifficulty($difficulty, 20);
        }

        $totalGames = Score::getTotalGames();

        $this->render('leaderboard/index', [
            'title' => 'Classement',
            'scores' => $scores,
            'totalGames' => $totalGames,
            'currentFilter' => $difficulty
        ]);
    }
}
```
```

---

### Issue #9 - Vue game/start.php

```markdown
---
name: "Issue #9 - Vue game/start"
about: Créer le formulaire de démarrage
title: "[VIEW] Formulaire de démarrage"
labels: view, phase-4
---

## Code

Créer `app/Views/game/start.php` :

```php
<div class="game-start">
    <h2><?= htmlspecialchars($title) ?></h2>

    <form method="POST" action="/game/initialize">
        <div class="form-group">
            <label for="player_name">Votre pseudo :</label>
            <input
                type="text"
                id="player_name"
                name="player_name"
                value="<?= htmlspecialchars($savedPseudo) ?>"
                placeholder="Entrez votre pseudo"
                required
                minlength="3"
                maxlength="50"
            >
        </div>

        <div class="form-group">
            <label>Niveau de difficulté :</label>

            <label class="radio-label">
                <input type="radio" name="difficulty" value="easy" checked>
                Facile (12 cartes)
            </label>

            <label class="radio-label">
                <input type="radio" name="difficulty" value="medium">
                Moyen (24 cartes)
            </label>

            <label class="radio-label">
                <input type="radio" name="difficulty" value="hard">
                Difficile (36 cartes)
            </label>
        </div>

        <button type="submit" class="btn btn-primary">Commencer la partie</button>
    </form>
</div>
```
```

---

### Issue #10 - Vue game/play.php

```markdown
---
name: "Issue #10 - Vue game/play"
about: Créer l'interface de jeu avec grille de cartes
title: "[VIEW] Interface de jeu"
labels: view, phase-4
---

## Code

```php
<div class="game-container">
    <div class="game-header">
        <h2>Memory Game</h2>
        <div class="game-stats">
            <span>Coups : <?= $moves ?></span>
            <span>Temps : <?= $duration ?>s</span>
            <span>Joueur : <?= htmlspecialchars($game->getPlayerName()) ?></span>
        </div>
    </div>

    <div class="cards-grid">
        <?php foreach ($cards as $card): ?>
            <div class="card-container">
                <?php if ($card->isFlipped() || $card->isMatched()): ?>
                    <!-- Carte visible -->
                    <div class="card flipped">
                        <img src="/images/cards/<?= $card->getImageId() ?>.png" alt="Carte">
                    </div>
                <?php else: ?>
                    <!-- Carte cachée : formulaire pour la retourner -->
                    <form method="POST" action="/game/flip-card" style="margin: 0;">
                        <input type="hidden" name="card_id" value="<?= $card->getId() ?>">
                        <button type="submit" class="card hidden">
                            <span>?</span>
                        </button>
                    </form>
                <?php endif; ?>
            </div>
        <?php endforeach; ?>
    </div>

    <div class="game-actions">
        <a href="/game/start" class="btn btn-secondary">Abandonner</a>
    </div>
</div>
```
```

---

### Issues #11-20 (Résumé rapide)

**Issue #11** : Vue game/end.php (affichage score final)

**Issue #12** : Vue leaderboard/index.php (tableau des scores)

**Issue #13** : CSS complet (grille, cartes, animations)

**Issue #14** : Routes dans public/index.php

**Issue #15** : Tests manuels complets

**Issue #16** : Sécurité et validation

**Issue #17** : Améliorations CSS responsive

**Issue #18** : Documentation finale

**Issue #19** : Images de cartes (ajout de 12 images)

**Issue #20** : Bonus optionnels

---

## 🚀 Pour créer ces issues sur GitHub

### Option 1 : Manuellement

1. Aller sur GitHub → Issues → New Issue
2. Copier-coller le contenu de chaque template
3. Ajouter les labels appropriés

### Option 2 : Script Python

Utiliser le script `create-issues-from-templates.py` fourni dans le dossier parent.

### Option 3 : GitHub CLI

```bash
gh issue create --title "[CONTROLLER] GameController - Jeu" --body "..." --label controller,phase-2
```

---

**Total : 20 issues pour guider complètement le développement**
