-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

-- 1. TEST CHECK CONSTRAINT: Book published in year 1850 (Should fail)
INSERT INTO BOOK (isbn, title, year_published) VALUES ('111-111', 'Old Book', 1850);

-- 2. TEST CHECK CONSTRAINT: Negative fine amount (Should fail)
-- (First, let's create a valid borrow record so the foreign key doesn't fail before the check)
INSERT INTO AUTHOR (author_id, author_name) VALUES (99, 'Test Author');
INSERT INTO BOOK (isbn, title, year_published, author_id) VALUES ('222-222', 'Valid Book', 2020, 99);
INSERT INTO MEMBER (member_id, full_name, phone) VALUES (99, 'Test Member', '0788111222');
INSERT INTO BORROW_RECORD (borrow_id, member_id, isbn, due_date) VALUES (99, 99, '222-222', SYSDATE+7);

INSERT INTO FINE (borrow_id, amount_rwf) VALUES (99, -500);

-- 3. TEST UNIQUE CONSTRAINT: Duplicate phone number (Should fail)
INSERT INTO MEMBER (full_name, phone) VALUES ('Another Member', '0788111222');

-- 4. TEST FOREIGN KEY CONSTRAINT: Borrow a book that doesn't exist (Should fail)
INSERT INTO BORROW_RECORD (member_id, isbn, due_date) VALUES (99, '999-999', SYSDATE+7);