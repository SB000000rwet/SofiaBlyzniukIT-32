SELECT
    copies_count AS "Сира кількість",
    printf('%d прим.', copies_count) AS "Відформатована кількість"
FROM books;

SELECT
    copies_count,
    printf('%05d прим.', copies_count) AS "Кількість із вирівнюванням"
FROM books;

SELECT
    loan_date AS "Дата видачі",
    date(loan_date, '+14 days') AS "Дата через 14 днів"
FROM loans;

SELECT
    strftime('%Y-%m', loan_date) AS "Рік і місяць",
    COUNT(*) AS "Кількість видач"
FROM loans
GROUP BY strftime('%Y-%m', loan_date)
ORDER BY "Рік і місяць";

SELECT
    strftime('%Y', 'not-a-date') AS "Результат";