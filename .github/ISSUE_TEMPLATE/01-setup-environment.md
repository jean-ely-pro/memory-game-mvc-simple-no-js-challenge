---
name: "Issue #1 - Configuration de l'environnement"
about: Installer et configurer l'environnement de développement
title: "[SETUP] Configuration de l'environnement"
labels: setup, phase-0
assignees: ''
---

## 📋 Objectif

Installer les dépendances et configurer l'environnement pour démarrer le développement du jeu Memory.

## 🎯 Résultat attendu

- ✅ Composer installé et dépendances téléchargées
- ✅ Fichier `.env` configuré avec les paramètres MySQL
- ✅ Page d'accueil accessible sur http://localhost:8000

## 📚 Prérequis

- PHP 8.0+ installé
- MySQL 5.7+ installé et démarré
- Composer installé globalement

## ✅ Checklist

- [ ] Cloner le repository
- [ ] Installer les dépendances Composer
- [ ] Créer le fichier `.env`
- [ ] Configurer les paramètres MySQL
- [ ] Tester que la page d'accueil s'affiche

## 💡 Instructions détaillées

### Étape 1 : Cloner le repository

Si ce n'est pas déjà fait :

```bash
git clone <votre-repository>.git
cd memory-game-mvc-simple-no-js
```

### Étape 2 : Installer les dépendances

```bash
composer install
```

Cette commande va :
- Télécharger le package `vlucas/phpdotenv`
- Créer le dossier `vendor/`
- Générer l'autoloader PSR-4

### Étape 3 : Créer le fichier `.env`

```bash
cp .env.example .env
```

### Étape 4 : Configurer `.env`

Éditer le fichier `.env` avec vos paramètres MySQL :

```env
DB_HOST=localhost
DB_PORT=3306
DB_NAME=mvc
DB_USER=root
DB_PASSWORD=    # Votre mot de passe MySQL (vide par défaut sur XAMPP/Laragon)
```

**⚠️ Notes importantes :**
- Si vous utilisez XAMPP/Laragon : `DB_PASSWORD=` (vide)
- Si vous utilisez MySQL standard : `DB_PASSWORD=votre_mot_de_passe`
- Le port par défaut est `3306`

### Étape 5 : Tester l'installation

Lancer le serveur PHP built-in :

```bash
php -S localhost:8000 -t public
```

Ouvrir le navigateur sur http://localhost:8000

Vous devriez voir la page d'accueil "Bienvenue sur Memory Game MVC".

## 🔍 Vérifications

### Vérifier que Composer fonctionne

```bash
composer --version
```

Doit afficher la version de Composer.

### Vérifier que le fichier .env est bien lu

Ajouter temporairement dans `public/index.php` (après la ligne 13) :

```php
echo "DB_NAME: " . $_ENV['DB_NAME'] . "<br>";
```

Rafraîchir http://localhost:8000

Vous devriez voir : `DB_NAME: mvc`

**⚠️ Supprimer cette ligne après le test !**

## 🐛 Problèmes fréquents

### Erreur "Class 'Dotenv\Dotenv' not found"

→ Vous n'avez pas exécuté `composer install`

### Erreur ".env file not found"

→ Vous n'avez pas copié `.env.example` en `.env`

### Erreur "Cannot modify header information"

→ Vous avez probablement un espace ou un BOM en début de fichier PHP

## ✅ Critères de validation

- [ ] `composer install` réussit sans erreur
- [ ] Le fichier `.env` existe et contient les bonnes valeurs
- [ ] Le serveur PHP démarre sans erreur
- [ ] La page d'accueil s'affiche correctement
- [ ] Aucun message d'erreur dans le terminal

## 📝 Notes

- Le fichier `.env` ne doit **jamais** être commité dans Git (il est dans `.gitignore`)
- Si vous changez de machine, pensez à reconfigurer `.env`
- Les modifications du `.env` nécessitent de redémarrer le serveur PHP

---

**Prochaine étape :** Issue #2 - Configuration de la base de données
