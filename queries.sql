-- my Assigment 
CREATE TABLE books (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    year_published INT,
    genre VARCHAR(50),
    available BOOLEAN DEFAULT TRUE,
    price DECIMAL(6,2)
);
-- Insert sample books
INSERT INTO books (title, author, year_published, genre, available, price) VALUES
('The Hobbit', 'J.R.R. Tolkien', 1937, 'Fantasy', TRUE, 12.99),
('1984', 'George Orwell', 1949, 'Dystopian', FALSE, 9.99),
('Pride and Prejudice', 'Jane Austen', 1813, 'Romance', TRUE, 8.99),
('The Great Gatsby', 'F. Scott Fitzgerald', 1925, 'Classic', TRUE, 10.99),
('To Kill a Mockingbird', 'Harper Lee', 1960, 'Classic', FALSE, 14.99),
('Moby Dick', 'Herman Melville', 1851, 'Adventure', TRUE, 11.99),
('Harry Potter', 'J.K. Rowling', 1997, 'Fantasy', TRUE, 15.99),
('The Catcher in the Rye', 'J.D. Salinger', 1951, 'Classic', TRUE, 9.49),
('The Alchemist', 'Paulo Coelho', 1988, 'Philosophical', TRUE, 13.99),
('The Da Vinci Code', 'Dan Brown', 2003, 'Mystery', FALSE, 7.99);
-- ('The Da Vinci Code', 'Dan Brown', 2003, 'Mystery', FALSE, 7.99);
-- ('Sera story', 'seraphin', 2023, 'Mystery', FALSE, 7.99);

-- Create members table
CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    join_date DATE,
    active BOOLEAN DEFAULT TRUE
);

-- Insert sample members
INSERT INTO members (first_name, last_name, email, join_date, active) VALUES
('John', 'Smith', 'john.smith@email.com', '2024-01-15', TRUE),
('Emma', 'Johnson', 'emma.j@email.com', '2024-02-20', TRUE),
('Michael', 'Brown', 'michael.b@email.com', '2024-03-10', TRUE),
('Sarah', 'Davis', 'sarah.d@email.com', '2024-01-05', FALSE),
('David', 'Wilson', 'david.w@email.com', '2024-04-01', TRUE);

-- Create borrow_records table
CREATE TABLE borrow_records (
    borrow_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    member_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

INSERT INTO borrow_records (book_id,member_id,borrow_date,return_date) VALUES 
(1, 3, '2026-01-05', '2026-01-19'),
(2, 2, '2026-01-10', '2026-01-24'),
(3, 1, '2026-02-02', '2026-02-16'),
(4, 5, '2026-02-15', '2026-03-01'),
(5, 2, '2026-03-04', '2026-03-18'),
(6, 3, '2026-03-20', '2026-04-03'),
(7, 4, '2026-04-08', '2026-04-22'),
(8, 5, '2026-05-01', '2026-05-15'),
(9, 2, '2026-05-18', '2026-06-01'),
(10, 4, '2026-06-05', '2026-06-19');


-- SELECT * FROM books;
-- SELECT * FROM members;
-- SELECT * FROM borrow_records;
-- SELECT first_name, last_name,email  FROM members;
-- SELECT title, author FROM books


-- Level 2:Filtering
-- Find all books written by a specific author
-- SELECT * FROM books WHERE author ='Dan Brown';

-- Find all members who joined after 2024-04-01
-- SELECT * FROM members WHERE join_date ='2024-04-01';

-- Show all borrow records where the return date is after 2026-03-01.
-- SELECT * FROM borrow_records WHERE return_date >'2026-03-01';

-- Display all books whose genre is Fantasy
-- SELECT * FROM books WHERE genre ='Fantasy';

-- Leve3: Sorting

-- List all books ordered by title alphabetically Ddesciding order
-- SELECT * FROM books ORDER BY title DESC;

-- Display members ordered by their join date (newest first).
-- SELECT * FROM members ORDER BY join_date DESC;

-- Show borrow records ordered by borrow date.
-- SELECT * FROM borrow_records ORDER BY borrow_date;

-- Level 4: Aggregate Functions

-- Count how many books are in the library.
-- SELECT COUNT(*) FROM books

-- Count how many members are registered.
-- SELECT COUNT(*) FROM members;

-- Count how many books have been borrowed.
--  SELECT COUNT(*) FROM borrow_records;

-- Find the earliest borrow date.
-- SELECT MIN(borrow_date) FROM borrow_records;

-- Find the latest return date.
-- SELECT MAX(return_date) FROM borrow_records;

-- Level 5: Joins

-- Display the name of each member together with the book they borrowed.
/*
 SELECT members.first_name,members.last_name,books.title FROM borrow_records JOIN members ON borrow_records.member_id = members.member_id
JOIN books ON borrow_records.book_id = bookS.id;
*/

-- Show the book title, borrow date, and return date for every borrowed book.
/* SELECT
members.first_name,
members.last_name,
books.title,
borrow_records.borrow_date,
borrow_records.return_date
FROM borrow_records 
JOIN members ON borrow_records.member_id = members.member_id
JOIN books ON borrow_records.book_id = bookS.id;
*/

-- Display all books that have never been borrowed.
/* SELECT B.*
 FROM books B
 LEFT JOIN borrow_records BR ON BR.book_id = B.id
 WHERE BR.book_id IS NULL;
*/


-- Level 6: Intermediate

-- Count how many books each member has borrowed.
/* SELECT members.first_name, members.last_name, COUNT(*) AS books_borrowed
 FROM borrow_records
 JOIN members ON borrow_records.member_id = members.member_id
 GROUP BY members.member_id, members.first_name, members.last_name
 ORDER BY books_borrowed;
 */

