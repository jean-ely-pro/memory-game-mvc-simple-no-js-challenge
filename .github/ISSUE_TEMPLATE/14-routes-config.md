---
name: "Issue #14 - Configuration des routes"
about: Ajouter toutes les routes dans public/index.php
title: "[ROUTES] Configuration complète"
labels: routes, phase-6
assignees: ''
---

## 📋 Objectif

Décommenter et configurer toutes les routes nécessaires dans `public/index.php`.

## 💡 Code

Dans `public/index.php`, remplacer la section routes par :

```php
// ============================================
// DÉFINITION DES ROUTES
// ============================================

// Page d'accueil
$router->addRoute('GET', '/', 'HomeController', 'index');

// Routes du jeu
$router->addRoute('GET', '/game/start', 'GameController', 'start');
$router->addRoute('POST', '/game/initialize', 'GameController', 'initialize');
$router->addRoute('GET', '/game/play', 'GameController', 'play');
$router->addRoute('POST', '/game/flip-card', 'GameController', 'flipCard');
$router->addRoute('GET', '/game/end', 'GameController', 'end');

// Routes des scores
$router->addRoute('GET', '/leaderboard', 'ScoreController', 'index');
```

## ✅ Checklist

- [ ] Routes ajoutées
- [ ] Tester chaque route
- [ ] Vérifier les redirections

---

**Prochaine étape :** Issue #15 - Tests manuels complets
