CREATE TABLE books_raw (
    title TEXT,
    copies_count INTEGER
);

.mode csv
.import --skip 1 "vN_raw_rows.csv" books_raw

SELECT COUNT(*) FROM books_raw;

SELECT *
FROM books_raw
LIMIT 1;

DELETE FROM books_raw;

.mode csv
.separator ";"
.import --skip 1 "vN_raw_rows.csv" books_raw

SELECT COUNT(*)
FROM books_raw;

SELECT *
FROM books_raw;

SELECT *
FROM books_raw
WHERE title IS NULL OR TRIM(title) = '';

SELECT *
FROM books_raw
WHERE copies_count IS NULL
   OR TRIM(CAST(copies_count AS TEXT)) = '';

   SELECT copies_count, typeof(copies_count)
FROM books_raw;

SELECT typeof(copies_count), COUNT(*)
FROM books_raw
GROUP BY typeof(copies_count);

SELECT title, copies_count, COUNT(*) AS repetitions
FROM books_raw
GROUP BY title, copies_count
HAVING COUNT(*) > 1;

.schema books

SELECT COUNT(*) FROM books;

SELECT MAX(id) FROM books;

INSERT INTO books (title, copies_count)
SELECT DISTINCT
    NULLIF(TRIM(title), ''),
    NULLIF(TRIM(CAST(copies_count AS TEXT)), '')
FROM books_raw
WHERE NULLIF(TRIM(title), '') IS NOT NULL;

AND NULLIF(TRIM(CAST(copies_count AS TEXT)), '') IS NOT NULL

SELECT COUNT(*) FROM books;

SELECT *
FROM books
WHERE copies_count IS NULL;

DROP TABLE books_raw;

.headers on
.mode csv
.output "books_export.csv"

SELECT *
FROM books
WHERE id > 20;

.output stdout