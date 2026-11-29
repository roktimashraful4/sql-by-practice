-- SBP-B01-C16-X001
-- SQL by Practice, Book 01 · Chapter 16
-- worked example: stage 1: one row per reporting month

SELECT generate_series(TIMESTAMPTZ '2026-01-01 00:00:00+00',
                       TIMESTAMPTZ '2026-03-01 00:00:00+00',
                       INTERVAL '1 month') AS month_start;
