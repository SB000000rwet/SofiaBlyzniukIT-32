SELECT
    books.title,
    loans.loan_date
FROM loans
INNER JOIN books
    ON loans.book_id = books.id
ORDER BY loans.loan_date DESC;

SELECT
    books.title,
    readers.last_name,
    loans.loan_date
FROM loans
INNER JOIN books
    ON loans.book_id = books.id
INNER JOIN readers
    ON loans.reader_id = readers.id
ORDER BY loans.loan_date DESC;

SELECT
    books.title,
    books.author
FROM books
LEFT JOIN loans
    ON books.id = loans.book_id
WHERE loans.id IS NULL;

SELECT COUNT(*)
FROM books, readers;

SELECT COUNT(*)
FROM books;

SELECT COUNT(*)
FROM readers;