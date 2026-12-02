CREATE TABLE reservations (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    book_id INTEGER NOT NULL,
    reader_id INTEGER NOT NULL,
    reservation_date TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'active'
        CHECK (status IN ('active', 'completed', 'cancelled')),
    queue_position INTEGER NOT NULL CHECK (queue_position > 0),

    FOREIGN KEY (book_id) REFERENCES books(id),
    FOREIGN KEY (reader_id) REFERENCES readers(id),

    UNIQUE (book_id, reader_id)
);

INSERT INTO reservations
(book_id, reader_id, reservation_date, status, queue_position)
VALUES
(1, 1, '2026-10-01', 'active', 1),
(1, 2, '2026-10-02', 'active', 2),
(1, 3, '2026-10-03', 'active', 3),

(2, 1, '2026-10-04', 'active', 1),
(2, 4, '2026-10-05', 'active', 2),

(3, 2, '2026-10-06', 'active', 1),
(3, 3, '2026-10-07', 'cancelled', 2),

(4, 4, '2026-10-08', 'active', 1);

SELECT
    books.id,
    books.title,
    COUNT(reservations.id) AS total_reservations
FROM books
INNER JOIN reservations
    ON books.id = reservations.book_id
GROUP BY books.id;

SELECT
    books.id,
    books.title,
    COUNT(reservations.id) AS total_reservations
FROM books

INNER JOIN reservations
    ON books.id = reservations.book_id
GROUP BY books.id
HAVING COUNT(reservations.id) > 1;

SELECT
    books.id,
    books.title,
    COUNT(reservations.id) AS active_reservations
FROM books
INNER JOIN reservations
    ON books.id = reservations.book_id
WHERE reservations.status = 'active'
    AND reservations.reservation_date >= '2026-10-01'
GROUP BY books.id
HAVING COUNT(reservations.id) > 1;

INSERT INTO books (id, title, author, price)
VALUES (6, '1984', 'George Orwell', 350);

INSERT INTO reservations
(book_id, reader_id, reservation_date, status, queue_position)
VALUES
(6, 1, '2026-10-09', 'active', 1),
(6, 2, '2026-10-10', 'active', 2);

SELECT
    books.id,
    books.title,
    COUNT(reservations.id) AS total_reservations
FROM books
INNER JOIN reservations
    ON books.id = reservations.book_id
GROUP BY books.id
HAVING COUNT(reservations.id) > 1;

SELECT
    books.title,
    COUNT(reservations.id) AS total_reservations
FROM books
INNER JOIN reservations
    ON books.id = reservations.book_id
GROUP BY books.title
HAVING COUNT(reservations.id) > 1;

SELECT
    books.id,
    books.title,
    COUNT(reservations.id) AS active_reservations
FROM books
LEFT JOIN reservations
    ON books.id = reservations.book_id
WHERE reservations.status = 'active'
    AND reservations.reservation_date >= '2026-10-01'
GROUP BY books.id
HAVING COUNT(reservations.id) > 1;