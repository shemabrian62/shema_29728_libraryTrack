-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

-- 1. Reporting View (Joins multiple tables into one readable result)
CREATE OR REPLACE VIEW vw_active_borrows AS
SELECT m.full_name, b.title, br.borrow_date, br.due_date
FROM BORROW_RECORD br
JOIN MEMBER m ON br.member_id = m.member_id
JOIN BOOK b ON br.isbn = b.isbn
WHERE br.status = 'BORROWED';

-- 2. Summary View (Uses GROUP BY to show monthly totals)
CREATE OR REPLACE VIEW vw_monthly_fines AS
SELECT TO_CHAR(br.borrow_date, 'YYYY-MM') AS month_year, 
       COUNT(f.fine_id) AS total_fines, 
       SUM(f.amount_rwf) AS total_amount_rwf
FROM FINE f
JOIN BORROW_RECORD br ON f.borrow_id = br.borrow_id
GROUP BY TO_CHAR(br.borrow_date, 'YYYY-MM');

-- 3. Protected View (Read Only, so no one can accidentally change fine amounts)
-- Notice we join with BORROW_RECORD to get the member_id!
CREATE OR REPLACE VIEW vw_sensitive_fines AS
SELECT br.member_id, f.amount_rwf, f.status 
FROM FINE f
JOIN BORROW_RECORD br ON f.borrow_id = br.borrow_id
WITH READ ONLY;