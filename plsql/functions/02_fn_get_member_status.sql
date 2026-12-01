-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

CREATE OR REPLACE FUNCTION fn_get_member_status (
    p_member_id IN MEMBER.member_id%TYPE
) RETURN VARCHAR2 IS
    v_active_borrows NUMBER;
    v_total_unpaid_fines NUMBER;
BEGIN
    -- Check active borrows
    SELECT COUNT(*) INTO v_active_borrows 
    FROM BORROW_RECORD 
    WHERE member_id = p_member_id AND status = 'BORROWED';

    -- Check unpaid fines
    SELECT COUNT(*) INTO v_total_unpaid_fines 
    FROM FINE f
    JOIN BORROW_RECORD br ON f.borrow_id = br.borrow_id
    WHERE br.member_id = p_member_id AND f.status = 'UNPAID';

    IF v_total_unpaid_fines > 0 THEN
        RETURN 'BLOCKED: Unpaid fines';
    ELSIF v_active_borrows >= 3 THEN
        RETURN 'BLOCKED: Max books reached';
    ELSE
        RETURN 'ACTIVE: Allowed to borrow';
    END IF;
END;
/
