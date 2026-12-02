-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

CREATE OR REPLACE TRIGGER trg_member_simple
BEFORE INSERT OR UPDATE OR DELETE ON MEMBER
BEGIN
    IF fn_is_working_day THEN
        -- If it is a working day, DENY and log it
        pr_write_audit('MEMBER', 'INSERT/UPDATE/DELETE', 'DENIED');
        RAISE_APPLICATION_ERROR(-20010, 'Action Denied: You cannot modify MEMBER records on a weekday or holiday.');
    ELSE
        -- If it is a weekend, ALLOW and log it
        pr_write_audit('MEMBER', 'INSERT/UPDATE/DELETE', 'ALLOWED');
    END IF;
END;
/