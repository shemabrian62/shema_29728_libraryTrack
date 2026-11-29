# Data Dictionary

| Table | Column | Meaning | Required? | Unique? |
|---|---|---|---|---|
| **AUTHOR** | author_id | Unique ID for the author | Yes | Yes (PK) |
| | author_name | Full name of the author | Yes | No |
| **PUBLISHER** | publisher_id | Unique ID for the publisher | Yes | Yes (PK) |
| | publisher_name | Name of the publisher | Yes | No |
| **BOOK** | isbn | International Standard Book Number | Yes | Yes (PK) |
| | title | Title of the book | Yes | No |
| | year_published | Year the book was published | No | No |
| | author_id | Links to the AUTHOR table | Yes | No (FK) |
| | publisher_id | Links to the PUBLISHER table | Yes | No (FK) |
| **MEMBER** | member_id | Unique ID for the library member | Yes | Yes (PK) |
| | full_name | Member's full name | Yes | No |
| | phone | Member's phone number | Yes | Yes |
| **BORROW_RECORD** | borrow_id | Unique ID for the transaction | Yes | Yes (PK) |
| | member_id | Links to MEMBER | Yes | No (FK) |
| | isbn | Links to BOOK | Yes | No (FK) |
| | borrow_date | Date the book was taken | Yes | No |
| | due_date | Date the book must be returned | Yes | No |
| | return_date | Date the book was actually returned | No | No |
| | status | Borrowed, Returned, Overdue | Yes | No |
| **FINE** | fine_id | Unique ID for the fine | Yes | Yes (PK) |
| | borrow_id | Links to BORROW_RECORD | Yes | No (FK) |
| | amount_rwf | Fine amount in Rwandan Francs | Yes | No |
| | status | Paid or Unpaid | Yes | No |
| **WAITING_QUEUE**| queue_id | Unique ID for the queue entry | Yes | Yes (PK) |
| | isbn | Links to BOOK | Yes | No (FK) |
| | member_id | Links to MEMBER | Yes | No (FK) |

---

## Phase IV Additions

### Foreign-Key Decision Table
| Foreign key name | Child table | Parent table | Rule chosen | Why this rule |
|---|---|---|---|---|
| fk_book_author | BOOK | AUTHOR | ON DELETE SET NULL | If an author is deleted, we keep the book but set the author to NULL. |
| fk_book_publisher | BOOK | PUBLISHER | ON DELETE SET NULL | If a publisher closes, the book stays in the library. |
| fk_borrow_member | BORROW_RECORD | MEMBER | ON DELETE CASCADE | If a member is deleted, their borrowing history is also deleted. |
| fk_borrow_book | BORROW_RECORD | BOOK | ON DELETE CASCADE | If a book is removed, all records of it being borrowed are removed. |
| fk_fine_borrow | FINE | BORROW_RECORD | NO ACTION | We never want to delete a borrow record if a fine is attached to it. |
| fk_wait_member | WAITING_QUEUE | MEMBER | ON DELETE CASCADE | If a member is deleted, they are removed from all waiting queues. |
| fk_wait_book | WAITING_QUEUE | BOOK | ON DELETE CASCADE | If a book is deleted, it is removed from all waiting queues. |

### Key Updates in Oracle
Oracle does not support `ON UPDATE CASCADE`. If a primary key needs to change, it must be handled by the application or via a stored procedure. In our design, we use surrogate identity keys (`author_id`, `member_id`, etc.) which never change, so this is not an issue.

### Row Counts Validation (Task 10)
- Staging rows: 4
- BOOK rows: 4
- Orphan books: 0
