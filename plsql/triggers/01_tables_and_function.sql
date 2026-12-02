-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

-- 1. Create HOLIDAYS table
CREATE TABLE HOLIDAYS (
    holiday_date DATE PRIMARY KEY,
    description VARCHAR2(100)
);

-- Insert a dummy holiday (Let's pretend today is a holiday for testing later)
INSERT INTO HOLIDAYS VALUES (TRUNC(SYSDATE), 'Test Holiday');
COMMIT;

-- 2. Create AUDIT_LOG table
CREATE TABLE AUDIT_LOG (
    audit_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_name VARCHAR2(50),
    action_date TIMESTAMP DEFAULT SYSTIMESTAMP,
    table_name VARCHAR2(50),
    operation VARCHAR2(10),
    result VARCHAR2(10)
);

-- 3. Create the Function to check if today is a working day (Mon-Fri)
CREATE OR REPLACE FUNCTION fn_is_working_day RETURN BOOLEAN IS
    v_day VARCHAR2(10);
    v_is_holiday NUMBER;
BEGIN
    -- Get the day of the week in English (MON, TUE, WED, etc.)
    v_day := TO_CHAR(SYSDATE, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH');
    
    -- Check if today is a holiday
    SELECT COUNT(*) INTO v_is_holiday FROM HOLIDAYS WHERE holiday_date = TRUNC(SYSDATE);
    
    -- If it's a weekday OR a holiday, return TRUE (meaning it is a "working day" where changes are BLOCKED)
    IF v_day IN ('MON', 'TUE', 'WED', 'THU', 'FRI') OR v_is_holiday > 0 THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE; -- It's the weekend, changes are ALLOWED
    END IF;
END;
/