-- SBP-B02-C10-E001-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E001 · Easy · A new lead by hand
-- solution

INSERT INTO leads (lead_id, account_id, owner_id, full_name, email,
                   source, status, created_at)
VALUES (2037, 106, 5, 'Mira Kovac', 'mira.kovac@evergreen.example',
        'event', 'new', TIMESTAMPTZ '2026-01-14 10:30:00+00')
RETURNING lead_id, full_name, owner_id, score, est_value, created_at;
