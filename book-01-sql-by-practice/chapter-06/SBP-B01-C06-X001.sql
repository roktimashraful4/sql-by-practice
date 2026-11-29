-- SBP-B01-C06-X001
-- SQL by Practice, Book 01 · Chapter 06
-- worked example: asking for types

SELECT pg_typeof(price)       AS price_type,
       pg_typeof(sku)         AS sku_type,
       pg_typeof(ordered_at)  AS ordered_at_type
FROM products, orders
WHERE product_id = 201
  AND order_id = 1001;
