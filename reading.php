<?php
$title = 'Reading Practice';
require_once __DIR__ . '/includes/header.php';
?>
<?php if (!app_ready()): ?>
    <section class="setup-box"><h1>Reading needs database setup</h1><p><?= h(setup_message()) ?></p></section>
<?php else: ?>
    <?php
    $sentences = query_all(
        'SELECT s.*, l.code AS level_code, t.name AS topic_name
         FROM sentences s
         JOIN levels l ON l.id = s.level_id
         JOIN topics t ON t.id = s.topic_id
         ORDER BY l.sort_order, s.id'
    );
    $grammar = query_all(
        'SELECT g.*, l.code AS level_code, t.name AS topic_name
         FROM grammar_notes g
         JOIN levels l ON l.id = g.level_id
         LEFT JOIN topics t ON t.id = g.topic_id
         ORDER BY l.sort_order, g.id'
    );
    ?>
    <section class="card">
        <p class="eyebrow">Reading practice</p>
        <h1>Read short Vietnamese sentences aloud.</h1>
        <p>Try to understand the Vietnamese first, listen if needed, then reveal English and Indonesian translations.</p>
    </section>

    <section class="grid cols-2" style="margin-top:1rem">
        <?php foreach ($sentences as $sentence): ?>
            <?php $target = '#translation-' . $sentence['id']; ?>
            <article class="card">
                <div><?= badge($sentence['level_code']) ?><?= badge($sentence['topic_name']) ?></div>
                <p class="vn-text"><?= h($sentence['vietnamese']) ?></p>
                <?php if ($sentence['notes']): ?><p class="meta"><?= h($sentence['notes']) ?></p><?php endif; ?>
                <div class="actions">
                    <button class="button secondary" type="button" data-speak="<?= h($sentence['vietnamese']) ?>">Listen</button>
                    <button class="button" type="button" data-toggle-translation="<?= h($target) ?>">Toggle translation</button>
                </div>
                <div class="translation" id="translation-<?= h((string) $sentence['id']) ?>">
                    <p><strong>EN:</strong> <?= h($sentence['translation_en']) ?></p>
                    <p><strong>ID:</strong> <?= h($sentence['translation_id']) ?></p>
                </div>
            </article>
        <?php endforeach; ?>
    </section>

    <section class="card" style="margin-top:1rem">
        <p class="eyebrow">Grammar notes</p>
        <h2>Small patterns that unlock many sentences</h2>
    </section>
    <section class="grid cols-2" style="margin-top:1rem">
        <?php foreach ($grammar as $note): ?>
            <article class="card">
                <div><?= badge($note['level_code']) ?><?php if ($note['topic_name']): ?><?= badge($note['topic_name']) ?><?php endif; ?></div>
                <h3><?= h($note['title']) ?></h3>
                <p><?= h($note['explanation']) ?></p>
                <p class="vn-text"><?= h($note['example_vi']) ?></p>
                <p><strong>EN:</strong> <?= h($note['example_en']) ?><br><strong>ID:</strong> <?= h($note['example_id']) ?></p>
            </article>
        <?php endforeach; ?>
    </section>
<?php endif; ?>
<?php require_once __DIR__ . '/includes/footer.php'; ?>
