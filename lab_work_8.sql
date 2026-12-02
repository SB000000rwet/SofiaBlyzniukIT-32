SELECT
    COUNT(*) AS total_loans,
    COUNT(return_date) AS returned_loans
FROM loans;

SELECT *
FROM loans
WHERE return_date IS NULL;

UPDATE loans
SET return_date = NULL
WHERE id = 1;

SELECT
    COUNT(*) AS total_loans,
    COUNT(return_date) AS returned_loans
FROM loans;

SELECT
    SUM(price) AS total_price,
    AVG(price) AS average_price
FROM books;

SELECT
    MIN(loan_date) AS earliest_loan,
    MAX(loan_date) AS latest_loan
FROM loans;

SELECT
    COUNT(*) AS total_loans,
    COUNT(return_date) AS returned_loans,
    MIN(loan_date) AS first_loan,
    MAX(loan_date) AS last_loan
FROM loans;