-- Bridgepoint CRM v1.0.0 — schema
-- SQL by Practice, Book 02. Tested on PostgreSQL 19.0 (PGlite 0.6.1)
-- and checked on PostgreSQL 16. Synthetic data only.
-- Timestamps are UTC (timestamptz). Money is USD.

DROP TABLE IF EXISTS owner_quotas, import_leads, newsletter_subscribers,
                     webinar_attendees, deals, activities,
                     lead_stage_history, leads, accounts, owners CASCADE;

-- One row = one sales rep or sales manager.
-- manager_id points to another owner; the sales director has none.
CREATE TABLE owners (
    owner_id    integer  PRIMARY KEY,
    name        text     NOT NULL,
    team        text     NOT NULL CHECK (team IN ('East', 'West', 'Partners')),
    manager_id  integer  NULL
                REFERENCES owners (owner_id) ON DELETE NO ACTION,
    hired_on    date     NOT NULL
);

-- One row = one company that leads can belong to.
CREATE TABLE accounts (
    account_id  integer  PRIMARY KEY,
    name        text     NOT NULL,
    industry    text     NOT NULL,
    country     char(2)  NOT NULL,
    employees   integer  NULL CHECK (employees > 0),
    created_on  date     NOT NULL
);

-- One row = one lead: a person who might buy.
-- owner_id NULL means nobody has picked the lead up yet.
-- account_id NULL means the lead is an individual, not tied to a company.
-- score NULL means the lead has not been scored.
CREATE TABLE leads (
    lead_id     integer        PRIMARY KEY,
    account_id  integer        NULL
                REFERENCES accounts (account_id) ON DELETE NO ACTION,
    owner_id    integer        NULL
                REFERENCES owners (owner_id) ON DELETE NO ACTION,
    full_name   text           NOT NULL,
    email       text           NOT NULL UNIQUE,
    source      text           NOT NULL
                CHECK (source IN ('web', 'referral', 'event', 'outbound', 'partner')),
    status      text           NOT NULL
                CHECK (status IN ('new', 'working', 'qualified', 'won', 'lost')),
    score       integer        NULL CHECK (score BETWEEN 0 AND 100),
    est_value   numeric(12,2)  NULL CHECK (est_value >= 0),
    created_at  timestamptz    NOT NULL
);

-- One row = one time a lead entered a stage. A lead can enter the
-- same stage twice (it was reopened). The latest row is its current stage.
CREATE TABLE lead_stage_history (
    lead_id     integer      NOT NULL
                REFERENCES leads (lead_id) ON DELETE NO ACTION,
    stage       text         NOT NULL
                CHECK (stage IN ('new', 'working', 'qualified', 'won', 'lost')),
    entered_at  timestamptz  NOT NULL,
    PRIMARY KEY (lead_id, entered_at)
);

-- One row = one call, email or meeting with a lead.
-- duration_min is NULL for emails.
CREATE TABLE activities (
    activity_id   integer      PRIMARY KEY,
    lead_id       integer      NOT NULL
                  REFERENCES leads (lead_id) ON DELETE NO ACTION,
    owner_id      integer      NOT NULL
                  REFERENCES owners (owner_id) ON DELETE NO ACTION,
    kind          text         NOT NULL CHECK (kind IN ('call', 'email', 'meeting')),
    happened_at   timestamptz  NOT NULL,
    duration_min  integer      NULL CHECK (duration_min > 0),
    CHECK ((kind = 'email') = (duration_min IS NULL))
);

-- One row = one signed contract. Only won leads have a deal.
-- amount is the total contract value; contract_months is its length.
CREATE TABLE deals (
    deal_id          integer        PRIMARY KEY,
    lead_id          integer        NOT NULL UNIQUE
                     REFERENCES leads (lead_id) ON DELETE NO ACTION,
    plan             text           NOT NULL
                     CHECK (plan IN ('starter', 'growth', 'enterprise')),
    amount           numeric(12,2)  NOT NULL CHECK (amount > 0),
    contract_months  integer        NOT NULL CHECK (contract_months IN (12, 24, 36)),
    closed_on        date           NOT NULL
);

-- One row = one sales target for one owner for one quarter.
CREATE TABLE owner_quotas (
    owner_id       integer        NOT NULL
                   REFERENCES owners (owner_id) ON DELETE NO ACTION,
    quarter_start  date           NOT NULL
                   CHECK (EXTRACT(DAY FROM quarter_start) = 1
                          AND EXTRACT(MONTH FROM quarter_start) IN (1, 4, 7, 10)),
    quota          numeric(12,2)  NOT NULL CHECK (quota > 0),
    PRIMARY KEY (owner_id, quarter_start)
);

-- Marketing lists. They are kept apart from leads on purpose: the same
-- person may appear with different capitalization, more than once, or not
-- be a lead at all.
-- One row = one person attending one webinar session.
CREATE TABLE webinar_attendees (
    attendance_id  integer  PRIMARY KEY,
    email          text     NOT NULL,
    webinar        text     NOT NULL,
    attended_on    date     NOT NULL
);

-- One row = one newsletter sign-up. unsubscribed_on NULL means still subscribed.
CREATE TABLE newsletter_subscribers (
    email            text  PRIMARY KEY,
    subscribed_on    date  NOT NULL,
    unsubscribed_on  date  NULL CHECK (unsubscribed_on >= subscribed_on)
);

-- Raw rows from a spreadsheet import, before cleaning. No constraints
-- beyond the key: duplicates, blanks and odd spacing are expected here.
CREATE TABLE import_leads (
    import_id    integer      PRIMARY KEY,
    full_name    text         NULL,
    email        text         NULL,
    company      text         NULL,
    source       text         NULL,
    imported_at  timestamptz  NOT NULL
);
