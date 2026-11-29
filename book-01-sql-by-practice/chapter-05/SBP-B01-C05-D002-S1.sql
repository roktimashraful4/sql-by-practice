-- SBP-B01-C05-D002-S1
-- SQL by Practice, Book 01 · Chapter 05
-- SQL Detective: The product nobody saw

INSERT INTO products (product_id, category_id, name, sku, price, active)
VALUES (211, 1, 'Spice Rack', 'KIT-0211', 40.00, true);

SELECT product_id, name, price
FROM products
WHERE price > 60.00
   OR (price = 60.00 AND product_id > 202)
ORDER BY price, product_id
LIMIT 4;
