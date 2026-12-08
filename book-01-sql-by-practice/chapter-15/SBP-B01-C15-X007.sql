-- SBP-B01-C15-X007
-- SQL by Practice, Book 01 · Chapter 15
-- worked example: CREATE TABLE scratch_visits

CREATE TABLE scratch_visits (
    visit_id     integer  PRIMARY KEY,
    customer_id  integer  NOT NULL,
    visited_on   date     NOT NULL
);

INSERT INTO scratch_visits (visit_id, customer_id, visited_on)
SELECT n, (n % 2000) + 1, DATE '2026-01-01' + (n % 90)
FROM generate_series(1, 20000) AS n;

ANALYZE scratch_visits;
