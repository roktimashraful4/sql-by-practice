-- SBP-B01-C14-X001
-- SQL by Practice, Book 01 · Chapter 14
-- worked example: CREATE TABLE scratch_products

CREATE TABLE scratch_products (
    product_id  integer        PRIMARY KEY,
    name        text           NOT NULL,
    price       numeric(12,2)  CHECK (price >= 0),
    active      boolean        NOT NULL DEFAULT true
);
