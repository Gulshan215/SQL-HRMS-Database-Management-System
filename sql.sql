-- List all employees along with their department names.
select emp.*, dept.dname 
from emp inner join dept 
on emp.deptno = dept.deptno;

-- Show employees whose salary is greater than 60000.
select * 
from emp 
where sal> 60000;

-- List employees with their salary grade.
SELECT e.ENAME, e.SAL, s.GRADE
FROM emp e
JOIN salgrade s ON e.SAL BETWEEN s.LOSAL AND s.HISAL;


-- Count the number of employees in each department.
select count(emp.empno) , dept.DNAME 
from emp inner join dept 
on emp.DEPTNO=dept.DEPTNO 
group by dept.DNAME;

-- Show employees who have not been approved for leave.
select emp.ename , leave_table.status 
from emp inner join leave_table 
on emp.EMPNO = leave_table.EMPNO 
where leave_table.STATUS = 'Rejected';

-- Find total payroll per department.
select dept.Dname ,sum(payroll.BASIC_SALARY) as total_payroll 
from dept inner join emp on dept.DEPTNO = emp.deptno 
inner join payroll on emp.EMPNO = payroll.EMPNO group by dept.Dname; 

-- Calculate the average performance score per department.
select dept.Dname ,avg(performance.score) as avg_score 
from dept inner join emp on dept.DEPTNO = emp.deptno 
inner join performance on emp.EMPNO = performance.EMPNO 
group by dept.Dname; 

-- Find employees whose salary is above their department average.
SELECT e.ENAME, e.SAL, e.DEPTNO
FROM EMP e
WHERE e.SAL > (
    SELECT AVG(e2.SAL)
    FROM EMP e2
    WHERE e2.DEPTNO = e.DEPTNO
);

use hrms;
-- Show the top 5 highest paid employees.
select Ename, sal 
from emp order by sal 
desc limit 5;

-- Count leave taken by each employee per leave type.
select ename ,leave_type, count(leave_type) 
from emp as e inner join leave_table as l 
on e.empno = l.empno 
group by ename,leave_type;

-- List all employees who are managers (have subordinates).
select ename 
from emp e 
where empno = (select mgr from emp m where e.mgr = m.mgr);

-- Show attendance summary (Present/Absent) per employee.
SELECT DISTINCT e.ename 
FROM emp e
JOIN emp s ON e.empno = s.mgr;

-- Show employees hired after 1-Jan-2020.
select ename 
from emp 
where hiredate > '2020-01-01';

-- Find departments where the average salary is greater than 50000.
select dname, avg(sal) 
from dept as d inner join emp as e on d.deptno = e.deptno 
group by dname 
having avg(sal) > 50000;

