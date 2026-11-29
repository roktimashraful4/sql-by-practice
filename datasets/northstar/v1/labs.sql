-- Northstar Commerce v1.0.0 — practice lab tables
-- Small, separate tables used by specific chapters. They are not part
-- of the store's core schema and have no foreign keys into it, so they
-- can be messy on purpose.

DROP TABLE IF EXISTS join_demo_orders, join_demo_customers,
                     spring_campaign, summer_campaign,
                     staging_signups, supplier_parts, email_optouts CASCADE;

-- Chapter 9: a three-customer fixture you can check by hand.
CREATE TABLE join_demo_customers (
    customer_id  integer  PRIMARY KEY,
    name         text     NOT NULL
);

CREATE TABLE join_demo_orders (
    order_id     integer        PRIMARY KEY,
    customer_id  integer        NOT NULL
                 REFERENCES join_demo_customers (customer_id),
    amount       numeric(12,2)  NOT NULL CHECK (amount >= 0)
);

INSERT INTO join_demo_customers (customer_id, name) VALUES
  (1, 'Alice'),
  (2, 'Bob'),
  (3, 'Carol');

INSERT INTO join_demo_orders (order_id, customer_id, amount) VALUES
  (101, 1, 100.00),
  (102, 1, 250.00),
  (103, 3,  80.00);

-- Chapters 9 and 12: two email campaigns. One row = one email sent.
-- The same address can appear twice in one campaign (a resend).
CREATE TABLE spring_campaign (
    send_id  integer  PRIMARY KEY,
    email    text     NOT NULL
);

CREATE TABLE summer_campaign (
    send_id  integer  PRIMARY KEY,
    email    text     NOT NULL
);

INSERT INTO spring_campaign (send_id, email) VALUES
  (1, 'alice.chen@example.com'),
  (2, 'bob.rivera@example.com'),
  (3, 'alice.chen@example.com'),
  (4, 'carol.diaz@example.com'),
  (5, 'frank.osei@example.com');

INSERT INTO summer_campaign (send_id, email) VALUES
  (1, 'carol.diaz@example.com'),
  (2, 'david.kim@example.com'),
  (3, 'alice.chen@example.com'),
  (4, 'jordan.ames@example.com'),
  (5, 'emma.brooks@example.com');

-- Chapter 6: raw sign-up rows exactly as a web form delivered
-- them (all text).
CREATE TABLE staging_signups (
    signup_id      integer  PRIMARY KEY,
    raw_name       text     NOT NULL,
    raw_email      text     NOT NULL,
    raw_amount     text     NOT NULL,
    raw_signup_on  text     NOT NULL
);

INSERT INTO staging_signups
  (signup_id, raw_name, raw_email, raw_amount, raw_signup_on) VALUES
  (1, '  dana lee ',  'DANA.LEE@EXAMPLE.COM',     '19.99',  '2026-03-02'),
  (2, 'Omar Haddad',  'omar.haddad@example.com ', '5',      '2026-03-05'),
  (3, 'LIN WEI',      'lin.wei@example.com',      '120.50', '2026-03-31'),
  (4, 'priya  nair',  'Priya.Nair@Example.com',   '0.10',   '2026-04-01');

-- Chapter 6: supplier part codes. Codes are text: leading zeros
-- are significant.
CREATE TABLE supplier_parts (
    part_code    text           PRIMARY KEY,
    description  text           NOT NULL,
    unit_cost    numeric(12,2)  NOT NULL
);

INSERT INTO supplier_parts (part_code, description, unit_cost) VALUES
  ('00742', 'Lantern mantle',   1.20),
  ('742',   'Kettle gasket',    0.85),
  ('01200', 'Pan handle cover', 2.10);

-- Chapter 11: marketing opt-outs. customer_id is NULL when the
-- opt-out came from a guest checkout that has no customer account.
CREATE TABLE email_optouts (
    optout_id    integer  PRIMARY KEY,
    customer_id  integer  NULL
);

INSERT INTO email_optouts (optout_id, customer_id) VALUES
  (1, 2),
  (2, NULL),
  (3, 7);
