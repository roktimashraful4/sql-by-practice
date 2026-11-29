-- SBP-B01-C14-X010
-- SQL by Practice, Book 01 · Chapter 14
-- worked example: the rows that remain

-- Setup: earlier steps this one depends on. Run in a scratch database or
-- reload Northstar afterward (see the dataset README).
-- from SBP-B01-C14-X001
CREATE TABLE scratch_products (
    product_id  integer        PRIMARY KEY,
    name        text           NOT NULL,
    price       numeric(12,2)  CHECK (price >= 0),
    active      boolean        NOT NULL DEFAULT true
);
-- from SBP-B01-C14-X003
INSERT INTO scratch_products (product_id, name, price)
VALUES (1, 'Desk Fan',     45.00),
       (2, 'Wall Clock',   18.50),
       (3, 'Bookend Pair', 12.00),
       (4, 'Table Lamp',    NULL);

SELECT product_id, name, price, active
FROM scratch_products
ORDER BY product_id;
-- from SBP-B01-C14-X008
UPDATE scratch_products
SET active = false
WHERE price < 20
RETURNING product_id, name, active;
-- from SBP-B01-C14-X009
DELETE FROM scratch_products
WHERE active = false
RETURNING product_id, name;

-- This step
SELECT product_id, name, price, active
FROM scratch_products
ORDER BY product_id;
