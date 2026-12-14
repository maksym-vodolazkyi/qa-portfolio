-- 1. Check DDL statements for selected tables from sqlite_master
SELECT name, sql
FROM sqlite_master
WHERE type = 'table'
  AND name IN ('users', 'article', 'favoritor_assoc');

-- 2. Filter users whose email does not match a given pattern
SELECT *
FROM users
WHERE email NOT LIKE '%@gmail.com';

-- 3. Join articles with authors, filter by username and date range, and sort descending
SELECT article.*
FROM article
JOIN users ON article.author_id = users.id
WHERE users.username = '1test'
  AND DATE(article."createdAt") BETWEEN '2020-07-05' AND '2020-07-07'
ORDER BY article."createdAt" DESC;

-- 4. Count articles per user using JOIN and GROUP BY
SELECT users.username, COUNT(article.id)
FROM users
JOIN article ON users.id = article.author_id
GROUP BY users.id, users.username;

-- 5. Find favorited articles per user across users, favoritor_assoc, and article
SELECT users.username, article.title
FROM users
JOIN favoritor_assoc ON users.id = favoritor_assoc.favoriter
JOIN article ON favoritor_assoc.favorited_article = article.id;
