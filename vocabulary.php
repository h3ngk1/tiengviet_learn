<?php
$title = 'Vocabulary';
require_once __DIR__ . '/includes/header.php';
?>
<?php if (!app_ready()): ?>
    <section class="setup-box"><h1>Vocabulary needs database setup</h1><p><?= h(setup_message()) ?></p></section>
<?php else: ?>
    <?php
    $levels = get_levels();
    $topics = get_topics();
    $level = (int) ($_GET['level'] ?? 0);
    $topic = (int) ($_GET['topic'] ?? 0);
    $search = trim((string) ($_GET['search'] ?? ''));
    $where = [];
    $params = [];

    if ($level > 0) {
        $where[] = 'v.level_id = ?';
        $params[] = $level;
    }
    if ($topic > 0) {
        $where[] = 'v.topic_id = ?';
        $params[] = $topic;
    }
    if ($search !== '') {
        $where[] = '(v.vietnamese LIKE ? OR v.meaning_en LIKE ? OR v.meaning_id LIKE ? OR v.example_vi LIKE ?)';
        $term = '%' . $search . '%';
        array_push($params, $term, $term, $term, $term);
    }

    $sql = 'SELECT v.*, l.code AS level_code, t.name AS topic_name
            FROM vocabulary v
            JOIN levels l ON l.id = v.level_id
            JOIN topics t ON t.id = v.topic_id';
    if ($where) {
        $sql .= ' WHERE ' . implode(' AND ', $where);
    }
    $sql .= ' ORDER BY l.sort_order, t.name, v.vietnamese';
    $words = query_all($sql, $params);
    ?>

    <section class="card">
        <p class="eyebrow">Vocabulary library</p>
        <h1>Learn words with meaning, pronunciation, and context.</h1>
        <form class="filters" method="get">
            <select name="level">
                <option value="0">All levels</option>
                <?php foreach ($levels as $item): ?>
                    <option value="<?= h((string) $item['id']) ?>" <?= $level === (int) $item['id'] ? 'selected' : '' ?>><?= h($item['code'] . ' — ' . $item['name']) ?></option>
                <?php endforeach; ?>
            </select>
            <select name="topic">
                <option value="0">All topics</option>
                <?php foreach ($topics as $item): ?>
                    <option value="<?= h((string) $item['id']) ?>" <?= $topic === (int) $item['id'] ? 'selected' : '' ?>><?= h($item['name']) ?></option>
                <?php endforeach; ?>
            </select>
            <input type="search" name="search" value="<?= h($search) ?>" placeholder="Search word, meaning, sentence">
            <button class="button" type="submit">Filter</button>
        </form>
    </section>

    <section class="grid cols-3" style="margin-top:1rem">
        <?php foreach ($words as $word): ?>
            <article class="card">
                <div><?= badge($word['level_code']) ?><?= badge($word['topic_name']) ?><?php if ($word['part_of_speech']): ?><?= badge($word['part_of_speech']) ?><?php endif; ?></div>
                <p class="word"><?= h($word['vietnamese']) ?></p>
                <p class="meta"><?= display_value($word['pronunciation']) ?></p>
                <p><strong>EN:</strong> <?= display_value($word['meaning_en']) ?><br><strong>ID:</strong> <?= display_value($word['meaning_id']) ?></p>
                <?php if ($word['example_vi']): ?><p class="vn-text"><?= h($word['example_vi']) ?></p><?php endif; ?>
                <p><strong>EN:</strong> <?= display_value($word['example_en']) ?><br><strong>ID:</strong> <?= display_value($word['example_id']) ?></p>
                <?php if ($word['notes']): ?><p class="meta"><?= h($word['notes']) ?></p><?php endif; ?>
                <button class="button secondary" type="button" data-speak="<?= h($word['vietnamese']) ?>">Listen word</button>
                <button class="button secondary" type="button" data-speak="<?= h($word['example_vi']) ?>">Listen sentence</button>
            </article>
        <?php endforeach; ?>
        <?php if (!$words): ?>
            <article class="card"><h2>No vocabulary found</h2><p>Try a different level, topic, or search keyword.</p></article>
        <?php endif; ?>
    </section>
<?php endif; ?>
<?php require_once __DIR__ . '/includes/footer.php'; ?>
