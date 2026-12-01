USE HCL_Assessment;
-- Q9
INSERT INTO Employee VALUES (7,'Anil',101,48000,'Hyderabad');
SELECT * FROM Employee WHERE Employee_ID=7;
-- Q10
UPDATE Employee SET Salary=50000 WHERE Employee_ID=1;
SELECT * FROM Employee WHERE Employee_ID=1;
-- Q11
DELETE FROM Employee WHERE Employee_ID=7;
SELECT * FROM Employee WHERE Employee_ID=7;
-- Q12
SELECT * FROM Employee WHERE Salary>45000;
-- Q13
SELECT * FROM Employee WHERE City IN ('Hyderabad','Vijayawada');
-- Q14
SELECT * FROM Employee WHERE Salary BETWEEN 40000 AND 60000;
-- Q15
SELECT * FROM Employee WHERE Employee_Name LIKE 'P%';
-- Q16 (case independent)
SELECT * FROM Employee WHERE LOWER(Employee_Name) LIKE '%a%';
-- Q17
SELECT * FROM Employee WHERE Department_ID IS NULL;
-- Restore original salary for consistent results in later scripts.
UPDATE Employee SET Salary=45000 WHERE Employee_ID=1;
