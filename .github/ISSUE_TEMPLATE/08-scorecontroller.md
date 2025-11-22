---
name: "Issue #8 - ScoreController"
about: Créer le contrôleur pour afficher le classement
title: "[CONTROLLER] ScoreController - Classement"
labels: controller, phase-3
assignees: ''
---

## 📋 Objectif

Créer `ScoreController` pour afficher le classement des meilleurs scores avec filtrage par difficulté.

## 🎯 Résultat attendu

Un contrôleur fonctionnel qui :
- ✅ Affiche le top 20 des scores
- ✅ Permet de filtrer par difficulté (easy, medium, hard)
- ✅ Affiche les statistiques globales

## ✅ Checklist

- [ ] Créer `app/Controllers/ScoreController.php`
- [ ] Implémenter la méthode index()
- [ ] Gérer le filtrage par difficulté
- [ ] Tester l'affichage

## 💡 Instructions

### Créer le fichier

Créer `app/Controllers/ScoreController.php` :

```php
<?php

namespace App\Controllers;

use Core\BaseController;
use App\Models\Score;

/**
 * Classe ScoreController
 * ----------------------
 * Gère l'affichage du classement des scores
 */
class ScoreController extends BaseController
{
    /**
     * Affiche le classement des scores
     * Route : GET /leaderboard
     * Paramètres GET optionnels :
     * - difficulty : 'all', 'easy', 'medium', 'hard'
     */
    public function index(): void
    {
        // Récupérer le filtre de difficulté depuis l'URL
        $difficulty = $_GET['difficulty'] ?? 'all';

        // Valider le filtre
        if (!in_array($difficulty, ['all', 'easy', 'medium', 'hard'])) {
            $difficulty = 'all';
        }

        // Récupérer les scores selon le filtre
        if ($difficulty === 'all') {
            $scores = Score::getLeaderboard(20);
        } else {
            $scores = Score::getByDifficulty($difficulty, 20);
        }

        // Récupérer les statistiques globales
        $totalGames = Score::getTotalGames();

        // Passer les données à la vue
        $this->render('leaderboard/index', [
            'title' => 'Classement',
            'scores' => $scores,
            'totalGames' => $totalGames,
            'currentFilter' => $difficulty
        ]);
    }
}
```

## 🔍 Fonctionnement

### Filtrage par difficulté

**URLs possibles :**
- `/leaderboard` → Affiche tous les scores
- `/leaderboard?difficulty=easy` → Scores en mode easy uniquement
- `/leaderboard?difficulty=medium` → Scores en mode medium
- `/leaderboard?difficulty=hard` → Scores en mode hard

### Données passées à la vue

```php
[
    'title' => 'Classement',
    'scores' => [
        [
            'pseudo' => 'Alice',
            'score' => 950,
            'time' => 45,
            'moves' => 25,
            'difficulty' => 'medium',
            'created_at' => '2025-11-21 10:30:00'
        ],
        // ... autres scores
    ],
    'totalGames' => 150,
    'currentFilter' => 'all' // ou 'easy', 'medium', 'hard'
]
```

## 🧪 Tester

### Test 1 : Affichage classement complet

Accéder à http://localhost:8000/leaderboard

**Résultat attendu :**
- Liste des 20 meilleurs scores
- Toutes les difficultés confondues
- Triés par score décroissant

### Test 2 : Filtrage par difficulté

Accéder à http://localhost:8000/leaderboard?difficulty=easy

**Résultat attendu :**
- Uniquement les scores en mode "easy"
- Triés par score décroissant

### Test 3 : Statistiques

Vérifier que `$totalGames` affiche bien le nombre total de parties.

### Test 4 : Filtre invalide

Accéder à http://localhost:8000/leaderboard?difficulty=invalid

**Résultat attendu :**
- Le filtre passe automatiquement à "all"
- Pas d'erreur

## 📊 Exemple de données retournées

```php
// getLeaderboard(20) retourne :
[
    [
        'pseudo' => 'Bob',
        'score' => 980,
        'time' => 30,
        'moves' => 15,
        'difficulty' => 'hard',
        'created_at' => '2025-11-21 14:25:12'
    ],
    [
        'pseudo' => 'Alice',
        'score' => 950,
        'time' => 45,
        'moves' => 20,
        'difficulty' => 'medium',
        'created_at' => '2025-11-21 13:10:05'
    ],
    // ... 18 autres
]
```

## 🎨 Affichage dans la vue

La vue `leaderboard/index.php` (Issue #12) utilisera ces données pour afficher :

```php
<h2>Classement - <?= ucfirst($currentFilter) ?></h2>

<div class="filters">
    <a href="/leaderboard?difficulty=all">Tous</a>
    <a href="/leaderboard?difficulty=easy">Facile</a>
    <a href="/leaderboard?difficulty=medium">Moyen</a>
    <a href="/leaderboard?difficulty=hard">Difficile</a>
</div>

<table>
    <thead>
        <tr>
            <th>Rang</th>
            <th>Pseudo</th>
            <th>Score</th>
            <th>Coups</th>
            <th>Temps</th>
            <th>Difficulté</th>
        </tr>
    </thead>
    <tbody>
        <?php foreach ($scores as $index => $score): ?>
            <tr>
                <td><?= $index + 1 ?></td>
                <td><?= htmlspecialchars($score['pseudo']) ?></td>
                <td><?= $score['score'] ?> pts</td>
                <td><?= $score['moves'] ?></td>
                <td><?= $score['time'] ?>s</td>
                <td><?= ucfirst($score['difficulty']) ?></td>
            </tr>
        <?php endforeach; ?>
    </tbody>
</table>

<p>Total de parties jouées : <?= $totalGames ?></p>
```

## ✅ Critères de validation

- [ ] Le fichier `ScoreController.php` existe
- [ ] La méthode `index()` est implémentée
- [ ] Le filtrage par difficulté fonctionne
- [ ] `/leaderboard` affiche tous les scores
- [ ] `/leaderboard?difficulty=easy` affiche uniquement les scores "easy"
- [ ] Le nombre total de parties s'affiche
- [ ] Aucune erreur PHP

## 📝 Notes

- Ce contrôleur est très simple : il récupère juste les données et les passe à la vue
- Toute la logique métier est dans `Score::getLeaderboard()` et `Score::getByDifficulty()`
- La vue sera créée dans l'Issue #12

---

**Prochaine étape :** Issue #9 - Vue game/start.php
