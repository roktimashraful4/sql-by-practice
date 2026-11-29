-- SBP-B01-C14-D003-E1
-- SQL by Practice, Book 01 · Chapter 14
-- SQL Detective evidence: The negative refund

CREATE TABLE scratch_manual_refunds (
    refund_id  integer PRIMARY KEY,
    amount     numeric(12,2) NOT NULL
);

INSERT INTO scratch_manual_refunds (refund_id, amount)
VALUES (1, 25.00), (2, -40.00);

SELECT refund_id, amount
FROM scratch_manual_refunds
ORDER BY refund_id;
