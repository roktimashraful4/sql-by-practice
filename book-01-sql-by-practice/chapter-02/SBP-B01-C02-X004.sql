-- SBP-B01-C02-X004
-- SQL by Practice, Book 01 · Chapter 02
-- worked example: a missing key is refused
-- This statement is expected to FAIL; the book shows the error it raises.

INSERT INTO join_demo_customers (customer_id, name)
VALUES (NULL, 'Eve');
