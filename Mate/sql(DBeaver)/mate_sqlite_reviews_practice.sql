-- 1. Create a test table for practicing inserts and queries
CREATE TABLE reviews_test (
    id INTEGER,
    review_name TEXT,
    review_text TEXT,
    review_author_id INTEGER,
    article_id INTEGER
);

-- 2. Insert sample test records
INSERT INTO reviews_test (id, review_name, review_text, review_author_id, article_id)
VALUES
    (1, 'Qwerty 1', 'Lorem 1', 001, 1),
    (2, 'Qwerty 1', 'Lorem 2', 002, 1),
    (3, 'Qwerty 3', 'Lorem 3', 003, 2),
    (4, 'Qwerty 4', 'Lorem 4', 004, 2),
    (5, 'Qwerty 5', 'Lorem 5', 005, 3);

-- 3. Check inserted test records and existing articles
SELECT * FROM reviews_test;

SELECT * FROM article;

-- 4. Add a new column to the table structure
ALTER TABLE reviews_test
ADD COLUMN created_at TEXT;

-- 5. Update values in the newly added column
UPDATE reviews_test
SET created_at = '01-01-2222';

-- 6. Delete the last two rows based on rowid ordering
DELETE FROM reviews_test
WHERE rowid IN (
    SELECT rowid
    FROM reviews_test
    ORDER BY rowid DESC
    LIMIT 2
);

-- 7. Drop old reviews table and recreate it with primary key, NOT NULL constraints, and foreign key to article
DROP TABLE IF EXISTS reviews;

CREATE TABLE reviews (
    id INTEGER PRIMARY KEY,
    review_name TEXT NOT NULL,
    review_text TEXT NOT NULL,
    review_author_id INTEGER NOT NULL,
    article_id INTEGER NOT NULL,
    FOREIGN KEY (article_id) REFERENCES article(id)
);
