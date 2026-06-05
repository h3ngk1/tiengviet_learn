USE tiengviet_learn;

ALTER TABLE vocabulary
    MODIFY part_of_speech VARCHAR(80) NULL,
    MODIFY meaning_en VARCHAR(255) NULL,
    MODIFY meaning_id VARCHAR(255) NULL,
    MODIFY example_vi TEXT NULL,
    MODIFY example_en TEXT NULL,
    MODIFY example_id TEXT NULL;
