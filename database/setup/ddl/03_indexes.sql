-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

-- 1. Index every foreign key column
CREATE INDEX idx_book_author ON BOOK(author_id) TABLESPACE library_idx;
CREATE INDEX idx_book_publisher ON BOOK(publisher_id) TABLESPACE library_idx;
CREATE INDEX idx_borrow_member ON BORROW_RECORD(member_id) TABLESPACE library_idx;
CREATE INDEX idx_borrow_book ON BORROW_RECORD(isbn) TABLESPACE library_idx;
CREATE INDEX idx_fine_borrow ON FINE(borrow_id) TABLESPACE library_idx;
CREATE INDEX idx_wait_member ON WAITING_QUEUE(member_id) TABLESPACE library_idx;
CREATE INDEX idx_wait_book ON WAITING_QUEUE(isbn) TABLESPACE library_idx;

-- 2. Composite Index (for searching books by title and year together)
CREATE INDEX idx_book_title_year ON BOOK(title, year_published) TABLESPACE library_idx;

-- 3. Function-Based Index (for case-insensitive searching of member names)
CREATE INDEX idx_member_upper_name ON MEMBER(UPPER(full_name)) TABLESPACE library_idx;