USE CSE_3B_422
GO

-- PART - A

-- 1. INSERT Procedures
CREATE PROCEDURE SP_INSERT_STUDENT
    @STDID INT,
    @SNAME VARCHAR(50),
    @CITY VARCHAR(50),
    @SPI DECIMAL(4, 2),
    @BRANCH VARCHAR(50)
AS
BEGIN
    INSERT INTO STUDENT (STDID, SNAME, CITY, SPI, BRANCH)
    VALUES (@STDID, @SNAME, @CITY, @SPI, @BRANCH);
END;
GO

-- 2. Create stored procedures to insert records into DEPOSIT tables (SP_INSERT_DEPOSIT)
--    ACTNO: 118, CNAME: HEMENT, BNAME: BEDI, AMOUNT: 16000, ADATE: 05-05-2025
--    ACTNO: 119, CNAME: RAVI, BNAME: MAVDI, AMOUNT: 24000, ADATE: 09-07-2024
CREATE PROCEDURE SP_INSERT_DEPOSIT
    @ACTNO INT,
    @CNAME VARCHAR(50),
    @BNAME VARCHAR(50),
    @AMOUNT DECIMAL(8, 2),
    @ADATE DATETIME
AS
BEGIN
    INSERT INTO DEPOSIT (ACTNO, CNAME, BNAME, AMOUNT, ADATE)
    VALUES (@ACTNO, @CNAME, @BNAME, @AMOUNT, @ADATE);
END;
GO

-- 3. UPDATE Procedures: Create stored procedure SP_UPDATE_STUDENT to update Branch in STUDENT table. (Update using studentID)
--    STDID 115 -> ELECTRICAL, STDID 116 -> MECHANICAL
CREATE PROCEDURE SP_UPDATE_STUDENT
    @STDID INT,
    @BRANCH VARCHAR(50)
AS
BEGIN
    UPDATE STUDENT
    SET BRANCH = @BRANCH
    WHERE STDID = @STDID;
END;
GO

-- 4. DELETE Procedures: Create stored procedure SP_DELETE_STUDENT to delete records from STUDENT where Student Name is RAVI.
CREATE PROCEDURE SP_DELETE_STUDENT
    @SNAME VARCHAR(50) = 'RAVI'
AS
BEGIN
    DELETE FROM STUDENT
    WHERE SNAME = @SNAME;
END;
GO

-- 5. SELECT BY PRIMARY KEY: Create stored procedures to select records by primary key (SP_SELECT_STUDENT_BY_ID) from Student table. (Display All Columns)
CREATE PROCEDURE SP_SELECT_STUDENT_BY_ID
    @STDID INT
AS
BEGIN
    SELECT *
    FROM STUDENT
    WHERE STDID = @STDID;
END;
GO

-- 6. Create a stored procedure that shows details of the first 5 students ordered by SPI (Highest First).
CREATE PROCEDURE SP_GET_TOP_5_STUDENTS_BY_SPI
AS
BEGIN
    SELECT TOP 5 *
    FROM STUDENT
    ORDER BY SPI DESC;
END;
GO


-- PART - B

-- 7. Create a stored procedure which displays all employee details.
CREATE PROCEDURE SP_GET_ALL_EMPLOYEES
AS
BEGIN
    SELECT * 
    FROM EMPLOYEE;
END;
GO

-- 8. Create a stored procedure that takes department name as input and returns all the employee in that department.
CREATE PROCEDURE SP_GET_EMPLOYEES_BY_DEPARTMENT
    @DEPARTMENT VARCHAR(50)
AS
BEGIN
    SELECT *
    FROM EMPLOYEE
    WHERE DEPARTMENT = @DEPARTMENT;
END;
GO


-- PART - C

-- 9. Create a stored procedure which displays department-wise maximum, minimum, and average salary of employee.
CREATE PROCEDURE SP_GET_DEPT_SALARY_STATS_ALL
AS
BEGIN
    SELECT 
        DEPARTMENT,
        MAX(SALARY) AS Max_Salary,
        MIN(SALARY) AS Min_Salary,
        AVG(SALARY) AS Avg_Salary
    FROM EMPLOYEE
    GROUP BY DEPARTMENT;
END;
GO

-- 10. Create a stored procedure that accepts department name as parameter and returns total salary of their department.
CREATE PROCEDURE SP_GET_TOTAL_SALARY_BY_DEPT
    @DEPARTMENT VARCHAR(50)
AS
BEGIN
    SELECT 
        DEPARTMENT,
        SUM(SALARY) AS Total_Salary
    FROM EMPLOYEE
    WHERE DEPARTMENT = @DEPARTMENT
    GROUP BY DEPARTMENT;
END;
GO
