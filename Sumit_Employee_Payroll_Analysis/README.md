# Employee & Payroll Analysis

**Prepared by:** Sumit Kolhe  
**Database:** `employee_payroll_db`  
**SQL dialect:** MySQL 8.0+

## Project overview

This project uses a small relational database to examine employee information, department structure and monthly payroll. It brings together employee records and payroll transactions so that common HR and finance questions can be answered with SQL.

The database contains five departments, twelve employees, twelve salary-structure records and eighteen payroll records across November and December 2026. The data is fictional and is intended for SQL practice.

## What the project covers

- Employee details joined with department information
- Employee headcount by department
- Filtering active employees by hire date
- Department-wise payroll expense
- Highest-paid employees for a selected month
- Comparing employee pay with the company average
- Identifying pending and on-hold payroll
- Average net salary by job title
- Finding employees without a payroll record for a month
- Summarising gross salary, deductions and net salary

## Database structure

The database contains four tables:

| Table | Purpose |
|---|---|
| `Departments` | Department names and locations |
| `Employees` | Employee details, department assignment and employment status |
| `Salary_Structures` | Basic salary, HRA, allowances, deductions and effective date |
| `Payroll` | Monthly gross pay, deductions, net pay and payment status |

### Relationships

- One department can have many employees.
- One employee can have one or more salary-structure records over time.
- One employee can have payroll records for different months.
- `Payroll` has a unique constraint on `(employee_id, pay_month)` to prevent duplicate monthly payroll entries for an employee.

## Files

```text
Sumit_Employee_Payroll_Analysis/
├── Employee_Payroll_Analysis.sql
├── Documentation.pdf
├── README.md
└── Screenshots/
    ├── Q1_Employee_Details_By_Department.png
    ├── Q2_Employee_Count_By_Department.png
    ├── Q3_Active_Employees_Hired_After_2022.png
    ├── Q4_November_Payroll_By_Department.png
    ├── Q5_Top_Five_Highest_Paid_Employees.png
    ├── Q6_Salary_Above_Company_Average.png
    ├── Q7_Pending_And_On_Hold_Payroll.png
    ├── Q8_Average_Salary_By_Job_Title.png
    ├── Q9_Missing_December_Payroll.png
    └── Q10_November_Payroll_Totals.png
```

## Running the project

1. Open MySQL Workbench or phpMyAdmin.
2. Open `Employee_Payroll_Analysis.sql`.
3. Execute the script using a MySQL 8.0+ server.
4. The script creates `employee_payroll_db`, creates the four tables, inserts sample records and runs the ten analysis queries.
5. Review the result sets in order. The screenshots in `Screenshots/` show the captured outputs.

**Note:** The script starts with `DROP DATABASE IF EXISTS employee_payroll_db`. If a database with that name already exists, it will be deleted and recreated. Back up any data you need before running the script.

## Query results and screenshots

### Q1. Employee details with department names

Joins `Employees` with `Departments` to show each employee's name, job title, department, hire date and employment status.

![Q1 result](Screenshots/Q1_Employee_Details_By_Department.png)

### Q2. Employee count by department

Uses a `LEFT JOIN` so that departments are included even if they have no matching employee records. The current sample has 3 employees in Sales, 3 in Information Technology, and 2 each in Operations, Finance and Human Resources.

![Q2 result](Screenshots/Q2_Employee_Count_By_Department.png)

### Q3. Active employees hired after 1 January 2022

Filters for employees whose status is `Active` and whose hire date is later than the specified date. The captured result contains six employees.

![Q3 result](Screenshots/Q3_Active_Employees_Hired_After_2022.png)

### Q4. November 2026 net payroll by department

Joins payroll, employee and department records, then groups the November net salary by department. Information Technology has the highest total in the captured result at 184,900.00.

![Q4 result](Screenshots/Q4_November_Payroll_By_Department.png)

### Q5. Five highest-paid employees in November 2026

Sorts November payroll records by net salary in descending order and returns the first five rows. Neha Joshi is highest in this result at 82,100.00.

![Q5 result](Screenshots/Q5_Top_Five_Highest_Paid_Employees.png)

### Q6. Employees above the November company average

Uses a scalar subquery to calculate the average November net salary, then returns employees whose net salary is above that average. Five employees appear in the captured result.

![Q6 result](Screenshots/Q6_Salary_Above_Company_Average.png)

### Q7. Pending and on-hold payroll records

Uses `IN` to select payroll records with a `Pending` or `On Hold` payment status. The result includes eight records across November and December 2026.

![Q7 result](Screenshots/Q7_Pending_And_On_Hold_Payroll.png)

### Q8. Average November net salary by job title

Groups November payroll by job title and calculates the average net salary for each title. Operations Manager has the highest average in the displayed results at 82,100.00.

![Q8 result](Screenshots/Q8_Average_Salary_By_Job_Title.png)

### Q9. Employees without a December 2026 payroll record

Uses a `LEFT JOIN` with the December month condition and checks for missing payroll matches. Six employees are returned in the captured result.

![Q9 result](Screenshots/Q9_Missing_December_Payroll.png)

### Q10. November 2026 payroll totals

Uses aggregate functions to calculate the overall gross salary, deductions and net salary for November 2026.

| Measure | Total |
|---|---:|
| Gross salary | 738,500.00 |
| Deductions | 40,800.00 |
| Net salary | 697,700.00 |

![Q10 result](Screenshots/Q10_November_Payroll_Totals.png)

## SQL concepts used

`CREATE DATABASE`, `CREATE TABLE`, primary keys, foreign keys, `CHECK`, `UNIQUE`, `ENUM`, `INSERT`, `INNER JOIN`, `LEFT JOIN`, `WHERE`, `IN`, `GROUP BY`, `ORDER BY`, `COUNT`, `SUM`, `AVG`, `ROUND`, `CONCAT`, scalar subqueries and `LIMIT`.

## Notes and assumptions

- All names, email addresses and payroll figures are fictional sample data.
- Salary values are represented in the dataset as numeric amounts; no currency conversion is applied.
- November and December 2026 are the reporting periods used by the practice queries.
- The project is an educational SQL case study, not a production payroll application. It does not implement tax rules, statutory contributions, payslip generation, access control or payroll approval workflows.
