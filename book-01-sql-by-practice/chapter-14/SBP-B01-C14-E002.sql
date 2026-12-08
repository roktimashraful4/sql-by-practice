-- SBP-B01-C14-E002
-- SQL by Practice, Book 01 · Chapter 14
-- exercise solution: One row

-- Setup: earlier steps this one depends on. Run in a scratch database or
-- reload Northstar afterward (see the dataset README).
-- from SBP-B01-C14-E001-S0
CREATE TABLE scratch_catalog (
    item_id     integer        PRIMARY KEY,
    title       text           NOT NULL,
    list_price  numeric(12,2)  CHECK (list_price >= 0),
    in_stock    boolean        NOT NULL DEFAULT true
);

-- This step
INSERT INTO scratch_catalog (item_id, title, list_price)
VALUES (10, 'Garden Gloves', 14.00)
RETURNING item_id, title, list_price, in_stock;
