-- SBP-B01-C09-E011
-- SQL by Practice, Book 01 · Chapter 09
-- exercise solution: Who got which campaign

SELECT COALESCE(s.email, u.email) AS email,
       COUNT(s.send_id) > 0       AS in_spring,
       COUNT(u.send_id) > 0       AS in_summer
FROM spring_campaign AS s
FULL JOIN summer_campaign AS u
  ON u.email = s.email
GROUP BY COALESCE(s.email, u.email)
ORDER BY email;
