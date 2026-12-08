-- SBP-B01-C08-E006
-- SQL by Practice, Book 01 · Chapter 08
-- exercise solution: Unknown prices labeled

SELECT product_id,
       name,
       CASE WHEN price IS NULL THEN 'needs price' ELSE 'ok' END
           AS price_note
FROM products
ORDER BY product_id;
