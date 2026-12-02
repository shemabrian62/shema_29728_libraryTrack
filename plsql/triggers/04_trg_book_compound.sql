-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

CREATE OR REPLACE TRIGGER trg_book_compound
FOR INSERT OR UPDATE OR DELETE ON BOOK
COMPOUND TRIGGER

    BEFORE STATEMENT IS
    BEGIN
        IF fn_is_working_day THEN
            pr_write_audit('BOOK', 'INSERT/UPDATE/DELETE', 'DENIED');
            RAISE_APPLICATION_ERROR(-20011, 'Action Denied: You cannot modify BOOK records on a weekday or holiday.');
        END IF;
    END BEFORE STATEMENT;

    AFTER STATEMENT IS
    BEGIN
        -- If we reach here, it means the action was allowed (weekend)
        pr_write_audit('BOOK', 'INSERT/UPDATE/DELETE', 'ALLOWED');
    END AFTER STATEMENT;

END trg_book_compound;
/