-- SBP-B01-C07-X004
-- SQL by Practice, Book 01 · Chapter 07
-- worked example: totals over every order line

SELECT SUM(quantity)               AS units,
       SUM(quantity * unit_price)  AS line_value,
       MIN(unit_price)             AS lowest_price_paid,
       MAX(unit_price)             AS highest_price_paid
FROM order_items;
