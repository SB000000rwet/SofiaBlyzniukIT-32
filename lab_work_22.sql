CREATE OR REPLACE PROCEDURE create_borrowing(
    p_reader_id INTEGER,
    p_book_id INTEGER
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_rows INTEGER;
BEGIN
    -- Додаємо запис про видачу книги
    INSERT INTO borrowings (
        reader_id,
        book_id,
        borrow_date,
        return_date
    )
    VALUES (
        p_reader_id,
        p_book_id,
        CURRENT_DATE,
        NULL
    );

    -- Зменшуємо кількість доступних примірників
    UPDATE books
    SET copies_count = copies_count - 1
    WHERE id = p_book_id
      AND copies_count > 0;

    GET DIAGNOSTICS v_rows = ROW_COUNT;

    IF v_rows = 0 THEN
        RAISE EXCEPTION
            'Книгу з id % не знайдено або немає доступних примірників',
            p_book_id;
    END IF;
END;
$$;

SELECT *
FROM readers
WHERE id = 1;

SELECT *
FROM books
WHERE id = 1;

CALL create_borrowing(1, 1);

SELECT *
FROM borrowings
ORDER BY id DESC
LIMIT 1;

SELECT *
FROM books
WHERE id = 1;

SELECT create_borrowing(1, 1);

CALL create_borrowing(1);

CREATE OR REPLACE PROCEDURE create_borrowing(
    p_reader_id INTEGER,
    p_book_id INTEGER
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_rows INTEGER;
BEGIN
    -- Перевірка вхідних значень
    IF p_reader_id IS NULL OR p_reader_id <= 0 THEN
        RAISE EXCEPTION
            'Некоректний ID читача: %',
            p_reader_id;
    END IF;

    IF p_book_id IS NULL OR p_book_id <= 0 THEN
        RAISE EXCEPTION
            'Некоректний ID книги: %',
            p_book_id;
    END IF;

    -- Перевірка існування читача
    IF NOT EXISTS (
        SELECT 1
        FROM readers
        WHERE id = p_reader_id
    ) THEN
        RAISE EXCEPTION
            'Читача з ID % не знайдено',
            p_reader_id;
    END IF;

    -- Перевірка наявності книги та примірників
    IF NOT EXISTS (
        SELECT 1
        FROM books
        WHERE id = p_book_id
          AND copies_count > 0
    ) THEN
        RAISE EXCEPTION
            'Книгу з ID % не знайдено або немає примірників',
            p_book_id;
    END IF;

    -- INSERT
    INSERT INTO borrowings (
        reader_id,
        book_id,
        borrow_date,
        return_date
    )
    VALUES (
        p_reader_id,
        p_book_id,
        CURRENT_DATE,
        NULL
    );

    -- UPDATE
    UPDATE books
    SET copies_count = copies_count - 1
    WHERE id = p_book_id
      AND copies_count > 0;

    GET DIAGNOSTICS v_rows = ROW_COUNT;

    IF v_rows = 0 THEN
        RAISE EXCEPTION
            'Не вдалося зменшити кількість примірників книги з ID %',
            p_book_id;
    END IF;
END;
$$;

CALL create_borrowing(1, 1);

CALL create_borrowing(-1, 1);

SELECT *
FROM borrowings
ORDER BY id DESC
LIMIT 1;

SELECT *
FROM books
WHERE id = 1;

CREATE OR REPLACE PROCEDURE create_borrowing_ret(
    IN p_reader_id INTEGER,
    IN p_book_id INTEGER,
    OUT p_new_id INTEGER
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_rows INTEGER;
BEGIN
    IF p_reader_id IS NULL OR p_reader_id <= 0 THEN
        RAISE EXCEPTION
            'Некоректний ID читача: %',
            p_reader_id;
    END IF;

    IF p_book_id IS NULL OR p_book_id <= 0 THEN
        RAISE EXCEPTION
            'Некоректний ID книги: %',
            p_book_id;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM readers WHERE id = p_reader_id
    ) THEN
        RAISE EXCEPTION
            'Читача з ID % не знайдено',
            p_reader_id;
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM books
        WHERE id = p_book_id
          AND copies_count > 0
    ) THEN
        RAISE EXCEPTION
            'Книгу з ID % не знайдено або немає примірників',
            p_book_id;
    END IF;

    INSERT INTO borrowings (
        reader_id,
        book_id,
        borrow_date,
        return_date
    )
    VALUES (
        p_reader_id,
        p_book_id,
        CURRENT_DATE,
        NULL
    )
    RETURNING id INTO p_new_id;

    UPDATE books
    SET copies_count = copies_count - 1
    WHERE id = p_book_id
      AND copies_count > 0;

    GET DIAGNOSTICS v_rows = ROW_COUNT;

    IF v_rows = 0 THEN
        RAISE EXCEPTION
            'Не вдалося оновити кількість примірників книги з ID %',
            p_book_id;
    END IF;
END;
$$;

CALL create_borrowing_ret(1, 1, NULL);

SELECT MAX(id) AS max_id
FROM borrowings;

BEGIN;

INSERT INTO borrowings (
    reader_id,
    book_id,
    borrow_date,
    return_date
)
VALUES (1, 1, CURRENT_DATE, NULL);

UPDATE books
SET copies_count = copies_count - 1
WHERE id = 1;

COMMIT;

CALL create_borrowing(1, 1);