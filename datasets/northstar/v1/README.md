# Northstar Commerce — dataset `northstar@1.0.0/mini`

Fictional online store used throughout *SQL by Practice* (Book 01). All people, emails
(`example.com`), products and money are synthetic. License: CC0 for the dataset files.

- Engine: PostgreSQL 19.0 (PGlite 0.6.1); compatibility-checked on PostgreSQL 16.15
- Time zone: UTC (`timestamptz`) · Currency: USD only · as_of: 2026-04-01 00:00:00 UTC
- Load order: `schema.sql`, then `seed-mini.sql`

## Tables and row grain

| Table | One row represents | Key | Rows |
|---|---|---|---|
| customers | one customer account | customer_id | 8 |
| categories | one product category | category_id | 4 |
| products | one catalog product (current price) | product_id | 10 |
| orders | one order by one customer | order_id | 12 |
| order_items | one product line on one order (historic unit_price) | item_id | 17 |
| payments | one payment attempt | payment_id | 12 |
| refunds | one refund event against one payment | refund_id | 3 |
| support_tickets | one support ticket | ticket_id | 6 |
| warehouses | one warehouse | warehouse_id | 2 |
| inventory | one product in one warehouse | (product_id, warehouse_id) | 12 |

Relationships: customers 1—* orders 1—* order_items *—1 products *—0..1 categories;
orders 1—* payments 1—* refunds; customers 1—* support_tickets; products/warehouses 1—* inventory.

## Column notes

- `products.price` is the **current** list price; NULL = not yet priced. Never use it for past revenue.
- `order_items.unit_price` is the **historic** price charged. Line value = `quantity * unit_price`.
- `products.category_id` is intentionally nullable (product 210 is uncategorized).
- `payments.paid_at` is set only when `status = 'succeeded'` (enforced by a CHECK).
- `support_tickets.closed_at` is set only when `status = 'closed'`.
- Order statuses: pending, paid, shipped, delivered, canceled. Payment statuses: succeeded, failed, pending.
  Refund statuses: succeeded, failed.

## Deliberate edge cases

| Case | Where |
|---|---|
| Customers with no orders | Bob Rivera (2), Grace Patel (8) |
| Two customers with the same name | Alice Chen (1) and Alice Chen (6), different emails |
| Unknown (NULL) price | Insulated Bottle (209), also inactive |
| Product with no category | Mystery Sampler (210) |
| Category with no products | Gifts (4) |
| Tied prices | Cast Iron Pan (202) and Desk Lamp (204) at 60.00 |
| Exact boundary prices | 50.00, 100.00, 150.00 |
| Historic price ≠ current price | Chef Knife sold at 45.00 (order 1001), now 50.00 |
| Order just before a month boundary | 1003 at 2026-01-31 23:40 UTC (already Feb 1 in UTC+1 and later) |
| Order exactly at midnight | 1008 at 2026-03-01 00:00:00 UTC |
| Failed then succeeded payment | order 1003 (payment 7003 failed, 7004 succeeded on Feb 1) |
| Order paid in a later month | order 1003 ordered Jan 31, paid Feb 1 |
| Two payments for one order | order 1010 (100.00 + 62.50) — fan-out with two items |
| Canceled order with failed payment | order 1004 |
| Orders with no payment | 1009, 1012 (pending) |
| Partial refund in a later month | refund 9001 (order 1005, Feb) on Mar 2 |
| Failed refund | refund 9003 |
| Customer with tickets but no orders | Grace Patel (8) |
| Fully reserved stock / zero stock | (206, Columbus) on_hand 2 reserved 2; (203, Columbus) 0 |

## Verified reference totals (tests.py)

- Sum of all line values: 1592.50
- Sum of succeeded payments: 1187.50
- Sum of succeeded refunds: 75.00
- Every paid/shipped/delivered order's line total equals its succeeded payments.
