-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

CREATE OR REPLACE PROCEDURE pr_borrow_book (
    p_member_id IN MEMBER.member_id%TYPE,
    p_isbn IN BOOK.isbn%TYPE
) AS
    v_active_borrows NUMBER;
    v_book_borrowed NUMBER;
    v_member_exists NUMBER;
    v_book_exists NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_member_exists FROM MEMBER WHERE member_id = p_member_id;
    IF v_member_exists = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Error: Member ID does not exist.');
    END IF;

    SELECT COUNT(*) INTO v_book_exists FROM BOOK WHERE isbn = p_isbn;
    IF v_book_exists = 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Error: Book ISBN does not exist.');
    END IF;

    SELECT COUNT(*) INTO v_book_borrowed FROM BORROW_RECORD WHERE isbn = p_isbn AND status = 'BORROWED';
    IF v_book_borrowed > 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Error: This book is already borrowed.');
    END IF;

    SELECT COUNT(*) INTO v_active_borrows FROM BORROW_RECORD WHERE member_id = p_member_id AND status = 'BORROWED';
    IF v_active_borrows >= 3 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Error: Member already has 3 borrowed books.');
    END IF;

    INSERT INTO BORROW_RECORD (member_id, isbn, borrow_date, due_date, status)
    VALUES (p_member_id, p_isbn, SYSDATE, SYSDATE + 14, 'BORROWED');

    DBMS_OUTPUT.PUT_LINE('Success: Book borrowed successfully.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        RAISE;
END;
/