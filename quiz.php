<?php
require_once __DIR__ . '/includes/functions.php';

$score = null;
$total = 0;

if ($_SERVER['REQUEST_METHOD'] === 'POST' && app_ready()) {
    $answers = $_POST['answers'] ?? [];
    $correct = $_POST['correct'] ?? [];
    $total = count($correct);
    $score = 0;
    foreach ($correct as $id => $expected) {
        if (($answers[$id] ?? '') === $expected) {
            $score++;
        }
    }
    if ($total > 0) {
        execute_query('INSERT INTO quiz_attempts (quiz_type, total_questions, correct_answers) VALUES (?, ?, ?)', ['meaning-choice', $total, $score]);
    }
}

$title = 'Quiz';
require_once __DIR__ . '/includes/header.php';
?>
<?php if (!app_ready()): ?>
    <section class="setup-box"><h1>Quiz needs database setup</h1><p><?= h(setup_message()) ?></p></section>
<?php else: ?>
    <?php
    $questions = query_all(
        'SELECT v.*, l.code AS level_code, t.name AS topic_name
         FROM vocabulary v
         JOIN levels l ON l.id = v.level_id
         JOIN topics t ON t.id = v.topic_id
         WHERE v.meaning_en IS NOT NULL AND v.meaning_id IS NOT NULL
         ORDER BY RAND()
         LIMIT 5'
    );
    $pool = query_all('SELECT meaning_en, meaning_id FROM vocabulary WHERE meaning_en IS NOT NULL AND meaning_id IS NOT NULL ORDER BY RAND() LIMIT 30');
    ?>
    <section class="card">
        <p class="eyebrow">Practice quiz</p>
        <h1>Choose the correct meaning.</h1>
        <p>Read the Vietnamese word, then pick the matching English and Indonesian meaning pair.</p>
        <?php if ($score !== null): ?>
            <div class="card" style="background:#f1fff8;box-shadow:none">
                <h2>Your score: <?= h((string) $score) ?> / <?= h((string) $total) ?></h2>
                <p><?= $score === $total ? 'Perfect. Move on to reading practice or review more cards.' : 'Review the missed words, then try again.' ?></p>
            </div>
        <?php endif; ?>
    </section>

    <?php if (!$questions): ?>
        <section class="card" style="margin-top:1rem"><h2>No quiz-ready words yet</h2><p>Add English and Indonesian meanings to vocabulary items before they appear in quizzes.</p></section>
    <?php else: ?>
    <form method="post" class="grid" style="margin-top:1rem">
        <?php foreach ($questions as $index => $question): ?>
            <?php
            $correctLabel = $question['meaning_en'] . ' / ' . $question['meaning_id'];
            $options = [$correctLabel];
            foreach ($pool as $candidate) {
                $label = $candidate['meaning_en'] . ' / ' . $candidate['meaning_id'];
                if ($label !== $correctLabel && !in_array($label, $options, true)) {
                    $options[] = $label;
                }
                if (count($options) === 4) {
                    break;
                }
            }
            shuffle($options);
            ?>
            <article class="card">
                <div><?= badge('Question ' . ($index + 1)) ?><?= badge($question['level_code']) ?><?= badge($question['topic_name']) ?></div>
                <p class="word"><?= h($question['vietnamese']) ?></p>
                <p class="meta"><?= display_value($question['pronunciation']) ?></p>
                <button class="button secondary" type="button" data-speak="<?= h($question['vietnamese']) ?>">Listen</button>
                <input type="hidden" name="correct[<?= h((string) $question['id']) ?>]" value="<?= h($correctLabel) ?>">
                <?php foreach ($options as $option): ?>
                    <label class="quiz-option">
                        <input required type="radio" name="answers[<?= h((string) $question['id']) ?>]" value="<?= h($option) ?>">
                        <?= h($option) ?>
                    </label>
                <?php endforeach; ?>
            </article>
        <?php endforeach; ?>
        <button class="button" type="submit">Submit quiz</button>
    </form>
    <?php endif; ?>
<?php endif; ?>
<?php require_once __DIR__ . '/includes/footer.php'; ?>
