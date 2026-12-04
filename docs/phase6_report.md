# Phase VI Report: Advanced Programming and Auditing

**Student:** Shema Brian (29728)
**Project:** Smart Library Book Borrowing and Fine Tracking System

### 1. Holidays
The function `fn_is_working_day` checks the `HOLIDAYS` table using `TRUNC(SYSDATE)` to match today's date. At the end of a month or year, Oracle's `SYSDATE` automatically rolls over to the new date, so the function will simply look for the new date in the `HOLIDAYS` table. If it is not a weekend and not in the table, it is treated as a normal weekday.

### 2. Triggers
I used a compound trigger for the `BOOK` table to separate the `BEFORE STATEMENT` and `AFTER STATEMENT` logic. If I used only simple row-level triggers, I would face the "mutating table" error when trying to log multiple rows, and I wouldn't be able to easily log an `ALLOWED` status after the whole statement successfully completes.

### 3. Auditing
When a trigger blocks an action using `RAISE_APPLICATION_ERROR`, the entire transaction is rolled back. To ensure the denied attempt is still saved, the `pr_write_audit` procedure uses `PRAGMA AUTONOMOUS_TRANSACTION`. This allows the audit log to commit independently, even if the main action fails.

### 4. Performance
The TKPROF output shows that the indexed query (`Clara Callan`) had a lower cost and fewer logical reads compared to the slow query (`year_published = 2002`). Based on this, I would add more indexes on frequently searched columns like `year_published` to improve performance.

### 5. Access Control
The `SHEMA_ADMIN` user has full DBA privileges. I created a test user (`test_hacker`) with only `CREATE SESSION` privileges. When this user tried to `SELECT` from the `MEMBER` table, Oracle blocked it with an `ORA-00942` error, proving access control is enforced.

### 6. SQL Injection
SQL injection could happen if we concatenate user input directly into a query. I tested this by passing `' OR '1'='1` into the login procedure. It failed because I used **Bind Variables** (`p_username` and `p_password`), which treat the input strictly as data, not executable code.

### 7. Testing
Because today might be a weekday, I tested the "Weekend Allowed" rule by temporarily modifying `fn_is_working_day` to return `FALSE`. I inserted a record successfully, checked the `ALLOWED` entry in the audit log, and then restored the function to its normal logic.

### 8. Feedback
**Worked well:** The autonomous transaction for auditing worked perfectly and saved a lot of debugging time. 
**Difficult:** Configuring the TKPROF trace files and fixing the listener network errors was challenging. 
**Improvement:** If I had more time, I would build a front-end dashboard to make viewing the audit log easier for the manager.