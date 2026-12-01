-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

CREATE OR REPLACE PROCEDURE pr_return_book (
    p_borrow_id IN BORROW_RECORD.borrow_id%TYPE
) AS
    v_due_date DATE;
    v_status VARCHAR2(20);
    v_days_late NUMBER;
    v_fine_amount NUMBER;
BEGIN
    SELECT due_date, status INTO v_due_date, v_status 
    FROM BORROW_RECORD WHERE borrow_id = p_borrow_id;

    IF v_status = 'RETURNED' THEN
        RAISE_APPLICATION_ERROR(-20005, 'Error: This book has already been returned.');
    END IF;

    UPDATE BORROW_RECORD 
    SET return_date = SYSDATE, status = 'RETURNED'
    WHERE borrow_id = p_borrow_id;

    IF SYSDATE > v_due_date THEN
        v_days_late := TRUNC(SYSDATE - v_due_date);
        v_fine_amount := v_days_late * 100;
        
        INSERT INTO FINE (borrow_id, amount_rwf, status)
        VALUES (p_borrow_id, v_fine_amount, 'UNPAID');
        
        DBMS_OUTPUT.PUT_LINE('Book returned late. Fine of ' || v_fine_amount || ' RWF created.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Book returned on time. No fine.');
    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Error: Borrow record not found.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        RAISE;
END;
/