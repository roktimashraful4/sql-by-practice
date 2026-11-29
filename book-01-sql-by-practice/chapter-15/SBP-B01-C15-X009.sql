-- SBP-B01-C15-X009
-- SQL by Practice, Book 01 · Chapter 15
-- worked example: the plan with an index

-- Setup: earlier steps this one depends on. Run in a scratch database or
-- reload Northstar afterward (see the dataset README).
-- from SBP-B01-C15-X007
CREATE TABLE scratch_visits (
    visit_id     integer  PRIMARY KEY,
    customer_id  integer  NOT NULL,
    visited_on   date     NOT NULL
);

INSERT INTO scratch_visits (visit_id, customer_id, visited_on)
SELECT n, (n % 2000) + 1, DATE '2026-01-01' + (n % 90)
FROM generate_series(1, 20000) AS n;

ANALYZE scratch_visits;

-- This step
CREATE INDEX scratch_visits_customer_idx
ON scratch_visits (customer_id);

ANALYZE scratch_visits;

EXPLAIN (COSTS OFF)
SELECT visit_id, visited_on
FROM scratch_visits
WHERE customer_id = 42;
