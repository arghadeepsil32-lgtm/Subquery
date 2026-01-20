create database office;
use office;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department_id VARCHAR(10),
    salary INT
);


INSERT INTO employees (emp_id, name, department_id, salary) VALUES
(101, 'Abhishek', 'D01', 62000),
(102, 'Shubham',  'D01', 58000),
(103, 'Priya',    'D02', 67000),
(104, 'Rohit',    'D02', 64000),
(105, 'Neha',     'D03', 72000),
(106, 'Aman',     'D03', 55000),
(107, 'Ravi',     'D04', 60000),
(108, 'Sneha',    'D04', 75000),
(109, 'Kiran',    'D05', 70000),
(110, 'Tanuja',   'D05', 65000);

select * from employees;

CREATE TABLE departments (
    department_id VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50)
);


INSERT INTO departments (department_id, department_name, location) VALUES
('D01', 'Sales',     'Mumbai'),
('D02', 'Marketing', 'Delhi'),
('D03', 'Finance',   'Pune'),
('D04', 'HR',        'Bengaluru'),
('D05', 'IT',        'Hyderabad');

select * from departments;

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    emp_id INT,
    sale_amount INT,
    sale_date DATE
);


INSERT INTO sales (sale_id, emp_id, sale_amount, sale_date) VALUES
(201, 101, 4500,  '2025-01-05'),
(202, 102, 7800,  '2025-01-10'),
(203, 103, 6700,  '2025-01-14'),
(204, 104, 12000, '2025-01-20'),
(205, 105, 9800,  '2025-02-02'),
(206, 106, 10500, '2025-02-05'),
(207, 107, 3200,  '2025-02-09'),
(208, 108, 5100,  '2025-02-15'),
(209, 109, 3900,  '2025-02-20'),
(210, 110, 7200,  '2025-03-01');

SELECT *From sales;

# Basic Level
# 1. Retrieve the names of employees who earn more than the average salary of all employees.

SELECT name
FROM employees 
WHERE salary > (SELECT AVG(salary) FROM employees)
;

# 2. Find the employees who belong to the department with the highest average salary.

SELECT name 
FROM employees 
WHERE department_id = (
    SELECT department_id 
    FROM employees 
    GROUP BY department_id 
    ORDER BY AVG(salary) DESC 
    LIMIT 1
);

# 3. List all employees who have made at least one sale.

SELECT DISTINCT e.name
FROM employees e
JOIN sales s ON e.emp_id = s.emp_id;

# 4. Find the employee with the highest sale amount.

SELECT e.name, s.sale_amount
FROM employees e
JOIN sales s ON e.emp_id = s.emp_id
ORDER BY s.sale_amount DESC
LIMIT 1;

# 5. Retrieve the names of employees whose salaries are higher than Shubham’s salary.

SELECT name 
FROM employees 
WHERE salary > (SELECT salary FROM employees WHERE name = 'Shubham');

# Intermediate Level

# 1. Find employees who work in the same department as Abhishek. 

SELECT name 
FROM employees 
WHERE department_id = (
    SELECT department_id 
    FROM employees 
    WHERE name = 'Abhishek'
);

# 2. List departments that have at least one employee earning more than ₹60,000.

SELECT DISTINCT d.department_name 
FROM departments d
JOIN employees e ON d.department_id = e.department_id
WHERE e.salary > 60000;

# 3. Find the department name of the employee who made the highest sale.

SELECT d.department_name 
FROM departments d
JOIN employees e ON d.department_id = e.department_id
JOIN sales s ON e.emp_id = s.emp_id
ORDER BY s.sale_amount DESC
LIMIT 1;

# 4.  Retrieve employees who have made sales greater than the average sale amount.

SELECT e.name, s.sale_amount
FROM employees e
JOIN sales s 
ON e.emp_id = s.emp_id
WHERE s.sale_amount > (SELECT AVG(sale_amount) FROM sales);

# 5. Find the total sales made by employees who earn more than the average salary

SELECT SUM(s.sale_amount) AS total_sales
FROM sales s
JOIN employees e 
ON s.emp_id = e.emp_id
WHERE e.salary > (SELECT AVG(salary) FROM employees);

# Advanced Level

# 1. Find employees who have not made any sales.

SELECT e.name
FROM employees e
LEFT JOIN sales s ON e.emp_id = s.emp_id
WHERE s.sale_id IS NULL;

# 2. List departments where the average salary is above ₹55,000.

SELECT d.department_name
FROM departments d
JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_name
HAVING AVG(e.salary) > 55000;

# 3. Retrieve department names where the total sales exceed ₹10,000. 

SELECT d.department_name
FROM departments d
JOIN employees e 
ON d.department_id = e.department_id
JOIN sales s 
ON e.emp_id = s.emp_id
GROUP BY d.department_name
HAVING SUM(s.sale_amount) > 10000;

# 4. Find the employee who has made the second-highest sale.

SELECT e.name, s.sale_amount
FROM employees e
JOIN sales s 
ON e.emp_id = s.emp_id
ORDER BY s.sale_amount DESC
LIMIT 1 
OFFSET 1;

#  5. Retrieve the names of employees whose salary is greater than the highest sale amount recorded.

SELECT name, salary
FROM employees
WHERE salary > (SELECT MAX(sale_amount) FROM sales);

