-- Q8 / Task 1. Run on a fresh database.
CREATE DATABASE IF NOT EXISTS HCL_Assessment;
USE HCL_Assessment;
CREATE TABLE Department (
 Department_ID INT PRIMARY KEY,
 Department_Name VARCHAR(50) NOT NULL
) ENGINE=InnoDB;
CREATE TABLE Employee (
 Employee_ID INT PRIMARY KEY,
 Employee_Name VARCHAR(50) NOT NULL,
 Department_ID INT NULL,
 Salary DECIMAL(10,2) NOT NULL CHECK (Salary > 0),
 City VARCHAR(50),
 FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
) ENGINE=InnoDB;
CREATE TABLE Project (
 Project_ID INT PRIMARY KEY,
 Project_Name VARCHAR(100) NOT NULL,
 Department_ID INT,
 Budget DECIMAL(12,2),
 FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
) ENGINE=InnoDB;
SHOW TABLES;
SHOW CREATE TABLE Employee;
