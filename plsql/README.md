# Phase V - PL/SQL Development Design Questions

**Student:** Shema Brian (29728)
**Project:** Smart Library Book Borrowing and Fine Tracking System

### 1. Which business problem does each of your procedures and functions solve, and why should that logic live in the database rather than in the application?
- **Procedures:** `pr_record_borrow` handles the complex rules for borrowing a book (checking if the member has too many books). `pr_return_book` updates the record and calculates if a fine is needed. 
- **Functions:** `fn_calculate_fine` calculates the exact RWF amount based on days late. `fn_check_member_status` checks if a member is blocked.
- **Why in the DB?** Putting logic in the database ensures that no matter which app (a website, a desktop app, or a mobile app) connects to the database, the rules are always enforced. It also improves security and performance.

### 2. How will your code keep working if the data type or size of a column changes later?
We use `%TYPE` and `%ROWTYPE` (anchored data types). For example, instead of hardcoding `VARCHAR2(100)` for a member's name in a variable, we use `MEMBER.full_name%TYPE`. If the column size changes to 200 later, our code automatically adapts without breaking.

### 3. Which values in your code might change in the future, and how will you avoid writing them directly into the code?
Values like the fine rate per day (currently 100 RWF) or the maximum number of books a member can borrow (currently 3) might change. We avoid hardcoding them by defining them as **Constants** at the top of our package, or storing them in a configuration table so they can be updated without changing the code.

### 4. Which Oracle errors can each subprogram raise, and how will you turn them into messages a user can understand?
We will catch Oracle errors like `NO_DATA_FOUND` (if a book ID doesn't exist) or `DUP_VAL_ON_INDEX` (if a phone number is already registered). We will turn these into user-friendly messages using `RAISE_APPLICATION_ERROR(-20001, 'Friendly message here')`.

### 5. Where should each COMMIT happen: inside the procedure or in the program that calls it? Why?
`COMMIT` should happen in the program that calls the procedure, not inside the procedure itself. This is called "Transaction Control." If a program calls two procedures (e.g., one to borrow a book, one to add a fine), a single `COMMIT` at the end ensures both succeed or both fail together. If the procedure commits internally, we lose the ability to roll back.

### 6. What does each window-function result tell you about your business, and what decision could someone make from it?
- `RANK()`: We can rank the most borrowed books. The manager can use this to buy more copies of popular books.
- `SUM() OVER`: We can calculate a running total of fines collected per month. 
- `LAG()`: We can compare this month's borrowing activity to the previous month to see if library usage is growing or dropping.

### 7. How will you prove that every object you created compiled without errors?
We will run the query: `SELECT object_name, status FROM user_objects WHERE object_type IN ('PROCEDURE', 'FUNCTION', 'PACKAGE')`. If the status says `VALID`, it compiled successfully. We will take a screenshot of this for proof.

### 8. What naming convention will you use, and why does a convention matter?
- Procedures: `pr_` (e.g., `pr_record_borrow`)
- Functions: `fn_` (e.g., `fn_calculate_fine`)
- Parameters: `p_` (e.g., `p_member_id`)
- Variables: `v_` (e.g., `v_days_late`)
A naming convention matters because it makes the code readable. Anyone reading the code will instantly know what is a variable, what is a parameter, and what is a function.
