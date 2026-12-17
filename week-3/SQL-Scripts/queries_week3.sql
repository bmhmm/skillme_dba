
-- ============================================
-- ShelfWise Week 3
-- Subqueries and CTEs
-- ============================================

-- 1. Members with more loans than the average
-- member loan count

SELECT
    m.member_id,
    m.first_name,
    m.last_name,
    COUNT(l.loan_id) AS total_loans
FROM members m
JOIN loans l ON m.member_id = l.member_id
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

-- 2. Find books that have never been borrowed

SELECT
    b.book_id,
    b.title
FROM books b
WHERE NOT EXISTS (
    SELECT 1
    FROM loans l
    WHERE l.book_id = b.book_id
);

-- 3. Find members who have never borrowed a book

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

-- 4. Rewrite query 1 using CTEs

WITH member_loan_counts AS (
    SELECT
        m.member_id,
        m.first_name,
        m.last_name,
        COUNT(l.loan_id) AS total_loans
    FROM members m
    JOIN loans l ON m.member_id = l.member_id
    GROUP BY
        m.member_id,
        m.first_name,
        m.last_name
),
average_loan_count AS (
    SELECT AVG(total_loans) AS avg_loans
    FROM member_loan_counts
)
SELECT
    mlc.member_id,
    mlc.first_name,
    mlc.last_name,
    mlc.total_loans
FROM member_loan_counts mlc
CROSS JOIN average_loan_count alc
WHERE mlc.total_loans > alc.avg_loans;
