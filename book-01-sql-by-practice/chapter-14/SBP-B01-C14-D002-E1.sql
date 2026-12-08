-- SBP-B01-C14-D002-E1
-- SQL by Practice, Book 01 · Chapter 14
-- SQL Detective evidence: The cleanup that could take too much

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

-- This step
UPDATE scratch_products SET active = false WHERE product_id = 3;

DELETE FROM scratch_products
WHERE active = false OR price < 15
RETURNING product_id, name, price, active;
