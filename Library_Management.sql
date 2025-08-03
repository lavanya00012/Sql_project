-- STEP 0: DROP TABLES IF THEY ALREADY EXIST
DROP TABLE IF EXISTS Borrow;
DROP TABLE IF EXISTS Members;
DROP TABLE IF EXISTS Books;

-- STEP 1: CREATE TABLES

CREATE TABLE Books (
    book_id INTEGER PRIMARY KEY,
    title TEXT,
    author TEXT,
    genre TEXT,
    total_copies INTEGER,
    UNIQUE(title, author)  -- Prevents duplicate book entries
);

CREATE TABLE Members (
    member_id INTEGER PRIMARY KEY,
    name TEXT,
    join_date DATE
);

CREATE TABLE Borrow (
    borrow_id INTEGER PRIMARY KEY,
    member_id INTEGER,
    book_id INTEGER,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

-- STEP 2: INSERT SAMPLE DATA

-- Books
INSERT INTO Books VALUES (1, 'The Alchemist', 'Paulo Coelho', 'Fiction', 4);
INSERT INTO Books VALUES (2, '1984', 'George Orwell', 'Dystopian', 5);
INSERT INTO Books VALUES (3, 'Clean Code', 'Robert C. Martin', 'Programming', 3);

-- Members
INSERT INTO Members VALUES (101, 'Lavanya', '2024-01-15');
INSERT INTO Members VALUES (102, 'Ravi Kumar', '2025-05-10');
INSERT INTO Members VALUES (103, 'Sneha Sharma', '2025-07-01');

-- Borrow Records
INSERT INTO Borrow VALUES (1001, 101, 1, '2025-07-20', '2025-07-28');
INSERT INTO Borrow VALUES (1002, 102, 2, '2025-07-25', NULL);
INSERT INTO Borrow VALUES (1003, 103, 3, '2025-08-01', NULL);

-- STEP 3: SAMPLE QUERIES

-- 1. List all books that are currently borrowed (not yet returned)
SELECT 
    b.title,
    m.name AS borrowed_by,
    br.borrow_date
FROM Borrow br
JOIN Books b ON br.book_id = b.book_id
JOIN Members m ON br.member_id = m.member_id
WHERE br.return_date IS NULL;

-- 2. Count how many times each book has been borrowed
SELECT 
    b.title,
    COUNT(br.borrow_id) AS borrow_count
FROM Books b
LEFT JOIN Borrow br ON b.book_id = br.book_id
GROUP BY b.book_id, b.title;

-- 3. Show all members who joined in 2025
SELECT * FROM Members 
WHERE join_date LIKE '2025%';

-- 4. Get list of books with available copies
-- (Assumes each active borrow takes 1 copy)
SELECT 
    b.title,
    b.total_copies - COUNT(br.borrow_id) AS available_copies
FROM Books b
LEFT JOIN Borrow br 
    ON b.book_id = br.book_id AND br.return_date IS NULL
GROUP BY b.book_id, b.title, b.total_copies;
