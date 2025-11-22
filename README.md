# Memory Game - MVC (Version 100% PHP - Sans JavaScript)

[![PHP](https://img.shields.io/badge/PHP-8.0+-777BB4?style=flat&logo=php)](https://www.php.net/)
[![MySQL](https://img.shields.io/badge/MySQL-5.7+-4479A1?style=flat&logo=mysql)](https://www.mysql.com/)
[![MVC](https://img.shields.io/badge/Architecture-MVC-green?style=flat)](https://github.com)
[![No JavaScript](https://img.shields.io/badge/JavaScript-None-red?style=flat)](https://github.com)

> 🎮 Jeu de Memory développé en PHP avec architecture MVC - **100% sans JavaScript**

## 📋 Description

Ce projet est un **template de démarrage** pour développer un jeu Memory (jeu des paires) en architecture MVC. Il est conçu dans le cadre de la formation DWWM (Développeur Web et Web Mobile).

**⚠️ IMPORTANT** : Ce repository contient uniquement le **framework MVC de base**. Le code du jeu Memory **n'est PAS fourni** - c'est à vous de le développer en suivant les issues GitHub !

## 🎯 Objectif pédagogique

Apprendre à développer une application web complète en architecture MVC en partant d'un framework minimaliste. Vous allez coder **vous-même** :

- ✅ Les modèles (Card, Game, Score)
- ✅ Les contrôleurs (GameController, ScoreController)
- ✅ Les vues (formulaires, plateau de jeu, classement)
- ✅ La logique métier (gestion des cartes, vérification des paires, calcul du score)
- ✅ Les interactions (formulaires POST, sessions PHP)

## ✨ Fonctionnalités à développer

- 🎮 **Jeu complet** : Retourner des cartes et trouver les paires
- 🎚️ **Niveaux de difficulté** : Easy (6 cartes), Medium (12 cartes), Hard (18 cartes)
- 👤 **Pseudo simple** : Saisir un pseudo (sauvegardé en cookie)
- 🏆 **Système de scoring** : Calcul basé sur le temps et le nombre de coups
- 📊 **Classement** : Top 10 des meilleurs scores
- 🔄 **100% PHP** : Formulaires POST et rechargements de page (pas de JavaScript !)
- 📱 **Responsive** : Compatible mobile, tablette et desktop

## 🛠️ Technologies

- **Backend** : PHP 8.0+
- **Base de données** : MySQL 5.7+
- **Architecture** : MVC (Modèle-Vue-Contrôleur)
- **Frontend** : HTML5, CSS3
- **Dépendances** : vlucas/phpdotenv (gestion des variables d'environnement)
- **Sécurité** : Requêtes préparées PDO, échappement XSS

## 📁 Structure fournie

```
memory-game-mvc-simple-no-js/
├── .github/
│   └── ISSUE_TEMPLATE/      # Issues GitHub pour vous guider
├── public/                   # Point d'entrée public
│   ├── index.php            # ✅ Router configuré
│   ├── .htaccess            # ✅ Réécriture d'URL
│   ├── css/
│   │   └── style.css        # ✅ Styles de base
│   ├── js/                  # (vide - pas de JS)
│   └── images/
│       └── cards/           # ⚠️ À remplir avec vos images
├── app/
│   ├── Controllers/
│   │   └── HomeController.php  # ✅ Exemple fourni
│   ├── Models/              # ⚠️ Vide - à créer
│   └── Views/
│       ├── layouts/
│       │   └── base.php     # ✅ Layout HTML fourni
│       └── home/
│           └── index.php    # ✅ Page d'accueil
├── core/                    # ✅ Framework MVC complet
│   ├── Database.php         # Singleton PDO
│   ├── Router.php           # Routeur HTTP
│   └── BaseController.php   # Classe de base
├── .env.example             # ✅ Template de configuration
├── .gitignore               # ✅ Fichiers à ignorer
├── composer.json            # ✅ Dépendances
├── memory.sql               # ✅ Structure BDD
└── README.md                # 📄 Ce fichier
```

## 🚀 Installation

### Prérequis

- PHP 8.0 ou supérieur
- MySQL 5.7 ou supérieur
- Composer
- Apache (avec mod_rewrite) ou serveur PHP built-in

### Étapes

1. **Cloner le repository**
   ```bash
   git clone <votre-repository>.git
   cd memory-game-mvc-simple-no-js
   ```

2. **Installer les dépendances**
   ```bash
   composer install
   ```

3. **Configurer l'environnement**
   ```bash
   cp .env.example .env
   ```

   Éditer `.env` avec vos paramètres MySQL :
   ```env
   DB_HOST=localhost
   DB_PORT=3306
   DB_NAME=mvc
   DB_USER=root
   DB_PASSWORD=votre_mot_de_passe
   ```

4. **Créer la base de données**
   ```bash
   mysql -u root -p < memory.sql
   ```

   Ou via phpMyAdmin :
   - Importer le fichier `memory.sql`
   - Vérifier que la base `mvc` et la table `scores` sont créées

5. **Lancer le serveur**

   **Option A : PHP Built-in Server (recommandé pour le développement)**
   ```bash
   php -S localhost:8000 -t public
   ```
   → Accéder à http://localhost:8000

   **Option B : Apache/Nginx**
   - Configurer le document root sur le dossier `/public`
   - S'assurer que `mod_rewrite` est activé (Apache)

## 🎓 Développement guidé par issues

Ce projet utilise une **approche pédagogique** basée sur des issues GitHub.

### Comment démarrer ?

1. Aller sur l'onglet **"Issues"** de ce repository
2. Vous devriez voir **20+ issues** numérotées
3. Commencer par l'**issue #1**
4. Suivre les instructions pas à pas

### Workflow recommandé

Pour chaque issue :

```bash
# 1. Lire l'issue sur GitHub (instructions détaillées)

# 2. Créer une branche (optionnel)
git checkout -b issue-01-setup-bdd

# 3. Développer selon les instructions

# 4. Tester que ça fonctionne

# 5. Commiter
git add .
git commit -m "✅ Issue #1 : Configuration BDD"

# 6. Pousser
git push origin main

# 7. Fermer l'issue sur GitHub

# 8. Passer à l'issue suivante
```

### Ordre des issues

1. **Setup** (Issues #1-2) : Configuration BDD et environnement
2. **Modèles** (Issues #3-5) : Card, Game, Score
3. **Contrôleurs** (Issues #6-9) : GameController, ScoreController
4. **Vues** (Issues #10-15) : Formulaires, plateau de jeu, classement
5. **CSS** (Issue #16) : Styles et responsive
6. **Tests** (Issue #17) : Tests et sécurité

## 🏗️ Architecture MVC

### Le pattern MVC

```
┌─────────┐      ┌──────────────┐      ┌────────┐
│  Vue    │◄─────│ Contrôleur   │─────►│ Modèle │
│ (HTML)  │      │   (Logic)    │      │  (BDD) │
└─────────┘      └──────────────┘      └────────┘
```

### Ce qui est fourni vs ce que vous créez

| Composant | Fourni | À créer |
|-----------|--------|---------|
| **Core/Database.php** | ✅ | - |
| **Core/Router.php** | ✅ | - |
| **Core/BaseController.php** | ✅ | - |
| **HomeController.php** | ✅ (exemple) | - |
| **GameController.php** | ❌ | ✅ |
| **ScoreController.php** | ❌ | ✅ |
| **Card.php** (Model) | ❌ | ✅ |
| **Game.php** (Model) | ❌ | ✅ |
| **Score.php** (Model) | ❌ | ✅ |
| **Vues du jeu** | ❌ | ✅ |
| **CSS complet** | Partiel | ✅ |

## 🎮 Comment ça marche sans JavaScript ?

### Approche 100% PHP

Au lieu d'utiliser JavaScript et AJAX :

1. **Chaque carte = un formulaire POST**
   ```html
   <form method="POST" action="/game/flip-card">
       <input type="hidden" name="card_id" value="3">
       <button type="submit">
           <img src="/images/cards/back.png" alt="?">
       </button>
   </form>
   ```

2. **Le serveur gère tout l'état**
   - Session PHP stocke l'état du jeu
   - Chaque clic = rechargement de page
   - Le serveur renvoie la page avec l'état mis à jour

3. **Avantages pédagogiques**
   - ✅ Focus sur le MVC
   - ✅ Compréhension des sessions PHP
   - ✅ Maîtrise des formulaires POST
   - ✅ Pas de complexité JavaScript

## 🔒 Sécurité

Vous devrez implémenter :

- ✅ **Requêtes préparées** PDO (protection injection SQL)
- ✅ **htmlspecialchars()** dans les vues (protection XSS)
- ✅ **Validation des entrées** côté serveur
- ✅ **Sessions sécurisées** (regenerate_id, etc.)
- ✅ **.env** non commité (credentials)

## 📚 Compétences DWWM validées

### CCP 1 : Développer la partie front-end
- Maquetter une application
- Développer une interface utilisateur web dynamique (avec PHP)

### CCP 2 : Développer la partie back-end
- Créer une base de données
- Développer les composants d'accès aux données
- Développer la partie back-end d'une application web

### Compétences techniques
- Architecture MVC
- POO en PHP
- PDO et MySQL
- Sessions et cookies
- Formulaires et validation
- Sécurité web

## 🆘 Besoin d'aide ?

- **Lire l'issue correspondante** : instructions très détaillées
- **Regarder HomeController.php** : exemple de contrôleur fonctionnel
- **Consulter les logs PHP** : erreurs affichées dans le terminal
- **Créer une issue "help"** : demander au formateur

## 📝 Exemple de formulaire Memory (à implémenter)

Voici comment une carte sera cliquable sans JavaScript :

```php
<!-- Vue game/play.php (à créer) -->
<?php foreach ($cards as $card): ?>
    <div class="card">
        <?php if ($card->isFlipped()): ?>
            <!-- Carte retournée : afficher l'image -->
            <img src="/images/cards/<?= $card->getImageId() ?>.png" alt="Carte">
        <?php else: ?>
            <!-- Carte cachée : formulaire pour la retourner -->
            <form method="POST" action="/game/flip-card">
                <input type="hidden" name="card_id" value="<?= $card->getId() ?>">
                <button type="submit">
                    <img src="/images/cards/back.png" alt="?">
                </button>
            </form>
        <?php endif; ?>
    </div>
<?php endforeach; ?>
```

## 👨‍💻 Auteur

**Développé par les apprenants de la Promo DWWM 2025 Toulon**

## 📄 Licence

Ce projet est sous licence MIT - libre d'utilisation pour l'enseignement.

---

**⚠️ CE TEMPLATE NE CONTIENT PAS LE CODE DU JEU**

Consultez les **issues GitHub** pour développer le jeu Memory de A à Z ! 🚀

**Bonne chance !** 🎮
