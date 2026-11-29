-- SBP-B01-C02-X005
-- SQL by Practice, Book 01 · Chapter 02
-- worked example: an order for a customer who doesn't exist
-- This statement is expected to FAIL; the book shows the error it raises.

INSERT INTO join_demo_orders (order_id, customer_id, amount)
VALUES (104, 9, 40.00);
