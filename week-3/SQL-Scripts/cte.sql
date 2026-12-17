-- Week 3: CTE version of Subquery 1
-- Find members who borrowed more books than the average member.

WITH member_loan_counts AS (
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