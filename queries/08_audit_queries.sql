-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

-- 1. View all denied attempts
SELECT * FROM AUDIT_LOG WHERE result = 'DENIED';

-- 2. Count how many attempts were denied per user
SELECT user_name, COUNT(*) as total_denied
FROM AUDIT_LOG 
WHERE result = 'DENIED'
GROUP BY user_name;

-- 3. Show the latest 5 audit log entries
SELECT * FROM (
    SELECT * FROM AUDIT_LOG ORDER BY action_date DESC
) WHERE ROWNUM <= 5;