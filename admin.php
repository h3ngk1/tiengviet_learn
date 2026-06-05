<?php
require_once __DIR__ . '/includes/functions.php';

$message = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && app_ready()) {
    $action = (string) ($_POST['action'] ?? '');

    if ($action === 'save_vocabulary') {
        $id = (int) ($_POST['id'] ?? 0);
        $params = [
            (int) $_POST['level_id'],
            (int) $_POST['topic_id'],
            trim((string) $_POST['vietnamese']),
            trim((string) ($_POST['pronunciation'] ?? '')) ?: null,
            trim((string) ($_POST['part_of_speech'] ?? '')) ?: null,
            trim((string) ($_POST['meaning_en'] ?? '')) ?: null,
            trim((string) ($_POST['meaning_id'] ?? '')) ?: null,
            trim((string) ($_POST['example_vi'] ?? '')) ?: null,
            trim((string) ($_POST['example_en'] ?? '')) ?: null,
            trim((string) ($_POST['example_id'] ?? '')) ?: null,
            trim((string) ($_POST['notes'] ?? '')) ?: null,
        ];

        if ($id > 0) {
            $params[] = $id;
            execute_query(
                'UPDATE vocabulary SET level_id = ?, topic_id = ?, vietnamese = ?, pronunciation = ?, part_of_speech = ?, meaning_en = ?, meaning_id = ?, example_vi = ?, example_en = ?, example_id = ?, notes = ? WHERE id = ?',
                $params
            );
            $message = 'Vocabulary item updated.';
        } else {
            execute_query(
                'INSERT INTO vocabulary (level_id, topic_id, vietnamese, pronunciation, part_of_speech, meaning_en, meaning_id, example_vi, example_en, example_id, notes) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)',
                $params
            );
            $newId = (int) db()->lastInsertId();
            execute_query('INSERT INTO reviews (vocabulary_id, ease, interval_days, due_at) VALUES (?, 2.50, 0, CURDATE())', [$newId]);
            $message = 'Vocabulary item added.';
        }
    }
}

$title = 'Admin';
require_once __DIR__ . '/includes/header.php';
?>
<?php if (!app_ready()): ?>
    <section class="setup-box"><h1>Admin needs database setup</h1><p><?= h(setup_message()) ?></p></section>
<?php else: ?>
    <?php
    $levels = get_levels();
    $topics = get_topics();
    $editId = (int) ($_GET['edit'] ?? 0);
    $editing = $editId > 0 ? query_one('SELECT * FROM vocabulary WHERE id = ?', [$editId]) : null;
    $words = query_all(
        'SELECT v.id, v.vietnamese, v.meaning_en, v.meaning_id, l.code AS level_code, t.name AS topic_name
         FROM vocabulary v
         JOIN levels l ON l.id = v.level_id
         JOIN topics t ON t.id = v.topic_id
         ORDER BY v.updated_at DESC, v.id DESC
         LIMIT 40'
    );
    ?>
    <section class="card">
        <p class="eyebrow">Admin</p>
        <h1>Manage vocabulary content.</h1>
        <p>Add only the Vietnamese word when you discover something new, then complete meanings and examples later. New words are automatically added to flashcard review.</p>
        <?php if ($message): ?><p class="card" style="background:#f1fff8;box-shadow:none"><?= h($message) ?></p><?php endif; ?>
    </section>

    <section class="card" style="margin-top:1rem">
        <h2><?= $editing ? 'Edit vocabulary' : 'Add vocabulary' ?></h2>
        <form method="post" class="grid">
            <input type="hidden" name="action" value="save_vocabulary">
            <input type="hidden" name="id" value="<?= h((string) ($editing['id'] ?? 0)) ?>">
            <div class="form-grid">
                <select name="level_id" required>
                    <?php foreach ($levels as $level): ?>
                        <option value="<?= h((string) $level['id']) ?>" <?= (int) ($editing['level_id'] ?? 1) === (int) $level['id'] ? 'selected' : '' ?>><?= h($level['code'] . ' — ' . $level['name']) ?></option>
                    <?php endforeach; ?>
                </select>
                <select name="topic_id" required>
                    <?php foreach ($topics as $topic): ?>
                        <option value="<?= h((string) $topic['id']) ?>" <?= (int) ($editing['topic_id'] ?? 1) === (int) $topic['id'] ? 'selected' : '' ?>><?= h($topic['name']) ?></option>
                    <?php endforeach; ?>
                </select>
                <input name="vietnamese" required value="<?= h($editing['vietnamese'] ?? '') ?>" placeholder="Vietnamese word">
                <input name="pronunciation" value="<?= h($editing['pronunciation'] ?? '') ?>" placeholder="Pronunciation guide">
            </div>
            <div class="form-grid">
                <input name="part_of_speech" value="<?= h($editing['part_of_speech'] ?? '') ?>" placeholder="Part of speech (optional)">
                <input name="meaning_en" value="<?= h($editing['meaning_en'] ?? '') ?>" placeholder="English meaning (optional)">
                <input name="meaning_id" value="<?= h($editing['meaning_id'] ?? '') ?>" placeholder="Indonesian meaning (optional)">
                <input name="notes" value="<?= h($editing['notes'] ?? '') ?>" placeholder="Notes">
            </div>
            <textarea name="example_vi" placeholder="Vietnamese example sentence (optional)"><?= h($editing['example_vi'] ?? '') ?></textarea>
            <textarea name="example_en" placeholder="English sentence translation (optional)"><?= h($editing['example_en'] ?? '') ?></textarea>
            <textarea name="example_id" placeholder="Indonesian sentence translation (optional)"><?= h($editing['example_id'] ?? '') ?></textarea>
            <div class="actions">
                <button class="button" type="submit">Save vocabulary</button>
                <?php if ($editing): ?><a class="button secondary" href="admin.php">Cancel edit</a><?php endif; ?>
            </div>
        </form>
    </section>

    <section class="card" style="margin-top:1rem">
        <h2>Recent vocabulary</h2>
        <div class="table-wrap">
            <table>
                <thead><tr><th>Word</th><th>Meaning</th><th>Level</th><th>Topic</th><th></th></tr></thead>
                <tbody>
                <?php foreach ($words as $word): ?>
                    <tr>
                        <td><?= h($word['vietnamese']) ?></td>
                        <td>EN: <?= display_value($word['meaning_en']) ?><br>ID: <?= display_value($word['meaning_id']) ?></td>
                        <td><?= h($word['level_code']) ?></td>
                        <td><?= h($word['topic_name']) ?></td>
                        <td><a class="button secondary" href="admin.php?edit=<?= h((string) $word['id']) ?>">Edit</a></td>
                    </tr>
                <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </section>
<?php endif; ?>
<?php require_once __DIR__ . '/includes/footer.php'; ?>
