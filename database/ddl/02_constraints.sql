-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

-- 1. FOREIGN KEYS (Referential Actions)
-- ON DELETE SET NULL (If an author or publisher is deleted, keep the book)
ALTER TABLE BOOK ADD CONSTRAINT fk_book_author FOREIGN KEY (author_id) REFERENCES AUTHOR(author_id) ON DELETE SET NULL;
ALTER TABLE BOOK ADD CONSTRAINT fk_book_publisher FOREIGN KEY (publisher_id) REFERENCES PUBLISHER(publisher_id) ON DELETE SET NULL;

-- ON DELETE CASCADE (If a member or book is deleted, delete their borrow records)
ALTER TABLE BORROW_RECORD ADD CONSTRAINT fk_borrow_member FOREIGN KEY (member_id) REFERENCES MEMBER(member_id) ON DELETE CASCADE;
ALTER TABLE BORROW_RECORD ADD CONSTRAINT fk_borrow_book FOREIGN KEY (isbn) REFERENCES BOOK(isbn) ON DELETE CASCADE;

-- NO ACTION (Default. We do not want to accidentally delete fine history)
ALTER TABLE FINE ADD CONSTRAINT fk_fine_borrow FOREIGN KEY (borrow_id) REFERENCES BORROW_RECORD(borrow_id);

-- ON DELETE CASCADE for waiting queue
ALTER TABLE WAITING_QUEUE ADD CONSTRAINT fk_wait_member FOREIGN KEY (member_id) REFERENCES MEMBER(member_id) ON DELETE CASCADE;
ALTER TABLE WAITING_QUEUE ADD CONSTRAINT fk_wait_book FOREIGN KEY (isbn) REFERENCES BOOK(isbn) ON DELETE CASCADE;

-- 2. UNIQUE CONSTRAINTS
ALTER TABLE MEMBER ADD CONSTRAINT uq_member_phone UNIQUE (phone);

-- 3. CHECK CONSTRAINTS
ALTER TABLE BOOK ADD CONSTRAINT ck_book_year CHECK (year_published BETWEEN 1000 AND 2026);
ALTER TABLE BORROW_RECORD ADD CONSTRAINT ck_borrow_status CHECK (status IN ('BORROWED', 'RETURNED', 'OVERDUE'));
ALTER TABLE BORROW_RECORD ADD CONSTRAINT ck_borrow_dates CHECK (due_date > borrow_date);
ALTER TABLE FINE ADD CONSTRAINT ck_fine_amount CHECK (amount_rwf >= 0);
ALTER TABLE FINE ADD CONSTRAINT ck_fine_status CHECK (status IN ('PAID', 'UNPAID'));