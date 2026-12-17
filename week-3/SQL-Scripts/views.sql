-- View 1: Overdue loans
-- Assumption: Borrowing period is 14 days.

CREATE VIEW IF NOT EXISTS overdue_loans AS
SELECT
    l.loan_id,
    b.title,
    m.member_id,
    m.first_name,
    m.last_name,
    l.loan_date,
    date(l.loan_date, '+14 days') AS due_date,
    CAST(
        julianday('now') -
        julianday(date(l.loan_date, '+14 days'))
        AS INTEGER
    ) AS days_overdue
FROM loans l
JOIN books b
    ON l.book_id = b.book_id
JOIN members m
    ON l.member_id = m.member_id
WHERE l.status = 'Borrowed'
  AND l.return_date IS NULL
  AND date(l.loan_date, '+14 days') < date('now');
  
  
 SELECT * FROM overdue_loans;
 
 -- View 2: Member borrowing activity

CREATE VIEW IF NOT EXISTS member_activity AS
SELECT
    m.member_id,
    m.first_name,
    m.last_name,
    COUNT(l.loan_id) AS total_loans,
    SUM(
        CASE
            WHEN l.status = 'Returned' THEN 1
            ELSE 0
        END
    ) AS returned_loans,
    SUM(
        CASE
            WHEN l.status = 'Borrowed'
             AND l.return_date IS NULL THEN 1
            ELSE 0
        END
    ) AS active_loans
FROM members m
LEFT JOIN loans l
    ON m.member_id = l.member_id
GROUP BY
    m.member_id,
    m.first_name,
    m.last_name;
	
SELECT * FROM member_activity;