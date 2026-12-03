CREATE VIEW active_borrowings AS
SELECT
    id,
    reader_id,
    book_id,
    borrow_date
FROM borrowings
WHERE return_date IS NULL;

SELECT * FROM active_borrowings;

SELECT COUNT(*) FROM active_borrowings;

INSERT INTO borrowings (
    reader_id,
    book_id,
    borrow_date,
    return_date
)
VALUES (
    1,
    1,
    CURRENT_DATE,
    NULL
);

SELECT COUNT(*) FROM active_borrowings;

SELECT * FROM active_borrowings;

INSERT INTO active_borrowings (
    reader_id,
    book_id,
    borrow_date
)
VALUES (
    1,
    1,
    CURRENT_DATE
);

SELECT *
FROM borrowings
ORDER BY id DESC
LIMIT 5;

CREATE MATERIALIZED VIEW active_borrowings_materialized AS
SELECT
    id,
    reader_id,
    book_id,
    borrow_date
FROM borrowings
WHERE return_date IS NULL;

SELECT COUNT(*)
FROM active_borrowings;

SELECT COUNT(*)
FROM active_borrowings_materialized;

INSERT INTO borrowings (
    reader_id,
    book_id,
    borrow_date,
    return_date
)
VALUES (
    1,
    1,
    CURRENT_DATE,
    NULL
);

SELECT COUNT(*) FROM active_borrowings;

SELECT COUNT(*) FROM active_borrowings_materialized;

SELECT COUNT(*) FROM active_borrowings;

SELECT COUNT(*) FROM active_borrowings_materialized;

CREATE OR REPLACE VIEW active_borrowings AS
SELECT
    id,
    reader_id,
    book_id,
    borrow_date,
    return_date
FROM borrowings
WHERE return_date IS NULL;

SELECT * FROM active_borrowings;

CREATE VIEW borrowing_details AS
SELECT
    b.id,
    r.full_name,
    bk.title,
    b.borrow_date,
    b.return_date
FROM borrowings b
JOIN readers r ON b.reader_id = r.id
JOIN books bk ON b.book_id = bk.id;

SELECT * FROM borrowing_details;

INSERT INTO borrowing_details (
    full_name,
    title,
    borrow_date,
    return_date
)
VALUES (
    'Тестовий читач',
    'Тестова книга',
    CURRENT_DATE,
    NULL
);

CREATE OR REPLACE VIEW active_borrowings AS
SELECT
    id,
    reader_id,
    book_id,
    borrow_date,
    return_date
FROM borrowings
WHERE return_date IS NULL
WITH CHECK OPTION;

INSERT INTO active_borrowings (
    reader_id,
    book_id,
    borrow_date,
    return_date
)
VALUES (
    1,
    1,
    CURRENT_DATE,
    NULL
);

INSERT INTO active_borrowings (
    reader_id,
    book_id,
    borrow_date,
    return_date
)
VALUES (
    1,
    1,
    CURRENT_DATE,
    CURRENT_DATE
);

SELECT * FROM active_borrowings;