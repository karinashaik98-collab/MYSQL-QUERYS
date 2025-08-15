create table department(DeptID INT PRIMARY KEY,DeptName VARCHAR(20)NOT NULL);
CREATE TABLE emp(EmpID INT PRIMARY KEY,EmpName VARCHAR(20)NOT NULL,DeptID INT,Salary INT,HireDate DATE NOT NULL, FOREIGN KEY(DeptID)REFERENCES department(DeptID));
INSERT INTO department VALUES(1,'HR');
INSERT INTO department VALUES(2,'IT');
INSERT INTO department VALUES(3,'Sales');
INSERT INTO emp VALUES(101,'John',1,50000,'2018-02-12');
INSERT INTO emp VALUES(102,'Alice',2,60000,'2019-07-10');
INSERT INTO emp VALUES(103,'Bob',1,55000,'2020-05-05');
INSERT INTO emp VALUES(104,'Carol',3,45000,'2017-09-20');

-- 1.Display all records from the Employees table.
SELECT * FROM emp;

-- 2. Display only EmpName and Salary of all employees.
SELECT EmpName,Salary FROM emp;

-- 3. Find all employees who belong to the IT department.
select * from emp where DeptID = (select DeptID from department where DeptName = 'IT');

-- 4. List employees whose salary is greater than 50,000.
select * from emp where Salary > 50000;

-- 5. Find employees hired before 2020-01-01.
select * from emp where HireDate < '2020-01-01';

-- 6. Display employees in descending order of salary.
SELECT * from emp ORDER BY Salary DESC;

-- 7. Count total number of employees.
SELECT COUNT(*) as totalemp from emp;

-- 8. Find the average salary of all employees.
SELECT AVG(Salary) from emp;

-- 9. Find the maximum salary in each department.
SELECT MAX(Salary) from emp;

-- 10. Find departments having more than 1 employee.
SELECT DeptName, COUNT(*) AS empCount FROM emp JOIN departments ON emp.DeptID=departments.DeptID GROUP BY DeptName HAVING COUNT(*) >1;

-- 11.Display employees whose names start with 'A'.
SELECT * from emp WHERE EmpName LIKE 'A%';

-- 12.Find employees whoes salary is between 45000 and 60000.
SELECT * from emp WHERE Salary BETWEEN 45000 AND 60000;

-- 13.Show the department name of each employee(JOIN query).
SELECT e.EmpID,e.EmpName,e.Salary,d.DeptName FROM emp AS e INNER JOIN department AS d ON e.DeptID = d.DeptID WHERE e.Salary BETWEEN 45000 AND 60000;

-- 14. Find the number of employees in each department.
SELECT d.DeptName, COUNT(e.EmpID) AS empcount FROM emp e JOIN department d ON e.DeptID = d.DeptID GROUP BY d.DeptName;

-- 15. Display all employees,including those without a department(LEFT JOIN).
SELECT e.EmpID, e.EmpName, d.DeptName, e.Salary, e.HireDate FROM emp e LEFT JOIN department d ON e.DeptID = d.DeptID;