<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= htmlspecialchars($title ?? 'Memory Game MVC') ?></title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
    <header>
        <nav>
            <h1>🎮 Memory Game MVC</h1>
            <ul>
                <li><a href="/">Accueil</a></li>
                <!-- Les autres liens seront ajoutés au fur et à mesure -->
            </ul>
        </nav>
    </header>

    <main>
        <?= $content ?>
    </main>

    <footer>
        <p>&copy; <?= date('Y') ?> - Memory Game MVC - Formation DWWM</p>
    </footer>
</body>
</html>
