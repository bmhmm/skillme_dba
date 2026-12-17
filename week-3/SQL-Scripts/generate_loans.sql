
-- SkillMe Week 3
-- Generate additional loan records
-- Target: at least 200 total loans

WITH RECURSIVE loan_numbers(n) AS (
    SELECT 1
    UNION ALL
    SELECT n + 1
    FROM loan_numbers
    WHERE n < 173
)
INSERT INTO loans (
    book_id,
    member_id,
    loan_date,
    return_date,
    status
)
SELECT
    6 + ((n - 1) % 16),
    1 + ((n - 1) % 10),
    date('2026-03-10', '+' || (n - 1) || ' days'),
    date('2026-03-10', '+' || (n + 9) || ' days'),
    'Returned'
FROM loan_numbers;

-- Verify total loans
SELECT COUNT(*) AS total_loans
FROM loans;
