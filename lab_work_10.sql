SELECT
    book_id,
    COUNT(*) AS total_loans
FROM loans
GROUP BY book_id
HAVING COUNT(*) > 2;

SELECT
    book_id,
    AVG(julianday(return_date) - julianday(loan_date)) AS average_days
FROM loans
GROUP BY book_id
HAVING AVG(julianday(return_date) - julianday(loan_date)) > 14;

SELECT
    book_id,
    COUNT(*) AS total_loans
FROM loans
WHERE loan_date >= '2026-01-01'
GROUP BY book_id
HAVING COUNT(*) > 1;

SELECT
    book_id,
    COUNT(*) AS total_loans
FROM loans
WHERE COUNT(*) > 1
GROUP BY book_id;

SELECT
    books.title,
    COUNT(loans.id) AS total_loans
FROM books

LEFT JOIN loans
    ON books.id = loans.book_id
GROUP BY books.id
HAVING COUNT(loans.id) < 2;