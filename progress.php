<?php
$title = 'Progress';
require_once __DIR__ . '/includes/header.php';
?>
<?php if (!app_ready()): ?>
    <section class="setup-box"><h1>Progress needs database setup</h1><p><?= h(setup_message()) ?></p></section>
<?php else: ?>
    <?php
    $stats = get_dashboard_stats();
    $levelProgress = query_all(
        'SELECT l.code, l.name, COUNT(v.id) AS total_words,
                SUM(CASE WHEN r.reviewed_at IS NOT NULL THEN 1 ELSE 0 END) AS reviewed_words,
                SUM(CASE WHEN r.due_at <= CURDATE() THEN 1 ELSE 0 END) AS due_words
         FROM levels l
         LEFT JOIN vocabulary v ON v.level_id = l.id
         LEFT JOIN reviews r ON r.vocabulary_id = v.id
         GROUP BY l.id, l.code, l.name, l.sort_order
         ORDER BY l.sort_order'
    );
    $attempts = query_all('SELECT * FROM quiz_attempts ORDER BY created_at DESC LIMIT 10');
    $recentReviews = query_all(
        'SELECT v.vietnamese, r.last_result, r.interval_days, r.due_at, r.reviewed_at
         FROM reviews r
         JOIN vocabulary v ON v.id = r.vocabulary_id
         WHERE r.reviewed_at IS NOT NULL
         ORDER BY r.reviewed_at DESC
         LIMIT 10'
    );
    ?>
    <section class="card">
        <p class="eyebrow">Progress</p>
        <h1>Track what you learned and what is due next.</h1>
    </section>

    <section class="grid cols-2" style="margin-top:1rem">
        <article class="card stat"><span>Total words</span><strong><?= h((string) $stats['words']) ?></strong></article>
        <article class="card stat"><span>Due cards</span><strong><?= h((string) $stats['due']) ?></strong></article>
        <article class="card stat"><span>Sentences</span><strong><?= h((string) $stats['sentences']) ?></strong></article>
        <article class="card stat"><span>Quiz attempts</span><strong><?= h((string) $stats['attempts']) ?></strong></article>
    </section>

    <section class="card" style="margin-top:1rem">
        <h2>Level progress</h2>
        <div class="table-wrap">
            <table>
                <thead><tr><th>Level</th><th>Words</th><th>Reviewed</th><th>Due now</th></tr></thead>
                <tbody>
                <?php foreach ($levelProgress as $row): ?>
                    <tr>
                        <td><?= h($row['code'] . ' — ' . $row['name']) ?></td>
                        <td><?= h((string) $row['total_words']) ?></td>
                        <td><?= h((string) ($row['reviewed_words'] ?? 0)) ?></td>
                        <td><?= h((string) ($row['due_words'] ?? 0)) ?></td>
                    </tr>
                <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </section>

    <section class="grid cols-2" style="margin-top:1rem">
        <article class="card">
            <h2>Recent quiz attempts</h2>
            <?php if ($attempts): ?>
                <div class="table-wrap"><table><thead><tr><th>Date</th><th>Score</th></tr></thead><tbody>
                <?php foreach ($attempts as $attempt): ?>
                    <tr><td><?= h($attempt['created_at']) ?></td><td><?= h($attempt['correct_answers'] . ' / ' . $attempt['total_questions']) ?></td></tr>
                <?php endforeach; ?>
                </tbody></table></div>
            <?php else: ?>
                <p>No quiz attempts yet.</p>
            <?php endif; ?>
        </article>
        <article class="card">
            <h2>Recent reviews</h2>
            <?php if ($recentReviews): ?>
                <div class="table-wrap"><table><thead><tr><th>Word</th><th>Result</th><th>Next due</th></tr></thead><tbody>
                <?php foreach ($recentReviews as $review): ?>
                    <tr><td><?= h($review['vietnamese']) ?></td><td><?= h($review['last_result']) ?></td><td><?= h($review['due_at']) ?></td></tr>
                <?php endforeach; ?>
                </tbody></table></div>
            <?php else: ?>
                <p>No reviews yet.</p>
            <?php endif; ?>
        </article>
    </section>
<?php endif; ?>
<?php require_once __DIR__ . '/includes/footer.php'; ?>
