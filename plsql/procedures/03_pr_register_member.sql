-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

CREATE OR REPLACE PROCEDURE pr_register_member (
    p_full_name IN MEMBER.full_name%TYPE,
    p_phone IN MEMBER.phone%TYPE,
    p_new_member_id OUT MEMBER.member_id%TYPE
) AS
BEGIN
    INSERT INTO MEMBER (full_name, phone)
    VALUES (p_full_name, p_phone)
    RETURNING member_id INTO p_new_member_id;

    DBMS_OUTPUT.PUT_LINE('Success: Member registered with ID: ' || p_new_member_id);
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Error: A member with this phone number already exists.');
        RAISE;
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        RAISE;
END;
/
