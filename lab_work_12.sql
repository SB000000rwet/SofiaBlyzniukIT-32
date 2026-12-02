SELECT *
FROM loans
ORDER BY loan_date DESC;

SELECT *
FROM reservations
ORDER BY
    status ASC,
    reservation_date DESC;

SELECT *
FROM reservations
ORDER BY reservation_date DESC
LIMIT 3;

SELECT DISTINCT status
FROM reservations;

SELECT *
FROM reservations
WHERE reservation_date BETWEEN '2026-10-01' AND '2026-10-31';

SELECT *
FROM readers
WHERE last_name LIKE 'П%';

SELECT *
FROM readers
WHERE last_name LIKE 'п%';