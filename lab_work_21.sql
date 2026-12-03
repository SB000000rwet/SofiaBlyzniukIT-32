CREATE OR REPLACE FUNCTION price_with_vat(book_price NUMERIC)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN book_price * 1.20;
END;
$$;

SELECT
    title,
    price,
    price_with_vat(price) AS price_with_vat
FROM books;

CREATE OR REPLACE FUNCTION price_category(book_price NUMERIC)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
BEGIN
    IF book_price IS NULL THEN
        RETURN 'невідома ціна';
    ELSIF book_price <= 100 THEN
        RETURN 'дешева';
    ELSIF book_price <= 500 THEN
        RETURN 'середня';
    ELSE
        RETURN 'дорога';
    END IF;
END;
$$;

SELECT
    title,
    price,
    price_category(price) AS category
FROM books;

SELECT
    price,
    price_category(price) AS category
FROM (
    VALUES
        (NULL::NUMERIC),
        (50::NUMERIC),
        (100::NUMERIC),
        (101::NUMERIC),
        (500::NUMERIC),
        (501::NUMERIC)
) AS test_data(price);

CREATE OR REPLACE FUNCTION get_books_by_author(author_name TEXT)
RETURNS TABLE (
    book_id INTEGER,
    book_title TEXT,
    book_author TEXT,
    book_price REAL,
    book_copies INTEGER
)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT
        b.id,
        b.title::TEXT,
        b.author::TEXT,
        b.price::REAL,
        b.copies_count
    FROM books b
    WHERE b.author = author_name;
END;
$$;

SELECT * FROM get_books_by_author('George Orwell');

SELECT *
FROM books
WHERE author = 'George Orwell';

CREATE OR REPLACE FUNCTION test_commit()
RETURNS VOID
LANGUAGE plpgsql
AS $$
BEGIN
    COMMIT;
END;
$$;

SELECT test_commit();

SELECT
    title,
    price
FROM books
WHERE price_category(price) = 'дорога';

SELECT
    title,
    price
FROM books
WHERE
    CASE
        WHEN price IS NULL THEN 'невідома ціна'
        WHEN price <= 100 THEN 'дешева'
        WHEN price <= 500 THEN 'середня'
        ELSE 'дорога'
    END = 'дорога';

SELECT
    title,
    price
FROM books
WHERE
    CASE
        WHEN price IS NULL THEN 'невідома ціна'
        WHEN price <= 100 THEN 'дешева'
        WHEN price <= 500 THEN 'середня'
        ELSE 'дорога'
    END = 'дорога';

CREATE INDEX idx_books_price_category
ON books (price_category(price));

CREATE OR REPLACE FUNCTION get_books_count()
RETURNS TABLE (
    author_name TEXT,
    books_count INTEGER
)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT
        author::TEXT,
        COUNT(*)
    FROM books
    GROUP BY author;
END;
$$;

CREATE OR REPLACE FUNCTION get_books_count()
RETURNS TABLE (
    author_name TEXT,
    books_count INTEGER
)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT
        author::TEXT,
        COUNT(*)::INTEGER
    FROM books
    GROUP BY author;
END;
$$;

CREATE OR REPLACE FUNCTION get_books_count()
RETURNS TABLE (
    author_name TEXT,
    books_count BIGINT
)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT
        author::TEXT,
        COUNT(*)
    FROM books
    GROUP BY author;
END;
$$;

SELECT * FROM get_books_count();