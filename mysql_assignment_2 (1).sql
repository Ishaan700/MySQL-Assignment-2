USE employee;

-- show different salaries
SELECT DISTINCT salary FROM employees;

-- rename age and salary in the result
SELECT age AS Employee_Age, salary AS Employee_Salary FROM employees;

-- salary above 50000 and joined before 2016
SELECT * FROM employees WHERE salary > 50000 AND hire_date < '2016-01-01';

-- who has no designation?
SELECT * FROM employees WHERE designation IS NULL;

-- it was Kiara (id 5004), so fill it
UPDATE employees SET designation = 'Data Scientist' WHERE employee_id = 5004;

-- sort by department, then highest salary first
SELECT * FROM employees ORDER BY department_id, salary DESC;

-- first 5 people hired in 2018
SELECT * FROM employees WHERE YEAR(hire_date) = 2018 ORDER BY hire_date LIMIT 5;

-- total salary in Finance
SELECT SUM(salary) FROM employees
JOIN departments USING (department_id)
WHERE department_name = 'Finance';

-- youngest age
SELECT MIN(age) FROM employees;

-- highest salary in each location
SELECT location, MAX(salary) FROM employees
JOIN location USING (location_id)
GROUP BY location;

-- average salary of analysts
SELECT designation, AVG(salary) FROM employees
WHERE designation LIKE '%Analyst%'
GROUP BY designation;

-- departments with less than 3 employees
SELECT department_name, COUNT(employee_id) FROM departments
LEFT JOIN employees USING (department_id)
GROUP BY department_name
HAVING COUNT(employee_id) < 3;

-- locations where women's average age is below 30
SELECT location, AVG(age) FROM employees
JOIN location USING (location_id)
WHERE gender = 'F'
GROUP BY location
HAVING AVG(age) < 30;

-- inner join
SELECT employee_name, designation, department_name FROM employees
JOIN departments USING (department_id);

-- left join: count employees in every department
SELECT department_name, COUNT(employee_id) FROM departments
LEFT JOIN employees USING (department_id)
GROUP BY department_name;

-- right join: every location with its employees
SELECT location, employee_name FROM employees
RIGHT JOIN location USING (location_id);
