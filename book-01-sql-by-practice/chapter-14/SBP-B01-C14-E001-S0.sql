-- SBP-B01-C14-E001-S0
-- SQL by Practice, Book 01 · Chapter 14
-- exercise solution: Create a scratch catalog

CREATE TABLE scratch_catalog (
    item_id     integer        PRIMARY KEY,
    title       text           NOT NULL,
    list_price  numeric(12,2)  CHECK (list_price >= 0),
    in_stock    boolean        NOT NULL DEFAULT true
);
