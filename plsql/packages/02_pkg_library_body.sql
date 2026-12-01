-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

CREATE OR REPLACE PACKAGE BODY pkg_library AS

    -- PRIVATE FUNCTION (Only visible inside this package body)
    FUNCTION is_book_available(p_isbn IN VARCHAR2) RETURN BOOLEAN IS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count FROM BORROW_RECORD WHERE isbn = p_isbn AND status = 'BORROWED';
        RETURN (v_count = 0); -- True if 0 (available), False if > 0 (borrowed)
    END is_book_available;

    -- PUBLIC PROCEDURES
    PROCEDURE pr_borrow_book(p_member_id IN NUMBER, p_isbn IN VARCHAR2) IS
        v_active_borrows NUMBER;
    BEGIN
        IF NOT is_book_available(p_isbn) THEN
            RAISE_APPLICATION_ERROR(-20003, 'Error: This book is already borrowed.');
        END IF;

        SELECT COUNT(*) INTO v_active_borrows FROM BORROW_RECORD WHERE member_id = p_member_id AND status = 'BORROWED';
        IF v_active_borrows >= 3 THEN
            RAISE_APPLICATION_ERROR(-20004, 'Error: Member already has 3 borrowed books.');
        END IF;

        INSERT INTO BORROW_RECORD (member_id, isbn, borrow_date, due_date, status)
        VALUES (p_member_id, p_isbn, SYSDATE, SYSDATE + 14, 'BORROWED');
    END pr_borrow_book;

    PROCEDURE pr_return_book(p_borrow_id IN NUMBER) IS
        v_due_date DATE;
        v_days_late NUMBER;
    BEGIN
        SELECT due_date INTO v_due_date FROM BORROW_RECORD WHERE borrow_id = p_borrow_id;

        UPDATE BORROW_RECORD SET return_date = SYSDATE, status = 'RETURNED' WHERE borrow_id = p_borrow_id;

        IF SYSDATE > v_due_date THEN
            v_days_late := TRUNC(SYSDATE - v_due_date);
            INSERT INTO FINE (borrow_id, amount_rwf, status)
            VALUES (p_borrow_id, v_days_late * 100, 'UNPAID');
        END IF;
    END pr_return_book;

    FUNCTION fn_get_member_status(p_member_id IN NUMBER) RETURN VARCHAR2 IS
        v_active_borrows NUMBER;
        v_fines NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_active_borrows FROM BORROW_RECORD WHERE member_id = p_member_id AND status = 'BORROWED';
        SELECT COUNT(*) INTO v_fines FROM FINE f JOIN BORROW_RECORD br ON f.borrow_id = br.borrow_id WHERE br.member_id = p_member_id AND f.status = 'UNPAID';

        IF v_fines > 0 THEN RETURN 'BLOCKED: Unpaid fines';
        ELSIF v_active_borrows >= 3 THEN RETURN 'BLOCKED: Max books reached';
        ELSE RETURN 'ACTIVE: Allowed to borrow';
        END IF;
    END fn_get_member_status;

END pkg_library;
/