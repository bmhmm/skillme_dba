# Week 3: Subqueries, Views and Indexes

## Overview

This project demonstrates intermediate SQL skills using SQLite. It builds on the ShelfWise library database from Week 2 and focuses on subqueries, Common Table Expressions (CTEs), views, query execution plans, and indexing.

## 1. Database Growth

Expanded the database to **200 loan records** using a recursive CTE to generate additional sample data.

```sql
SELECT COUNT(*) AS total_loans
FROM loans;
```

**Result:** 200 loans.

![Total loan records](Screenshots/01_total_200_loans.png)

## 2. Subqueries

Implemented three subqueries:

1. **Members above average:** Identifies members whose borrowing count is greater than the average borrowing count.
   - Michael Bacha: 23 loans
   - Sara Johnson: 21 loans
   - Daniel Smith: 21 loans

2. **Books never borrowed:** Uses `NOT EXISTS` to identify books without matching loan records. No rows were returned, meaning every book had been borrowed.

3. **Members who never borrowed:** Uses `NOT EXISTS` to identify members without loan records. No rows were returned, meaning all 10 members had borrowed books.

See `SQL-Scripts/queries_week3.sql` for the combined qualification queries. The original standalone queries are also available in `SQL-Scripts/subqueries.sql`.

![Subquery results](Screenshots/02_subqueries.png)

## 3. Common Table Expression (CTE)

Rewrote the first subquery using `WITH` and two CTEs:

- `member_loan_counts` calculates the total loans for each member.
- `average_loan_count` calculates the average member loan count.

The CTE returned the same three members as the original subquery.

**Learning:** CTEs improve readability by separating complex query logic into named steps.

The CTE is included in `SQL-Scripts/queries_week3.sql` alongside the three subqueries. The standalone version is also available in `SQL-Scripts/cte.sql`.

![CTE results](Screenshots/03_cte.png)

## 4. SQL Views

Created and tested two views.

### overdue_loans

Identifies borrowed books that have passed their due dates.

**Assumption:** A 14-day borrowing period is used to calculate due dates because the original database does not contain a dedicated `due_date` column.

The view returned five overdue loans.

![Overdue loans view](Screenshots/04_overdue_loans.png)

### member_activity

Summarizes each member's borrowing activity, including:

- Total loans
- Returned loans
- Active loans

The view returned records for all 10 members.

![Member activity view](Screenshots/05_member_activity.png)

See `SQL-Scripts/views.sql`.

## 5. Query Execution Plans and Indexing

Used SQLite's `EXPLAIN QUERY PLAN` to examine a query filtering loans by `member_id`.

### Before creating the index

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM loans
WHERE member_id = 1;
```

**Execution plan:** `SCAN loans`

SQLite scanned the loans table to find matching records.

![Execution plan before index](Screenshots/06_index_before.png)

### After creating the index

```sql
CREATE INDEX IF NOT EXISTS idx_loans_member_id
ON loans(member_id);
```

The same query then produced:

**Execution plan:** `SEARCH loans USING INDEX idx_loans_member_id (member_id=?)`

SQLite used the index to locate matching records.

![Execution plan after index](Screenshots/07_index_after.png)

See `SQL-Scripts/indexes.sql`.

## 6. When an Index Is Not Worth Adding

Indexes are not always beneficial. For example, adding an index to a column with very few distinct values, such as a status column containing only `Borrowed` and `Returned`, may not improve query performance significantly.

Indexes also require additional storage and can slow down INSERT, UPDATE, and DELETE operations because the database must maintain them.

## 7. Project Structure

```text
week-3/
├── SQL-Scripts/
│   ├── generate_loans.sql
│   ├── queries_week3.sql
│   ├── subqueries.sql
│   ├── cte.sql
│   ├── views.sql
│   └── indexes.sql
├── Screenshots/
│   ├── 01_total_200_loans.png
│   ├── 02_subqueries.png
│   ├── 03_cte.png
│   ├── 04_overdue_loans.png
│   ├── 05_member_activity.png
│   ├── 06_index_before.png
│   └── 07_index_after.png
└── README.md
```

## 8. Skills Practiced

- SQL subqueries and nested queries
- Common Table Expressions (CTEs)
- SQLite views
- Recursive CTEs for sample data generation
- `EXPLAIN QUERY PLAN`
- Database indexing
- Query optimization fundamentals
- Database documentation and GitHub project management
