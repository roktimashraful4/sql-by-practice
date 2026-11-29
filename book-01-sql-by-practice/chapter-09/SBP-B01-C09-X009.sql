-- SBP-B01-C09-X009
-- SQL by Practice, Book 01 · Chapter 09
-- worked example: spring and summer campaigns side by side

SELECT s.email AS spring_email,
       u.email AS summer_email
FROM spring_campaign AS s
FULL JOIN summer_campaign AS u
  ON u.email = s.email
ORDER BY COALESCE(s.email, u.email), s.send_id, u.send_id;
