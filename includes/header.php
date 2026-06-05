<?php
require_once __DIR__ . '/functions.php';
$title = $title ?? 'Belajar Bahasa Vietnam';
?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= h($title) ?> | Tiếng Việt Learn</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
<header class="site-header">
    <a class="brand" href="index.php">
        <span class="brand-mark">TV</span>
        <span>Tiếng Việt Learn</span>
    </a>
    <button class="nav-toggle" type="button" data-nav-toggle>Menu</button>
    <nav class="site-nav" data-nav>
        <a class="<?= is_active('index.php') ?>" href="index.php">Dashboard</a>
        <a class="<?= is_active('vocabulary.php') ?>" href="vocabulary.php">Vocabulary</a>
        <a class="<?= is_active('flashcards.php') ?>" href="flashcards.php">Flashcards</a>
        <a class="<?= is_active('quiz.php') ?>" href="quiz.php">Quiz</a>
        <a class="<?= is_active('reading.php') ?>" href="reading.php">Reading</a>
        <a class="<?= is_active('progress.php') ?>" href="progress.php">Progress</a>
        <a class="<?= is_active('admin.php') ?>" href="admin.php">Admin</a>
    </nav>
</header>
<main class="container">
