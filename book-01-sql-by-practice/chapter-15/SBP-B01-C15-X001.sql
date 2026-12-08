-- SBP-B01-C15-X001
-- SQL by Practice, Book 01 · Chapter 15
-- worked example: CREATE TABLE scratch_stock

CREATE TABLE scratch_stock (
    product_id    integer  NOT NULL,
    warehouse_id  integer  NOT NULL,
    on_hand       integer  NOT NULL CHECK (on_hand >= 0),
    PRIMARY KEY (product_id, warehouse_id)
);

INSERT INTO scratch_stock (product_id, warehouse_id, on_hand)
SELECT product_id, warehouse_id, on_hand
FROM inventory;
