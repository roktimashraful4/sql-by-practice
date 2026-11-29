-- SBP-B01-C11-X003
-- SQL by Practice, Book 01 · Chapter 11
-- worked example: a scalar subquery that returns several rows
-- This statement is expected to FAIL; the book shows the error it raises.

SELECT name, price
FROM products
WHERE price = (SELECT price FROM products WHERE category_id = 1);
