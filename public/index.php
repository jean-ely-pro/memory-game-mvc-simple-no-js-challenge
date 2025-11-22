<?php

/**
 * Point d'entrée de l'application Memory Game MVC
 * ================================================
 * Ce fichier est le seul accessible depuis le navigateur.
 * Il charge l'autoloader Composer, initialise l'environnement,
 * et démarre le routeur.
 */

// 1. Chargement de l'autoloader Composer
require_once __DIR__ . '/../vendor/autoload.php';

// 2. Chargement des variables d'environnement (.env)
$dotenv = Dotenv\Dotenv::createImmutable(__DIR__ . '/..');
$dotenv->load();

// 3. Démarrage de la session PHP (nécessaire pour le jeu)
session_start();

// 4. Import du routeur
use Core\Router;

// 5. Création d'une instance du routeur
$router = new Router();

// ============================================
// DÉFINITION DES ROUTES
// ============================================

// Route principale
$router->addRoute('GET', '/', 'HomeController', 'index');

// TODO: Ajouter les autres routes au fur et à mesure du développement
// Exemples (à décommenter et adapter) :
// $router->addRoute('GET', '/game/start', 'GameController', 'start');
// $router->addRoute('POST', '/game/initialize', 'GameController', 'initialize');
// $router->addRoute('GET', '/game/play', 'GameController', 'play');
// $router->addRoute('POST', '/game/flip-card', 'GameController', 'flipCard');
// $router->addRoute('GET', '/leaderboard', 'ScoreController', 'index');

// ============================================
// EXÉCUTION DU ROUTEUR
// ============================================

// Récupère la méthode HTTP (GET, POST, etc.)
$method = $_SERVER['REQUEST_METHOD'];

// Récupère l'URI demandée
$uri = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);

// Retire le nom du dossier si l'app n'est pas à la racine
// (utile en développement local)
$scriptName = dirname($_SERVER['SCRIPT_NAME']);
if ($scriptName !== '/') {
    $uri = str_replace($scriptName, '', $uri);
}

// Nettoie l'URI
$uri = '/' . trim($uri, '/');
if ($uri !== '/') {
    $uri = rtrim($uri, '/');
}

// Dispatch de la requête vers le bon contrôleur
$router->dispatch($method, $uri);
