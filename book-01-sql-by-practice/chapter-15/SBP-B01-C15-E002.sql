-- SBP-B01-C15-E002
-- SQL by Practice, Book 01 · Chapter 15
-- exercise solution: Roll it back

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

INSERT INTO scratch_stock (product_id, warehouse_id, on_hand)
VALUES (209, 2, 4);

ROLLBACK;

SELECT product_id, warehouse_id, on_hand
FROM scratch_stock
WHERE product_id = 209
ORDER BY warehouse_id;
