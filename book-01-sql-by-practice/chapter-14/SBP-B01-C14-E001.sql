-- SBP-B01-C14-E001
-- SQL by Practice, Book 01 · Chapter 14
-- exercise solution: Create a scratch catalog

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
SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_name = 'scratch_catalog'
ORDER BY ordinal_position;
