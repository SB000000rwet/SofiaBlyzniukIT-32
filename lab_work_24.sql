CREATE TABLE books_log (
    log_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    book_id INTEGER NOT NULL REFERENCES books(id),
    operation TEXT NOT NULL,
    old_copies_count INTEGER,
    new_copies_count INTEGER,
    changed_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE OR REPLACE FUNCTION log_books_changes()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN

        INSERT INTO books_log (
            book_id,
            operation,
            old_copies_count,
            new_copies_count
        )
        VALUES (
            NEW.id,
            TG_OP,
            NULL,
            NEW.copies_count
        );

    ELSIF TG_OP = 'UPDATE' THEN

        IF OLD.copies_count IS DISTINCT FROM NEW.copies_count THEN

            INSERT INTO books_log (
                book_id,
                operation,
                old_copies_count,
                new_copies_count
            )
            VALUES (
                NEW.id,
                TG_OP,
                OLD.copies_count,
                NEW.copies_count
            );

        END IF;

    END IF;

    RETURN NULL;
END;
$$;

CREATE TRIGGER trg_books_changes
AFTER INSERT OR UPDATE OF copies_count
ON books
FOR EACH ROW
EXECUTE FUNCTION log_books_changes();

INSERT INTO books (
    title,
    author,
    price,
    copies_count
)
VALUES (
    'Test Book',
    'Test Author',
    200,
    5
);

UPDATE books
SET copies_count = 7
WHERE title = 'Test Book';

SELECT *
FROM books_log
ORDER BY log_id;

CREATE OR REPLACE FUNCTION check_books_copies()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF NEW.copies_count IS NULL THEN
        RAISE EXCEPTION
            'Кількість примірників книги не може бути NULL. Book ID: %',
            NEW.id;
    END IF;

    IF NEW.copies_count < 0 THEN
        RAISE EXCEPTION
            'Кількість примірників не може бути від''ємною. Book ID: %, значення: %',
            NEW.id,
            NEW.copies_count;
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_check_books_copies
BEFORE INSERT OR UPDATE OF copies_count
ON books
FOR EACH ROW
EXECUTE FUNCTION check_books_copies();

UPDATE books
SET copies_count = -5
WHERE id = 1;

SELECT id, title, copies_count
FROM books
WHERE id = 1;

SELECT *
FROM books_log
WHERE book_id = 1
ORDER BY log_id;

SELECT id, title, copies_count
FROM books
WHERE id = 1;

SELECT *
FROM books_log
WHERE book_id = 1
ORDER BY log_id;

UPDATE books
SET copies_count = 8
WHERE id = 1;

UPDATE books
SET copies_count = -10
WHERE id = 1;

SELECT id, title, copies_count
FROM books
WHERE id = 1;

SELECT *
FROM books_log
WHERE book_id = 1
ORDER BY log_id;

DROP TRIGGER IF EXISTS trg_books_changes ON books;
DROP TRIGGER IF EXISTS trg_check_books_copies ON books;