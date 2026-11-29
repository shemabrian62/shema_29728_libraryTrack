-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

-- 1. JOIN Query (Combine books and authors)
SELECT b.title, a.author_name 
FROM BOOK b 
JOIN AUTHOR a ON b.author_id = a.author_id;

-- 2. GROUP BY Query (Count books per year)
SELECT year_published, COUNT(*) AS total_books 
FROM BOOK 
GROUP BY year_published;

-- 3. SUBQUERY (Find books by a specific author without joining)
SELECT title 
FROM BOOK 
WHERE author_id IN (SELECT author_id FROM AUTHOR WHERE author_name = 'Mark P. O. Morford');

-- 4. VIEW Query (Query the view you created earlier)
SELECT * FROM vw_active_borrows;