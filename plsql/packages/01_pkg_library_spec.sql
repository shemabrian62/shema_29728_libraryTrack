-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

CREATE OR REPLACE PACKAGE pkg_library AS
    -- Public subprograms (visible to the application)
    PROCEDURE pr_borrow_book(p_member_id IN NUMBER, p_isbn IN VARCHAR2);
    PROCEDURE pr_return_book(p_borrow_id IN NUMBER);
    FUNCTION fn_get_member_status(p_member_id IN NUMBER) RETURN VARCHAR2;
END pkg_library;
/