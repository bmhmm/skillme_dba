-- Query 1: Members who borrowed more books
-- than the average member

SELECT
    m.member_id,
    m.first_name,
    m.last_name,
    COUNT(l.loan_id) AS total_loans
FROM members m
JOIN loans l
    ON m.member_id = l.member_id
GROUP BY
    m.member_id,
    m.first_name,
    m.last_name
HAVING COUNT(l.loan_id) > (
    SELECT AVG(member_loan_count)
    FROM (
        SELECT COUNT(*) AS member_loan_count
        FROM loans
        GROUP BY member_id
    )
);


-- Subquery 2: Find books that have never been borrowed

SELECT
    b.book_id,
    b.title
FROM books b
WHERE NOT EXISTS (
    SELECT 1
    FROM loans l
    WHERE l.book_id = b.book_id
);


-- Subquery 3: Find members who have never borrowed a book

SELECT
    m.member_id,
    m.first_name,
    m.last_name
FROM members m
WHERE NOT EXISTS (
    SELECT 1
    FROM loans l
    WHERE l.member_id = m.member_id
);