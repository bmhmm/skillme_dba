PRAGMA foreign_keys = ON;

-- 1. Insert authors first
INSERT INTO authors (author_id, author_name) VALUES
(1, 'F. Scott Fitzgerald'),
(2, 'George Orwell'),
(3, 'Harper Lee'),
(4, 'J.R.R. Tolkien'),
(5, 'Jane Austen'),
(6, 'Robert C. Martin'),
(7, 'James Clear'),
(8, 'Paulo Coelho'),
(9, 'Andrew Hunt'),
(10, 'Yuval Noah Harari'),
(11, 'Napoleon Hill'),
(12, 'Morgan Housel'),
(13, 'Robert Kiyosaki'),
(14, 'Eric Ries'),
(15, 'Cal Newport'),
(16, 'Sun Tzu'),
(17, 'Alex Michaelides'),
(18, 'Tara Westover'),
(19, 'Thomas H. Cormen'),
(20, 'Don Norman');

-- 2. Insert books using author_id
INSERT INTO books
(book_id, title, author_id, genre, publication_year, available)
VALUES
(1, 'The Great Gatsby', 1, 'Classic', 1925, 0),
(2, '1984', 2, 'Dystopian', 1949, 0),
(3, 'To Kill a Mockingbird', 3, 'Fiction', 1960, 0),
(4, 'The Hobbit', 4, 'Fantasy', 1937, 0),
(5, 'Pride and Prejudice', 5, 'Romance', 1813, 0),
(6, 'Clean Code', 6, 'Technology', 2008, 1),
(7, 'Atomic Habits', 7, 'Self-Help', 2018, 1),
(8, 'The Alchemist', 8, 'Fiction', 1988, 1),
(9, 'The Pragmatic Programmer', 9, 'Technology', 1999, 1),
(10, 'Sapiens', 10, 'History', 2011, 1),
(11, 'The Lord of the Rings', 4, 'Fantasy', 1954, 1),
(12, 'Think and Grow Rich', 11, 'Business', 1937, 1),
(13, 'The Psychology of Money', 12, 'Finance', 2020, 1),
(14, 'Rich Dad Poor Dad', 13, 'Finance', 1997, 1),
(15, 'The Lean Startup', 14, 'Business', 2011, 1),
(16, 'Deep Work', 15, 'Productivity', 2016, 1),
(17, 'The Art of War', 16, 'Strategy', -500, 1),
(18, 'The Silent Patient', 17, 'Thriller', 2019, 1),
(19, 'Educated', 18, 'Memoir', 2018, 1),
(20, 'Introduction to Algorithms', 19, 'Technology', 2009, 1),
(21, 'The Design of Everyday Things', 20, 'Design', 1988, 1);

-- 3. Insert members
INSERT INTO members
(member_id, first_name, last_name, email, join_date)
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

-- 4. Insert loans
INSERT INTO loans
(loan_id, book_id, member_id, loan_date, return_date, status)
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
(25, 10, 5, '2026-02-20', '2026-03-02', 'Returned'),
(26, 6, 1, '2026-04-01', '2026-04-10', 'Returned'),
(27, 7, 1, '2026-04-11', '2026-04-20', 'Returned');