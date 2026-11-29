-- SBP-B01-C05-X010
-- SQL by Practice, Book 01 · Chapter 05
-- worked example: page 2, after a $40 product is added

INSERT INTO products (product_id, category_id, name, sku, price, active)
VALUES (211, 1, 'Spice Rack', 'KIT-0211', 40.00, true);

SELECT product_id, name, price
FROM products
WHERE price IS NOT NULL
ORDER BY price, product_id
LIMIT 4 OFFSET 4;
