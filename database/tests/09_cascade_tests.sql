-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

-- 1. TEST NO ACTION: Try to delete a BORROW_RECORD that has a FINE. (Should FAIL)
DELETE FROM BORROW_RECORD WHERE borrow_id = 99;

-- 2. TEST ON DELETE SET NULL: Delete the AUTHOR. The book should stay, but author_id becomes NULL.
DELETE FROM AUTHOR WHERE author_id = 99;
SELECT isbn, title, author_id FROM BOOK WHERE isbn = '222-222';

-- 3. TEST ON DELETE CASCADE: Delete the MEMBER. Their BORROW_RECORD should be deleted automatically.
DELETE FROM MEMBER WHERE member_id = 99;
SELECT * FROM BORROW_RECORD WHERE member_id = 99;