---
name: "Issue #9 - Vue game/start.php"
about: Créer le formulaire de démarrage de partie
title: "[VIEW] Formulaire de démarrage"
labels: view, phase-4
assignees: ''
---

## 📋 Objectif

Créer la vue `game/start.php` avec un formulaire pour saisir le pseudo et choisir le niveau de difficulté.

## 🎯 Résultat attendu

Un formulaire qui envoie en POST vers `/game/initialize` avec :
- ✅ Champ pseudo (pré-rempli si cookie existe)
- ✅ Choix du niveau (easy, medium, hard)
- ✅ Bouton de validation

## ✅ Checklist

- [ ] Créer le dossier `app/Views/game/`
- [ ] Créer le fichier `app/Views/game/start.php`
- [ ] Formulaire avec champ pseudo
- [ ] Radio buttons pour la difficulté
- [ ] Validation HTML5
- [ ] Tester le formulaire

## 💡 Code

Créer `app/Views/game/start.php` :

```php
<div class="game-start-container">
    <h2><?= htmlspecialchars($title) ?></h2>

    <div class="game-intro">
        <p>Bienvenue dans le jeu Memory !</p>
        <p>Trouvez toutes les paires de cartes en un minimum de coups.</p>
    </div>

    <form method="POST" action="/game/initialize" class="game-start-form">

        <!-- Champ pseudo -->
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
                autofocus
            >
            <small>Minimum 3 caractères</small>
        </div>

        <!-- Choix de la difficulté -->
        <div class="form-group">
            <label>Niveau de difficulté :</label>

            <div class="radio-group">
                <label class="radio-label">
                    <input
                        type="radio"
                        name="difficulty"
                        value="easy"
                        checked
                    >
                    <span class="radio-text">
                        <strong>Facile</strong>
                        <small>6 paires (12 cartes)</small>
                    </span>
                </label>

                <label class="radio-label">
                    <input
                        type="radio"
                        name="difficulty"
                        value="medium"
                    >
                    <span class="radio-text">
                        <strong>Moyen</strong>
                        <small>12 paires (24 cartes)</small>
                    </span>
                </label>

                <label class="radio-label">
                    <input
                        type="radio"
                        name="difficulty"
                        value="hard"
                    >
                    <span class="radio-text">
                        <strong>Difficile</strong>
                        <small>18 paires (36 cartes)</small>
                    </span>
                </label>
            </div>
        </div>

        <!-- Boutons -->
        <div class="form-actions">
            <button type="submit" class="btn btn-primary">
                🎮 Commencer la partie
            </button>

            <a href="/" class="btn btn-secondary">
                Retour
            </a>
        </div>
    </form>

    <!-- Lien vers le classement -->
    <div class="leaderboard-link">
        <a href="/leaderboard">📊 Voir le classement</a>
    </div>
</div>
```

## 🎨 Styles CSS à ajouter (Issue #13)

```css
.game-start-container {
    max-width: 600px;
    margin: 2rem auto;
    padding: 2rem;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

.game-intro {
    margin-bottom: 2rem;
    text-align: center;
}

.form-group {
    margin-bottom: 1.5rem;
}

.form-group label {
    display: block;
    margin-bottom: 0.5rem;
    font-weight: bold;
}

.form-group input[type="text"] {
    width: 100%;
    padding: 0.75rem;
    border: 2px solid #ddd;
    border-radius: 4px;
    font-size: 1rem;
}

.radio-group {
    display: flex;
    flex-direction: column;
    gap: 1rem;
}

.radio-label {
    display: flex;
    align-items: center;
    padding: 1rem;
    border: 2px solid #ddd;
    border-radius: 4px;
    cursor: pointer;
    transition: all 0.3s;
}

.radio-label:hover {
    border-color: #4CAF50;
    background: #f0f9f0;
}

.radio-label input[type="radio"] {
    margin-right: 1rem;
}

.radio-text {
    display: flex;
    flex-direction: column;
}

.radio-text small {
    color: #666;
    font-size: 0.875rem;
}

.form-actions {
    display: flex;
    gap: 1rem;
    margin-top: 2rem;
}

.leaderboard-link {
    text-align: center;
    margin-top: 2rem;
    padding-top: 2rem;
    border-top: 1px solid #ddd;
}
```

## 🔍 Points importants

### Validation HTML5

- `required` : Champ obligatoire
- `minlength="3"` : Minimum 3 caractères
- `maxlength="50"` : Maximum 50 caractères

### Pré-remplissage du pseudo

Si l'utilisateur a déjà joué, son pseudo est récupéré depuis le cookie :

```php
$savedPseudo = $_COOKIE['player_name'] ?? '';
```

Et pré-rempli dans le formulaire :

```php
value="<?= htmlspecialchars($savedPseudo) ?>"
```

### Sécurité XSS

Toujours utiliser `htmlspecialchars()` pour afficher les données :

```php
<?= htmlspecialchars($savedPseudo) ?>
```

## 🧪 Tester

1. **Accéder à** http://localhost:8000/game/start
2. **Vérifier** que le formulaire s'affiche
3. **Saisir un pseudo** (ex: "TestUser")
4. **Choisir un niveau** (ex: easy)
5. **Cliquer sur "Commencer"**
6. **Vérifier** la redirection vers `/game/play`

### Test avec pseudo existant

1. Jouer une partie complète
2. Retourner sur `/game/start`
3. **Vérifier** que le pseudo est pré-rempli

### Test de validation

1. Essayer de soumettre sans pseudo → Erreur HTML5
2. Essayer avec 1 caractère → Erreur "minlength"
3. Essayer avec 51 caractères → Erreur "maxlength"

## ✅ Critères de validation

- [ ] Le fichier `app/Views/game/start.php` existe
- [ ] Le formulaire s'affiche correctement
- [ ] Le champ pseudo est obligatoire
- [ ] Les 3 niveaux sont proposés
- [ ] Le formulaire POST vers `/game/initialize`
- [ ] Le pseudo est pré-rempli si cookie existe
- [ ] La validation HTML5 fonctionne
- [ ] Les liens "Retour" et "Classement" fonctionnent

## 📝 Notes

- Cette vue est appelée par `GameController::start()` (Issue #6)
- Le formulaire envoie vers `GameController::initialize()` (Issue #6)
- Les styles CSS seront ajoutés dans l'Issue #13

---

**Prochaine étape :** Issue #10 - Vue game/play.php
