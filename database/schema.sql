CREATE DATABASE IF NOT EXISTS tiengviet_learn CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE tiengviet_learn;

DROP TABLE IF EXISTS quiz_attempts;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS grammar_notes;
DROP TABLE IF EXISTS sentences;
DROP TABLE IF EXISTS vocabulary;
DROP TABLE IF EXISTS topics;
DROP TABLE IF EXISTS levels;
DROP TABLE IF EXISTS settings;

CREATE TABLE settings (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    setting_key VARCHAR(100) NOT NULL UNIQUE,
    setting_value TEXT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE levels (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(10) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    description TEXT NULL,
    sort_order INT UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE topics (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120) NOT NULL UNIQUE,
    description TEXT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE vocabulary (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    level_id INT UNSIGNED NOT NULL,
    topic_id INT UNSIGNED NOT NULL,
    vietnamese VARCHAR(255) NOT NULL,
    pronunciation VARCHAR(255) NULL,
    part_of_speech VARCHAR(80) NULL,
    meaning_en VARCHAR(255) NULL,
    meaning_id VARCHAR(255) NULL,
    example_vi TEXT NULL,
    example_en TEXT NULL,
    example_id TEXT NULL,
    audio_url VARCHAR(500) NULL,
    notes TEXT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_vocab_level (level_id),
    INDEX idx_vocab_topic (topic_id),
    FULLTEXT INDEX ft_vocab_search (vietnamese, meaning_en, meaning_id, example_vi),
    CONSTRAINT fk_vocab_level FOREIGN KEY (level_id) REFERENCES levels(id) ON DELETE RESTRICT,
    CONSTRAINT fk_vocab_topic FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE sentences (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    level_id INT UNSIGNED NOT NULL,
    topic_id INT UNSIGNED NOT NULL,
    vietnamese TEXT NOT NULL,
    translation_en TEXT NOT NULL,
    translation_id TEXT NOT NULL,
    notes TEXT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_sentence_level (level_id),
    INDEX idx_sentence_topic (topic_id),
    CONSTRAINT fk_sentence_level FOREIGN KEY (level_id) REFERENCES levels(id) ON DELETE RESTRICT,
    CONSTRAINT fk_sentence_topic FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE grammar_notes (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    level_id INT UNSIGNED NOT NULL,
    topic_id INT UNSIGNED NULL,
    title VARCHAR(180) NOT NULL,
    explanation TEXT NOT NULL,
    example_vi TEXT NOT NULL,
    example_en TEXT NOT NULL,
    example_id TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_grammar_level FOREIGN KEY (level_id) REFERENCES levels(id) ON DELETE RESTRICT,
    CONSTRAINT fk_grammar_topic FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE reviews (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    vocabulary_id INT UNSIGNED NOT NULL UNIQUE,
    ease DECIMAL(4,2) NOT NULL DEFAULT 2.50,
    interval_days INT UNSIGNED NOT NULL DEFAULT 0,
    due_at DATE NOT NULL,
    reviewed_at DATETIME NULL,
    last_result ENUM('again', 'hard', 'good', 'easy') NULL,
    CONSTRAINT fk_review_vocab FOREIGN KEY (vocabulary_id) REFERENCES vocabulary(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE quiz_attempts (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    quiz_type VARCHAR(80) NOT NULL,
    total_questions INT UNSIGNED NOT NULL,
    correct_answers INT UNSIGNED NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
