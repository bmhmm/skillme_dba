EXPLAIN QUERY PLAN
SELECT *
FROM loans
WHERE member_id = 1;

-- Create an index on member_id
CREATE INDEX IF NOT EXISTS idx_loans_member_id
ON loans(member_id);


EXPLAIN QUERY PLAN
SELECT *
FROM loans
WHERE member_id = 1;