SELECT
    book_id,
    COUNT(*) AS total_loans
FROM loans
GROUP BY book_id;

SELECT
    books.id,
    books.title,
    COUNT(loans.id) AS total_loans
FROM books
LEFT JOIN loans
    ON books.id = loans.book_id
GROUP BY books.id;

SELECT
    books.title,
    COUNT(loans.id) AS total_loans,
    AVG(julianday(loans.return_date) - julianday(loans.loan_date)) AS average_days
FROM books
LEFT JOIN loans
    ON books.id = loans.book_id
GROUP BY books.id;

SELECT
    reader_id,
    loan_date,
    COUNT(*) AS total_loans
FROM loans
GROUP BY reader_id, loan_date;

SELECT
    book_id,
    loan_date,
    COUNT(*) AS total_loans
FROM loans
GROUP BY book_id;