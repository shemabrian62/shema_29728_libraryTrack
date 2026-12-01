-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

CREATE OR REPLACE FUNCTION fn_count_available_copies (
    p_isbn IN BOOK.isbn%TYPE
) RETURN NUMBER IS
    v_total_copies NUMBER := 1; -- Assume the library owns 1 copy for this project
    v_borrowed_copies NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_borrowed_copies 
    FROM BORROW_RECORD 
    WHERE isbn = p_isbn AND status = 'BORROWED';

    RETURN (v_total_copies - v_borrowed_copies);
END;
/
