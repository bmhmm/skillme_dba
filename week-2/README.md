# Week 2: Relationships, JOINs and Grouping

## Project Overview

This project extends the ShelfWise Library Database from Week 1. The main goal was to improve the database structure using normalization, implement relationships with foreign keys, apply constraints, and practice SQL JOIN and GROUP BY queries.

## Database Structure

The database contains four related tables:

- **authors** – Stores author information.
- **books** – Stores book information and references authors through `author_id`.
- **members** – Stores library member information.
- **loans** – Records book borrowing transactions and references books and members.

## Database Normalization

### Before Normalization

In Week 1, author names were stored directly in the `books` table. This caused repeated author information when an author had multiple books.

For example, J.R.R. Tolkien's name appeared in multiple book records.

### After Normalization

I created a separate `authors` table with a unique `author_id`. The `books` table now references this ID through a foreign key.

This reduces duplicate author information, improves data consistency, and makes the database easier to maintain.

## Constraints Implemented

- `PRIMARY KEY` – Uniquely identifies each record.
- `FOREIGN KEY` – Connects related tables and maintains referential integrity.
- `NOT NULL` – Prevents required fields from being empty.
- `UNIQUE` – Prevents duplicate author names and member email addresses.
- `CHECK` – Ensures return dates come after loan dates.
- Additional `CHECK` constraint – Restricts book availability to 0 or 1.

## SQL Concepts Practiced

### JOIN Operations

- Four INNER JOIN queries combining related tables.
- One LEFT JOIN query identifying books that have never been borrowed.

### Aggregate Functions and Grouping

- `COUNT()` – Counts books and loans.
- `AVG()` – Calculates average publication years.
- `GROUP BY` – Groups records by author, member, status, and genre.
- `HAVING` – Identifies members with more than three loans.

## Constraint Testing

I tested database integrity using invalid INSERT statements:

1. Attempted to create a loan with a nonexistent member ID. SQLite rejected it with a foreign key constraint error.
2. Attempted to insert a return date earlier than the loan date. SQLite rejected it with a CHECK constraint error.

Both tests confirmed that the constraints work correctly.

## Project Files

## Project Screenshots

### 1. Database Structure
![Database Structure](Screenshots/1_Database_Structure.png)

### 2. Authors and Books
![Authors and Books](Screenshots/2_Author's.png)

### 3. Members and Loans
![Members and Loans](Screenshots/3_Book's.png)

### 4. INNER JOIN Results
![INNER JOIN Results](Screenshots/4_INNER_JOIN_Results.png)

### 5. LEFT JOIN Results
![LEFT JOIN Results](Screenshots/5_LEFT_JOIN_Results.png)

### 6. GROUP BY and HAVING Results
![GROUP BY and HAVING Results](Screenshots/6_GROUP_BY_HAVING_Results.png)

### 7. Foreign Key Constraint Test
![Foreign Key Constraint Test](Screenshots/7_Foreign_Key_Test.png)

### 8. CHECK Constraint Test
![CHECK Constraint Test](Screenshots/8_Check_Constraint_Test.png)

```text
week-2/
│
├── shelfwise_week2.db
├── README.md
│
├── SQL-Scripts/
│   ├── schema.sql
│   ├── seed.sql
│   └── queries_week2.sql
│
└── Screenshots/
    ├── 1_Database_Structure.png
    ├── 2_Authors.png
    ├── 3_Books.png
    ├── 4_INNER_JOIN_Results.png
    ├── 5_LEFT_JOIN_Results.png
    ├── 6_GROUP_BY_HAVING_Results.png
    ├── 7_Foreign_Key_Test.png
    └── 8_Check_Constraint_Test.png
```

## Database Summary

| Item | Total |
|---|---:|
| Authors | 20 |
| Books | 21 |
| Members | 10 |
| Loans | 27 |
| Tables | 4 |

## Tools Used

- SQLite
- DB Browser for SQLite
- SQL
- Git and GitHub

## What I Learned

Through this project, I gained practical experience in database normalization, relational database design, foreign key relationships, integrity constraints, INNER JOIN, LEFT JOIN, aggregate functions, GROUP BY, and HAVING.

**Repository:** https://github.com/bmhmm/skillme_dba