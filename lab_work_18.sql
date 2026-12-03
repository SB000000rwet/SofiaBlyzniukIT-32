ALTER TABLE books
ADD COLUMN price_with_vat REAL
GENERATED ALWAYS AS (price * 1.20) VIRTUAL;

SELECT
    id,
    title,
    price,
    price_with_vat
FROM books;

ALTER TABLE reservations
ADD COLUMN is_confirmed INTEGER
GENERATED ALWAYS AS (status = 'підтверджено') VIRTUAL;

SELECT
    id,
    status,
    is_confirmed
FROM reservations;

UPDATE books
SET price_with_vat = 500
WHERE id = 1;

SELECT id, title, price, price_with_vat
FROM books
WHERE id = 1;

UPDATE books
SET price = price + 100
WHERE id = 1;

SELECT id, title, price, price_with_vat
FROM books
WHERE id = 1;

SELECT
    id,
    title,
    price,
    price_with_vat
FROM books
WHERE price_with_vat > 500;