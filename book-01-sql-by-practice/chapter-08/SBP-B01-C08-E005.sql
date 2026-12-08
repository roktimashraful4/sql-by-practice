-- SBP-B01-C08-E005
-- SQL by Practice, Book 01 · Chapter 08
-- exercise solution: Quantity labels

SELECT item_id,
       quantity,
       CASE WHEN quantity = 1 THEN 'single'
            ELSE 'multiple' END AS quantity_label
FROM order_items
ORDER BY item_id;
