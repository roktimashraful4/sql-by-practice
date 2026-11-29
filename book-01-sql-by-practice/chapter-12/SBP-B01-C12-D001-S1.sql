-- SBP-B01-C12-D001-S1
-- SQL by Practice, Book 01 · Chapter 12
-- SQL Detective: Seven emails sent

SELECT COUNT(*) AS emails_sent
FROM (SELECT email FROM spring_campaign
      UNION ALL
      SELECT email FROM summer_campaign) AS sends;
