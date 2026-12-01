-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

-- 1. RANK(): Rank books by how many times they have been borrowed
SELECT b.title, COUNT(br.borrow_id) AS times_borrowed,
       RANK() OVER (ORDER BY COUNT(br.borrow_id) DESC) as popularity_rank
FROM BOOK b
LEFT JOIN BORROW_RECORD br ON b.isbn = br.isbn
GROUP BY b.title;

-- 2. SUM() OVER: Running total of fines collected
SELECT fine_id, amount_rwf,
       SUM(amount_rwf) OVER (ORDER BY fine_id) as running_total_fines
FROM FINE;

-- 3. LAG(): Compare a borrow record's due date to the previous record's due date
SELECT borrow_id, due_date,
       LAG(due_date, 1) OVER (ORDER BY borrow_id) as previous_due_date
FROM BORROW_RECORD;