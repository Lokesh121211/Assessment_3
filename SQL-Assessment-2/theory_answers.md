# Theory answers – SQL Assessment 3

1. A relational database stores data in related tables. Rows represent records; columns represent attributes. A primary key identifies a row; a foreign key references a key in another table.
2. A candidate key is a minimal unique identifier. A primary key is the chosen candidate key and cannot be NULL. UNIQUE prevents duplicate non-NULL values; MySQL permits multiple NULLs.
3. Normalization reduces redundancy and anomalies. 1NF requires atomic values; split comma-separated courses into rows. 2NF removes partial dependencies: split student name from Enrollment(Student_ID,Course_ID,Student_Name,Grade). 3NF removes transitive dependencies: move Department_Name from Employee to Department.
4. Student(ID,Name,Courses) violates 1NF when Courses contains lists. Use Student(Student_ID PK, Student_Name) and StudentCourse(Student_ID FK, Course_Name, composite PK(Student_ID,Course_Name)).
5. Referential integrity ensures foreign keys refer to existing parent keys or allowed NULLs. Department 999 is rejected if absent.
6. Choose an RDBMS for structured data, relationships and reliable transactions, e.g. banking and employee management.
7. One-to-one: person/passport (one current passport in a simplified model). One-to-many: department/employees. Many-to-many: students/courses via a junction table.
8–30. See numbered SQL scripts. An index can improve selective searches but adds storage and write overhead; a view is a saved query.
31. In InnoDB the primary key normally defines the clustered storage organization. Secondary indexes store indexed values and primary key values. Implementations vary by DBMS.
32. See constraint table in script 05. PRIMARY KEY identifies rows; NOT NULL requires values; UNIQUE prevents duplicates; CHECK tests a condition; FOREIGN KEY enforces parent references.
33. CASCADE deletes dependent rows; SET NULL preserves children and clears their nullable foreign key. Script 05 demonstrates both.
34. A nonexistent department causes a foreign key error (normally 1452). Run the commented negative test separately.
35–36. See script 06. COMMIT persists successful transactional changes; ROLLBACK undoes uncommitted changes.
37. ACID: Atomicity means both sides of a bank transfer succeed or neither does; Consistency preserves constraints; Isolation controls concurrent transaction interference; Durability preserves committed changes after crashes under durable configuration.
38. A dirty read reads uncommitted changes of another transaction. READ COMMITTED and stricter isolation prevent it in InnoDB.
39. READ COMMITTED allows non-repeatable reads and phantoms; SERIALIZABLE prevents these but may reduce concurrency.
40. Issue ROLLBACK before COMMIT to undo the transaction. Some SQL errors roll back only the failed statement, so the application must handle failure and roll back explicitly. The transfer example assumes valid accounts and sufficient funds; production code must check these and affected rows before committing.
41–46. See AI validation document and script 07.
