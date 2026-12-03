CREATE TABLE readers (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT
);

CREATE TABLE books (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title TEXT NOT NULL,
    author TEXT,
    price REAL,
    copies_count INTEGER
);

CREATE TABLE borrowings (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    reader_id INTEGER NOT NULL,
    book_id INTEGER NOT NULL,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (reader_id) REFERENCES readers(id),
    FOREIGN KEY (book_id) REFERENCES books(id)
);

.headers on
.mode csv
.output readers.csv
SELECT * FROM readers;
.output stdout

.headers on
.mode csv
.output books.csv
SELECT * FROM books;
.output stdout

.headers on
.mode csv
.output borrowings.csv
SELECT * FROM borrowings;
.output stdout1

SELECT setval(
    pg_get_serial_sequence('readers', 'id'),
    COALESCE(MAX(id), 1),
    MAX(id) IS NOT NULL
)
FROM readers;

SELECT setval(
    pg_get_serial_sequence('books', 'id'),
    COALESCE(MAX(id), 1),
    MAX(id) IS NOT NULL
)
FROM books;

SELECT setval(
    pg_get_serial_sequence('borrowings', 'id'),
    COALESCE(MAX(id), 1),
    MAX(id) IS NOT NULL
)
FROM borrowings;

INSERT INTO readers (full_name, email)
VALUES ('Тестовий читач', 'test@example.com')
RETURNING *;

SELECT 'readers' AS table_name, COUNT(*) FROM readers
UNION ALL
SELECT 'books', COUNT(*) FROM books
UNION ALL
SELECT 'borrowings', COUNT(*) FROM borrowings;

SELECT 'readers', COUNT(*) FROM readers
UNION ALL
SELECT 'books', COUNT(*) FROM books
UNION ALL
SELECT 'borrowings', COUNT(*) FROM borrowings;

INSERT INTO borrowings (reader_id, book_id, borrow_date)
VALUES (999999, 1, CURRENT_DATE);