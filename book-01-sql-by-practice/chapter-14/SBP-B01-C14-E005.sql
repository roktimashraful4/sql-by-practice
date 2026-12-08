-- SBP-B01-C14-E005
-- SQL by Practice, Book 01 · Chapter 14
-- exercise solution: Refused: the parent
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
-- from SBP-B01-C14-E005-S0
CREATE TABLE scratch_catalog_tags (
    tag_id   integer  PRIMARY KEY,
    item_id  integer  NOT NULL REFERENCES scratch_catalog (item_id),
    tag      text     NOT NULL
);

-- This step
INSERT INTO scratch_catalog_tags (tag_id, item_id, tag)
VALUES (1, 99, 'outdoor');
