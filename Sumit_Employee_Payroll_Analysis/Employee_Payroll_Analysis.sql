-- Employee & Payroll Analysis
-- Prepared by: Sumit Kolhe | MySQL 8.0+

DROP DATABASE IF EXISTS employee_payroll_db;
CREATE DATABASE employee_payroll_db;
USE employee_payroll_db;

CREATE TABLE Departments (
 department_id INT PRIMARY KEY AUTO_INCREMENT,
 department_name VARCHAR(80) NOT NULL UNIQUE,
 location VARCHAR(80) NOT NULL
);

CREATE TABLE Employees (
 employee_id INT PRIMARY KEY AUTO_INCREMENT,
 first_name VARCHAR(50) NOT NULL,
 last_name VARCHAR(50) NOT NULL,
 gender VARCHAR(15),
 hire_date DATE NOT NULL,
 department_id INT NOT NULL,
 job_title VARCHAR(80) NOT NULL,
 employment_status ENUM('Active','Inactive','On Leave') DEFAULT 'Active',
 email VARCHAR(120) UNIQUE,
 FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Salary_Structures (
 salary_structure_id INT PRIMARY KEY AUTO_INCREMENT,
 employee_id INT NOT NULL,
 basic_salary DECIMAL(10,2) NOT NULL,
 hra DECIMAL(10,2) DEFAULT 0,
 allowances DECIMAL(10,2) DEFAULT 0,
 deductions DECIMAL(10,2) DEFAULT 0,
 effective_from DATE NOT NULL,
 FOREIGN KEY (employee_id) REFERENCES Employees(employee_id),
 CHECK (basic_salary >= 0),
 CHECK (hra >= 0 AND allowances >= 0 AND deductions >= 0)
);

CREATE TABLE Payroll (
 payroll_id INT PRIMARY KEY AUTO_INCREMENT,
 employee_id INT NOT NULL,
 pay_month DATE NOT NULL,
 payment_date DATE,
 gross_salary DECIMAL(10,2) NOT NULL,
 total_deductions DECIMAL(10,2) NOT NULL,
 net_salary DECIMAL(10,2) NOT NULL,
 payment_status ENUM('Paid','Pending','On Hold') DEFAULT 'Pending',
 FOREIGN KEY (employee_id) REFERENCES Employees(employee_id),
 UNIQUE (employee_id,pay_month),
 CHECK (gross_salary >= 0 AND total_deductions >= 0 AND net_salary >= 0)
);

INSERT INTO Departments(department_name,location) VALUES
('Human Resources','Pune'),('Finance','Mumbai'),('Information Technology','Pune'),
('Sales','Bengaluru'),('Operations','Hyderabad');

INSERT INTO Employees(first_name,last_name,gender,hire_date,department_id,job_title,employment_status,email) VALUES
('Aarav','Sharma','Male','2022-04-11',3,'Software Developer','Active','aarav.sharma@example.com'),
('Priya','Patil','Female','2021-08-16',1,'HR Executive','Active','priya.patil@example.com'),
('Rahul','Verma','Male','2023-01-09',2,'Accountant','Active','rahul.verma@example.com'),
('Sneha','Kulkarni','Female','2020-06-22',4,'Sales Executive','Active','sneha.kulkarni@example.com'),
('Vikram','Desai','Male','2024-02-05',3,'Data Analyst','Active','vikram.desai@example.com'),
('Neha','Joshi','Female','2019-11-18',5,'Operations Manager','Active','neha.joshi@example.com'),
('Karan','Mehta','Male','2022-09-12',4,'Sales Manager','On Leave','karan.mehta@example.com'),
('Ananya','Rao','Female','2023-07-03',1,'Recruiter','Active','ananya.rao@example.com'),
('Rohan','Shah','Male','2021-03-15',2,'Senior Accountant','Inactive','rohan.shah@example.com'),
('Isha','Nair','Female','2024-05-20',3,'QA Engineer','Active','isha.nair@example.com'),
('Dev','More','Male','2022-12-01',5,'Operations Associate','Active','dev.more@example.com'),
('Meera','Iyer','Female','2020-02-10',4,'Business Development Executive','Active','meera.iyer@example.com');

INSERT INTO Salary_Structures(employee_id,basic_salary,hra,allowances,deductions,effective_from) VALUES
(1,50000,15000,5000,4000,'2025-04-01'),(2,35000,10500,3000,2500,'2025-04-01'),
(3,42000,12600,4000,3200,'2025-04-01'),(4,38000,11400,6000,2800,'2025-04-01'),
(5,46000,13800,4500,3500,'2025-04-01'),(6,62000,18600,7000,5500,'2025-04-01'),
(7,58000,17400,6500,5000,'2025-04-01'),(8,33000,9900,2500,2200,'2025-04-01'),
(9,48000,14400,4000,3800,'2025-04-01'),(10,44000,13200,4000,3300,'2025-04-01'),
(11,30000,9000,2500,2000,'2025-04-01'),(12,40000,12000,5500,3000,'2025-04-01');

INSERT INTO Payroll(employee_id,pay_month,payment_date,gross_salary,total_deductions,net_salary,payment_status) VALUES
(1,'2026-11-01','2026-11-30',70000,4000,66000,'Paid'),
(2,'2026-11-01','2026-11-30',48500,2500,46000,'Paid'),
(3,'2026-11-01','2026-11-30',58600,3200,55400,'Pending'),
(4,'2026-11-01','2026-11-30',55400,2800,52600,'Paid'),
(5,'2026-11-01','2026-11-30',64300,3500,60800,'Paid'),
(6,'2026-11-01','2026-11-30',87600,5500,82100,'Paid'),
(7,'2026-11-01',NULL,81900,5000,76900,'On Hold'),
(8,'2026-11-01','2026-11-30',45400,2200,43200,'Paid'),
(9,'2026-11-01',NULL,66400,3800,62600,'Pending'),
(10,'2026-11-01','2026-11-30',61400,3300,58100,'Paid'),
(11,'2026-11-01','2026-11-30',41500,2000,39500,'Paid'),
(12,'2026-11-01','2026-11-30',57500,3000,54500,'Paid'),
(1,'2026-12-01',NULL,70000,4000,66000,'Pending'),
(2,'2026-12-01',NULL,48500,2500,46000,'Pending'),
(3,'2026-12-01',NULL,58600,3200,55400,'Pending'),
(4,'2026-12-01',NULL,55400,2800,52600,'Pending'),
(5,'2026-12-01',NULL,64300,3500,60800,'Pending'),
(6,'2026-12-01',NULL,87600,5500,82100,'Pending');

-- Q1. Display employee details with department names.
SELECT e.employee_id,CONCAT(e.first_name,' ',e.last_name) AS employee_name,e.job_title,
 d.department_name,e.hire_date,e.employment_status
FROM Employees e INNER JOIN Departments d ON e.department_id=d.department_id
ORDER BY e.employee_id;

-- Q2. Count employees in each department, including departments with no employees.
SELECT d.department_name,COUNT(e.employee_id) AS employee_count
FROM Departments d LEFT JOIN Employees e ON d.department_id=e.department_id
GROUP BY d.department_id,d.department_name ORDER BY employee_count DESC;

-- Q3. Active employees hired after 1 January 2022.
SELECT employee_id,CONCAT(first_name,' ',last_name) AS employee_name,hire_date,job_title
FROM Employees WHERE employment_status='Active' AND hire_date>'2022-01-01'
ORDER BY hire_date;

-- Q4. Total net payroll expense by department for November 2026.
SELECT d.department_name,SUM(p.net_salary) AS total_net_payroll
FROM Payroll p JOIN Employees e ON p.employee_id=e.employee_id
JOIN Departments d ON e.department_id=d.department_id
WHERE p.pay_month='2026-11-01'
GROUP BY d.department_id,d.department_name ORDER BY total_net_payroll DESC;

-- Q5. Top five highest-paid employees for November 2026.
SELECT CONCAT(e.first_name,' ',e.last_name) AS employee_name,d.department_name,p.net_salary
FROM Payroll p JOIN Employees e ON p.employee_id=e.employee_id
JOIN Departments d ON e.department_id=d.department_id
WHERE p.pay_month='2026-11-01' ORDER BY p.net_salary DESC LIMIT 5;

-- Q6. Employees whose November net salary is above the company average.
SELECT CONCAT(e.first_name,' ',e.last_name) AS employee_name,p.net_salary
FROM Payroll p JOIN Employees e ON p.employee_id=e.employee_id
WHERE p.pay_month='2026-11-01' AND p.net_salary >
 (SELECT AVG(net_salary) FROM Payroll WHERE pay_month='2026-11-01')
ORDER BY p.net_salary DESC;

-- Q7. Payroll records that are pending or on hold.
SELECT p.payroll_id,CONCAT(e.first_name,' ',e.last_name) AS employee_name,
 p.pay_month,p.net_salary,p.payment_status
FROM Payroll p JOIN Employees e ON p.employee_id=e.employee_id
WHERE p.payment_status IN ('Pending','On Hold') ORDER BY p.pay_month,employee_name;

-- Q8. Average November net salary by job title.
SELECT e.job_title,ROUND(AVG(p.net_salary),2) AS average_net_salary
FROM Employees e JOIN Payroll p ON e.employee_id=p.employee_id
WHERE p.pay_month='2026-11-01'
GROUP BY e.job_title ORDER BY average_net_salary DESC;

-- Q9. Employees without a December 2026 payroll record.
SELECT e.employee_id,CONCAT(e.first_name,' ',e.last_name) AS employee_name
FROM Employees e LEFT JOIN Payroll p
 ON e.employee_id=p.employee_id AND p.pay_month='2026-12-01'
WHERE p.payroll_id IS NULL ORDER BY e.employee_id;

-- Q10. Total gross salary, deductions and net salary for November 2026.
SELECT SUM(gross_salary) AS total_gross_salary,
 SUM(total_deductions) AS total_deductions,SUM(net_salary) AS total_net_salary
FROM Payroll WHERE pay_month='2026-11-01';
