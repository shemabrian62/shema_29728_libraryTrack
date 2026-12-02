-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

CREATE OR REPLACE PROCEDURE pr_write_audit (
    p_table_name IN VARCHAR2,
    p_operation IN VARCHAR2,
    p_result IN VARCHAR2
) IS
    PRAGMA AUTONOMOUS_TRANSACTION; -- This makes the log save even if the main action fails
BEGIN
    INSERT INTO AUDIT_LOG (user_name, table_name, operation, result)
    VALUES (USER, p_table_name, p_operation, p_result);
    COMMIT;
END;
/