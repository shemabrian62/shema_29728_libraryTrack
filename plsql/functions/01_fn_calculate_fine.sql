-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

CREATE OR REPLACE FUNCTION fn_calculate_fine (
    p_days_late IN NUMBER
) RETURN NUMBER IS
    v_fine_amount NUMBER;
    v_rate_per_day CONSTANT NUMBER := 100; -- 100 RWF per day
BEGIN
    IF p_days_late <= 0 THEN
        RETURN 0;
    END IF;
    
    v_fine_amount := p_days_late * v_rate_per_day;
    RETURN v_fine_amount;
END;
/
