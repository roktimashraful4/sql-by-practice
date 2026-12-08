-- PeopleWorks HR v1.0.0 — schema
-- SQL by Practice, Book 02. Tested on PostgreSQL 19.0 (PGlite 0.6.1)
-- and checked on PostgreSQL 16. Synthetic data only.
-- Dates are calendar dates; attendance times are UTC (timestamptz).
-- Date ranges are half-open: valid_from is included, valid_to is not.

DROP TABLE IF EXISTS employee_skills, skills, leave_requests, attendance,
                     department_history, salary_history, employees,
                     departments CASCADE;

-- One row = one department. Departments form a tree through
-- parent_department_id; the company itself is the root.
CREATE TABLE departments (
    department_id         integer  PRIMARY KEY,
    name                  text     NOT NULL UNIQUE,
    parent_department_id  integer  NULL
                          REFERENCES departments (department_id) ON DELETE NO ACTION
);

-- One row = one person who works or worked here.
-- salary is the CURRENT annual salary in USD.
-- terminated_on is the last day worked; NULL means still employed.
CREATE TABLE employees (
    employee_id      integer        PRIMARY KEY,
    full_name        text           NOT NULL,
    email            text           NOT NULL UNIQUE,
    department_id    integer        NOT NULL
                     REFERENCES departments (department_id) ON DELETE NO ACTION,
    manager_id       integer        NULL
                     REFERENCES employees (employee_id) ON DELETE NO ACTION,
    title            text           NOT NULL,
    employment_type  text           NOT NULL
                     CHECK (employment_type IN ('full_time', 'part_time', 'contractor')),
    salary           numeric(10,2)  NOT NULL CHECK (salary > 0),
    hired_on         date           NOT NULL,
    terminated_on    date           NULL CHECK (terminated_on >= hired_on)
);

-- One row = one salary that took effect on effective_from and lasted
-- until the next row for the same employee.
CREATE TABLE salary_history (
    employee_id     integer        NOT NULL
                    REFERENCES employees (employee_id) ON DELETE NO ACTION,
    effective_from  date           NOT NULL,
    salary          numeric(10,2)  NOT NULL CHECK (salary > 0),
    PRIMARY KEY (employee_id, effective_from)
);

-- One row = one period an employee belonged to a department.
-- valid_to is exclusive; NULL means the period is still open.
CREATE TABLE department_history (
    employee_id    integer  NOT NULL
                   REFERENCES employees (employee_id) ON DELETE NO ACTION,
    department_id  integer  NOT NULL
                   REFERENCES departments (department_id) ON DELETE NO ACTION,
    valid_from     date     NOT NULL,
    valid_to       date     NULL CHECK (valid_to > valid_from),
    PRIMARY KEY (employee_id, valid_from)
);

-- One row = one employee present on one work day.
-- check_out NULL means the person forgot to check out.
CREATE TABLE attendance (
    employee_id  integer      NOT NULL
                 REFERENCES employees (employee_id) ON DELETE NO ACTION,
    work_date    date         NOT NULL,
    check_in     timestamptz  NOT NULL,
    check_out    timestamptz  NULL CHECK (check_out > check_in),
    PRIMARY KEY (employee_id, work_date)
);

-- One row = one request for time off. end_date is the last day off
-- (inclusive), as people write it on a request form.
CREATE TABLE leave_requests (
    request_id   integer  PRIMARY KEY,
    employee_id  integer  NOT NULL
                 REFERENCES employees (employee_id) ON DELETE NO ACTION,
    kind         text     NOT NULL CHECK (kind IN ('vacation', 'sick', 'unpaid')),
    start_date   date     NOT NULL,
    end_date     date     NOT NULL CHECK (end_date >= start_date),
    status       text     NOT NULL CHECK (status IN ('approved', 'pending', 'rejected'))
);

-- One row = one skill.
CREATE TABLE skills (
    skill_id  integer  PRIMARY KEY,
    name      text     NOT NULL UNIQUE
);

-- One row = one employee having one skill at a level from 1 to 5.
CREATE TABLE employee_skills (
    employee_id  integer   NOT NULL
                 REFERENCES employees (employee_id) ON DELETE NO ACTION,
    skill_id     integer   NOT NULL
                 REFERENCES skills (skill_id) ON DELETE NO ACTION,
    level        smallint  NOT NULL CHECK (level BETWEEN 1 AND 5),
    PRIMARY KEY (employee_id, skill_id)
);
