-- SBP-B03-C07-Q013-S
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q013 · Hard · Design · A shop schema from one paragraph
-- model answer

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

CREATE TABLE shop_products (
    product_id  integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name        text          NOT NULL UNIQUE,
    list_price  numeric(10,2) NOT NULL CHECK (list_price >= 0)
);

CREATE TABLE shop_orders (
    order_id     integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    member_id    integer     NOT NULL REFERENCES members (member_id),
    status       text        NOT NULL DEFAULT 'pending'
                 CHECK (status IN ('pending', 'paid', 'refunded', 'canceled')),
    placed_at    timestamptz NOT NULL DEFAULT now(),
    ship_name    text        NOT NULL,
    ship_line1   text        NOT NULL,
    ship_city    text        NOT NULL,
    ship_postal  text        NOT NULL,
    ship_country char(2)     NOT NULL
);

CREATE TABLE shop_order_lines (
    order_id    integer       NOT NULL REFERENCES shop_orders (order_id) ON DELETE CASCADE,
    product_id  integer       NOT NULL REFERENCES shop_products (product_id),
    quantity    integer       NOT NULL CHECK (quantity > 0),
    unit_price  numeric(10,2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (order_id, product_id)
);

SELECT table_name
FROM information_schema.tables
WHERE table_name LIKE 'shop%'
ORDER BY table_name;
