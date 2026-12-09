---All loans with member names and book titles
SELECT
    l.loan_id,
    m.first_name || ' ' || m.last_name AS member_name,
    b.title AS book_title,
    l.loan_date,
    l.return_date,
    l.status
FROM loans l
INNER JOIN members m ON l.member_id = m.member_id
INNER JOIN books b ON l.book_id = b.book_id
ORDER BY l.loan_id;

---Lonas with book titles and author names
SELECT
    l.loan_id,
    b.title,
    a.author_name,
    l.status
FROM loans l
INNER JOIN books b ON l.book_id = b.book_id
INNER JOIN authors a ON b.author_id = a.author_id
ORDER BY l.loan_id;

---Each member's borrowing history
SELECT
    m.member_id,
    m.first_name,
    m.last_name,
    l.loan_id,
    b.title,
    l.loan_date
FROM members m
INNER JOIN loans l ON m.member_id = l.member_id
INNER JOIN books b ON l.book_id = b.book_id
ORDER BY m.member_id, l.loan_date;

---Currently borrowed books and the members holding them
SELECT
    m.first_name || ' ' || m.last_name AS member_name,
    b.title AS book_title,
    l.loan_date,
    l.status
FROM loans l
INNER JOIN members m ON l.member_id = m.member_id
INNER JOIN books b ON l.book_id = b.book_id
WHERE l.status = 'Borrowed';

---using left join to find books never borrowed
SELECT
    b.book_id,
    b.title
FROM books b
LEFT JOIN loans l ON b.book_id = l.book_id
WHERE l.loan_id IS NULL;


---Count books written by each author
SELECT
    a.author_name,
    COUNT(b.book_id) AS total_books
FROM authors a
LEFT JOIN books b ON a.author_id = b.author_id
GROUP BY a.author_id, a.author_name
ORDER BY total_books DESC;

---Find members who borrowed more than 3 times (HAVING)
SELECT
    m.member_id,
    m.first_name || ' ' || m.last_name AS member_name,
    COUNT(l.loan_id) AS total_loans
FROM members m
INNER JOIN loans l ON m.member_id = l.member_id
GROUP BY m.member_id, m.first_name, m.last_name
HAVING COUNT(l.loan_id) > 3
ORDER BY total_loans DESC;

---Count loans by status
SELECT
    status,
    COUNT(*) AS total_loans
FROM loans
GROUP BY status
ORDER BY total_loans DESC;

---Count books by each genre
SELECT
    genre,
    COUNT(*) AS total_books,
    AVG(publication_year) AS average_publication_year
FROM books
GROUP BY genre
ORDER BY total_books DESC;

