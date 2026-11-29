-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

-- Clean the staging data
-- 1. Trim spaces from text
UPDATE STAGING_BOOKS 
SET raw_title = TRIM(raw_title),
    raw_year = TRIM(raw_year),
    raw_author = TRIM(raw_author),
    raw_publisher = TRIM(raw_publisher);

-- 2. Remove any invalid years (if it's not a number, set to NULL)
UPDATE STAGING_BOOKS
SET raw_year = NULL
WHERE NOT REGEXP_LIKE(raw_year, '^[0-9]{4}$');

COMMIT;