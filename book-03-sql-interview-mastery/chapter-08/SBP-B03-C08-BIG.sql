-- SBP-B03-C08-BIG
-- SQL Interview Mastery (Book 03) · Chapter 08
-- worked example
-- setup step of the answer

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

CREATE TABLE big_logins AS
SELECT i AS login_id,
       (i * 7919) % 20000 + 1 AS member_id,
       TIMESTAMPTZ '2025-01-01 00:00+00' + i * INTERVAL '150 seconds' AS logged_in_at
FROM generate_series(1, 200000) AS i;
ALTER TABLE big_logins ADD PRIMARY KEY (login_id);

CREATE TABLE big_charges AS
SELECT i AS charge_id,
       i % 5000 + 1 AS subscription_id,
       12.00 AS amount,
       CASE WHEN i % 50 = 0 THEN 'failed'
            WHEN i % 97 = 0 THEN 'refunded'
            ELSE 'paid' END AS status,
       TIMESTAMPTZ '2025-01-01 00:00+00' + i * INTERVAL '5 minutes' AS charged_at
FROM generate_series(1, 100000) AS i;
ALTER TABLE big_charges ADD PRIMARY KEY (charge_id);

CREATE TABLE big_members AS
SELECT i AS member_id, 'Member' || i || '@Example.com' AS email
FROM generate_series(1, 50000) AS i;
ALTER TABLE big_members ADD PRIMARY KEY (member_id);

ANALYZE big_logins;
ANALYZE big_charges;
ANALYZE big_members;

SELECT (SELECT COUNT(*) FROM big_logins) AS logins,
       (SELECT COUNT(*) FROM big_charges) AS charges,
       (SELECT COUNT(*) FROM big_members) AS members;
