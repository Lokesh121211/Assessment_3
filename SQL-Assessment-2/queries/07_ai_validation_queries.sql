USE HCL_Assessment;
-- Q41
SELECT e.Employee_Name,d.Department_Name FROM Employee e JOIN Department d ON e.Department_ID=d.Department_ID;
-- Q42 / Q43 corrected
SELECT Department_ID,AVG(Salary) AS Average_Salary FROM Employee GROUP BY Department_ID;
-- Q44 corrected
SELECT d.Department_Name,e.Employee_Name FROM Department d LEFT JOIN Employee e ON d.Department_ID=e.Department_ID;
-- Q45
SELECT Employee_Name,Salary FROM Employee WHERE Salary>(SELECT AVG(Salary) FROM Employee);
-- Q46
SELECT d.Department_Name,COUNT(e.Employee_ID) AS Employee_Count,ROUND(AVG(e.Salary),2) AS Average_Salary,MAX(e.Salary) AS Maximum_Salary FROM Department d LEFT JOIN Employee e ON d.Department_ID=e.Department_ID GROUP BY d.Department_ID,d.Department_Name ORDER BY d.Department_ID;
-- Edge-case verification: empty department (temporary)
START TRANSACTION;
INSERT INTO Department VALUES (105,'HR');
SELECT d.Department_Name,COUNT(e.Employee_ID) AS Employee_Count,AVG(e.Salary) AS Average_Salary,MAX(e.Salary) AS Maximum_Salary FROM Department d LEFT JOIN Employee e ON d.Department_ID=e.Department_ID GROUP BY d.Department_ID,d.Department_Name ORDER BY d.Department_ID;
ROLLBACK;
