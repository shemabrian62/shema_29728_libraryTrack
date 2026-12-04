-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

-- Turn on tracing
ALTER SESSION SET tracefile_identifier = 'trace_1_fast';
ALTER SESSION SET sql_trace = TRUE;

-- Run a FAST query (using the index)
SELECT * FROM BOOK WHERE title = 'Clara Callan';

-- Turn off tracing
ALTER SESSION SET sql_trace = FALSE;