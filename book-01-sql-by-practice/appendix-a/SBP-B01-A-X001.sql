-- SBP-B01-A-X001
-- SQL by Practice, Book 01 · Appendix A
-- worked example: a setup check

SELECT (SELECT COUNT(*) FROM customers)   AS customers,
       (SELECT COUNT(*) FROM orders)      AS orders,
       (SELECT COUNT(*) FROM order_items) AS order_lines,
       (SELECT SUM(amount) FROM payments
        WHERE status = 'succeeded')       AS collected;
