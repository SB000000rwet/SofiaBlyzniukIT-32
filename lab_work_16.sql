SELECT COUNT(*)
FROM books;

CREATE TABLE books_import (
    title TEXT,
    copies_count INTEGER
);

.mode csv
.import --skip 1 "books.csv" books_import

SELECT *
FROM books_import;

INSERT INTO books (title, copies_count)
SELECT title, copies_count
FROM books_import;

DROP TABLE books_import;

SELECT COUNT(*)
FROM books;

SELECT *
FROM books
WHERE title IN (
    'Книга 1',
    'Книга 2',
    'Книга 3',
    'Книга 4',
    'Книга 5',
    'Книга 6',
    'Книга 7',
    'Книга 8'
);

.mode csv
.import --skip 1 "books.csv" books