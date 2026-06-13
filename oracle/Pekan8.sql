----- DP 12-1 -----
-- No 8
CREATE TABLE copy_tablename
    AS (SELECT * FROM tablename);

CREATE TABLE copy_employees
    AS (SELECT * FROM employees);

CREATE TABLE copy_departments
    AS (SELECT * FROM departments);

-- No 9
DESCRIBE copy_employees;

SELECT * FROM copy_employees;

DESCRIBE copy_departments;

SELECT * FROM copy_departments;

-- No 11
INSERT INTO copy_departments(
    department_id, 
    department_name, 
    manager_id, 
    location_id)
VALUES
    (200, 'Human Resource', 205, 1500);

-- No 13
INSERT INTO copy_departments
VALUES
    (210, 'Estate Management', 102, 700);

-- No 14 (no commands)

-- No 21 (will return error)
INSERT INTO copy_employees (
    employee_id, 
    first_name, 
    last_name, 
    phone_number, 
    hire_date,
    job_id,
    salary)
VALUES (
    302, 'Grigorz', 'Polanski', '8586667641', '15-Jun-2017', 'IT-PROG', 4200);

-- No 23 (success version from query no 21)
INSERT INTO copy_employees (
    employee_id, 
    first_name, 
    last_name, 
    email,
    phone_number, 
    hire_date,
    job_id,
    salary)
VALUES (
    302, 'Grigorz', 'Polanski', 'gpolanski', '', '15-Jun-2017', 'IT-PROG', 4200);

-- No 25
INSERT INTO copy_employees (
    employee_id, 
    first_name, 
    last_name, 
    email,
    phone_number, 
    hire_date,
    job_id,
    salary)
VALUES (
    304, 'Test', 'USER', 't_user', 4159982019, SYSDATE, 'ST_CLERK', 2500);

-- No 26
SELECT first_name, TO_CHAR(hire_date, 'Month, fmdd, yyyy')
FROM employees
WHERE employee_id = 101;

-- No 27
INSERT INTO copy_employees (
    employee_id,
    first_name,
    last_name,
    email,
    phone_number,
    hire_date,
    job_id,
    salary)
VALUES (
    301, 
    'Katie', 
    'Hernandez', 
    'kherandez', 
    '8586667641', 
    TO_DATE('July 8, 2017', 'Month, fmdd, yyyy'),
    'MK_REP', 
    4200);

-- No 28
INSERT INTO copy_employees (
    employee_id,
    first_name,
    last_name,
    email, 
    phone_number,
    hire_date,
    job_id,
    salary)
VALUES (
    303,
    'Angelina',
    'Wright',
    'awright',
    '4159982010',
    TO_DATE('July 10, 2017 17:20', 'Month fmdd, yyyy HH24:MI'),
    'MK_REP',
    3600);

SELECT first_name, last_name
    TO_CHAR(hire_date, 'dd-Mon-YYYY HH24:MI') As "Date and Time"
FROM copy_employees
WHERE employee_id = 303;

-- No 31
INSERT INTO sales_reps(id, name, salary, commission_pct)
    SELECT employee_id, last_name, salary, commission_pct
    FROM employees
    WHERE job_id LIKE '%REP%';

-- No 33
INSERT INTO sales_reps
    SELECT * FROM employees;

----- DP 12-2 -----
-- No 7
UPDATE copy_employees
SET phone_number = '123456'
WHERE employee_id

-- No 8
UPDATE copy_employees
SET phone_number = '654321', last_name = 'Jones'
WHERE employee_id >= 303;

-- No 9
UPDATE copy_employees
SET phone_number = '654321', last_name = 'Jones'

-- No 10
UPDATE copy_employees
SET salary = (
    SELECT salary
    FROM copy_employees
    WHERE employee_id = 100)
WHERE employee_id = 101;

-- No 12
UPDATE copy_employees
SET salary = (
    SELECT salary
    FROM copy_employees
    WHERE employee_id = 100)
WHERE employee_id = 101;

-- No 14
UPDATE copy_employees
SET salary = (
    SELECT salary
    FROM employees
    WHERE employee_id = 205)
WHERE employee_id = 202;

-- No 16
ALTER TABLE copy_employees
ADD (department_name varchar2(30) NOT NULL);

UPDATE copy_employees e
SET e.department_name = (
    SELECT d.department_name
    FROM departments d
    WHERE e.department_id = d.department_id);

-- No 18
DELETE FROM copy_employees
WHERE employee_id = 303;

-- No 29
DELETE FROM copy_employees
WHERE department_id = (
    SELECT department_id
    FROM departments
    WHERE department_name = 'Shipping');

-- No 20
DELETE FROM copy_employees e
WHERE e.manager_id IN (
    SELECT d.manager_id
    FROM employees d
    HAVING COUNT (d.department_id) < 2
    GROUP BY d.manager_id);

-- No 22
UPDATE copy_employees
SET last_name = (
    SELECT last_name
    FROM copy_employees
    WHERE employee_id = 999)
WHERE employee_id = 101;

-- No 24
UPDATE employees SET department_id = 15
WHERE employee_id = 100;

DELETE FROM departments WHERE department_id = 10;

UPDATE employees SET department_id = 10
WHERE department_id = 20;

-- No 28
SELECT 
    e.employee_id,
    e.salary,
    d.department_name
FROM employees e
    JOIN departments d
    USING (department_id)
WHERE job_id = 'ST_CLERK'
AND location_id = 1500
    FOR UPDATE
ORDER BY e.employee_id;

----- DP 12-3 -----
-- No 8
CREATE TABLE my_employees (
    hire_date   DATE DEFAULT SYSDATE,
    first_name  VARCHAR2(15)
    last_name   VARCHAR2(15));

-- No 9
INSERT INTO my_employees (
    hire_date, 
    first_name,
    last_name)
VALUES (
    DEFAULT,
    'Angelina',
    'Wright');

INSERT INTO my_employees (
    first_name,
    last_name)
VALUES (
    'Angelina',
    'Wright');

-- No 10
UPDATE my_employees
SET hire_date = DEFAULT
WHERE last_name = 'Wright';

-- No 13
MERGE INTO copy_emp c USING employees e
    ON (c.employee_id = e.employee_id)
WHEN MATCHED THEN UPDATE
    SET
        c.last_name = e.last_name,
        c.department_id = e.department_id
WHEN NOT MATCHED THEN INSERT
    VALUES (e/employee_id, e.last_name, e.department_id);

-- No 21
INSERT ALL INTO clause VALUES clause SUBQUERY;

INSERT ALL
    INTO my_employees
        VALUES (
            hire_date,
            first_name,
            last_name)
    INTO copy_my_employees
        VALUES (
            hire_date,
            first_name,
            last_name)
SELECT 
    hire_date, 
    first_name, 
    last_name
FROM employees;

----- DP 13-1 -----
-- No 13
DESCRIBE jobs;

-- No 19
CREATE TABLE my_cd_collection (
    cd_number       NUMBER(3),
    title           VARCHAR2(20),
    artist          VARCHAR2(20),
    purchase_date   DATE DEFAULT SYSDATE);

CREATE TABLE my_friends (
    first_name  VARCHAR2(20),
    last_name   VARCHAR2(30),
    email       VARCHAR2(30),
    phone_num   VARCHAR2(12),
    birth_date  DATE);

-- No 30
SELECT table_name, status
FROM USER_TABLE;

SELECT table_name, status
FROM ALL_TABLES;

-- No 31
SELECT * 
FROM user_indexes;

SELECT * 
FROM user_objects
WHERE object_type = 'SEQUENCE';

----- DP 13-2 -----
-- No 11
CREATE TABLE time_ex1
(exact_time TIMESTAMP);

INSERT INTO time_ex1
VALUES ('10-Jun-2017 10:52;29.123456');

INSERT INTO time_ex1
VALUES (SYSDATE);

INSERT INTO time_ex1
VALUES (SYSTIMESTAMP);

SELECT *
FROM time_ex1;

-- No 14
CREATE TABLE time_ex2 (time_with_offset TIMESTAMP WITH TIME ZONE);

INSERT INTO time_ex2
VALUES (SYSTIMESTAMP);

INSERT INTO time_ex2
VALUES ('10-Jun-2017 10:52:29.123456 AM +2:00');

SELECT *
FROM time_ex2;

-- No 15
CREATE TABLE time_ex3 (
    first_column    TIMESTAMP WITH TIME ZONE,
    second_column   TIMESTAMP WITH LOCAL TIME ZONE);

INSERT INTO time_ex3 (
    first_column,
    second_column)
VALUES (
    '15-Jul-2017 08:00:00 AM -07:00',
    '15-Nov-2017 08:00:00');

-- No 16
SELECT *
FROM time_ex3;

-- No 19
CREATE TABLE time_ex4 (
    loan_duration1      INTERVAL YEAR(3) TO MONTH,
    loan_duration2      INTERVAL YEAR(2) TO MONTH);

INSERT INTO time_ex4 (
    loan_duration1
    loan_duration2)
VALUES INTO time_ex4 (
    INTERVAL '120' MONTH(3),
    INTERVAL '3-6' YEAR TO MONTH);

SELECT SYSDATE + loan_duration1 AS "120 months from now",
       SYSDATE + loan_duration2 AS "3 years 6 months from now"
FROM time_ex4;

-- No 21
CREATE TABLE time_ex5 (
    day_duration1 INTERVAL DAY(3) TO SECOND,
    day_duration2 INTERVAL DAY(3) TO SECOND);

INSERT INTO time_ex5 (
    day_duration1,
    day_duration2)
VALUES (
    INTERVAL '25' DAY(2),
    INTERVAL '4 10:30;10' DAY TO SECOND);

SELECT SYSTDATE + day_duration1 AS "25 Days from now",
    TO_CHAR(SYSDATE + day_duration2, 'dd-Mon-yyyy hh:mi:ss')
    AS "precise days and time from now"
FROM time_ex5;

----- DP 13-3 -----
-- No 9
ALTER TABLE tablename
ADD (column name data type [DEFAULT expression]),
column name data type [DEFAULT expression], ...

ALTER TABLE my_cd_collection
ADD (release_date DATE DEFAULT SYSDATE);

ALTER TABLE my_friends
ADD (favorite_game VARCHAR2(30));

-- No 12
CREATE TABLE mod_emp (
    last_name VARCHAR2(20),
    salary NUMBER(8, 2));

ALTER TABLE mod_emp
    MODIFY (last_name VARCHAR2(30));

ALTER TABLE mod_emp
    MODIFY (last_name VARCHAR2(10));

ALTER TABLE mod_emp
    MODIFY (salary NUMBER(10, 2));

ALTER TABLE mod_emp
    MODIFY (salary NUMBER(8, 2) DEFAULT 50);

-- No 13
ALTER TABLE mod_emp
    MODIFY (last_name VARCHAR2(10));

ALTER TABLE mod_emp
    MODIFY (last_name VARCHAR2(30));

-- No 14
ALTER TABLE mod_emp
    MODIFY (salary NUMBER(10, 2));

ALTER TABLE mod_emp
    MODIFY (salary NUMBER(8, 2) DEFAULT 50);

-- No 16
ALTER TABLE my_cd_collection
DROP COLUMN release_date;

ALTER TABLE my_friends
DROP COLUMN favorite_game;

-- No 17
ALTER TABLE tablename 
    SET UNUSED (column name);

ALTER TABLE copy_employees
    SET UNUSED (email);

-- No 18
ALTER TABLE copy_employees
    DROP UNUSED COLUMNS;

-- No 21
DROP TABLE tablename;
DROP TABLE copy_employees;

-- No 23
FLASHBACK TABLE copy_employees TO BEFORE DROP;

-- No 24
SELECT 
    original_name, 
    operation, 
    droptime
FROM user_recyclebin;

-- No 25
DROP TABLE copy_employees PURGE;

-- No 26
RENAME old_name TO new_name;

RENAME my_cd_collection TO my_music;

-- No 29
COMMENT ON TABLE employees
    IS 'Western Region Only';

-- No 30
SELECT 
    table_name,
    comments
FROM user_tab_comments;

COMMENT ON TABLE employees IS ' ';

----- DP 14-1 -----
-- No 10
CREATE TABLE clients (
    client_number   NUMBER(4),
    first_name      VARCHAR2(14),
    last_name       VARCHAR2(13));

-- No 11
CREATE TABLE clients (
    client_number   NUMBER(4) CONSTRAINT clients_client_num_pk PRIMARY KEY,
    first_name      VARCHAR2(14),
    last_name       VARCHAR2(13));

-- No 15
CREATE TABLE clients (
    client_number   NUMBER(4) CONSTRAINT clients_client_num_pk PRIMARY KEY,
    last_name       VARCHAR2(13) CONSTRAINT clients_last_name_nn NOT NULL,
    email           varchar2(80) CONSTRAINT clients_email_uk UNIQUE);

-- No 16
CREATE TABLE clients (
    client_number   NUMBER(4) CONSTRAINT clients_client_num_pk PRIMARY KEY,
    last_name       VARCHAR2(13) NOT NULL,
    email           VARCHAR2(80));

-- No 18
CREATE TABLE clients (
    client_number   NUMBER(6) NOT NULL,
    first_name      VARCHAR2(20),
    last_name       VARCHAR2(20),
    phone           VARCHAR2(20),
    email           VARCHAR2(10) NOT NULL,
    CONSTRAINT clients_phone_email_uk UNIQUE (email, phone));

-- No 20 ERROR
CREATE TABLE clients (
    client_number   NUMBER(6),
    first_name      VARCHAR2(20),
    last_name       VARCHAR2(20),
    phone           VARCHAR2(20) CONSTRAINT clients_phone_email_uk
                                 UNIQUE (email, phone),
    email           VARCHAR2(10) CONSTRAINT NOT NULL,
    CONSTRAINT emailclients_email NOT NULL,
    CONSTRAINT clients_client_num_pk PRIMARY KEY (client_number));

-- No 27 ERROR
INSERT INTO clients (
    client_number, 
    first_name, 
    last_name,
    phone,
    email)
VALUES (
    7234,
    'Lonny',
    'Vigil',
    4072220091,
    'lbv@lbv.net');

-- No 28
CONSTRAINT clients_phone_email_uk UNIQUE (email, phone);

----- DP 14-2 -----
-- No 9
CREATE TABLE copy_job_history (
    employee_id     NUMBER(6, 0),
    start_date      DATE,
    job_id          VARCHAR2(10),
    department_id   NUMBER(4, 0),
CONSTRAINT copy_jhist_id_st_date_pk PRIMARY KEY (
    employee_id,
    start_date));

-- No 18
CREATE TABLE copy_employees (
    employee_id     NUMBER(6, 0) CONSTRAINT copy_emp_pk PRIMARY KEY,
    first_name      VARCHAR2(20),
    last_name       VARCHAR2(25),
    department_id   NUMBER(4, 0) CONSTRAINT c_emps_dept_id_fk REFERENCES departments (department_id),
    email           VARCHAR2(25));

-- No 19
CREATE TABLE copy_employees (
    employee_id     NUMBER(6, 0) CONSTRAINT copy_emp_pk PRIMARY KEY,
    first_name      VARCHAR2(20),
    last_name       VARCHAR2(25),
    department_id   NUMBER(4, 0),
    email           VARCHAR2(25),
CONSTRAINT c_emps_dept_id_fk FOREIGN KEY (department_id) REFERENCES departments (department_id));

-- No 23 ERROR
CREATE TABLE copy_employees (
    employee_id     NUMBER(6, 0) CONSTRAINT copy_emp_pk PRIMARY KEY,
    first_name      VARCHAR2(20),
    last_name       VARCHAR2(25),
    department_id   NUMBER(4, 0),
    email           VARCHAR2(25),
CONSTRAINT cdept_dept_id_fk FOREIGN KEY (department_id) REFERENCES copy_departments (department_id));

-- No 24
CREATE TABLE copy_employees (
    employee_id     NUMBER(6, 0) CONSTRAINT copy_emp_pk PRIMARY KEY,
    first_name      VARCHAR2(20),
    last_name       VARCHAR2(25),
    department_id   NUMBER(4, 0),
    email           VARCHAR2(25),
CONSTRAINT cdept_dept_id_fk FOREIGN KEY (department_id) REFERENCES copy_departments (department_id) ON DELETE CASCADE);

-- No 25
CREATE TABLE copy_employees (
    employee_id     NUMBER(6, 0) CONSTRAINT copy_emp_pk PRIMARY KEY,
    first_name      VARCHAR2(20),
    last_name       VARCHAR2(25),
    department_id   NUMBER(4, 0),
    email           VARCHAR2(25),
CONSTRAINT cdept_dept_id_fk FOREIGN KEY (department_id) REFERENCES copy_departments (department_id) ON DELETE SET NULL);

-- No 28
CREATE TABLE copy_job_history (
    employee_id     NUMBER(6, 0),
    start_date      DATE,
    end_date        DATE,
    job_id          VARCHAR2(10),
    department_id   NUMBER(4, 0),
CONSTRAINT cjhist_emp_id_st_date_pk PRIMARY KEY (employee_id, start_date), 
CONSTRAINT chjhist_end_ck  CHECK (end_date > start_date));

-- No 31
salary NUMBER(8, 2) 
CONSTRAINT employees_min_sal_ck 
    CHECK (salary > 0);

CONSTRAINT employees_min_sal_ck CHECK (salary > 0);

----- DP 14-3 -----
-- No 8
ALTER TABLE employees
ADD CONSTRAINT emp_id_pk PRIMARY KEY (employee_id);

-- No 11
ALTER TABLE employees
ADD CONSTRAINT emp_dept_fk FOREIGN KEY (department_id)
    REFERENCES departments (department_id) ON DELETE CASCADE;

-- No 12
ALTER TABLE employees
    MODIFY (email CONSTRAINT emp_email_nn NOT NULL);

-- No 15
ALTER TABLE copy_departments
DROP CONSTRAINT c_dept_dept_id_pk CASCADE;

-- No 19
ALTER TABLE copy_departments
DISABLE CONSTRAINT c_dept_dept_id_pk CASCADE;

-- No 20
ALTER TABLE copy_departments
ENABLE CONSTRAINT c_dept_dept_id_pk;

-- No 26
SELECT 
    constraint_name,
    table_name,
    constraint_type,
    status
FROM USER_CONSTRAINS
WHERE table_name = 'COPY_EMPLOYEES';

----- DP 15-1 -----
-- No 9
CREATE VIEW view_employees AS 
    SELECT 
        employee_id,
        first_name, 
        last_name,
        email
    FROM employees
    WHERE employee_id BETWEEN 100 and 124;

SELECT *
FROM view_employees;

-- No 15
CREATE OR REPLACE VIEW view_euro_countries AS
    SELECT
        country_id,
        region_id,
        country_name,
        capitol
    FROM wf_countries
    WHERE location LIKE '%Europe';

SELECT *
FROM view_euro_countries
ORDER BY country_name;

-- No 18
CREATE OR REPLACE VIEW view_euro_countries AS
    SELECT 
        country_id,
        country_name,
        capitol
    FROM wf_countries
    WHERE location LIKE '%Europe';

-- No 19
CREATE OR REPLACE VIEW view_euro_countries AS 
    SELECT 
        country_id AS "ID",
        country_name AS "Country",
        capitol AS "Capitol City"
    FROM wf_countries
    WHERE location LIKE '%Europe';

CREATE OR REPLACE VIEW view_euro_countries (
    "ID",
    "Country",
    "Capitol City") AS
    SELECT
        country_id,
        country_name, 
        capitol
    FROM wf_countries
    WHERE location LIKE '%Europe';

-- No 21
CREATE OR REPLACE VIEW view_euro_countries (
    "ID",
    "Country",
    "Capitol City", 
    "Region") As
    SELECT 
        c.country_id,
        c.country_name,
        c.capitol,
        r.region_name
    FROM wf_countries c
        JOIN wf_world_regions r
    USING (region_id)
    WHERE location LIKE '%Europe';

SELECT * 
FROM view_euro_countries;

-- No 23
CREATE OR REPLACE VIEW view_high_pop (
    "Region ID",
    "Highest population") AS
    SELECT
        region_id,
        MAX(population)
    FROM wf_countries
    GROUP BY region_id;

SELECT *
FROM view_high_pop;

-- No 24
CREATE OR REPLACE VIEW view_euro_countries AS
    SELECT
        country_id,
        region_id,
        country_name, 
        capitol
    FROM wf_countries
    WHERE location LIKE '%Europe';

----- DP 15-2 -----
-- No 9
CREATE VIEW view_dept50 AS 
    SELECT 
        department_id,
        employee_id,
        first_name, 
        last_name,
        salary
    FROM copy_employees
    WHERE department_id = 50;

UPDATE view_dept50
SET department_id = 90
WHERE employee_id = 124;

-- No 10
CREATE OR REPLACE VIEW view_dept50 AS
    SELECT
        department_id,
        employee_id,
        first_name, 
        last_name, 
        salary
    FROM employees,
    WHERE department_id = 50
WITH CHECK OPTION CONSTRAINT view_dept50_check;

-- No 11
UPDATE view_dept50
SET department_id = 90
WHERE employee_id = 124;

-- No 12
CREATE OR REPLACE VIEW view_dept50 AS
    SELECT 
        department_id,
        employee_id,
        first_name,
        last_name,
        salary
    FROM employees
    WHERE department_id = 50
WITH READ ONLY;

----- DP 15-3 -----
-- No 8
SELECT 
    e.last_name.
    e.salary,
    e.department_id,
    d.maxsal
FROM employees e, (
    SELECT 
        department_id,
        max(salary) maxsal
    FROM employees
    GROUP BY department_id) d
WHERE e.department_id = d.department_id
AND e.salary = d.maxsal;

-- No 9
SELECT 
    ROWNUM AS "Longest employed", 
    last_name,
    hire_date
FROM employees
WHERE ROWNUM <= 5
ORDER BY hire_date;

-- No 10
SELECT
    ROWNUM AS "Longest employed".
    last_name,
    hire_date
FROM (
    SELECT 
        last_name,
        hire_date
    FROM employees
    ORDER BY hire_date)
WHERE ROWNUM <= 5;

----- DP 16-1 -----
-- No 13

-- No 17

-- No 20

-- No 26

-- No 28

-- No 29

-- No 30

-- No 33

-- No 34

-- No 35

-- No 37


----- DP 16-2 -----
-- No 12

-- No 16

-- No 19

-- No 21

-- No 23

-- No 24

-- No 26

-- No 27

-- No 29

-- No 32

-- No 33


----- DP 17-3 -----
-- No 13
SELECT 
    first_name,
    last_name
FROM employees
WHERE REGEXP_LIKE (first_name, '^Ste(v|ph)en$');

-- No 16
SELECT
    last_name,
    REGEXP_REPLACE (last_name, '^H(a|e|i|o|u)', '**')
    AS "Name Changed"
FROM employees;

-- No 17
SELECT 
    country_name, 
    REGEXP_COUNT (country_name, '(ab)')
    AS "Count of 'ab'"
FROM wf_countries
WHERE REGEXP_COUNT (country_name, '(ab)') > 0;

-- No 19
ALTER TABLE employees
ADD CONSTRAINT email_addr_chk
CHECK (REGEXP_LIKE(email, '@'));

-- No 20
CREATE TABLE my_contacts (
    first_name  VARCHAR2(15),
    last_name   VARCHAR2(15),
    email       VARCHAR2(30) CHECK (REGEXP_LIKE(email, '.+@.+\..+')));

----- DP 18-1 -----
-- No 12
UPDATE copy_departments
SET manager_id = 101
WHERE department_id - 60;

SAVEPOINT one;

-- No 13
INSERT INTO copy_departments (
    department_id,
    department_name,
    manager_id, location_id)
VALUES (
    130,
    'Estate Management',
    102,
    1500);

UPDATE copy_departments
SET department_id = 140;

ROLLBACK TO SAVEPOINT one;

COMMIT;