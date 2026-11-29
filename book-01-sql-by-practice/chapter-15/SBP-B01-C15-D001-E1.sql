-- SBP-B01-C15-D001-E1
-- SQL by Practice, Book 01 · Chapter 15
-- SQL Detective evidence: The index nobody uses

CREATE INDEX products_price_idx ON products (price);
ANALYZE products;

EXPLAIN (COSTS OFF)
SELECT product_id, name
FROM products
WHERE price > 100;
