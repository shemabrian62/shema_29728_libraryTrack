-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

DECLARE
    CURSOR c_overdue_books IS
        SELECT br.borrow_id, m.full_name, b.title, br.due_date
        FROM BORROW_RECORD br
        JOIN MEMBER m ON br.member_id = m.member_id
        JOIN BOOK b ON br.isbn = b.isbn
        WHERE br.status = 'BORROWED' AND br.due_date < SYSDATE;
        
    v_borrow_id BORROW_RECORD.borrow_id%TYPE;
    v_name MEMBER.full_name%TYPE;
    v_title BOOK.title%TYPE;
    v_due DATE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- OVERDUE BOOKS REPORT ---');
    OPEN c_overdue_books;
    LOOP
        FETCH c_overdue_books INTO v_borrow_id, v_name, v_title, v_due;
        EXIT WHEN c_overdue_books%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Member: ' || v_name || ' | Book: ' || v_title || ' | Due: ' || TO_CHAR(v_due, 'YYYY-MM-DD'));
    END LOOP;
    CLOSE c_overdue_books;
END;
/