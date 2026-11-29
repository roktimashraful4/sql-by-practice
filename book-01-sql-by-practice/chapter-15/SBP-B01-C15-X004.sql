-- SBP-B01-C15-X004
-- SQL by Practice, Book 01 · Chapter 15
-- worked example: the second step breaks a rule
-- This statement is expected to FAIL; the book shows the error it raises.

-- Setup: earlier steps this one depends on. Run in a scratch database or
-- reload Northstar afterward (see the dataset README).
-- from SBP-B01-C15-X001
CREATE TABLE scratch_stock (
    product_id    integer  NOT NULL,
    warehouse_id  integer  NOT NULL,
    on_hand       integer  NOT NULL CHECK (on_hand >= 0),
    PRIMARY KEY (product_id, warehouse_id)
);

INSERT INTO scratch_stock (product_id, warehouse_id, on_hand)
SELECT product_id, warehouse_id, on_hand
FROM inventory;

-- This step
BEGIN;

UPDATE scratch_stock
SET on_hand = on_hand + 20
WHERE product_id = 201 AND warehouse_id = 2;

UPDATE scratch_stock
SET on_hand = on_hand - 20
WHERE product_id = 201 AND warehouse_id = 1;
