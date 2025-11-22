---
name: "Issue #5 - Créer le modèle Score"
about: Créer la classe Score pour gérer les scores en base de données
title: "[MODEL] Créer le modèle Score"
labels: model, database, phase-1
assignees: ''
---

## 📋 Objectif

Créer la classe `Score` pour sauvegarder et récupérer les scores depuis la base de données.

## 🎯 Résultat attendu

Une classe `Score` avec des méthodes statiques pour :
- ✅ Sauvegarder un score en BDD
- ✅ Récupérer le classement (Top 10)
- ✅ Filtrer par difficulté
- ✅ Compter le nombre de parties

## ✅ Checklist

- [ ] Créer `app/Models/Score.php`
- [ ] Implémenter save()
- [ ] Implémenter getLeaderboard()
- [ ] Implémenter getByDifficulty()
- [ ] Implémenter getTotalGames()
- [ ] Tester avec la BDD

## 💡 Instructions

### Structure de base

```php
<?php

namespace App\Models;

use Core\Database;
use PDO;

class Score
{
    /**
     * Sauvegarde un score en base de données
     */
    public static function save(
        string $pseudo,
        int $score,
        int $time,
        int $moves,
        string $difficulty
    ): bool {
        $pdo = Database::getPdo();

        $sql = "INSERT INTO scores (pseudo, score, time, moves, difficulty)
                VALUES (:pseudo, :score, :time, :moves, :difficulty)";

        $stmt = $pdo->prepare($sql);

        return $stmt->execute([
            'pseudo' => $pseudo,
            'score' => $score,
            'time' => $time,
            'moves' => $moves,
            'difficulty' => $difficulty
        ]);
    }

    /**
     * Récupère le classement (Top N)
     */
    public static function getLeaderboard(int $limit = 10): array
    {
        $pdo = Database::getPdo();

        $sql = "SELECT pseudo, score, time, moves, difficulty, created_at
                FROM scores
                ORDER BY score DESC, time ASC
                LIMIT :limit";

        $stmt = $pdo->prepare($sql);
        $stmt->bindValue(':limit', $limit, PDO::PARAM_INT);
        $stmt->execute();

        return $stmt->fetchAll();
    }

    /**
     * Récupère les scores par difficulté
     */
    public static function getByDifficulty(string $difficulty, int $limit = 10): array
    {
        $pdo = Database::getPdo();

        $sql = "SELECT pseudo, score, time, moves, difficulty, created_at
                FROM scores
                WHERE difficulty = :difficulty
                ORDER BY score DESC, time ASC
                LIMIT :limit";

        $stmt = $pdo->prepare($sql);
        $stmt->bindValue(':difficulty', $difficulty);
        $stmt->bindValue(':limit', $limit, PDO::PARAM_INT);
        $stmt->execute();

        return $stmt->fetchAll();
    }

    /**
     * Compte le nombre total de parties jouées
     */
    public static function getTotalGames(): int
    {
        $pdo = Database::getPdo();

        $sql = "SELECT COUNT(*) as total FROM scores";
        $stmt = $pdo->query($sql);
        $result = $stmt->fetch();

        return (int) $result['total'];
    }
}
```

## 🧪 Test

Créer `test-score.php` :

```php
<?php
require_once __DIR__ . '/vendor/autoload.php';

use App\Models\Score;

// Test 1 : Sauvegarder un score
echo "<h2>Test 1 : Sauvegarder un score</h2>";
$saved = Score::save('TestUser', 850, 45, 25, 'medium');
echo $saved ? "✅ Score sauvegardé<br>" : "❌ Erreur<br>";
echo "<br>";

// Test 2 : Classement général
echo "<h2>Test 2 : Top 5</h2>";
$leaderboard = Score::getLeaderboard(5);
foreach ($leaderboard as $entry) {
    echo "{$entry['pseudo']} : {$entry['score']} pts ({$entry['difficulty']})<br>";
}
echo "<br>";

// Test 3 : Classement par difficulté
echo "<h2>Test 3 : Top 3 en mode 'easy'</h2>";
$easyScores = Score::getByDifficulty('easy', 3);
foreach ($easyScores as $entry) {
    echo "{$entry['pseudo']} : {$entry['score']} pts<br>";
}
echo "<br>";

// Test 4 : Total de parties
echo "<h2>Test 4 : Statistiques</h2>";
$total = Score::getTotalGames();
echo "Nombre total de parties : {$total}<br>";
```

**⚠️ Supprimer après le test !**

## ✅ Critères de validation

- [ ] `save()` insère correctement en BDD
- [ ] `getLeaderboard()` retourne les meilleurs scores
- [ ] `getByDifficulty()` filtre correctement
- [ ] `getTotalGames()` compte toutes les parties
- [ ] Utilisation de requêtes préparées (sécurité)

---

**Prochaine étape :** Issue #6 - GameController (Partie 1)
