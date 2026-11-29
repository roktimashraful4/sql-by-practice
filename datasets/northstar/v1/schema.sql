-- Northstar Commerce v1.0.0 — canonical schema
-- SQL by Practice, Book 01. Tested on PostgreSQL 19.0 (PGlite 0.6.1)
-- and checked on PostgreSQL 16. Synthetic data only.
-- All timestamps are UTC (timestamptz). Currency: USD only in v1.
-- Contract source: Master Writing Manual v4, section 14.

DROP TABLE IF EXISTS inventory, warehouses, support_tickets, refunds,
                     payments, order_items, orders, products,
                     categories, customers CASCADE;

-- One row = one customer account.
CREATE TABLE customers (
    customer_id  integer      PRIMARY KEY,
    name         text         NOT NULL,
    email        text         NOT NULL UNIQUE,
    created_at   timestamptz  NOT NULL,
    status       text         NOT NULL
                 CHECK (status IN ('active', 'inactive'))
);

-- One row = one product category.
CREATE TABLE categories (
    category_id  integer  PRIMARY KEY,
    name         text     NOT NULL UNIQUE
);

-- One row = one product in the current catalog.
-- price is the CURRENT list price; NULL means "not yet priced" (unknown).
-- category_id is intentionally nullable: an uncategorized product is legal.
CREATE TABLE products (
    product_id   integer        PRIMARY KEY,
    category_id  integer        NULL
                 REFERENCES categories (category_id) ON DELETE NO ACTION,
    name         text           NOT NULL,
    sku          text           NOT NULL UNIQUE,
    price        numeric(12,2)  NULL CHECK (price >= 0),
    active       boolean        NOT NULL
);

-- One row = one order placed by one customer.
CREATE TABLE orders (
    order_id       integer      PRIMARY KEY,
    customer_id    integer      NOT NULL
                   REFERENCES customers (customer_id) ON DELETE NO ACTION,
    ordered_at     timestamptz  NOT NULL,
    status         text         NOT NULL
                   CHECK (status IN ('pending', 'paid', 'shipped',
                                     'delivered', 'canceled')),
    currency_code  char(3)      NOT NULL DEFAULT 'USD'
                   CHECK (currency_code = 'USD')
);

-- One row = one line on an order (one product on one order).
-- unit_price is the HISTORIC price charged at the time of sale.
CREATE TABLE order_items (
    item_id     integer        PRIMARY KEY,
    order_id    integer        NOT NULL
                REFERENCES orders (order_id) ON DELETE NO ACTION,
    product_id  integer        NOT NULL
                REFERENCES products (product_id) ON DELETE NO ACTION,
    quantity    integer        NOT NULL CHECK (quantity > 0),
    unit_price  numeric(12,2)  NOT NULL CHECK (unit_price >= 0),
    UNIQUE (order_id, product_id)
);

-- One row = one payment attempt. A failed or pending attempt has no paid_at.
CREATE TABLE payments (
    payment_id     integer        PRIMARY KEY,
    order_id       integer        NOT NULL
                   REFERENCES orders (order_id) ON DELETE NO ACTION,
    amount         numeric(12,2)  NOT NULL CHECK (amount > 0),
    status         text           NOT NULL
                   CHECK (status IN ('succeeded', 'failed', 'pending')),
    paid_at        timestamptz    NULL,
    currency_code  char(3)        NOT NULL DEFAULT 'USD'
                   CHECK (currency_code = 'USD'),
    CHECK ((status = 'succeeded') = (paid_at IS NOT NULL))
);

-- One row = one refund event against one payment.
CREATE TABLE refunds (
    refund_id      integer        PRIMARY KEY,
    payment_id     integer        NOT NULL
                   REFERENCES payments (payment_id) ON DELETE NO ACTION,
    amount         numeric(12,2)  NOT NULL CHECK (amount > 0),
    status         text           NOT NULL
                   CHECK (status IN ('succeeded', 'failed')),
    refunded_at    timestamptz    NOT NULL,
    currency_code  char(3)        NOT NULL DEFAULT 'USD'
                   CHECK (currency_code = 'USD')
);

-- One row = one support ticket opened by one customer.
CREATE TABLE support_tickets (
    ticket_id    integer      PRIMARY KEY,
    customer_id  integer      NOT NULL
                 REFERENCES customers (customer_id) ON DELETE NO ACTION,
    opened_at    timestamptz  NOT NULL,
    closed_at    timestamptz  NULL,
    status       text         NOT NULL CHECK (status IN ('open', 'closed')),
    CHECK ((status = 'closed') = (closed_at IS NOT NULL)),
    CHECK (closed_at IS NULL OR closed_at >= opened_at)
);

-- One row = one warehouse.
CREATE TABLE warehouses (
    warehouse_id  integer  PRIMARY KEY,
    name          text     NOT NULL UNIQUE
);

-- One row = one product stocked in one warehouse.
-- available stock = on_hand - reserved (see metric dictionary).
CREATE TABLE inventory (
    product_id    integer  NOT NULL
                  REFERENCES products (product_id) ON DELETE NO ACTION,
    warehouse_id  integer  NOT NULL
                  REFERENCES warehouses (warehouse_id) ON DELETE NO ACTION,
    on_hand       integer  NOT NULL CHECK (on_hand >= 0),
    reserved      integer  NOT NULL
                  CHECK (reserved >= 0 AND reserved <= on_hand),
    PRIMARY KEY (product_id, warehouse_id)
);

-- Foreign-key lookup indexes.
CREATE INDEX orders_customer_id_idx        ON orders (customer_id);
CREATE INDEX order_items_product_id_idx    ON order_items (product_id);
CREATE INDEX payments_order_id_idx         ON payments (order_id);
CREATE INDEX refunds_payment_id_idx        ON refunds (payment_id);
CREATE INDEX support_tickets_customer_idx  ON support_tickets (customer_id);
CREATE INDEX products_category_id_idx      ON products (category_id);
CREATE INDEX inventory_warehouse_id_idx    ON inventory (warehouse_id);
