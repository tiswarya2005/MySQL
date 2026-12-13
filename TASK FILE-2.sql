-- 01  Salary shortlist EASY
/* List employee ID, full name and salary for employees in department 60 earning more than 5,000. Sort by
salary descending.
*/

USE HR;
SELECT EMPLOYEE_ID, CONCAT(FIRST_NAME, ' ',LAST_NAME) AS FULL_NAME, SALARY, DEPARTMENT_ID
FROM EMPLOYEES
WHERE DEPARTMENT_ID=60 AND SALARY> 5000
ORDER BY SALARY DESC;

--  02 Recruitment records EASY
/* Find employees hired during 1997 who do not receive a recorded commission. Display employee ID,
name and hire date.
*/

SELECT EMPLOYEE_ID, FIRST_NAME, HIRE_DATE
FROM EMPLOYEES
WHERE COMMISSION_PCT IS NULL AND HIRE_DATE BETWEEN '1997-01-01'AND'1997-12-31'
ORDER BY HIRE_DATE ASC;

-- 03 / Department payroll MODERATE
/* For each assigned department, display employee count, total salary and average salary. Include only
departments with at least five employees.
*/

SELECT DEPARTMENT_ID, COUNT(EMPLOYEE_ID) AS TOTAL_COUNT, SUM(SALARY) AS TOTAL_SALARY, AVG(SALARY) AS AVG_SALARY
FROM EMPLOYEES
WHERE DEPARTMENT_ID IS NOT NULL
GROUP BY DEPARTMENT_ID
HAVING COUNT(EMPLOYEE_ID)>=5;

-- 04 / Hiring trend MODERATE
/* Show the number of employees hired in each calendar year from 1995 to 2000, including only years with
recorded hires. Sort chronologically.
*/

SELECT YEAR(HIRE_DATE) AS HIRE_YEAR, COUNT(EMPLOYEE_ID) AS EMP_COUNT
FROM EMPLOYEES
WHERE HIRE_DATE>='1995-01-01' AND HIRE_DATE<'2000-12-31'
GROUP BY YEAR(HIRE_DATE)
ORDER BY HIRE_YEAR;

-- 05 / Salary band distribution HARD
/* For each assigned department, count employees in three salary bands: below 5,000; 5,000 to below
10,000; and 10,000 or above. Also display the percentage in the highest band, rounded to two decimals.
*/

SELECT DEPARTMENT_ID, 
COUNT(CASE WHEN SALARY<5000 THEN 1 END) AS BELOW_5000,
COUNT(CASE WHEN SALARY>=5000 AND SALARY<10000 THEN 1 END) AS BELOW_5000_TO_10000,
COUNT(CASE WHEN SALARY>=10000 THEN 1 END) AS ABOVE_10000,
ROUND(COUNT(CASE WHEN SALARY>=10000 THEN 1 END)*100/COUNT(*),2) AS HIGHEST_BAND
FROM EMPLOYEES
WHERE DEPARTMENT_ID IS NOT NULL
GROUP BY DEPARTMENT_ID
ORDER BY DEPARTMENT_ID;

-- 06 / Employee directory EASY
/* Display employee ID, full name and department name for every employee with an assigned department.
*/

SELECT E.EMPLOYEE_ID, CONCAT(E.FIRST_NAME,' ',E.LAST_NAME)AS FULL_NAME,D.DEPARTMENT_NAME AS DEPT_NAME,D.DEPARTMENT_ID
FROM EMPLOYEES AS E
JOIN DEPARTMENTS AS D
ON E.DEPARTMENT_ID=D.DEPARTMENT_ID;

-- 07 / Job profile EASY
/* Display each employee’s name, job title, salary and the minimum and maximum salary defined for that
job.
*/

SELECT* FROM JOBS;
SELECT * FROM EMPLOYEES;
SELECT CONCAT(E.FIRST_NAME,' ',E.LAST_NAME) AS EMP_NAME, E.SALARY,J.JOB_TITLE,J.MIN_SALARY,J.MAX_SALARY
FROM EMPLOYEES AS E
LEFT JOIN JOBS AS J
ON E.JOB_ID=J.JOB_ID;

-- 08 / Department staffing MODERATE
-- Display every department name and its employee count, including departments with no employees.

SELECT COUNT(E.EMPLOYEE_ID) AS EMP_COUNT,D.DEPARTMENT_NAME
FROM EMPLOYEES AS E
RIGHT JOIN DEPARTMENTS AS D
ON E.DEPARTMENT_ID=D.DEPARTMENT_ID
GROUP BY D.DEPARTMENT_ID,D.DEPARTMENT_NAME
ORDER BY EMP_COUNT DESC,D.DEPARTMENT_NAME ASC;

-- 09 / Manager directory MODERATE
/* Display every employee’s name and immediate manager’s name, including employees without a
manager.
*/

SELECT E.EMPLOYEE_ID, CONCAT(E.FIRST_NAME,' ',E.LAST_NAME) AS EMPLOYEE_NAME, M.MANAGER_ID,
COALESCE(CONCAT(M.FIRST_NAME,' ',M.LAST_NAME),'NO MANAGER') AS MANAGER_NAME
FROM EMPLOYEES AS E
LEFT JOIN EMPLOYEES AS M
ON E.MANAGER_ID=M.EMPLOYEE_ID
ORDER BY EMPLOYEE_NAME ASC;

-- 10 / Geographical workforce report HARD
/*
For each region with at least one assigned employee, report region name, number of distinct staffed
departments, employee count and average employee salary. Sort by employee count descending.
*/

SELECT * FROM REGIONS;
SELECT * FROM LOCATIONS;

SELECT R.REGION_NAME, 
COUNT(DISTINCT E.DEPARTMENT_ID) AS STAFFED_DEPT,
COUNT(E.EMPLOYEE_ID) AS EMP_COUNT,
ROUND(AVG(E.SALARY),2)AS AVG_SALARY
FROM EMPLOYEES AS E
JOIN DEPARTMENTS AS D
ON D.DEPARTMENT_ID=E.DEPARTMENT_ID
JOIN LOCATIONS AS L
ON D.LOCATION_ID=L.LOCATION_ID
JOIN COUNTRIES AS C
ON L.COUNTRY_ID=C.COUNTRY_ID
JOIN REGIONS AS R
ON C.REGION_ID=R.REGION_ID
GROUP BY R.REGION_ID,R.REGION_NAME
ORDER BY EMP_COUNT DESC;

-- 11 / Above-average earners EASY
-- Find employees earning more than the overall company average salary. Display name and salary.

SELECT FIRST_NAME AS NAME, SALARY
FROM EMPLOYEES
WHERE SALARY>(SELECT AVG(SALARY)FROM EMPLOYEES);

-- 12 / IT employee list EASY
-- Retrieve employee ID, name and salary for employees in the department named IT, without using a join.

SELECT EMPLOYEE_ID, CONCAT(FIRST_NAME,' ',LAST_NAME) AS NAME, SALARY
FROM EMPLOYEES
WHERE DEPARTMENT_ID IN
(SELECT DEPARTMENT_ID
FROM DEPARTMENTS
WHERE DEPARTMENT_NAME = 'IT');

-- 13 / Department salary benchmark MODERATE
/* Find employees earning more than the average salary of their own department. Exclude employees
without a department.
*/

SELECT E.EMPLOYEE_ID, E.FIRST_NAME, E.LAST_NAME, E.DEPARTMENT_ID, E.SALARY
FROM EMPLOYEES AS E
WHERE E.DEPARTMENT_ID IS NOT NULL AND E.SALARY >
(SELECT AVG(E1.SALARY)AS AVG_SALARY
FROM EMPLOYEES AS E1
WHERE E1.DEPARTMENT_ID=E.DEPARTMENT_ID);

-- 14 / No recorded job history MODERATE
 -- Identify employees who have no records in job_history. Display employee ID and full name
 
 SELECT E.EMPLOYEE_ID, CONCAT(E.FIRST_NAME,' ',E.LAST_NAME) AS FULL_NAME
 FROM EMPLOYEES AS E
 WHERE NOT EXISTS(SELECT 1 FROM JOB_HISTORY AS J
 WHERE J.EMPLOYEE_ID=E.EMPLOYEE_ID);
 
 -- 15 Second-highest departmental salary HARD
/* Find employees receiving the second-highest distinct salary in their assigned department. Include ties
and omit departments with fewer than two distinct salaries.
*/

SELECT E.EMPLOYEE_ID, E.FIRST_NAME AS NAME,E.DEPARTMENT_ID, E.SALARY
FROM EMPLOYEES AS E
WHERE E.DEPARTMENT_ID IS NOT NULL AND 1 =
(SELECT COUNT(DISTINCT E1.SALARY) 
FROM EMPLOYEES AS E1
WHERE E1.DEPARTMENT_ID=E.DEPARTMENT_ID AND E1.SALARY>E.SALARY);

/* 16 / Company salary ranking EASY
Rank all employees by salary from highest to lowest. Equal salaries must share a rank, with no gaps in
ranking.
*/

SELECT EMPLOYEE_ID, FIRST_NAME, LAST_NAME, SALARY, DENSE_RANK()
OVER(ORDER BY SALARY DESC) AS RANKING
FROM EMPLOYEES
ORDER BY RANKING;

/* 17 / Department average per employee EASY
Display employee name, department ID, salary and department average salary for each assigned
employee without collapsing individual rows.
*/

SELECT CONCAT(FIRST_NAME,' ',LAST_NAME)AS EMPLOYEE_NAME, DEPARTMENT_ID, SALARY,
ROUND(AVG(SALARY) OVER(PARTITION BY DEPARTMENT_ID),2) AS DEPT_AVG_SAL
FROM EMPLOYEES
WHERE DEPARTMENT_ID IS NOT NULL
ORDER BY DEPT_AVG_SAL;

/* 18 / Top three employees MODERATE
Return up to three highest-paid employees from each assigned department. Break salary ties using the
lower employee ID first.
*/

WITH RANK_EMPLOYEES AS
( SELECT EMPLOYEE_ID, CONCAT(FIRST_NAME,' ',LAST_NAME) AS EMP_NAME, DEPARTMENT_ID, SALARY,
ROW_NUMBER() OVER(PARTITION BY DEPARTMENT_ID ORDER BY SALARY DESC) AS RANK_NUM
FROM EMPLOYEES
WHERE DEPARTMENT_ID IS NOT NULL )
SELECT EMPLOYEE_ID,EMP_NAME, DEPARTMENT_ID,SALARY
FROM RANK_EMPLOYEES
WHERE RANK_NUM <=3
ORDER BY DEPARTMENT_ID DESC;

/* 19 / Hiring interval MODERATE
For each assigned department, display employees in hiring order, the previous employee’s hire date and
the number of days between the two hires. Break date ties by employee ID.
*/

SELECT DEPARTMENT_ID, EMPLOYEE_ID,CONCAT(FIRST_NAME,' ',LAST_NAME) AS EMP_NAME,
HIRE_DATE,LAG(HIRE_DATE) OVER(PARTITION BY DEPARTMENT_ID ORDER BY HIRE_DATE)AS OLD_HIRE_DATE,
DATEDIFF(HIRE_DATE, LAG(HIRE_DATE) OVER(PARTITION BY DEPARTMENT_ID ORDER BY HIRE_DATE))AS DAYS_BETWEEN_HIRES
FROM EMPLOYEES
WHERE DEPARTMENT_ID IS NOT NULL
ORDER BY DEPARTMENT_ID ASC,HIRE_DATE ASC;

/* 20 / Payroll concentration HARD
Within each assigned department, order employees by salary descending and employee ID ascending.
Display each employee’s cumulative salary and cumulative percentage of department payroll.
*/

SELECT EMPLOYEE_ID, DEPARTMENT_ID, CONCAT(FIRST_NAME,' ',LAST_NAME) AS EMP_NAME, SALARY,
SUM(SALARY) OVER(PARTITION BY DEPARTMENT_ID ORDER BY SALARY DESC, 
EMPLOYEE_ID ASC ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS CUMULATIVE_SALARY,
ROUND(100*SUM(SALARY) OVER(PARTITION BY DEPARTMENT_ID ORDER BY SALARY DESC, 
EMPLOYEE_ID ASC ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
/SUM(SALARY) OVER(PARTITION BY DEPARTMENT_ID),2) AS CUMULATIVE_PAYROLL
FROM EMPLOYEES
WHERE DEPARTMENT_ID IS NOT NULL
ORDER BY SALARY ASC;

/* 21 / High-value salary group EASY
Create a CTE containing employees earning at least 10,000. Use it to display the number of qualifying
employees in each assigned department.
*/

WITH HIGH_EARNERS AS
(
SELECT EMPLOYEE_ID, DEPARTMENT_ID, SALARY
FROM EMPLOYEES 
WHERE SALARY >=10000 AND DEPARTMENT_ID IS NOT NULL
)
SELECT DEPARTMENT_ID, COUNT(EMPLOYEE_ID) AS HIGH_EARNER_COUNT
FROM HIGH_EARNERS
GROUP BY DEPARTMENT_ID
ORDER BY DEPARTMENT_ID ASC;

/* 22 / Job history frequency EASY
Create a CTE summarizing job_history records per employee. Retrieve employee names and history
counts for employees with at least two recorded entries.
*/

WITH HISTORY_SUMMARY AS
(
SELECT EMPLOYEE_ID, COUNT(*) AS HISTORY_COUNT
FROM JOB_HISTORY
GROUP BY EMPLOYEE_ID
HAVING COUNT(*)>=2
)
SELECT CONCAT(E.FIRST_NAME,' ',E.LAST_NAME)AS EMP_NAME, H.HISTORY_COUNT
FROM EMPLOYEES AS E
JOIN HISTORY_SUMMARY AS H
ON E.EMPLOYEE_ID=H.EMPLOYEE_ID
ORDER BY EMP_NAME;

/* 23 / Payroll contribution MODERATE
Using CTEs, display each staffed department’s name, total salary and percentage contribution to the
overall company payroll, including unassigned employees in the company total.
*/

WITH DEPT_TOTALS AS 
(
SELECT DEPARTMENT_ID, SUM(SALARY) AS DEPT_SALARY
FROM EMPLOYEES
WHERE DEPARTMENT_ID IS NOT NULL
GROUP BY DEPARTMENT_ID
),
COMPANY_TOTAL AS
(
SELECT SUM(SALARY) AS TOTAL_COMPANY_SALARY
FROM EMPLOYEES
)
SELECT D.DEPARTMENT_NAME, D1.DEPT_SALARY AS TOTAL_SALARY,
ROUND(100*D1.DEPT_SALARY/C.TOTAL_COMPANY_SALARY,2) AS PAYROLL
FROM DEPT_TOTALS AS D1
JOIN DEPARTMENTS AS D
ON D1.DEPARTMENT_ID=D.DEPARTMENT_ID
CROSS JOIN COMPANY_TOTAL AS C
ORDER BY PAYROLL DESC;

/* 24 / Manager workload analysis MODERATE
Using multiple CTEs, identify managers with more direct reports than the average number of direct
reports among managers who have at least one report. Display manager name, report count and
benchmark.
*/

WITH MANAGER_COUNTS AS
(
SELECT MANAGER_ID, COUNT(*) AS REPORT_COUNT
FROM EMPLOYEES
WHERE MANAGER_ID IS NOT NULL
GROUP BY MANAGER_ID
),
BENCHMARK AS
(
SELECT AVG(REPORT_COUNT) AS AVG_REPORTS
FROM MANAGER_COUNTS
)
SELECT CONCAT(E.FIRST_NAME,' ',E.LAST_NAME) AS MANAGER_NAME,
M.REPORT_COUNT,ROUND(B.AVG_REPORTS,2) AS BENCHMARK
FROM MANAGER_COUNTS AS M
JOIN EMPLOYEES AS E
ON M.MANAGER_ID=E.EMPLOYEE_ID
CROSS JOIN BENCHMARK AS B
WHERE M.REPORT_COUNT>B.AVG_REPORTS
ORDER BY MANAGER_NAME;

/* 25 / Reporting hierarchy HARD
Using a recursive CTE, retrieve all employees reporting directly or indirectly to Alexander Hunold
(employee_id 103). Display employee ID, name, manager ID and reporting depth, with direct reports at
depth 1. Exclude Alexander from the final output.
*/
use hr;
WITH RECURSIVE ORG_HIRE AS
(
SELECT EMPLOYEE_ID, CONCAT(FIRST_NAME,' ',LAST_NAME)AS EMP_NAME, MANAGER_ID,
0 AS REPORTING_DEPTH
FROM EMPLOYEES 
WHERE EMPLOYEE_ID=103
UNION ALL
SELECT E.EMPLOYEE_ID, CONCAT(E.FIRST_NAME,' ',E.LAST_NAME) AS EMP_NAME,
E.MANAGER_ID, O.REPORTING_DEPTH + 1 AS REPORTING_DEPTH
FROM EMPLOYEES AS E
JOIN ORG_HIRE AS O
ON E.MANAGER_ID=O.EMPLOYEE_ID
)
SELECT EMPLOYEE_ID, EMP_NAME, MANAGER_ID, REPORTING_DEPTH
FROM ORG_HIRE
WHERE REPORTING_DEPTH>0
ORDER BY REPORTING_DEPTH;