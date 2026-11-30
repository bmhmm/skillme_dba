-- Inserting 20 books
INSERT INTO books (book_id, title, author, genre, publication_year, available)
VALUES
(1, 'The Great Gatsby', 'F. Scott Fitzgerald', 'Classic', 1925, 0),
(2, '1984', 'George Orwell', 'Dystopian', 1949, 0),
(3, 'To Kill a Mockingbird', 'Harper Lee', 'Fiction', 1960, 0),
(4, 'The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 1937, 0),
(5, 'Pride and Prejudice', 'Jane Austen', 'Romance', 1813, 0),
(6, 'Clean Code', 'Robert C. Martin', 'Technology', 2008, 1),
(7, 'Atomic Habits', 'James Clear', 'Self-Help', 2018, 1),
(8, 'The Alchemist', 'Paulo Coelho', 'Fiction', 1988, 1),
(9, 'The Pragmatic Programmer', 'Andrew Hunt', 'Technology', 1999, 1),
(10, 'Sapiens', 'Yuval Noah Harari', 'History', 2011, 1),
(11, 'The Lord of the Rings', 'J.R.R. Tolkien', 'Fantasy', 1954, 1),
(12, 'Think and Grow Rich', 'Napoleon Hill', 'Business', 1937, 1),
(13, 'The Psychology of Money', 'Morgan Housel', 'Finance', 2020, 1),
(14, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 1997, 1),
(15, 'The Lean Startup', 'Eric Ries', 'Business', 2011, 1),
(16, 'Deep Work', 'Cal Newport', 'Productivity', 2016, 1),
(17, 'The Art of War', 'Sun Tzu', 'Strategy', -500, 1),
(18, 'The Silent Patient', 'Alex Michaelides', 'Thriller', 2019, 1),
(19, 'Educated', 'Tara Westover', 'Memoir', 2018, 1),
(20, 'Introduction to Algorithms', 'Thomas H. Cormen', 'Technology', 2009, 1);


-- Inserting 10 members
INSERT INTO members (member_id, first_name, last_name, email, join_date)
VALUES
(1, 'Michael', 'Bacha', 'michael@example.com', '2026-01-10'),
(2, 'Sara', 'Johnson', 'sara@example.com', '2026-01-12'),
(3, 'Daniel', 'Smith', 'daniel@example.com', '2026-01-15'),
(4, 'Hana', 'Abebe', 'hana@example.com', '2026-01-18'),
(5, 'Yonas', 'Kebede', 'yonas@example.com', '2026-01-20'),
(6, 'Meron', 'Tesfaye', 'meron@example.com', '2026-02-01'),
(7, 'Samuel', 'Brown', 'samuel@example.com', '2026-02-05'),
(8, 'Rahel', 'Mekonnen', 'rahel@example.com', '2026-02-10'),
(9, 'Abel', 'Davis', 'abel@example.com', '2026-02-15'),
(10, 'Liya', 'Morgan', 'liya@example.com', '2026-02-20');


-- Inserting 25 loan records
INSERT INTO loans (loan_id, book_id, member_id, loan_date, return_date, status)
VALUES
(1, 1, 1, '2026-03-01', NULL, 'Borrowed'),
(2, 2, 2, '2026-03-02', NULL, 'Borrowed'),
(3, 3, 3, '2026-03-03', NULL, 'Borrowed'),
(4, 4, 4, '2026-03-04', NULL, 'Borrowed'),
(5, 5, 5, '2026-03-05', NULL, 'Borrowed'),
(6, 6, 6, '2026-02-01', '2026-02-10', 'Returned'),
(7, 7, 7, '2026-02-02', '2026-02-12', 'Returned'),
(8, 8, 8, '2026-02-03', '2026-02-13', 'Returned'),
(9, 9, 9, '2026-02-04', '2026-02-14', 'Returned'),
(10, 10, 10, '2026-02-05', '2026-02-15', 'Returned'),
(11, 11, 1, '2026-02-06', '2026-02-16', 'Returned'),
(12, 12, 2, '2026-02-07', '2026-02-17', 'Returned'),
(13, 13, 3, '2026-02-08', '2026-02-18', 'Returned'),
(14, 14, 4, '2026-02-09', '2026-02-19', 'Returned'),
(15, 15, 5, '2026-02-10', '2026-02-20', 'Returned'),
(16, 16, 6, '2026-02-11', '2026-02-21', 'Returned'),
(17, 17, 7, '2026-02-12', '2026-02-22', 'Returned'),
(18, 18, 8, '2026-02-13', '2026-02-23', 'Returned'),
(19, 19, 9, '2026-02-14', '2026-02-24', 'Returned'),
(20, 20, 10, '2026-02-15', '2026-02-25', 'Returned'),
(21, 6, 1, '2026-02-16', '2026-02-26', 'Returned'),
(22, 7, 2, '2026-02-17', '2026-02-27', 'Returned'),
(23, 8, 3, '2026-02-18', '2026-02-28', 'Returned'),
(24, 9, 4, '2026-02-19', '2026-03-01', 'Returned'),
(25, 10, 5, '2026-02-20', '2026-03-02', 'Returned');