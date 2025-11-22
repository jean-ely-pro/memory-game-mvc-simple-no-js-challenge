# 🚀 Guide d'installation - Memory Game MVC

Guide complet pour installer et configurer le projet Memory Game MVC (version sans JavaScript).

## 📋 Prérequis

Avant de commencer, assurez-vous d'avoir installé :

- ✅ **PHP 8.0+** : `php --version`
- ✅ **MySQL 5.7+** ou MariaDB
- ✅ **Composer** : `composer --version`
- ✅ **Git** : `git --version`

### Installation des prérequis

**Sur Windows (via Laragon/XAMPP) :**
- Télécharger [Laragon](https://laragon.org/) ou [XAMPP](https://www.apachefriends.org/)
- Inclut PHP, MySQL et Apache
- Installer [Composer](https://getcomposer.org/) séparément

**Sur macOS :**
```bash
# Via Homebrew
brew install php@8.2
brew install mysql
brew install composer
```

**Sur Linux (Ubuntu/Debian) :**
```bash
sudo apt update
sudo apt install php8.2 php8.2-mysql php8.2-mbstring
sudo apt install mysql-server
sudo apt install composer
```

## 🔧 Installation du projet

### Étape 1 : Cloner le repository

```bash
git clone <votre-repository-url>
cd memory-game-mvc-simple-no-js
```

### Étape 2 : Installer les dépendances

```bash
composer install
```

Cette commande va créer le dossier `vendor/` et télécharger `vlucas/phpdotenv`.

### Étape 3 : Configurer l'environnement

```bash
# Copier le fichier d'exemple
cp .env.example .env
```

Éditer le fichier `.env` :

```env
DB_HOST=localhost
DB_PORT=3306
DB_NAME=mvc
DB_USER=root
DB_PASSWORD=        # Vide sur XAMPP/Laragon, ou votre mot de passe
```

**💡 Astuce :** Si vous ne connaissez pas votre mot de passe MySQL :
- XAMPP/Laragon : généralement vide ou `root`
- Installation standard : le mot de passe que vous avez défini lors de l'installation

### Étape 4 : Créer la base de données

**Option A : Via ligne de commande**

```bash
mysql -u root -p < memory.sql
```

**Option B : Via phpMyAdmin**

1. Ouvrir http://localhost/phpmyadmin
2. Onglet "Importer"
3. Sélectionner le fichier `memory.sql`
4. Cliquer sur "Exécuter"

**Option C : Via un client MySQL (HeidiSQL, MySQL Workbench)**

1. Se connecter à MySQL
2. Exécuter le fichier `memory.sql`

### Étape 5 : Vérifier la base de données

```sql
USE mvc;
SHOW TABLES;
SELECT COUNT(*) FROM scores;
```

Vous devriez voir la table `scores` avec 10 entrées.

### Étape 6 : Lancer le serveur

```bash
php -S localhost:8000 -t public
```

Ouvrir votre navigateur sur : **http://localhost:8000**

Vous devriez voir la page d'accueil "Bienvenue sur Memory Game MVC".

## ✅ Vérification de l'installation

### Test 1 : Page d'accueil

- [ ] http://localhost:8000 affiche la page d'accueil
- [ ] Aucune erreur PHP dans le terminal
- [ ] Le CSS est chargé correctement

### Test 2 : Connexion à la base de données

Créer un fichier `test-db.php` à la racine :

```php
<?php
require_once __DIR__ . '/vendor/autoload.php';
$dotenv = Dotenv\Dotenv::createImmutable(__DIR__);
$dotenv->load();

use Core\Database;

try {
    $pdo = Database::getPdo();
    $stmt = $pdo->query("SELECT COUNT(*) as total FROM scores");
    $result = $stmt->fetch();
    echo "✅ Connexion réussie ! Nombre de scores : " . $result['total'];
} catch (Exception $e) {
    echo "❌ Erreur : " . $e->getMessage();
}
```

Accéder à http://localhost:8000/../test-db.php

**⚠️ Supprimer ce fichier après le test !**

## 🐛 Problèmes courants

### Erreur : "Class 'Dotenv\Dotenv' not found"

**Cause :** Les dépendances Composer ne sont pas installées.

**Solution :**
```bash
composer install
```

### Erreur : "Access denied for user 'root'@'localhost'"

**Cause :** Mot de passe MySQL incorrect dans `.env`.

**Solutions :**
1. Vérifier le mot de passe dans `.env`
2. Réinitialiser le mot de passe MySQL :
   ```bash
   # Sur MySQL
   ALTER USER 'root'@'localhost' IDENTIFIED BY 'nouveau_mot_de_passe';
   ```

### Erreur : "Unknown database 'mvc'"

**Cause :** La base de données n'a pas été créée.

**Solution :**
```bash
mysql -u root -p < memory.sql
```

### Erreur : "Cannot modify header information"

**Cause :** Espaces ou BOM avant `<?php` dans un fichier PHP.

**Solution :**
- Vérifier qu'il n'y a aucun espace avant `<?php`
- Sauvegarder les fichiers en UTF-8 sans BOM

### Erreur 404 sur toutes les pages (sauf l'accueil)

**Cause :** `mod_rewrite` n'est pas activé ou `.htaccess` ne fonctionne pas.

**Solutions :**

**Sur Apache :**
1. Activer `mod_rewrite` :
   ```bash
   # Linux
   sudo a2enmod rewrite
   sudo systemctl restart apache2

   # Windows (XAMPP)
   # Éditer httpd.conf
   # Décommenter : LoadModule rewrite_module modules/mod_rewrite.so
   ```

2. Vérifier que `AllowOverride All` est défini dans la config Apache

**Avec PHP Built-in Server :**
→ Utiliser le routeur PHP à la place :
```bash
php -S localhost:8000 -t public
```

### Le CSS ne se charge pas

**Cause :** Chemin incorrect ou serveur mal configuré.

**Solution :**
1. Vérifier que `public/css/style.css` existe
2. Vérifier l'URL dans le navigateur : http://localhost:8000/css/style.css
3. Si erreur 404, vérifier `.htaccess` :
   ```apache
   RewriteCond %{REQUEST_FILENAME} !-f
   ```

## 🎓 Prochaines étapes

Maintenant que l'installation est terminée :

1. ✅ Aller sur l'onglet **Issues** du repository
2. ✅ Commencer par l'**Issue #1** : Configuration de l'environnement
3. ✅ Suivre les issues dans l'ordre
4. ✅ Développer le jeu Memory pas à pas

## 📚 Ressources

- [Documentation PHP](https://www.php.net/manual/fr/)
- [Documentation Composer](https://getcomposer.org/doc/)
- [Documentation PDO](https://www.php.net/manual/fr/book.pdo.php)
- [Pattern MVC](https://fr.wikipedia.org/wiki/Mod%C3%A8le-vue-contr%C3%B4leur)

## 🆘 Besoin d'aide ?

- Consulter les issues GitHub (instructions très détaillées)
- Vérifier les logs PHP dans le terminal
- Créer une issue avec le label "help"
- Contacter le formateur

---

**Bonne installation !** 🚀
