-- SBP-B01-C06-X005
-- SQL by Practice, Book 01 · Chapter 06
-- worked example: comparing text with a number
-- This statement is expected to FAIL; the book shows the error it raises.

SELECT part_code, description
FROM supplier_parts
WHERE part_code = 742;
