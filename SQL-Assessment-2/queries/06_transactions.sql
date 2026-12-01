USE HCL_Assessment;
-- Q35: known valid sample accounts and sufficient funds.
CREATE TABLE Account (Account_ID INT PRIMARY KEY, Account_Name VARCHAR(50), Balance DECIMAL(12,2) NOT NULL CHECK (Balance>=0)) ENGINE=InnoDB;
INSERT INTO Account VALUES (1,'Account A',20000),(2,'Account B',10000);
SELECT * FROM Account;
START TRANSACTION;
UPDATE Account SET Balance=Balance-5000 WHERE Account_ID=1;
UPDATE Account SET Balance=Balance+5000 WHERE Account_ID=2;
COMMIT;
SELECT * FROM Account; -- 15000 each
-- Q36 / Q40: rollback demonstration
START TRANSACTION;
UPDATE Account SET Balance=Balance-2000 WHERE Account_ID=1;
SELECT * FROM Account; -- 13000 for A within transaction
ROLLBACK;
SELECT * FROM Account; -- 15000 each again
-- Q38-39
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
START TRANSACTION;
SELECT * FROM Account;
COMMIT;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
START TRANSACTION;
SELECT * FROM Account;
COMMIT;
