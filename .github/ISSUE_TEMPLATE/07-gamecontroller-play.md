---
name: "Issue #7 - GameController - Affichage et logique flip"
about: Implémenter les méthodes play(), flipCard() et end()
title: "[CONTROLLER] GameController - Jeu et logique"
labels: controller, phase-2
assignees: ''
---

## 📋 Objectif

Compléter `GameController` avec la logique du jeu : afficher le plateau, gérer les clics sur les cartes, détecter la fin de partie.

## 🎯 Méthodes à implémenter

1. **play()** : Afficher le plateau de jeu
2. **flipCard()** : Gérer le retournement d'une carte (POST)
3. **end()** : Afficher la fin de partie

## ✅ Checklist

- [ ] Implémenter play()
- [ ] Implémenter flipCard() avec logique de paires
- [ ] Implémenter end()
- [ ] Gérer la fin de partie
- [ ] Sauvegarder le score
- [ ] Tester le flux complet

## 💡 Instructions détaillées

### Méthode play() - Afficher le plateau

Ajouter dans `app/Controllers/GameController.php` :

```php
/**
 * Affiche le plateau de jeu
 * Route : GET /game/play
 */
public function play(): void
{
    // Vérifier qu'une partie est en cours
    if (!isset($_SESSION['current_game'])) {
        header('Location: /game/start');
        exit;
    }

    // Récupérer la partie depuis la session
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

### Méthode flipCard() - Retourner une carte

Cette méthode gère toute la logique du jeu :

```php
/**
 * Gère le retournement d'une carte (POST)
 * Route : POST /game/flip-card
 */
public function flipCard(): void
{
    // Vérifier qu'une partie existe
    if (!isset($_SESSION['current_game'])) {
        header('Location: /game/start');
        exit;
    }

    // Récupérer la partie
    $game = unserialize($_SESSION['current_game']);

    // Récupérer l'ID de la carte cliquée
    $cardId = (int) ($_POST['card_id'] ?? -1);

    // Récupérer la carte
    $card = $game->getCardById($cardId);

    // Vérifier que la carte existe et n'est pas déjà trouvée
    if (!$card || $card->isMatched()) {
        header('Location: /game/play');
        exit;
    }

    // Retourner la carte cliquée
    $card->flip();

    // Compter les cartes actuellement retournées (non-matched)
    $flippedCards = array_filter($game->getCards(), function($c) {
        return $c->isFlipped() && !$c->isMatched();
    });

    // Si 2 cartes sont retournées : vérifier si c'est une paire
    if (count($flippedCards) === 2) {
        // Incrémenter le compteur de coups
        $game->incrementMoves();

        // Récupérer les 2 cartes retournées
        $cards = array_values($flippedCards);

        // Vérifier si les imageId correspondent (= paire trouvée)
        if ($cards[0]->getImageId() === $cards[1]->getImageId()) {
            // PAIRE TROUVÉE !
            $cards[0]->setMatched();
            $cards[1]->setMatched();
        }
        // Sinon : les cartes restent retournées pour ce tour
        // Elles seront cachées au prochain clic
    }

    // Si plus de 2 cartes sont retournées : cacher toutes les non-matched
    if (count($flippedCards) > 2) {
        foreach ($game->getCards() as $c) {
            if ($c->isFlipped() && !$c->isMatched()) {
                $c->unflip();
            }
        }
        // Retourner la nouvelle carte cliquée
        $card->flip();
    }

    // Sauvegarder la partie mise à jour en session
    $_SESSION['current_game'] = serialize($game);

    // Vérifier si la partie est terminée (toutes les paires trouvées)
    if ($game->isFinished()) {
        // Calculer le score final
        $score = $game->calculateScore();

        // Sauvegarder en base de données
        Score::save(
            $game->getPlayerName(),
            $score,
            $game->getDuration(),
            $game->getMoves(),
            $game->getDifficulty()
        );

        // Stocker le score pour l'affichage
        $_SESSION['final_score'] = $score;
        $_SESSION['final_moves'] = $game->getMoves();
        $_SESSION['final_duration'] = $game->getDuration();

        // Supprimer la partie en cours
        unset($_SESSION['current_game']);

        // Rediriger vers la page de fin
        header('Location: /game/end');
        exit;
    }

    // Rediriger vers le plateau (rechargement)
    header('Location: /game/play');
    exit;
}
```

### Méthode end() - Afficher la fin de partie

```php
/**
 * Affiche la fin de partie avec le score
 * Route : GET /game/end
 */
public function end(): void
{
    // Récupérer les données de fin depuis la session
    $finalScore = $_SESSION['final_score'] ?? 0;
    $finalMoves = $_SESSION['final_moves'] ?? 0;
    $finalDuration = $_SESSION['final_duration'] ?? 0;

    $this->render('game/end', [
        'title' => 'Partie terminée !',
        'score' => $finalScore,
        'moves' => $finalMoves,
        'duration' => $finalDuration
    ]);

    // Nettoyer la session après affichage
    unset($_SESSION['final_score']);
    unset($_SESSION['final_moves']);
    unset($_SESSION['final_duration']);
}
```

### Import nécessaire

N'oubliez pas d'importer la classe Score en haut du fichier :

```php
use App\Models\Score;
```

## 🎮 Logique du jeu expliquée

### Fonctionnement du flip

1. **Premier clic** : La carte se retourne (1 carte retournée)
2. **Deuxième clic** : La 2e carte se retourne (2 cartes retournées)
   - Si **même imageId** → Les 2 cartes passent en `matched`
   - Sinon → Elles restent retournées pour ce tour
3. **Troisième clic** : Les cartes non-matched se cachent, la nouvelle carte se retourne

### Compteur de coups

Un coup = une tentative de paire (quand 2 cartes sont retournées)

### Fin de partie

La partie se termine quand `isMatched()` est `true` pour toutes les cartes.

## 🧪 Tester

1. **Démarrer une partie** : `/game/start`
2. **Choisir un niveau** : easy (12 cartes)
3. **Cliquer sur 2 cartes identiques** → Elles doivent rester visibles
4. **Cliquer sur 2 cartes différentes** → Elles doivent se cacher au 3e clic
5. **Trouver toutes les paires** → Redirection vers `/game/end`
6. **Vérifier** que le score est sauvegardé en BDD

```sql
SELECT * FROM scores ORDER BY created_at DESC LIMIT 1;
```

## 🐛 Problèmes fréquents

### Les cartes ne se cachent pas

→ Vérifier la condition `count($flippedCards) > 2`

### Le score n'est pas sauvegardé

→ Vérifier que `Score::save()` est bien appelé dans `if ($game->isFinished())`

### Erreur "Class 'Score' not found"

→ Ajouter `use App\Models\Score;` en haut du fichier

### La partie ne se termine jamais

→ Vérifier que `setMatched()` est bien appelé sur les 2 cartes de la paire

## ✅ Critères de validation

- [ ] `play()` affiche le plateau correctement
- [ ] Cliquer sur une carte la retourne
- [ ] 2 cartes identiques restent visibles (matched)
- [ ] 2 cartes différentes se cachent au 3e clic
- [ ] Le compteur de coups s'incrémente
- [ ] La partie se termine quand toutes les paires sont trouvées
- [ ] Le score est sauvegardé en BDD
- [ ] Redirection vers `/game/end` fonctionne
- [ ] La page de fin affiche le score

## 📝 Notes

- La logique est **100% côté serveur** (PHP)
- Chaque clic = 1 formulaire POST = 1 rechargement de page
- L'état du jeu est stocké en `$_SESSION['current_game']`
- Le jeu fonctionne **sans aucun JavaScript**

---

**Prochaine étape :** Issue #8 - ScoreController
