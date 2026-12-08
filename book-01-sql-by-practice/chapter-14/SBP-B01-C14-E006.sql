-- SBP-B01-C14-E006
-- SQL by Practice, Book 01 · Chapter 14
-- exercise solution: A new rule
-- This statement is expected to FAIL; the book shows the error it raises.

-- Setup: earlier steps this one depends on. Run in a scratch database or
-- reload Northstar afterward (see the dataset README).
-- from SBP-B01-C14-E001-S0
CREATE TABLE scratch_catalog (
    item_id     integer        PRIMARY KEY,
    title       text           NOT NULL,
    list_price  numeric(12,2)  CHECK (list_price >= 0),
    in_stock    boolean        NOT NULL DEFAULT true
);
-- from SBP-B01-C14-E002
INSERT INTO scratch_catalog (item_id, title, list_price)
VALUES (10, 'Garden Gloves', 14.00)
RETURNING item_id, title, list_price, in_stock;
-- from SBP-B01-C14-E003
INSERT INTO scratch_catalog (item_id, title, list_price)
VALUES (11, 'Watering Can', 22.50),
       (12, 'Seed Tray',     6.00),
       (13, 'Plant Mister',  NULL);

SELECT item_id, title, list_price, in_stock
FROM scratch_catalog
ORDER BY item_id;
-- from SBP-B01-C14-E006-S0
ALTER TABLE scratch_catalog
ADD CONSTRAINT catalog_price_under_500 CHECK (list_price < 500);

-- This step
INSERT INTO scratch_catalog (item_id, title, list_price)
VALUES (14, 'Greenhouse Kit', 650.00);
