-- SBP-B02-C10-E009-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E009 · Medium · Subscribe, or subscribe again
-- solution

INSERT INTO newsletter_subscribers (email, subscribed_on)
VALUES ('ben@blueharbor.example',         DATE '2026-01-12'),
       ('ana.silva@acmerobotics.example', DATE '2026-01-12'),
       ('kai.moreno@mail.example',        DATE '2026-01-12')
ON CONFLICT (email) DO UPDATE
    SET subscribed_on   = EXCLUDED.subscribed_on,
        unsubscribed_on = NULL
    WHERE newsletter_subscribers.unsubscribed_on IS NOT NULL;

SELECT email, subscribed_on, unsubscribed_on
FROM newsletter_subscribers
WHERE email IN ('ben@blueharbor.example', 'ana.silva@acmerobotics.example',
                'kai.moreno@mail.example')
ORDER BY email;
