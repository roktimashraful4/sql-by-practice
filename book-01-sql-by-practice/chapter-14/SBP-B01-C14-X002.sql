-- SBP-B01-C14-X002
-- SQL by Practice, Book 01 · Chapter 14
-- worked example: the new table's columns

-- Setup: earlier steps this one depends on. Run in a scratch database or
-- reload Northstar afterward (see the dataset README).
-- from SBP-B01-C14-X001
CREATE TABLE scratch_products (
    product_id  integer        PRIMARY KEY,
    name        text           NOT NULL,
    price       numeric(12,2)  CHECK (price >= 0),
    active      boolean        NOT NULL DEFAULT true
);

-- This step
SELECT column_name, data_type, is_nullable, column_default
FROM information_schema.columns
WHERE table_name = 'scratch_products'
ORDER BY ordinal_position;
