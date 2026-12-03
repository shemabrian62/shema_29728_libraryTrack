-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

-- 1. Create a dummy user table
CREATE TABLE APP_USER (
    username VARCHAR2(50),
    password VARCHAR2(50)
);

-- Insert a real user
INSERT INTO APP_USER VALUES ('shema', 'secret123');
COMMIT;

-- 2. Create a safe login procedure
CREATE OR REPLACE PROCEDURE pr_safe_login (
    p_username IN VARCHAR2,
    p_password IN VARCHAR2,
    p_result OUT VARCHAR2
) IS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count 
    FROM APP_USER 
    WHERE username = p_username AND password = p_password;
    
    IF v_count > 0 THEN
        p_result := 'LOGIN SUCCESS';
    ELSE
        p_result := 'LOGIN FAILED';
    END IF;
END;
/

-- 3. The Test Block (Proves injection fails)
SET SERVEROUTPUT ON;
DECLARE
    v_result VARCHAR2(50);
BEGIN
    -- Normal login (Should succeed)
    pr_safe_login('shema', 'secret123', v_result);
    DBMS_OUTPUT.PUT_LINE('Normal Login: ' || v_result);

    -- SQL Injection attack attempt (Should fail)
    pr_safe_login('shema', ''' OR ''1''=''1', v_result);
    DBMS_OUTPUT.PUT_LINE('Injection Attempt: ' || v_result);
END;
/