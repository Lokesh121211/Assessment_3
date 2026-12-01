USE HCL_Assessment;
-- Q28-29
CREATE OR REPLACE VIEW HighSalaryEmployees AS SELECT * FROM Employee WHERE Salary>50000;
SELECT * FROM HighSalaryEmployees;
-- Q30
CREATE INDEX idx_employee_city ON Employee(City);
SHOW INDEX FROM Employee;
EXPLAIN SELECT * FROM Employee WHERE City='Hyderabad';
-- Q32
CREATE TABLE Employee_Validation (
 Employee_ID INT PRIMARY KEY,
 Employee_Name VARCHAR(50) NOT NULL,
 Email VARCHAR(100) UNIQUE,
 Salary DECIMAL(10,2) NOT NULL CHECK (Salary>0),
 Department_ID INT,
 FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
);
-- Q33: use an isolated parent to avoid deleting original departments.
CREATE TABLE Demo_Department (ID INT PRIMARY KEY) ENGINE=InnoDB;
CREATE TABLE Demo_Cascade (ID INT PRIMARY KEY, Dept_ID INT, FOREIGN KEY (Dept_ID) REFERENCES Demo_Department(ID) ON DELETE CASCADE) ENGINE=InnoDB;
CREATE TABLE Demo_SetNull (ID INT PRIMARY KEY, Dept_ID INT NULL, FOREIGN KEY (Dept_ID) REFERENCES Demo_Department(ID) ON DELETE SET NULL) ENGINE=InnoDB;
INSERT INTO Demo_Department VALUES (1);
INSERT INTO Demo_Cascade VALUES (1,1);
INSERT INTO Demo_SetNull VALUES (1,1);
DELETE FROM Demo_Department WHERE ID=1;
SELECT * FROM Demo_Cascade; -- zero rows
SELECT * FROM Demo_SetNull; -- row 1, NULL
-- Q34: run separately to demonstrate the expected foreign key error.
-- INSERT INTO Employee VALUES (8,'Test',999,50000,'Hyderabad');
-- Expected CHECK error (run separately):
-- INSERT INTO Employee VALUES (8,'Test',101,-100,'Hyderabad');
