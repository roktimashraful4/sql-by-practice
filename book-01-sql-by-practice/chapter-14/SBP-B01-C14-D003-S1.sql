-- SBP-B01-C14-D003-S1
-- SQL by Practice, Book 01 · Chapter 14
-- SQL Detective: The negative refund
-- This statement is expected to FAIL; the book shows the error it raises.

-- Setup: earlier steps this one depends on. Run in a scratch database or
-- reload Northstar afterward (see the dataset README).
-- from SBP-B01-C14-D003-E1
CREATE TABLE scratch_manual_refunds (
    refund_id  integer PRIMARY KEY,
    amount     numeric(12,2) NOT NULL
);

INSERT INTO scratch_manual_refunds (refund_id, amount)
VALUES (1, 25.00), (2, -40.00);

SELECT refund_id, amount
FROM scratch_manual_refunds
ORDER BY refund_id;
-- from SBP-B01-C14-D003-S0
DELETE FROM scratch_manual_refunds WHERE amount <= 0;

ALTER TABLE scratch_manual_refunds
ADD CONSTRAINT manual_refund_positive CHECK (amount > 0);

-- This step
INSERT INTO scratch_manual_refunds (refund_id, amount)
VALUES (3, -40.00);
