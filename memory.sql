-- ========================================
-- Memory Game MVC - Base de données
-- Version 100% PHP sans JavaScript
-- ========================================

DROP DATABASE IF EXISTS mvc;
CREATE DATABASE mvc CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mvc;

-- ========================================
-- Table : scores
-- Stocke les scores des parties jouées
-- ========================================
CREATE TABLE scores (
    id INT PRIMARY KEY AUTO_INCREMENT,
    pseudo VARCHAR(50) NOT NULL COMMENT 'Pseudo du joueur',
    score INT NOT NULL COMMENT 'Score calculé',
    time INT NOT NULL COMMENT 'Temps en secondes',
    moves INT NOT NULL COMMENT 'Nombre de coups',
    difficulty ENUM('easy', 'medium', 'hard') DEFAULT 'medium' COMMENT 'Niveau de difficulté',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    -- Index pour optimiser les requêtes
    INDEX idx_pseudo (pseudo),
    INDEX idx_score (score DESC),
    INDEX idx_difficulty (difficulty),
    INDEX idx_created_at (created_at DESC)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ========================================
-- Données de test (optionnelles)
-- ========================================

-- Quelques scores de test pour le développement
INSERT INTO scores (pseudo, score, time, moves, difficulty) VALUES
('Alice', 1000, 45, 20, 'easy'),
('Bob', 1500, 90, 35, 'medium'),
('Charlie', 2000, 150, 50, 'hard'),
('Diana', 1200, 60, 25, 'medium'),
('Eve', 1800, 120, 45, 'hard'),
('Frank', 950, 50, 22, 'easy'),
('Grace', 1600, 95, 38, 'medium'),
('Henry', 2100, 140, 48, 'hard'),
('Ivy', 1100, 55, 24, 'easy'),
('Jack', 1700, 110, 42, 'medium');

-- ========================================
-- Vérification
-- ========================================
SELECT 'Base de données créée avec succès !' AS Message;
SELECT COUNT(*) AS 'Nombre de scores' FROM scores;
SELECT pseudo, score, difficulty FROM scores ORDER BY score DESC LIMIT 5;
