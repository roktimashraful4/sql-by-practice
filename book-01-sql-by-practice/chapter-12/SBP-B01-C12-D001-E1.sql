-- SBP-B01-C12-D001-E1
-- SQL by Practice, Book 01 · Chapter 12
-- SQL Detective evidence: Seven emails sent

SELECT COUNT(*) AS emails_sent
FROM (SELECT email FROM spring_campaign
      UNION
      SELECT email FROM summer_campaign) AS sends;
