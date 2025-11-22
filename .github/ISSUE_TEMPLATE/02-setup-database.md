---
name: "Issue #2 - Configuration de la base de données"
about: Créer la base de données MySQL et tester la connexion
title: "[SETUP] Configuration de la base de données"
labels: setup, database, phase-0
assignees: ''
---

## 📋 Objectif

Créer la base de données `mvc` avec la table `scores` et vérifier que la connexion fonctionne.

## 🎯 Résultat attendu

- ✅ Base de données `mvc` créée
- ✅ Table `scores` créée avec 10 scores de test
- ✅ Connexion PDO fonctionnelle

## ✅ Checklist

- [ ] Importer le fichier `memory.sql`
- [ ] Vérifier que la base et la table existent
- [ ] Tester la connexion PDO

## 💡 Instructions détaillées

### Étape 1 : Importer le fichier SQL

**Option A : Via ligne de commande**

```bash
mysql -u root -p < memory.sql
```

Entrer votre mot de passe MySQL quand demandé.

**Option B : Via phpMyAdmin**

1. Ouvrir phpMyAdmin (http://localhost/phpmyadmin)
2. Onglet "Importer"
3. Choisir le fichier `memory.sql`
4. Cliquer sur "Exécuter"

**Option C : Via HeidiSQL / MySQL Workbench**

1. Ouvrir votre client MySQL
2. Fichier → Exécuter le fichier SQL
3. Sélectionner `memory.sql`

### Étape 2 : Vérifier l'import

Exécuter ces requêtes SQL :

```sql
-- Vérifier que la base existe
SHOW DATABASES LIKE 'mvc';

-- Utiliser la base
USE mvc;

-- Vérifier les tables
SHOW TABLES;

-- Compter les scores
SELECT COUNT(*) as total FROM scores;

-- Afficher les 5 meilleurs scores
SELECT pseudo, score, difficulty FROM scores ORDER BY score DESC LIMIT 5;
```

Vous devriez voir :
- Base `mvc` existe
- Table `scores` existe
- 10 scores de test

### Étape 3 : Tester la connexion PDO

Créer un fichier temporaire `test-db.php` à la racine du projet :

```php
<?php
require_once __DIR__ . '/vendor/autoload.php';

// Charger le .env
$dotenv = Dotenv\Dotenv::createImmutable(__DIR__);
$dotenv->load();

// Importer la classe Database
use Core\Database;

try {
    // Récupérer l'instance PDO
    $pdo = Database::getPdo();

    echo "✅ Connexion réussie !<br><br>";

    // Test de requête
    $stmt = $pdo->query("SELECT COUNT(*) as total FROM scores");
    $result = $stmt->fetch();
    echo "Nombre de scores dans la BDD : " . $result['total'] . "<br><br>";

    // Afficher les meilleurs scores
    $stmt = $pdo->query("SELECT pseudo, score, difficulty FROM scores ORDER BY score DESC LIMIT 5");
    echo "<h3>Top 5 :</h3>";
    echo "<ul>";
    while ($row = $stmt->fetch()) {
        echo "<li>{$row['pseudo']} : {$row['score']} points ({$row['difficulty']})</li>";
    }
    echo "</ul>";

} catch (Exception $e) {
    echo "❌ Erreur de connexion : " . $e->getMessage();
}
?>
```

Accéder à http://localhost:8000/../test-db.php

Vous devriez voir :
- ✅ Connexion réussie !
- Nombre de scores : 10
- Top 5 des scores

**⚠️ IMPORTANT : Supprimer `test-db.php` après le test !**

```bash
rm test-db.php
```

## 🔍 Structure de la table `scores`

```sql
CREATE TABLE scores (
    id INT PRIMARY KEY AUTO_INCREMENT,
    pseudo VARCHAR(50) NOT NULL,
    score INT NOT NULL,
    time INT NOT NULL,              -- Temps en secondes
    moves INT NOT NULL,              -- Nombre de coups
    difficulty ENUM('easy', 'medium', 'hard'),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

## 🐛 Problèmes fréquents

### Erreur "Access denied for user"

→ Vérifier les paramètres dans `.env` (user, password)

### Erreur "Unknown database 'mvc'"

→ La base n'a pas été créée. Vérifier l'import du fichier SQL.

### Erreur "Table 'mvc.scores' doesn't exist"

→ Le fichier SQL n'a pas été importé complètement. Réimporter.

### PDOException: "Connection refused"

→ MySQL n'est pas démarré. Lancer MySQL/MariaDB.

## ✅ Critères de validation

- [ ] La base de données `mvc` existe
- [ ] La table `scores` contient 10 lignes
- [ ] `Database::getPdo()` retourne une instance PDO
- [ ] Aucune exception n'est levée lors de la connexion
- [ ] Le fichier `test-db.php` a été supprimé

## 📝 Notes

- La classe `Core\Database` utilise le pattern **Singleton**
- Une seule connexion PDO est créée pour toute l'application
- Les paramètres de connexion viennent du fichier `.env`
- PDO est configuré en mode `ERRMODE_EXCEPTION`

---

**Prochaine étape :** Issue #3 - Créer le modèle Card
