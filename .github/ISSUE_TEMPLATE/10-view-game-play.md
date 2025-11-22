---
name: "Issue #10 - Vue game/play.php"
about: Créer l'interface de jeu avec la grille de cartes
title: "[VIEW] Interface de jeu"
labels: view, phase-4
assignees: ''
---

## 📋 Objectif

Créer la vue `game/play.php` qui affiche le plateau de jeu avec les cartes sous forme de formulaires POST.

## 🎯 Résultat attendu

Une grille de cartes où :
- ✅ Chaque carte cachée = un formulaire POST
- ✅ Chaque carte retournée = affichage de l'image
- ✅ Affichage du nombre de coups et du temps
- ✅ Grille responsive selon le nombre de cartes

## ✅ Checklist

- [ ] Créer `app/Views/game/play.php`
- [ ] Afficher les statistiques (coups, temps, joueur)
- [ ] Grille de cartes avec formulaires
- [ ] Différencier cartes cachées/retournées/trouvées
- [ ] Tester sur différents niveaux

## 💡 Code

Créer `app/Views/game/play.php` :

```php
<div class="game-play-container">

    <!-- Header du jeu -->
    <div class="game-header">
        <h2>🎮 Memory Game</h2>

        <div class="game-stats">
            <div class="stat-item">
                <span class="stat-label">Joueur :</span>
                <span class="stat-value"><?= htmlspecialchars($game->getPlayerName()) ?></span>
            </div>

            <div class="stat-item">
                <span class="stat-label">Coups :</span>
                <span class="stat-value"><?= $moves ?></span>
            </div>

            <div class="stat-item">
                <span class="stat-label">Temps :</span>
                <span class="stat-value"><?= $duration ?>s</span>
            </div>

            <div class="stat-item">
                <span class="stat-label">Difficulté :</span>
                <span class="stat-value"><?= ucfirst($game->getDifficulty()) ?></span>
            </div>
        </div>
    </div>

    <!-- Grille de cartes -->
    <div class="cards-grid <?= $game->getDifficulty() ?>">
        <?php foreach ($cards as $card): ?>
            <div class="card-container">

                <?php if ($card->isMatched()): ?>
                    <!-- Carte trouvée (paire validée) -->
                    <div class="card matched">
                        <img src="/images/cards/<?= $card->getImageId() ?>.png"
                             alt="Carte <?= $card->getImageId() ?>">
                    </div>

                <?php elseif ($card->isFlipped()): ?>
                    <!-- Carte retournée (visible temporairement) -->
                    <div class="card flipped">
                        <img src="/images/cards/<?= $card->getImageId() ?>.png"
                             alt="Carte <?= $card->getImageId() ?>">
                    </div>

                <?php else: ?>
                    <!-- Carte cachée : formulaire pour la retourner -->
                    <form method="POST" action="/game/flip-card" class="card-form">
                        <input type="hidden" name="card_id" value="<?= $card->getId() ?>">
                        <button type="submit" class="card hidden">
                            <span class="card-back">?</span>
                        </button>
                    </form>

                <?php endif; ?>

            </div>
        <?php endforeach; ?>
    </div>

    <!-- Actions -->
    <div class="game-actions">
        <a href="/game/start" class="btn btn-danger" onclick="return confirm('Êtes-vous sûr de vouloir abandonner ?')">
            ❌ Abandonner
        </a>

        <form method="POST" action="/game/play" style="display: inline;">
            <button type="submit" class="btn btn-secondary">
                🔄 Rafraîchir
            </button>
        </form>
    </div>

</div>
```

## 🎨 Styles CSS (Issue #13)

```css
.game-play-container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 2rem;
}

.game-header {
    text-align: center;
    margin-bottom: 2rem;
}

.game-stats {
    display: flex;
    justify-content: center;
    gap: 2rem;
    margin-top: 1rem;
    flex-wrap: wrap;
}

.stat-item {
    background: #f0f0f0;
    padding: 0.75rem 1.5rem;
    border-radius: 8px;
}

.stat-label {
    font-weight: bold;
    margin-right: 0.5rem;
}

.stat-value {
    color: #4CAF50;
    font-size: 1.2rem;
}

/* Grille de cartes */
.cards-grid {
    display: grid;
    gap: 1rem;
    margin: 2rem auto;
    max-width: 100%;
}

/* Grilles selon difficulté */
.cards-grid.easy {
    grid-template-columns: repeat(4, 1fr); /* 4 colonnes pour 12 cartes */
    max-width: 600px;
}

.cards-grid.medium {
    grid-template-columns: repeat(6, 1fr); /* 6 colonnes pour 24 cartes */
    max-width: 800px;
}

.cards-grid.hard {
    grid-template-columns: repeat(6, 1fr); /* 6 colonnes pour 36 cartes */
    max-width: 900px;
}

/* Carte */
.card-container {
    aspect-ratio: 1; /* Cartes carrées */
}

.card, .card-form button {
    width: 100%;
    height: 100%;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    transition: transform 0.3s;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 2rem;
    background: white;
    box-shadow: 0 4px 6px rgba(0,0,0,0.1);
}

.card:hover, .card-form button:hover {
    transform: scale(1.05);
}

/* Carte cachée */
.card.hidden {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
}

/* Carte retournée */
.card.flipped {
    background: white;
}

.card.flipped img {
    max-width: 80%;
    max-height: 80%;
}

/* Carte trouvée */
.card.matched {
    background: #d4edda;
    opacity: 0.7;
    cursor: default;
}

.card.matched img {
    max-width: 80%;
    max-height: 80%;
}

/* Responsive */
@media (max-width: 768px) {
    .cards-grid.easy {
        grid-template-columns: repeat(3, 1fr);
    }

    .cards-grid.medium {
        grid-template-columns: repeat(4, 1fr);
    }

    .cards-grid.hard {
        grid-template-columns: repeat(4, 1fr);
    }
}

.game-actions {
    text-align: center;
    margin-top: 2rem;
    display: flex;
    gap: 1rem;
    justify-content: center;
}
```

## 🔍 Points importants

### 3 états de carte

1. **Cachée** (`!isFlipped && !isMatched`) :
   - Formulaire POST cliquable
   - Affiche "?"
   - Fond coloré

2. **Retournée** (`isFlipped && !isMatched`) :
   - Div non-cliquable
   - Affiche l'image
   - Temporaire (jusqu'au prochain coup)

3. **Trouvée** (`isMatched`) :
   - Div non-cliquable
   - Affiche l'image
   - Fond vert semi-transparent
   - Définitif

### Formulaires pour chaque carte

Chaque carte cachée est un **formulaire POST** :

```php
<form method="POST" action="/game/flip-card">
    <input type="hidden" name="card_id" value="3">
    <button type="submit">?</button>
</form>
```

### Grille responsive

La grille s'adapte selon la difficulté :
- **Easy** : 4 colonnes (12 cartes = 3 lignes)
- **Medium** : 6 colonnes (24 cartes = 4 lignes)
- **Hard** : 6 colonnes (36 cartes = 6 lignes)

Sur mobile, moins de colonnes pour que les cartes restent lisibles.

## 🧪 Tester

### Test 1 : Affichage du plateau

1. Démarrer une partie en mode **easy**
2. Vérifier que **12 cartes** s'affichent
3. Vérifier que toutes affichent "?"

### Test 2 : Retourner une carte

1. Cliquer sur une carte
2. Vérifier qu'elle se retourne (affiche l'image)
3. Vérifier que les stats (coups) ne changent pas encore

### Test 3 : Paire trouvée

1. Retourner 2 cartes avec la même image
2. Vérifier qu'elles restent visibles
3. Vérifier qu'elles ont le fond vert (classe `matched`)
4. Vérifier que le compteur de coups augmente

### Test 4 : Paire incorrecte

1. Retourner 2 cartes différentes
2. Cliquer sur une 3e carte
3. Vérifier que les 2 premières se cachent

### Test 5 : Responsive

1. Réduire la fenêtre du navigateur
2. Vérifier que la grille s'adapte
3. Tester sur mobile

## 🖼️ Images de cartes

Pour le moment, utilisez des **nombres** à la place des images :

```php
<!-- Temporaire : afficher le numéro -->
<div class="card flipped">
    <span style="font-size: 3rem;"><?= $card->getImageId() ?></span>
</div>
```

Les vraies images seront ajoutées dans l'Issue #19.

## ✅ Critères de validation

- [ ] Le fichier `app/Views/game/play.php` existe
- [ ] La grille de cartes s'affiche
- [ ] Les statistiques (coups, temps) sont visibles
- [ ] Cliquer sur une carte la retourne
- [ ] 2 cartes identiques restent affichées
- [ ] 2 cartes différentes se cachent au 3e clic
- [ ] Les cartes trouvées ont un fond vert
- [ ] Le bouton "Abandonner" fonctionne
- [ ] La grille est responsive

## 📝 Notes

- Cette vue est appelée par `GameController::play()` (Issue #7)
- Les formulaires POST vers `GameController::flipCard()` (Issue #7)
- Approche **100% PHP** : rechargement à chaque clic

---

**Prochaine étape :** Issue #11 - Vue game/end.php
