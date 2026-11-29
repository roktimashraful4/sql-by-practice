-- Northstar Commerce v1.0.0 — mini fixture (hand-verifiable)
-- as_of: 2026-04-01 00:00:00 UTC. Every value is fictional;
-- emails use example.com.
-- Deliberate edge cases are listed in datasets/northstar/v1/README.md.

INSERT INTO customers
  (customer_id, name, email, created_at, status) VALUES
  (1, 'Alice Chen', 'alice.chen@example.com', '2025-11-03 10:15:00+00', 'active'),
  (2, 'Bob Rivera', 'bob.rivera@example.com', '2025-11-20 16:40:00+00', 'active'),
  (3, 'Carol Diaz', 'carol.diaz@example.com', '2025-12-05 09:00:00+00', 'active'),
  (4, 'David Kim', 'david.kim@example.com', '2026-01-08 12:30:00+00', 'active'),
  (5, 'Emma Brooks', 'emma.brooks@example.com', '2026-01-15 18:05:00+00', 'active'),
  (6, 'Alice Chen', 'alice.c.work@example.com', '2026-02-02 08:45:00+00', 'active'),
  (7, 'Frank Osei', 'frank.osei@example.com', '2026-02-10 14:20:00+00', 'inactive'),
  (8, 'Grace Patel', 'grace.patel@example.com', '2026-03-01 11:10:00+00', 'active');

INSERT INTO categories
  (category_id, name) VALUES
  (1, 'Kitchen'),
  (2, 'Office'),
  (3, 'Outdoor'),
  (4, 'Gifts');

INSERT INTO products
  (product_id, category_id, name, sku, price, active) VALUES
  (201, 1, 'Chef Knife', 'KIT-0201', 50.00, true),
  (202, 1, 'Cast Iron Pan', 'KIT-0202', 60.00, true),
  (203, 1, 'Pour-Over Kettle', 'KIT-0203', 120.00, true),
  (204, 2, 'Desk Lamp', 'OFF-0204', 60.00, true),
  (205, 2, 'Notebook Set', 'OFF-0205', 12.50, true),
  (206, 2, 'Ergonomic Chair', 'OFF-0206', 250.00, true),
  (207, 3, 'Camping Lantern', 'OUT-0207', 35.00, true),
  (208, 3, 'Trail Backpack', 'OUT-0208', 100.00, true),
  (209, 3, 'Insulated Bottle', 'OUT-0209', NULL, false),
  (210, NULL, 'Mystery Sampler', 'MIS-0210', 150.00, true);

INSERT INTO orders
  (order_id, customer_id, ordered_at, status, currency_code) VALUES
  (1001, 1, '2026-01-05 14:20:00+00', 'delivered', 'USD'),
  (1002, 3, '2026-01-12 09:05:00+00', 'delivered', 'USD'),
  (1003, 1, '2026-01-31 23:40:00+00', 'delivered', 'USD'),
  (1004, 4, '2026-02-03 16:10:00+00', 'canceled', 'USD'),
  (1005, 5, '2026-02-14 11:30:00+00', 'delivered', 'USD'),
  (1006, 6, '2026-02-20 08:00:00+00', 'shipped', 'USD'),
  (1007, 3, '2026-02-28 19:45:00+00', 'delivered', 'USD'),
  (1008, 4, '2026-03-01 00:00:00+00', 'paid', 'USD'),
  (1009, 7, '2026-03-09 13:15:00+00', 'pending', 'USD'),
  (1010, 1, '2026-03-15 10:00:00+00', 'paid', 'USD'),
  (1011, 5, '2026-03-22 17:25:00+00', 'shipped', 'USD'),
  (1012, 3, '2026-03-30 21:10:00+00', 'pending', 'USD');

INSERT INTO order_items
  (item_id, order_id, product_id, quantity, unit_price) VALUES
  (5001, 1001, 201, 1, 45.00),
  (5002, 1001, 205, 2, 12.50),
  (5003, 1002, 203, 1, 120.00),
  (5004, 1003, 204, 1, 60.00),
  (5005, 1003, 207, 2, 35.00),
  (5006, 1004, 206, 1, 250.00),
  (5007, 1005, 202, 1, 60.00),
  (5008, 1005, 205, 4, 12.50),
  (5009, 1006, 208, 1, 100.00),
  (5010, 1007, 201, 2, 50.00),
  (5011, 1008, 206, 1, 240.00),
  (5012, 1009, 207, 1, 35.00),
  (5013, 1010, 210, 1, 150.00),
  (5014, 1010, 205, 1, 12.50),
  (5015, 1011, 203, 1, 120.00),
  (5016, 1011, 207, 1, 35.00),
  (5017, 1012, 202, 2, 60.00);

INSERT INTO payments
  (payment_id, order_id, amount, status, paid_at, currency_code) VALUES
  (7001, 1001, 70.00, 'succeeded', '2026-01-05 14:21:00+00', 'USD'),
  (7002, 1002, 120.00, 'succeeded', '2026-01-12 09:06:00+00', 'USD'),
  (7003, 1003, 130.00, 'failed', NULL, 'USD'),
  (7004, 1003, 130.00, 'succeeded', '2026-02-01 00:05:00+00', 'USD'),
  (7005, 1004, 250.00, 'failed', NULL, 'USD'),
  (7006, 1005, 110.00, 'succeeded', '2026-02-14 11:31:00+00', 'USD'),
  (7007, 1006, 100.00, 'succeeded', '2026-02-20 08:01:00+00', 'USD'),
  (7008, 1007, 100.00, 'succeeded', '2026-02-28 19:46:00+00', 'USD'),
  (7009, 1008, 240.00, 'succeeded', '2026-03-01 00:02:00+00', 'USD'),
  (7010, 1010, 100.00, 'succeeded', '2026-03-15 10:01:00+00', 'USD'),
  (7011, 1010, 62.50, 'succeeded', '2026-03-15 10:03:00+00', 'USD'),
  (7012, 1011, 155.00, 'succeeded', '2026-03-22 17:26:00+00', 'USD');

INSERT INTO refunds
  (refund_id, payment_id, amount, status, refunded_at, currency_code) VALUES
  (9001, 7006, 25.00, 'succeeded', '2026-03-02 15:00:00+00', 'USD'),
  (9002, 7008, 50.00, 'succeeded', '2026-03-05 10:30:00+00', 'USD'),
  (9003, 7012, 35.00, 'failed', '2026-03-25 09:00:00+00', 'USD');

INSERT INTO support_tickets
  (ticket_id, customer_id, opened_at, closed_at, status) VALUES
  (3001, 1, '2026-01-07 09:30:00+00', '2026-01-08 16:00:00+00', 'closed'),
  (3002, 1, '2026-03-16 12:00:00+00', NULL, 'open'),
  (3003, 3, '2026-02-02 10:15:00+00', '2026-02-05 11:45:00+00', 'closed'),
  (3004, 5, '2026-03-03 08:00:00+00', '2026-03-03 13:20:00+00', 'closed'),
  (3005, 8, '2026-03-10 17:40:00+00', NULL, 'open'),
  (3006, 5, '2026-03-23 14:05:00+00', NULL, 'open');

INSERT INTO warehouses
  (warehouse_id, name) VALUES
  (1, 'Reno'),
  (2, 'Columbus');

INSERT INTO inventory
  (product_id, warehouse_id, on_hand, reserved) VALUES
  (201, 1, 14, 2),
  (201, 2, 6, 0),
  (202, 1, 9, 2),
  (203, 1, 3, 1),
  (203, 2, 0, 0),
  (204, 2, 11, 0),
  (205, 1, 40, 5),
  (205, 2, 25, 0),
  (206, 2, 2, 2),
  (207, 1, 18, 0),
  (208, 1, 5, 1),
  (210, 1, 7, 0);
