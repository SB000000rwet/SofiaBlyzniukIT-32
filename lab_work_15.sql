EXPLAIN QUERY PLAN
SELECT *
FROM borrowings
WHERE book_id = 1;

CREATE INDEX idx_borrowings_book_id
ON borrowings(book_id);

EXPLAIN QUERY PLAN
SELECT *
FROM borrowings
WHERE book_id = 1;

EXPLAIN QUERY PLAN
SELECT *
FROM borrowings
WHERE book_id = 1
AND reader_name = 'Іван Петренко';

CREATE INDEX idx_borrowings_book_reader
ON borrowings(book_id, reader_name);

EXPLAIN QUERY PLAN
SELECT *
FROM borrowings
WHERE book_id = 1
AND reader_name = 'Іван Петренко';

EXPLAIN QUERY PLAN
SELECT *
FROM borrowings
ORDER BY borrow_date;

EXPLAIN QUERY PLAN
SELECT *
FROM borrowings
ORDER BY borrow_date;

DROP INDEX idx_borrowings_book_id;

EXPLAIN QUERY PLAN
SELECT *
FROM borrowings
WHERE book_id = 1;

SELECT name
FROM sqlite_master
WHERE type = 'index';