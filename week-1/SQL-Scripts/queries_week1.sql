-- 1, displaying all books that I created
SELECT * from books

-- 2, finding books published after 2000
SELECT * from books
WHERE publication_year > 2000;

--- 3, displaying all books ordered alphabetically by title
SELECT * from books
ORDER BY title ASC;

--- 4, finding books published between 2000 and 2020
SELECT * FROM books
WHERE publication_year BETWEEN 2000 AND 2020;

--- 5, finding books whose title contain 'The'
SELECT * FROM books
WHERE title LIKE '%The%';

--- 6, displaying the five most recently published books
SELECT * FROM books
ORDER BY publication_year DESC
LIMIT 5;

--- 7, finding members whose first names start with 'S'
SELECT * FROM members
WHERE first_name LIKE '%S%';

--- 8, displaying borrowed books that have not yet been returned
SELECT * FROM loans
WHERE status = 'Borrowed'
ORDER BY loan_date DESC








