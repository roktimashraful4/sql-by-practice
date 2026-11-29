-- SBP-B01-C10-X008
-- SQL by Practice, Book 01 · Chapter 10
-- worked example: the summary total equals the source total

SELECT (SELECT SUM(line_value)
        FROM (SELECT order_id, SUM(quantity * unit_price) AS line_value
              FROM order_items
              GROUP BY order_id) AS li) AS from_summary,
       (SELECT SUM(quantity * unit_price)
        FROM order_items)                AS from_source;
