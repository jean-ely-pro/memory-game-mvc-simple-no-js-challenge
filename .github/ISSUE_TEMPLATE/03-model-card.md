---
name: "Issue #3 - Créer le modèle Card"
about: Créer la classe Card pour représenter une carte du jeu
title: "[MODEL] Créer le modèle Card"
labels: model, phase-1
assignees: ''
---

## 📋 Objectif

Créer la classe `Card` qui représente une carte du jeu Memory avec ses propriétés et méthodes.

## 🎯 Résultat attendu

Une classe `Card` fonctionnelle qui peut :
- ✅ Stocker l'ID, l'image, et l'état de la carte
- ✅ Être retournée (flip) ou cachée (unflip)
- ✅ Être marquée comme trouvée (matched)
- ✅ Être sérialisée pour la session

## ✅ Checklist

- [ ] Créer le fichier `app/Models/Card.php`
- [ ] Définir les propriétés de la classe
- [ ] Implémenter le constructeur
- [ ] Implémenter les méthodes flip(), unflip(), setMatched()
- [ ] Implémenter les getters
- [ ] Tester la classe

## 💡 Instructions détaillées

### Étape 1 : Créer le fichier

Créer le fichier `app/Models/Card.php`

### Étape 2 : Structure de base

```php
<?php

namespace App\Models;

/**
 * Classe Card
 * ------------
 * Représente une carte du jeu Memory
 */
class Card
{
    private int $id;
    private int $imageId;
    private bool $isFlipped;
    private bool $isMatched;

    public function __construct(int $id, int $imageId)
    {
        $this->id = $id;
        $this->imageId = $imageId;
        $this->isFlipped = false;
        $this->isMatched = false;
    }

    // TODO: Implémenter les méthodes ci-dessous
}
```

### Étape 3 : Implémenter les méthodes

#### Méthode flip()
Retourne la carte (la rend visible).

```php
/**
 * Retourne la carte (la rend visible)
 */
public function flip(): void
{
    $this->isFlipped = true;
}
```

#### Méthode unflip()
Cache la carte.

```php
/**
 * Cache la carte
 */
public function unflip(): void
{
    $this->isFlipped = false;
}
```

#### Méthode setMatched()
Marque la carte comme trouvée (paire trouvée).

```php
/**
 * Marque la carte comme trouvée (paire validée)
 */
public function setMatched(): void
{
    $this->isMatched = true;
    $this->isFlipped = true; // Une carte trouvée reste visible
}
```

### Étape 4 : Implémenter les getters

```php
public function getId(): int
{
    return $this->id;
}

public function getImageId(): int
{
    return $this->imageId;
}

public function isFlipped(): bool
{
    return $this->isFlipped;
}

public function isMatched(): bool
{
    return $this->isMatched;
}
```

### Étape 5 : Méthode pour la sérialisation

Cette méthode sera utile pour stocker les cartes en session.

```php
/**
 * Convertit la carte en tableau (pour la session)
 */
public function toArray(): array
{
    return [
        'id' => $this->id,
        'imageId' => $this->imageId,
        'isFlipped' => $this->isFlipped,
        'isMatched' => $this->isMatched
    ];
}
```

## 🧪 Tester la classe

Créer un fichier temporaire `test-card.php` à la racine :

```php
<?php
require_once __DIR__ . '/vendor/autoload.php';

use App\Models\Card;

// Test 1 : Créer une carte
$card = new Card(1, 5);
echo "Carte créée - ID: {$card->getId()}, ImageID: {$card->getImageId()}<br>";
echo "Retournée ? " . ($card->isFlipped() ? 'Oui' : 'Non') . "<br>";
echo "Trouvée ? " . ($card->isMatched() ? 'Oui' : 'Non') . "<br><br>";

// Test 2 : Retourner la carte
$card->flip();
echo "Après flip() - Retournée ? " . ($card->isFlipped() ? 'Oui' : 'Non') . "<br><br>";

// Test 3 : Cacher la carte
$card->unflip();
echo "Après unflip() - Retournée ? " . ($card->isFlipped() ? 'Oui' : 'Non') . "<br><br>";

// Test 4 : Marquer comme trouvée
$card->setMatched();
echo "Après setMatched() - Trouvée ? " . ($card->isMatched() ? 'Oui' : 'Non') . "<br>";
echo "Retournée ? " . ($card->isFlipped() ? 'Oui' : 'Non') . "<br><br>";

// Test 5 : Conversion en tableau
$array = $card->toArray();
echo "toArray() : <pre>" . print_r($array, true) . "</pre>";
```

Accéder à http://localhost:8000/../test-card.php

**Résultat attendu :**
```
Carte créée - ID: 1, ImageID: 5
Retournée ? Non
Trouvée ? Non

Après flip() - Retournée ? Oui

Après unflip() - Retournée ? Non

Après setMatched() - Trouvée ? Oui
Retournée ? Oui

toArray() : Array
(
    [id] => 1
    [imageId] => 5
    [isFlipped] => 1
    [isMatched] => 1
)
```

**⚠️ Supprimer `test-card.php` après le test !**

## 🔍 Points importants

### Propriétés

- `$id` : Identifiant unique de la carte (1, 2, 3, etc.)
- `$imageId` : ID de l'image à afficher (1-12 généralement, en double pour les paires)
- `$isFlipped` : La carte est-elle retournée (visible) ?
- `$isMatched` : La paire a-t-elle été trouvée ?

### Logique métier

- Une carte commence cachée (`isFlipped = false`)
- Une carte commence non-trouvée (`isMatched = false`)
- Quand on trouve une paire, les 2 cartes passent en `isMatched = true`
- Une carte trouvée reste toujours visible

### Exemple d'utilisation dans le jeu

```php
// Créer 2 cartes avec la même image (une paire)
$card1 = new Card(1, 5);  // Carte #1 avec image #5
$card2 = new Card(2, 5);  // Carte #2 avec image #5 (même image)

// Le joueur clique sur la carte 1
$card1->flip();

// Le joueur clique sur la carte 2
$card2->flip();

// Vérifier si c'est une paire
if ($card1->getImageId() === $card2->getImageId()) {
    $card1->setMatched();
    $card2->setMatched();
    echo "Paire trouvée !";
}
```

## ✅ Critères de validation

- [ ] La classe `Card` existe dans `app/Models/Card.php`
- [ ] Les 4 propriétés sont définies (id, imageId, isFlipped, isMatched)
- [ ] Le constructeur initialise correctement les propriétés
- [ ] Les méthodes flip(), unflip(), setMatched() fonctionnent
- [ ] Les getters retournent les bonnes valeurs
- [ ] La méthode toArray() retourne un tableau correct
- [ ] Les tests passent

## 📝 Notes

- Cette classe sera utilisée par le modèle `Game` (Issue #4)
- Les cartes seront stockées en session via `serialize()`
- Dans le jeu Memory, on a toujours un nombre pair de cartes (2 cartes par image)

---

**Prochaine étape :** Issue #4 - Créer le modèle Game
