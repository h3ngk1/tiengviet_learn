<?php

declare(strict_types=1);

require_once __DIR__ . '/../config/database.php';

function h(?string $value): string
{
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
}

function current_page(): string
{
    return basename($_SERVER['SCRIPT_NAME'] ?? 'index.php');
}

function is_active(string $page): string
{
    return current_page() === $page ? 'active' : '';
}

function query_all(string $sql, array $params = []): array
{
    $statement = db()->prepare($sql);
    $statement->execute($params);
    return $statement->fetchAll();
}

function query_one(string $sql, array $params = []): ?array
{
    $statement = db()->prepare($sql);
    $statement->execute($params);
    $row = $statement->fetch();
    return $row === false ? null : $row;
}

function execute_query(string $sql, array $params = []): void
{
    $statement = db()->prepare($sql);
    $statement->execute($params);
}

function app_ready(): bool
{
    try {
        db()->query('SELECT 1');
        return true;
    } catch (Throwable $exception) {
        return false;
    }
}

function setup_message(): string
{
    return 'Database is not ready. Create a MySQL database named tiengviet_learn, then import database/schema.sql and database/seed.sql.';
}

function get_levels(): array
{
    return query_all('SELECT * FROM levels ORDER BY sort_order');
}

function get_topics(): array
{
    return query_all('SELECT * FROM topics ORDER BY name');
}

function get_dashboard_stats(): array
{
    return [
        'words' => (int) query_one('SELECT COUNT(*) AS total FROM vocabulary')['total'],
        'sentences' => (int) query_one('SELECT COUNT(*) AS total FROM sentences')['total'],
        'due' => (int) query_one('SELECT COUNT(*) AS total FROM reviews WHERE due_at <= CURDATE()')['total'],
        'attempts' => (int) query_one('SELECT COUNT(*) AS total FROM quiz_attempts')['total'],
    ];
}

function due_vocabulary(int $limit = 1): array
{
    return query_all(
        'SELECT v.*, l.code AS level_code, t.name AS topic_name, r.interval_days, r.ease, r.due_at
         FROM reviews r
         JOIN vocabulary v ON v.id = r.vocabulary_id
         JOIN levels l ON l.id = v.level_id
         JOIN topics t ON t.id = v.topic_id
         WHERE r.due_at <= CURDATE()
         ORDER BY r.due_at ASC, v.id ASC
         LIMIT ' . max(1, $limit)
    );
}

function update_review(int $vocabularyId, string $rating): void
{
    $review = query_one('SELECT * FROM reviews WHERE vocabulary_id = ?', [$vocabularyId]);
    if (!$review) {
        execute_query('INSERT INTO reviews (vocabulary_id, ease, interval_days, due_at, last_result) VALUES (?, 2.5, 0, CURDATE(), ?)', [$vocabularyId, $rating]);
        $review = query_one('SELECT * FROM reviews WHERE vocabulary_id = ?', [$vocabularyId]);
    }

    $ease = (float) $review['ease'];
    $interval = (int) $review['interval_days'];

    if ($rating === 'again') {
        $ease = max(1.3, $ease - 0.2);
        $interval = 0;
    } elseif ($rating === 'hard') {
        $ease = max(1.3, $ease - 0.1);
        $interval = max(1, $interval + 1);
    } elseif ($rating === 'easy') {
        $ease += 0.15;
        $interval = max(4, (int) ceil(max(1, $interval) * ($ease + 0.5)));
    } else {
        $interval = max(2, (int) ceil(max(1, $interval) * $ease));
    }

    execute_query(
        'UPDATE reviews SET ease = ?, interval_days = ?, due_at = DATE_ADD(CURDATE(), INTERVAL ? DAY), last_result = ?, reviewed_at = NOW() WHERE vocabulary_id = ?',
        [$ease, $interval, $interval, $rating, $vocabularyId]
    );
}

function display_value(?string $value, string $fallback = 'Add later'): string
{
    $clean = trim((string) $value);
    return $clean === '' ? '<span class="meta">' . h($fallback) . '</span>' : h($clean);
}

function badge(string $text): string
{
    return '<span class="badge">' . h($text) . '</span>';
}
