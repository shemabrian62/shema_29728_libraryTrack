-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

-- Create the staging table (all text columns to hold raw data)
CREATE TABLE STAGING_BOOKS (
    raw_isbn VARCHAR2(50),
    raw_title VARCHAR2(255),
    raw_author VARCHAR2(100),
    raw_year VARCHAR2(20),
    raw_publisher VARCHAR2(100)
);

-- Insert messy raw data (simulating your Kaggle CSV)
INSERT INTO STAGING_BOOKS VALUES ('0195153448', '  Classical Mythology  ', 'Mark P. O. Morford', '2002', 'Oxford University Press');
INSERT INTO STAGING_BOOKS VALUES ('0002005018', 'Clara Callan', 'Richard Bruce Wright', '2001 ', 'HarperCollins');
INSERT INTO STAGING_BOOKS VALUES ('0060973129', 'Decision in Normandy', 'Carlo DEste', '1991', 'HarperPerennial');
INSERT INTO STAGING_BOOKS VALUES ('0374157065', 'Flu: The Story of the Great Influenza', 'Gina Bari Kolata', '1999', 'Farrar Straus Giroux');
COMMIT;