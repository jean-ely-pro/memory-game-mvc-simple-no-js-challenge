---
name: "Issue #11 - Vue game/end.php"
about: Créer la page de fin de partie avec affichage du score
title: "[VIEW] Page de fin de partie"
labels: view, phase-4
assignees: ''
---

## 📋 Objectif

Créer la vue `game/end.php` pour afficher le score final et proposer des actions.

## 💡 Code

Créer `app/Views/game/end.php` :

```php
<div class="game-end-container">
    <h2>🎉 Partie terminée !</h2>

    <div class="score-display">
        <div class="score-main">
            <span class="score-label">Votre score :</span>
            <span class="score-value"><?= $score ?></span>
            <span class="score-unit">points</span>
        </div>

        <div class="score-details">
            <div class="detail-item">
                <span class="detail-icon">👟</span>
                <span class="detail-value"><?= $moves ?></span>
                <span class="detail-label">coups</span>
            </div>

            <div class="detail-item">
                <span class="detail-icon">⏱️</span>
                <span class="detail-value"><?= $duration ?></span>
                <span class="detail-label">secondes</span>
            </div>
        </div>
    </div>

    <div class="end-actions">
        <a href="/game/start" class="btn btn-primary">
            🎮 Rejouer
        </a>

        <a href="/leaderboard" class="btn btn-secondary">
            📊 Voir le classement
        </a>

        <a href="/" class="btn btn-secondary">
            🏠 Accueil
        </a>
    </div>

    <div class="score-saved-message">
        <p>✅ Votre score a été enregistré dans le classement !</p>
    </div>
</div>
```

## ✅ Checklist

- [ ] Créer `app/Views/game/end.php`
- [ ] Afficher le score
- [ ] Afficher les statistiques
- [ ] Boutons d'actions
- [ ] Tester

---

**Prochaine étape :** Issue #12 - Vue leaderboard/index.php
