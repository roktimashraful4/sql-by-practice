-- SBP-B01-C06-X004
-- SQL by Practice, Book 01 · Chapter 06
-- worked example: text that isn't a number
-- This statement is expected to FAIL; the book shows the error it raises.

SELECT CAST('twelve' AS numeric(12,2));
