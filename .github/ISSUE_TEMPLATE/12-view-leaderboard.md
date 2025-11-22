---
name: "Issue #12 - Vue leaderboard/index.php"
about: Créer la page de classement des scores
title: "[VIEW] Page de classement"
labels: view, phase-4
assignees: ''
---

## 📋 Objectif

Créer la vue `leaderboard/index.php` pour afficher le classement des meilleurs scores avec filtrage.

## 💡 Code

Créer le dossier et le fichier `app/Views/leaderboard/index.php` :

```php
<div class="leaderboard-container">
    <h2>📊 <?= htmlspecialchars($title) ?></h2>

    <!-- Filtres -->
    <div class="filters">
        <a href="/leaderboard?difficulty=all"
           class="filter-btn <?= $currentFilter === 'all' ? 'active' : '' ?>">
            Tous
        </a>
        <a href="/leaderboard?difficulty=easy"
           class="filter-btn <?= $currentFilter === 'easy' ? 'active' : '' ?>">
            Facile
        </a>
        <a href="/leaderboard?difficulty=medium"
           class="filter-btn <?= $currentFilter === 'medium' ? 'active' : '' ?>">
            Moyen
        </a>
        <a href="/leaderboard?difficulty=hard"
           class="filter-btn <?= $currentFilter === 'hard' ? 'active' : '' ?>">
            Difficile
        </a>
    </div>

    <!-- Tableau des scores -->
    <?php if (empty($scores)): ?>
        <p class="no-scores">Aucun score enregistré pour ce niveau.</p>
    <?php else: ?>
        <table class="leaderboard-table">
            <thead>
                <tr>
                    <th>🏆 Rang</th>
                    <th>👤 Pseudo</th>
                    <th>⭐ Score</th>
                    <th>👟 Coups</th>
                    <th>⏱️ Temps</th>
                    <th>📊 Difficulté</th>
                    <th>📅 Date</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($scores as $index => $score): ?>
                    <tr class="<?= $index < 3 ? 'top-' . ($index + 1) : '' ?>">
                        <td class="rank">
                            <?php if ($index === 0): ?>
                                🥇
                            <?php elseif ($index === 1): ?>
                                🥈
                            <?php elseif ($index === 2): ?>
                                🥉
                            <?php else: ?>
                                <?= $index + 1 ?>
                            <?php endif; ?>
                        </td>
                        <td class="pseudo"><?= htmlspecialchars($score['pseudo']) ?></td>
                        <td class="score"><?= $score['score'] ?> pts</td>
                        <td><?= $score['moves'] ?></td>
                        <td><?= $score['time'] ?>s</td>
                        <td><?= ucfirst($score['difficulty']) ?></td>
                        <td><?= date('d/m/Y', strtotime($score['created_at'])) ?></td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    <?php endif; ?>

    <!-- Statistiques -->
    <div class="stats">
        <p>Total de parties jouées : <strong><?= $totalGames ?></strong></p>
    </div>

    <!-- Actions -->
    <div class="leaderboard-actions">
        <a href="/game/start" class="btn btn-primary">🎮 Jouer</a>
        <a href="/" class="btn btn-secondary">🏠 Accueil</a>
    </div>
</div>
```

## ✅ Checklist

- [ ] Créer `app/Views/leaderboard/index.php`
- [ ] Filtres par difficulté
- [ ] Tableau des scores
- [ ] Médailles pour le top 3
- [ ] Statistiques
- [ ] Tester

---

**Prochaine étape :** Issue #13 - CSS complet
