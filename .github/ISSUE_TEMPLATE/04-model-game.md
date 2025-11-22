---
name: "Issue #4 - Créer le modèle Game"
about: Créer la classe Game pour gérer une partie de Memory
title: "[MODEL] Créer le modèle Game"
labels: model, phase-1
assignees: ''
---

## 📋 Objectif

Créer la classe `Game` qui gère la logique d'une partie de Memory : cartes, coups, temps, fin de partie.

## 🎯 Résultat attendu

Une classe `Game` fonctionnelle qui peut :
- ✅ Initialiser un plateau de jeu avec des cartes
- ✅ Gérer le nombre de coups
- ✅ Détecter la fin de partie
- ✅ Calculer le score
- ✅ Être stockée en session

## ✅ Checklist

- [ ] Créer le fichier `app/Models/Game.php`
- [ ] Définir les propriétés
- [ ] Implémenter initializeCards()
- [ ] Implémenter getters et setters
- [ ] Implémenter isFinished()
- [ ] Implémenter calculateScore()
- [ ] Tester la classe

## 💡 Instructions détaillées

### Étape 1 : Structure de base

Créer `app/Models/Game.php` :

```php
<?php

namespace App\Models;

/**
 * Classe Game
 * ------------
 * Gère une partie de Memory
 */
class Game
{
    private array $cards = [];
    private string $playerName;
    private string $difficulty; // 'easy', 'medium', 'hard'
    private int $startTime;
    private int $moves = 0;

    public function __construct(string $playerName, string $difficulty)
    {
        $this->playerName = $playerName;
        $this->difficulty = $difficulty;
        $this->startTime = time();
    }

    // TODO: Implémenter les méthodes
}
```

### Étape 2 : Méthode initializeCards()

Cette méthode crée les cartes selon la difficulté.

```php
/**
 * Initialise les cartes du jeu selon la difficulté
 *
 * @return void
 */
public function initializeCards(): void
{
    // Nombre de paires selon la difficulté
    $pairsCount = match($this->difficulty) {
        'easy' => 6,      // 12 cartes
        'medium' => 12,   // 24 cartes
        'hard' => 18,     // 36 cartes
        default => 12
    };

    // Créer les paires de cartes
    $imageIds = [];
    for ($i = 1; $i <= $pairsCount; $i++) {
        $imageIds[] = $i;  // Image 1
        $imageIds[] = $i;  // Image 1 (doublon = paire)
    }

    // Mélanger les cartes
    shuffle($imageIds);

    // Créer les objets Card
    $this->cards = [];
    foreach ($imageIds as $index => $imageId) {
        $this->cards[] = new Card($index, $imageId);
    }
}
```

### Étape 3 : Getters et setters

```php
public function getCards(): array
{
    return $this->cards;
}

public function getPlayerName(): string
{
    return $this->playerName;
}

public function getDifficulty(): string
{
    return $this->difficulty;
}

public function getMoves(): int
{
    return $this->moves;
}

public function incrementMoves(): void
{
    $this->moves++;
}

public function getStartTime(): int
{
    return $this->startTime;
}

/**
 * Retourne la durée de la partie en secondes
 */
public function getDuration(): int
{
    return time() - $this->startTime;
}
```

### Étape 4 : Méthode isFinished()

Vérifie si toutes les paires ont été trouvées.

```php
/**
 * Vérifie si la partie est terminée
 * (toutes les cartes sont matched)
 *
 * @return bool
 */
public function isFinished(): bool
{
    foreach ($this->cards as $card) {
        if (!$card->isMatched()) {
            return false;
        }
    }
    return true;
}
```

### Étape 5 : Méthode calculateScore()

Calcule le score final basé sur le temps et le nombre de coups.

```php
/**
 * Calcule le score final
 * Formule : 1000 - (coups × 10) - (durée / 2)
 * Score minimum : 0
 *
 * @return int
 */
public function calculateScore(): int
{
    $duration = $this->getDuration();

    $score = 1000 - ($this->moves * 10) - (int)($duration / 2);

    // Score minimum = 0
    return max(0, $score);
}
```

### Étape 6 : Méthode getCardById()

Utile pour retrouver une carte par son ID.

```php
/**
 * Récupère une carte par son ID
 *
 * @param int $id
 * @return Card|null
 */
public function getCardById(int $id): ?Card
{
    foreach ($this->cards as $card) {
        if ($card->getId() === $id) {
            return $card;
        }
    }
    return null;
}
```

## 🧪 Tester la classe

Créer `test-game.php` à la racine :

```php
<?php
require_once __DIR__ . '/vendor/autoload.php';

use App\Models\Game;

// Test 1 : Créer une partie en mode easy
$game = new Game('Alice', 'easy');
$game->initializeCards();

echo "<h2>Partie créée</h2>";
echo "Joueur : {$game->getPlayerName()}<br>";
echo "Difficulté : {$game->getDifficulty()}<br>";
echo "Nombre de cartes : " . count($game->getCards()) . "<br>";
echo "Coups : {$game->getMoves()}<br>";
echo "Terminée ? " . ($game->isFinished() ? 'Oui' : 'Non') . "<br><br>";

// Test 2 : Afficher quelques cartes
echo "<h3>Premières cartes :</h3>";
foreach (array_slice($game->getCards(), 0, 6) as $card) {
    echo "Carte #{$card->getId()} - Image #{$card->getImageId()}<br>";
}
echo "<br>";

// Test 3 : Simuler des coups
$game->incrementMoves();
$game->incrementMoves();
$game->incrementMoves();
echo "Après 3 coups : {$game->getMoves()} coups<br><br>";

// Test 4 : Marquer toutes les cartes comme trouvées
echo "<h3>Simulation de fin de partie</h3>";
foreach ($game->getCards() as $card) {
    $card->setMatched();
}

echo "Toutes les cartes marquées comme trouvées<br>";
echo "Partie terminée ? " . ($game->isFinished() ? 'Oui' : 'Non') . "<br>";

// Attendre 2 secondes pour avoir une durée
sleep(2);

echo "Durée : {$game->getDuration()} secondes<br>";
echo "Score final : {$game->calculateScore()} points<br>";
```

Accéder à http://localhost:8000/../test-game.php

**Résultat attendu :**
```
Partie créée
Joueur : Alice
Difficulté : easy
Nombre de cartes : 12
Coups : 0
Terminée ? Non

Premières cartes :
Carte #0 - Image #3
Carte #1 - Image #1
...

Après 3 coups : 3 coups

Simulation de fin de partie
Toutes les cartes marquées comme trouvées
Partie terminée ? Oui
Durée : 2 secondes
Score final : 969 points
```

**⚠️ Supprimer `test-game.php` après le test !**

## 🔍 Points importants

### Difficulté et nombre de cartes

| Difficulté | Paires | Total cartes |
|------------|--------|--------------|
| easy | 6 | 12 |
| medium | 12 | 24 |
| hard | 18 | 36 |

### Formule de score

```
Score = 1000 - (Coups × 10) - (Durée / 2)
Minimum = 0
```

**Exemples :**
- 10 coups en 30 secondes → 1000 - 100 - 15 = **885 points**
- 50 coups en 120 secondes → 1000 - 500 - 60 = **440 points**
- 150 coups en 300 secondes → 0 (score négatif → 0)

### Sérialisation pour la session

Le Game sera stocké en session :

```php
// Dans le contrôleur
$_SESSION['current_game'] = serialize($game);

// Récupération
$game = unserialize($_SESSION['current_game']);
```

## ✅ Critères de validation

- [ ] La classe `Game` existe dans `app/Models/Game.php`
- [ ] `initializeCards()` crée le bon nombre de cartes selon la difficulté
- [ ] Les cartes sont bien mélangées (shuffle)
- [ ] `isFinished()` retourne true seulement si toutes les cartes sont matched
- [ ] `calculateScore()` calcule correctement le score
- [ ] `getCardById()` retrouve une carte par son ID
- [ ] Les tests passent

## 📝 Notes

- Cette classe sera utilisée par `GameController` (Issues #6-9)
- Le Game sera stocké en session pendant toute la partie
- Le score sera sauvegardé en BDD via le modèle `Score` (Issue #5)

---

**Prochaine étape :** Issue #5 - Créer le modèle Score
