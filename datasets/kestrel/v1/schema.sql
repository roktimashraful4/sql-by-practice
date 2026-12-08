-- Kestrel v1.0.0 — schema
-- SQL by Practice, Book 03 (SQL Interview Mastery). Synthetic data only.
-- Kestrel is a fictional company that runs a fitness app.
-- Timestamps are UTC (timestamptz). Money is USD. as_of: 2026-04-01 00:00 UTC.

DROP TABLE IF EXISTS experiment_assignments, challenge_entries, challenges,
                     friend_requests, app_events, charges, subscriptions,
                     workouts, logins, members, staff, teams CASCADE;

-- One row = one team inside Kestrel. A team may have no staff yet.
CREATE TABLE teams (
    team_id    integer        PRIMARY KEY,
    team_name  text           NOT NULL UNIQUE,
    budget     numeric(12,2)  NOT NULL CHECK (budget >= 0)
);

-- One row = one person on Kestrel's staff, current or former.
-- team_id is NULL for the CEO. manager_id is NULL only for the CEO.
-- salary is NULL for contractors, who are paid by invoice.
-- left_on is the first day the person no longer worked here (NULL = still here).
CREATE TABLE staff (
    staff_id    integer        PRIMARY KEY,
    full_name   text           NOT NULL,
    team_id     integer        NULL REFERENCES teams (team_id),
    manager_id  integer        NULL REFERENCES staff (staff_id),
    title       text           NOT NULL,
    salary      numeric(10,2)  NULL CHECK (salary > 0),
    hired_on    date           NOT NULL,
    left_on     date           NULL,
    CHECK (left_on IS NULL OR left_on > hired_on)
);

-- One row = one app account. One person may own two accounts (see 317 and 318).
-- referred_by is the member who invited this one, if any.
CREATE TABLE members (
    member_id     integer      PRIMARY KEY,
    display_name  text         NOT NULL,
    email         text         NOT NULL UNIQUE,
    country       char(2)      NULL,
    signed_up_at  timestamptz  NOT NULL,
    referred_by   integer      NULL REFERENCES members (member_id)
);

-- One row = one sign-in. A member can sign in several times a day.
CREATE TABLE logins (
    login_id      integer      PRIMARY KEY,
    member_id     integer      NOT NULL REFERENCES members (member_id),
    logged_in_at  timestamptz  NOT NULL
);

-- One row = one recorded workout. calories is NULL when the device didn't record it.
CREATE TABLE workouts (
    workout_id  integer      PRIMARY KEY,
    member_id   integer      NOT NULL REFERENCES members (member_id),
    started_at  timestamptz  NOT NULL,
    activity    text         NOT NULL
                CHECK (activity IN ('run', 'ride', 'swim', 'yoga', 'strength')),
    minutes     integer      NOT NULL CHECK (minutes > 0),
    calories    integer      NULL CHECK (calories > 0)
);

-- One row = one paid plan held by one member for a stretch of time.
-- ended_on is the first day NOT covered (NULL = still active). The list price is in
-- price: per month for 'monthly', per year for 'annual'.
CREATE TABLE subscriptions (
    subscription_id  integer       PRIMARY KEY,
    member_id        integer       NOT NULL REFERENCES members (member_id),
    plan             text          NOT NULL CHECK (plan IN ('monthly', 'annual')),
    price            numeric(8,2)  NOT NULL CHECK (price > 0),
    started_on       date          NOT NULL,
    ended_on         date          NULL,
    CHECK (ended_on IS NULL OR ended_on > started_on)
);

-- One row = one attempt to move money for a subscription.
-- 'paid' collected money, 'failed' collected nothing, 'refunded' gave money back.
-- amount is always positive; the status says which way it went.
CREATE TABLE charges (
    charge_id        integer       PRIMARY KEY,
    subscription_id  integer       NOT NULL REFERENCES subscriptions (subscription_id),
    amount           numeric(8,2)  NOT NULL CHECK (amount > 0),
    status           text          NOT NULL CHECK (status IN ('paid', 'failed', 'refunded')),
    charged_at       timestamptz   NOT NULL
);

-- One row = one product event sent by the app. Events can repeat and can arrive
-- in an unexpected order.
CREATE TABLE app_events (
    event_id     integer      PRIMARY KEY,
    member_id    integer      NOT NULL REFERENCES members (member_id),
    event_name   text         NOT NULL
                 CHECK (event_name IN ('view_pricing', 'start_trial', 'subscribe', 'cancel')),
    occurred_at  timestamptz  NOT NULL
);

-- One row = one friend request. responded_at is NULL while the request is pending.
CREATE TABLE friend_requests (
    request_id    integer      PRIMARY KEY,
    sender_id     integer      NOT NULL REFERENCES members (member_id),
    receiver_id   integer      NOT NULL REFERENCES members (member_id),
    status        text         NOT NULL CHECK (status IN ('pending', 'accepted', 'declined')),
    sent_at       timestamptz  NOT NULL,
    responded_at  timestamptz  NULL,
    CHECK (sender_id <> receiver_id),
    CHECK ((status = 'pending') = (responded_at IS NULL))
);

-- One row = one community challenge. ends_on is the last day of the challenge.
CREATE TABLE challenges (
    challenge_id  integer  PRIMARY KEY,
    title         text     NOT NULL,
    starts_on     date     NOT NULL,
    ends_on       date     NOT NULL,
    CHECK (ends_on >= starts_on)
);

-- One row = one member in one challenge. finished is NULL while the result is unknown.
CREATE TABLE challenge_entries (
    challenge_id  integer      NOT NULL REFERENCES challenges (challenge_id),
    member_id     integer      NOT NULL REFERENCES members (member_id),
    joined_at     timestamptz  NOT NULL,
    finished      boolean      NULL,
    PRIMARY KEY (challenge_id, member_id)
);

-- One row = one assignment of a member to an experiment variant.
-- A logging bug assigned one member twice; nothing here prevents it.
CREATE TABLE experiment_assignments (
    assignment_id  integer      PRIMARY KEY,
    member_id      integer      NOT NULL REFERENCES members (member_id),
    experiment     text         NOT NULL,
    variant        text         NOT NULL CHECK (variant IN ('control', 'treatment')),
    assigned_at    timestamptz  NOT NULL
);
