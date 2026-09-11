USE CSE_3B_422
GO

------------------------- PART - A -------------------------

-- 1. Create a stored procedure to generate department-wise salary statistics...
CREATE PROCEDURE SP_GET_DEPT_SALARY_STATISTICS
    @DEPARTMENT VARCHAR(50)
AS
BEGIN
    SELECT 
        DEPARTMENT,
        SUM(SALARY) AS Total_Salary,
        AVG(SALARY) AS Avg_Salary,
        MIN(SALARY) AS Min_Salary,
        MAX(SALARY) AS Max_Salary
    FROM EMPLOYEE
    WHERE DEPARTMENT = @DEPARTMENT
    GROUP BY DEPARTMENT;
END;
GO

-- 2. Create a stored procedure that accepts a joining year and displays employees who joined that year.
CREATE PROCEDURE SP_GET_EMPLOYEES_BY_JOINING_YEAR
    @JOININGYEAR INT
AS
BEGIN
    SELECT *
    FROM EMPLOYEE
    WHERE JOININGYEAR = @JOININGYEAR;
END;
GO

-- 3. Create a stored procedure for dynamic employee search using parameters (User may enter partial city name).
CREATE PROCEDURE SP_SEARCH_EMPLOYEE_BY_CITY
    @CITY VARCHAR(50)
AS
BEGIN
    SELECT *
    FROM EMPLOYEE
    WHERE CITY LIKE '%' + @CITY + '%';
END;
GO

-- 4. Create a stored procedure that accepts a salary amount and displays employees earning more than the entered salary.
CREATE PROCEDURE SP_GET_EMPLOYEES_EARNING_MORE_THAN
    @SALARY DECIMAL(8, 2)
AS
BEGIN
    SELECT *
    FROM EMPLOYEE
    WHERE SALARY > @SALARY;
END;
GO

-- 5. Create a stored procedure to display top N highest paid employees from each department (Value of N is entered by user).
CREATE PROCEDURE SP_GET_TOP_N_PAID_PER_DEPT
    @N INT
AS
BEGIN
    WITH RankedEmployees AS (
        SELECT *,
               ROW_NUMBER() OVER (PARTITION BY DEPARTMENT ORDER BY SALARY DESC) AS RankNum
        FROM EMPLOYEE
    )
    SELECT *
    FROM RankedEmployees
    WHERE RankNum <= @N;
END;
GO

-- 6. Create a stored procedure to increase salary department-wise by a given percentage. (User Enter Department Name and %, e.g. Computer 10).
CREATE PROCEDURE SP_INCREASE_SALARY_BY_DEPT
    @DEPARTMENT VARCHAR(50),
    @PERCENTAGE DECIMAL(5, 2)
AS
BEGIN
    UPDATE EMPLOYEE
    SET SALARY = SALARY + (SALARY * (@PERCENTAGE / 100.0))
    WHERE DEPARTMENT = @DEPARTMENT;
END;
GO

-- 7. Create a stored procedure to display employees having experience greater than or equal to the entered years.
CREATE PROCEDURE SP_GET_EMPLOYEES_BY_EXPERIENCE
    @YEARS INT
AS
BEGIN
    SELECT *
    FROM EMPLOYEE
    WHERE (YEAR(GETDATE()) - JOININGYEAR) >= @YEARS;
END;
GO

-- 8. Create a stored procedure that accepts a number as input and displays details of the last N employees who joined the organization.
CREATE PROCEDURE SP_GET_LAST_N_JOINED_EMPLOYEES
    @N INT
AS
BEGIN
    SELECT TOP (@N) *
    FROM EMPLOYEE
    ORDER BY JOININGYEAR DESC, EID DESC;
END;
GO


-- From the table AUTHOR, PUBLISHER and BOOK perform the following queries:
------------------------- PART - B -------------------------

-- 9. Create a stored procedure that accepts an author name and displays all books written by that author.
CREATE PROCEDURE SP_GET_BOOKS_BY_AUTHOR
    @AUTHORNAME VARCHAR(100)
AS
BEGIN
    SELECT B.*
    FROM BOOK B
    JOIN AUTHOR A ON B.AUTHORID = A.AUTHORID
    WHERE A.AUTHORNAME = @AUTHORNAME;
END;
GO

-- 10. Create a stored procedure that accepts a publication year and displays books published after that year.
CREATE PROCEDURE SP_GET_BOOKS_AFTER_PUBYEAR
    @PUBYEAR INT
AS
BEGIN
    SELECT *
    FROM BOOK
    WHERE PUBLICATIONYEAR > @PUBYEAR;
END;
GO

-- 11. Create a stored procedure that accepts a country name and displays all authors from that country with their books.
CREATE PROCEDURE SP_GET_AUTHORS_AND_BOOKS_BY_COUNTRY
    @COUNTRY VARCHAR(50)
AS
BEGIN
    SELECT 
        A.AUTHORID,
        A.AUTHORNAME,
        A.COUNTRY,
        B.BOOKID,
        B.TITLE,
        B.PRICE,
        B.PUBLICATIONYEAR
    FROM AUTHOR A
    LEFT JOIN BOOK B ON A.AUTHORID = B.AUTHORID
    WHERE A.COUNTRY = @COUNTRY;
END;
GO

-- 12. Create a stored procedure that accepts a number as input and displays the top N most expensive books with author and publisher details.
CREATE PROCEDURE SP_GET_TOP_N_EXPENSIVE_BOOKS
    @N INT
AS
BEGIN
    SELECT TOP (@N)
        B.BOOKID,
        B.TITLE,
        B.PRICE,
        A.AUTHORNAME,
        P.PUBLISHERNAME
    FROM BOOK B
    LEFT JOIN AUTHOR A ON B.AUTHORID = A.AUTHORID
    LEFT JOIN PUBLISHER P ON B.PUBLISHERID = P.PUBLISHERID
    ORDER BY B.PRICE DESC;
END;
GO


------------------------- PART - C -------------------------

-- 13. Create a stored procedure that accepts a publisher name and displays the total number of books published by that publisher.
CREATE PROCEDURE SP_GET_BOOK_COUNT_BY_PUBLISHER
    @PUBLISHERNAME VARCHAR(100)
AS
BEGIN
    SELECT 
        P.PUBLISHERNAME,
        COUNT(B.BOOKID) AS Total_Books
    FROM PUBLISHER P
    LEFT JOIN BOOK B ON P.PUBLISHERID = B.PUBLISHERID
    WHERE P.PUBLISHERNAME = @PUBLISHERNAME
    GROUP BY P.PUBLISHERNAME;
END;
GO

-- 14. Create a stored procedure that accepts a price range (Min Price Max Price) and displays books whose prices fall within that range.
CREATE PROCEDURE SP_GET_BOOKS_IN_PRICE_RANGE
    @MINPRICE DECIMAL(8, 2),
    @MAXPRICE DECIMAL(8, 2)
AS
BEGIN
    SELECT *
    FROM BOOK
    WHERE PRICE BETWEEN @MINPRICE AND @MAXPRICE;
END;
GO

-- 15. Create a stored procedure that accepts an author ID and deletes all books written by that author.
CREATE PROCEDURE SP_DELETE_BOOKS_BY_AUTHORID
    @AUTHORID INT
AS
BEGIN
    DELETE FROM BOOK
    WHERE AUTHORID = @AUTHORID;
END;
GO