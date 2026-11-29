-- SBP-B01-C08-D002-S1
-- SQL by Practice, Book 01 · Chapter 08
-- SQL Detective: The disappearing discount base

SELECT SUM(quantity * unit_price
           - CASE WHEN quantity >= 2 THEN 5 ELSE 0 END)
       AS charged_after_discount
FROM order_items;
