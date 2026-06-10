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

-- No 8

-- No 9

-- No 10

-- No 12

-- No 14

-- No 16

-- No 18

-- No 29

-- No 20

-- No 22

-- No 24

-- No 28

----- DP 12-3 -----
-- No 8

-- No 9

-- No 10

-- No 13

-- No 21

----- DP 13-1 -----
-- No 13

-- No 19

-- No 30

-- No 31

----- DP 13-2 -----
-- No 11

-- No 14

-- No 15

-- No 16

-- No 19

-- No 21

----- DP 13-3 -----
-- No 9

-- No 12

-- No 13

-- No 14

-- No 16

-- No 17

-- No 18

-- No 21

-- No 23

-- No 24

-- No 25

-- No 26

-- No 29

-- No 30