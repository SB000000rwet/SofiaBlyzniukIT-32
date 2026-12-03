CREATE OR REPLACE PROCEDURE issue_book(
    p_reader_id INTEGER,
    p_book_id INTEGER
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_copies_count INTEGER;
BEGIN
    -- Перевірка вхідних параметрів
    IF p_reader_id IS NULL OR p_reader_id <= 0 THEN
        RAISE EXCEPTION
            'Некоректний ID читача: %', p_reader_id;
    END IF;

    IF p_book_id IS NULL OR p_book_id <= 0 THEN
        RAISE EXCEPTION
            'Некоректний ID книги: %', p_book_id;
    END IF;

    -- Отримання та блокування рядка книги
    SELECT copies_count
    INTO v_copies_count
    FROM books
    WHERE id = p_book_id
    FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION
            'Книгу з ID % не знайдено', p_book_id;
    END IF;

    -- Перевірка бізнес-правила
    IF v_copies_count IS NULL OR v_copies_count <= 0 THEN
        RAISE EXCEPTION
            'Немає доступних примірників книги ID %. Кількість: %',
            p_book_id, v_copies_count;
    END IF;

    -- Додавання запису про видачу
    INSERT INTO loans (
        reader_id,
        book_id,
        loan_date
    )
    VALUES (
        p_reader_id,
        p_book_id,
        CURRENT_DATE
    );

    -- Зменшення кількості примірників
    UPDATE books
    SET copies_count = copies_count - 1
    WHERE id = p_book_id;

    RAISE NOTICE
        'Книгу ID % успішно видано читачу ID %. Залишок: %',
        p_book_id, p_reader_id, v_copies_count - 1;
END;
$$;

SELECT * FROM books WHERE id = 1;

SELECT * FROM loans
WHERE book_id = 1
ORDER BY id DESC;

CALL issue_book(1, 999999);

SELECT * FROM books WHERE id = 1;

SELECT * FROM loans
ORDER BY id DESC
LIMIT 5;

SELECT id, title, copies_count
FROM books
WHERE copies_count = 0;

CALL issue_book(1, 999999);

SELECT id, title, copies_count
FROM books
WHERE copies_count = 0;

CALL issue_book(1, ID_КНИГИ);

CREATE OR REPLACE PROCEDURE issue_book(
    p_reader_id INTEGER,
    p_book_id INTEGER
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_copies_count INTEGER;
BEGIN
    IF p_reader_id IS NULL OR p_reader_id <= 0 THEN
        RAISE EXCEPTION
            'Некоректний ID читача: %', p_reader_id;
    END IF;

    IF p_book_id IS NULL OR p_book_id <= 0 THEN
        RAISE EXCEPTION
            'Некоректний ID книги: %', p_book_id;
    END IF;

    SELECT copies_count
    INTO v_copies_count
    FROM books
    WHERE id = p_book_id
    FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION
            'Книгу з ID % не знайдено', p_book_id;
    END IF;

    IF v_copies_count IS NULL OR v_copies_count <= 0 THEN
        RAISE EXCEPTION
            'Немає доступних примірників книги ID %',
            p_book_id;
    END IF;

    -- Обробка порушення зовнішнього ключа
    BEGIN
        INSERT INTO loans (
            reader_id,
            book_id,
            loan_date
        )
        VALUES (
            p_reader_id,
            p_book_id,
            CURRENT_DATE
        );

    EXCEPTION
        WHEN foreign_key_violation THEN
            RAISE EXCEPTION
                'Не вдалося оформити видачу: читач або книга з указаним ID не існує. Reader ID: %, Book ID: %',
                p_reader_id, p_book_id;
    END;

    UPDATE books
    SET copies_count = copies_count - 1
    WHERE id = p_book_id;

    RAISE NOTICE
        'Книгу ID % успішно видано читачу ID %',
        p_book_id, p_reader_id;
END;
$$;

CALL issue_book(999999, 1);

SELECT * FROM books WHERE id = 1;

SELECT * FROM loans
ORDER BY id DESC
LIMIT 5;

CREATE OR REPLACE PROCEDURE increase_book_copies(
    p_amount INTEGER,
    p_limit INTEGER
)
LANGUAGE plpgsql
AS $$
DECLARE
    r RECORD;
    v_new_count INTEGER;
BEGIN
    IF p_amount IS NULL OR p_amount <= 0 THEN
        RAISE EXCEPTION
            'Величина збільшення має бути додатною: %',
            p_amount;
    END IF;

    IF p_limit IS NULL OR p_limit <= 0 THEN
        RAISE EXCEPTION
            'Межа має бути додатною: %',
            p_limit;
    END IF;

    FOR r IN
        SELECT id, copies_count
        FROM books
        ORDER BY id
    LOOP
        v_new_count := r.copies_count + p_amount;

        IF v_new_count > p_limit THEN
            RAISE EXCEPTION
                'Перевищено межу для книги ID %. Нове значення: %, межа: %',
                r.id, v_new_count, p_limit;
        END IF;

        UPDATE books
        SET copies_count = v_new_count
        WHERE id = r.id;

        RAISE NOTICE
            'Книгу ID % оновлено: % -> %',
            r.id, r.copies_count, v_new_count;

        COMMIT;
    END LOOP;
END;
$$;

CALL increase_book_copies(2, 8);

SELECT id, title, copies_count
FROM books
ORDER BY id;

BEGIN;

CALL increase_book_copies(1, 1000);

ROLLBACK;

SELECT id, copies_count
FROM books
ORDER BY id;

BEGIN
    INSERT INTO loans (
        reader_id,
        book_id,
        loan_date
    )
    VALUES (
        p_reader_id,
        p_book_id,
        CURRENT_DATE
    );

    COMMIT;

EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE EXCEPTION
            'Не вдалося оформити видачу: читач або книга не існує';
END;

CALL issue_book(1, 1);

UPDATE books
SET copies_count = CASE id
    WHEN 1 THEN 2
    WHEN 2 THEN 3
    WHEN 3 THEN 7
    WHEN 4 THEN 1
    ELSE copies_count
END
WHERE id IN (1, 2, 3, 4);

CREATE OR REPLACE PROCEDURE increase_book_copies(
    p_amount INTEGER,
    p_limit INTEGER
)
LANGUAGE plpgsql
AS $$
DECLARE
    r RECORD;
    v_new_count INTEGER;
BEGIN
    IF p_amount IS NULL OR p_amount <= 0 THEN
        RAISE EXCEPTION
            'Некоректна величина збільшення: %',
            p_amount;
    END IF;

    IF p_limit IS NULL OR p_limit <= 0 THEN
        RAISE EXCEPTION
            'Некоректна межа: %',
            p_limit;
    END IF;

    FOR r IN
        SELECT id, copies_count
        FROM books
        ORDER BY id
    LOOP
        v_new_count := r.copies_count + p_amount;

        IF v_new_count > p_limit THEN
            RAISE EXCEPTION
                'Перевищено межу для книги ID %. Нове значення: %, межа: %',
                r.id, v_new_count, p_limit;
        END IF;

        UPDATE books
        SET copies_count = v_new_count
        WHERE id = r.id;

        RAISE NOTICE
            'Книгу ID % оновлено: % -> %',
            r.id, r.copies_count, v_new_count;
    END LOOP;
END;
$$;

SELECT id, copies_count
FROM books
ORDER BY id;

CALL increase_book_copies(2, 8);

SELECT id, copies_count
FROM books
ORDER BY id;