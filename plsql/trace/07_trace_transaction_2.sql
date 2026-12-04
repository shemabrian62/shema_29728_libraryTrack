-- Student Name: Shema Brian
-- Student ID: 29728
-- Group: C
-- Project Name: Smart Library Book Borrowing and Fine Tracking System

-- Turn on tracing
ALTER SESSION SET tracefile_identifier = 'trace_2_slow';
ALTER SESSION SET sql_trace = TRUE;

-- Run a SLOW query (without index)
SELECT * FROM BOOK WHERE year_published = 2002;

-- Turn off tracing
ALTER SESSION SET sql_trace = FALSE;