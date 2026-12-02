BEGIN TRANSACTION;

INSERT INTO borrowings (book_id, reader_name, borrow_date)
VALUES (1, 'Іван Петренко', '2026-12-02');

UPDATE books
SET copies_count = copies_count - 1
WHERE id = 1;

COMMIT;

BEGIN TRANSACTION;

INSERT INTO borrowings (book_id, reader_name, borrow_date)
VALUES (1, 'Олександр Коваленко', '2026-12-02');

ROLLBACK;

SELECT *
FROM borrowings;

BEGIN TRANSACTION;

INSERT INTO borrowings (book_id, reader_name, borrow_date)
VALUES (1, 'Петро Іваненко', '2026-12-02');

SELECT *
FROM borrowings;

COMMIT;

BEGIN TRANSACTION;

INSERT INTO books (id, title, copies_count)
VALUES (10, 'Нова книга', 5);

INSERT INTO books (id, title, copies_count)
VALUES (1, 'Дубль книги', 3);

SELECT *
FROM books
WHERE id = 10;

ROLLBACK;

BEGIN TRANSACTION;

INSERT INTO books (id, title, copies_count)
VALUES (11, 'Ще одна книга', 4);

INSERT INTO books (id, title, copies_count)
VALUES (1, 'Дубль книги', 3);

COMMIT;

SELECT *
FROM books
WHERE id = 11;