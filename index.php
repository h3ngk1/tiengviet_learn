<?php
$title = 'Dashboard';
require_once __DIR__ . '/includes/header.php';
?>
<?php if (!app_ready()): ?>
    <section class="setup-box">
        <p class="eyebrow">Setup needed</p>
        <h1>Connect your learning database</h1>
        <p><?= h(setup_message()) ?></p>
        <div class="actions">
            <a class="button" href="database/schema.sql">View schema</a>
            <a class="button secondary" href="database/seed.sql">View seed data</a>
        </div>
    </section>
<?php else: ?>
    <?php $stats = get_dashboard_stats(); ?>
    <section class="hero">
        <div class="hero-panel">
            <p class="eyebrow">Vietnamese learning path</p>
            <h1>Build Vietnamese vocabulary one useful sentence at a time.</h1>
            <p>Study A1-A2 words, hear Vietnamese pronunciation with browser TTS, review due cards, and practice with short readings.</p>
            <div class="actions">
                <a class="button" href="flashcards.php">Review due cards</a>
                <a class="button secondary" href="vocabulary.php">Browse vocabulary</a>
            </div>
        </div>
        <div class="card">
            <h2>Daily loop</h2>
            <ol>
                <li>Learn 5-10 new words.</li>
                <li>Review due flashcards.</li>
                <li>Practice one quiz.</li>
                <li>Read two example sentences aloud.</li>
            </ol>
        </div>
    </section>

    <section class="grid cols-2" style="margin-top:1rem">
        <article class="card stat"><span>Total words</span><strong><?= h((string) $stats['words']) ?></strong></article>
        <article class="card stat"><span>Sentences</span><strong><?= h((string) $stats['sentences']) ?></strong></article>
        <article class="card stat"><span>Due today</span><strong><?= h((string) $stats['due']) ?></strong></article>
        <article class="card stat"><span>Quiz attempts</span><strong><?= h((string) $stats['attempts']) ?></strong></article>
    </section>

    <section class="grid cols-3" style="margin-top:1rem">
        <article class="card">
            <h3>A1 Beginner</h3>
            <p>Greetings, pronouns, family, food, daily verbs, time, and basic adjectives.</p>
            <a class="button secondary" href="vocabulary.php?level=1">Start A1</a>
        </article>
        <article class="card">
            <h3>A2 Elementary</h3>
            <p>Travel, shopping, directions, money, and polite everyday requests.</p>
            <a class="button secondary" href="vocabulary.php?level=2">Start A2</a>
        </article>
        <article class="card">
            <h3>Speaking support</h3>
            <p>Use the Listen buttons to play Vietnamese words and sentences in browsers with vi-VN voices.</p>
            <button class="button secondary" type="button" data-speak="Xin chào, tôi học tiếng Việt mỗi ngày.">Try pronunciation</button>
        </article>
    </section>
<?php endif; ?>
<?php require_once __DIR__ . '/includes/footer.php'; ?>
