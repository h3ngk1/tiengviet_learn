<?php
require_once __DIR__ . '/includes/functions.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && app_ready()) {
    $vocabularyId = (int) ($_POST['vocabulary_id'] ?? 0);
    $rating = (string) ($_POST['rating'] ?? 'good');
    if ($vocabularyId > 0 && in_array($rating, ['again', 'hard', 'good', 'easy'], true)) {
        update_review($vocabularyId, $rating);
    }
    header('Location: flashcards.php');
    exit;
}

$title = 'Flashcards';
require_once __DIR__ . '/includes/header.php';
?>
<?php if (!app_ready()): ?>
    <section class="setup-box"><h1>Flashcards need database setup</h1><p><?= h(setup_message()) ?></p></section>
<?php else: ?>
    <?php
    $cards = due_vocabulary(1);
    $card = $cards[0] ?? null;
    $dueCount = (int) query_one('SELECT COUNT(*) AS total FROM reviews WHERE due_at <= CURDATE()')['total'];
    ?>
    <section class="card">
        <p class="eyebrow">Spaced repetition</p>
        <h1>Review due flashcards</h1>
        <p><?= h((string) $dueCount) ?> card<?= $dueCount === 1 ? '' : 's' ?> due today. Rate honestly: Again, Hard, Good, or Easy.</p>
    </section>

    <?php if ($card): ?>
        <section class="card flashcard" style="margin-top:1rem">
            <div class="flashcard-front">
                <div><?= badge($card['level_code']) ?><?= badge($card['topic_name']) ?></div>
                <p class="word"><?= h($card['vietnamese']) ?></p>
                <p class="meta"><?= display_value($card['pronunciation']) ?></p>
                <button class="button secondary" type="button" data-speak="<?= h($card['vietnamese']) ?>">Listen</button>
                <div class="actions" style="justify-content:center">
                    <button class="button" type="button" data-reveal-card>Reveal answer</button>
                </div>
            </div>
            <div class="flashcard-back">
                <div><?php if ($card['part_of_speech']): ?><?= badge($card['part_of_speech']) ?><?php endif; ?></div>
                <p><strong>EN:</strong> <?= display_value($card['meaning_en']) ?><br><strong>ID:</strong> <?= display_value($card['meaning_id']) ?></p>
                <?php if ($card['example_vi']): ?><p class="vn-text"><?= h($card['example_vi']) ?></p><?php endif; ?>
                <p><strong>EN:</strong> <?= display_value($card['example_en']) ?><br><strong>ID:</strong> <?= display_value($card['example_id']) ?></p>
                <?php if ($card['example_vi']): ?><button class="button secondary" type="button" data-speak="<?= h($card['example_vi']) ?>">Listen sentence</button><?php endif; ?>
                <form class="actions" style="justify-content:center" method="post">
                    <input type="hidden" name="vocabulary_id" value="<?= h((string) $card['id']) ?>">
                    <button class="button warning" name="rating" value="again" type="submit">Again</button>
                    <button class="button secondary" name="rating" value="hard" type="submit">Hard</button>
                    <button class="button success" name="rating" value="good" type="submit">Good</button>
                    <button class="button" name="rating" value="easy" type="submit">Easy</button>
                </form>
            </div>
        </section>
    <?php else: ?>
        <section class="card" style="margin-top:1rem">
            <h2>All caught up</h2>
            <p>No cards are due right now. Browse vocabulary or come back tomorrow.</p>
            <a class="button secondary" href="vocabulary.php">Browse vocabulary</a>
        </section>
    <?php endif; ?>
<?php endif; ?>
<?php require_once __DIR__ . '/includes/footer.php'; ?>
