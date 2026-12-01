USE HCL_Assessment;
-- Q18
SELECT e.Employee_Name,d.Department_Name FROM Employee e INNER JOIN Department d ON e.Department_ID=d.Department_ID;
-- Q19
SELECT e.Employee_Name,d.Department_Name FROM Employee e LEFT JOIN Department d ON e.Department_ID=d.Department_ID;
-- Q20
SELECT e.Employee_Name,d.Department_Name FROM Employee e RIGHT JOIN Department d ON e.Department_ID=d.Department_ID;
-- Q21
SELECT e.Employee_ID,e.Employee_Name,d.Department_ID,d.Department_Name FROM Employee e LEFT JOIN Department d ON e.Department_ID=d.Department_ID
UNION
SELECT e.Employee_ID,e.Employee_Name,d.Department_ID,d.Department_Name FROM Employee e RIGHT JOIN Department d ON e.Department_ID=d.Department_ID;
-- Q22
SELECT d.Department_Name,COUNT(e.Employee_ID) AS Employee_Count FROM Department d LEFT JOIN Employee e ON d.Department_ID=e.Department_ID GROUP BY d.Department_ID,d.Department_Name;
-- Q23
SELECT d.Department_Name,AVG(e.Salary) AS Average_Salary FROM Department d LEFT JOIN Employee e ON d.Department_ID=e.Department_ID GROUP BY d.Department_ID,d.Department_Name;
-- Q24
SELECT d.Department_Name,COUNT(e.Employee_ID) AS Employee_Count FROM Department d LEFT JOIN Employee e ON d.Department_ID=e.Department_ID GROUP BY d.Department_ID,d.Department_Name HAVING COUNT(e.Employee_ID)>1;
-- Q25
SELECT MAX(Salary) AS Maximum_Salary,MIN(Salary) AS Minimum_Salary FROM Employee;
-- Q26
SELECT d.Department_Name,COALESCE(SUM(e.Salary),0) AS Total_Salary FROM Department d LEFT JOIN Employee e ON d.Department_ID=e.Department_ID GROUP BY d.Department_ID,d.Department_Name;
-- Q27
SELECT d.Department_Name,COUNT(e.Employee_ID) AS Employee_Count FROM Department d LEFT JOIN Employee e ON d.Department_ID=e.Department_ID AND e.Salary>50000 GROUP BY d.Department_ID,d.Department_Name;
