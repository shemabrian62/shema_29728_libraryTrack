-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

-- 1. Load PUBLISHERs (only unique ones)
INSERT INTO PUBLISHER (publisher_name)
SELECT DISTINCT raw_publisher 
FROM STAGING_BOOKS
WHERE raw_publisher IS NOT NULL;

-- 2. Load AUTHORs (only unique ones)
INSERT INTO AUTHOR (author_name)
SELECT DISTINCT raw_author 
FROM STAGING_BOOKS
WHERE raw_author IS NOT NULL;

-- 3. Load BOOKs (link them to their author and publisher)
INSERT INTO BOOK (isbn, title, year_published, author_id, publisher_id)
SELECT 
    s.raw_isbn, 
    s.raw_title, 
    TO_NUMBER(s.raw_year), 
    a.author_id, 
    p.publisher_id
FROM STAGING_BOOKS s
JOIN AUTHOR a ON s.raw_author = a.author_name
JOIN PUBLISHER p ON s.raw_publisher = p.publisher_name;

COMMIT;