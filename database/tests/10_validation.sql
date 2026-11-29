-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

-- 1. Compare Row Counts
SELECT 'STAGING' AS source, COUNT(*) AS total FROM STAGING_BOOKS
UNION ALL
SELECT 'BOOK', COUNT(*) FROM BOOK;

-- 2. Check for Orphans (Book with no Author or Publisher)
SELECT COUNT(*) AS orphan_books
FROM BOOK
WHERE author_id IS NULL OR publisher_id IS NULL;

-- 3. View the loaded data
SELECT b.isbn, b.title, b.year_published, a.author_name, p.publisher_name
FROM BOOK b
JOIN AUTHOR a ON b.author_id = a.author_id
JOIN PUBLISHER p ON b.publisher_id = p.publisher_id;