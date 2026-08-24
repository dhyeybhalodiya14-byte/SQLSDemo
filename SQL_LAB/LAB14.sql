USE CSE_3B_422;

-- Part – A:--

-- 1. Combine information from Person and Department table using cross join or Cartesian product.
SELECT * 
FROM Person 
CROSS JOIN Department;
SELECT * FROM DEPARTMENT

-- 2. Find all persons with their department name
SELECT P.PersonName, D.DepartmentName 
FROM Person P
JOIN Department D ON P.DEPARTMENTID = D.DEPARTMENTID;

-- 3. Find all persons with their department name & code.
SELECT D.DEPARTMENTCODE, D.DEPARTMENTNAME, P.PERSONNAME
FROM Person P
JOIN Department D ON P.DEPARTMENTID = D.DEPARTMENTID;

-- 4. Find all persons with their department code and location.
SELECT D.DEPARTMENTCODE, P.CITY, P.PERSONNAME
FROM Person P
JOIN Department D ON P.DEPARTMENTID = D.DEPARTMENTID;

-- 5. Find the detail of the person who belongs to Mechanical department.
SELECT P.PersonName, D.DepartmentName 
FROM Person P
JOIN Department D ON P.DEPARTMENTID = D.DEPARTMENTID
WHERE D.DEPARTMENTNAME = 'MECHANICAL';

-- 6. Final person’s name, department code and salary who lives in Ahmedabad city.
SELECT P.PERSONNAME, D.DEPARTMENTCODE, P.SALARY
FROM Person P
JOIN DEPARTMENT D ON P.DEPARTMENTID = D.DEPARTMENTID
WHERE P.CITY = 'AHMEDABAD';

-- 7. Find the person's name whose department is in C-Block.
SELECT P.PersonName 
FROM Person P
JOIN Department D ON P.DepartmentID = D.DepartmentID
WHERE D.Location = 'C-Block';

-- 8. Retrieve person name, salary & department name who belongs to Jamnagar city.
SELECT P.PersonName, P.Salary, D.DepartmentName 
FROM Person P
JOIN Department D ON P.DepartmentID = D.DepartmentID
WHERE P.City = 'Jamnagar';

-- 9. Retrieve person’s detail who joined the Civil department after 1-Aug-2001.
SELECT P.* 
FROM Person P
JOIN Department D ON P.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Civil' 
  AND P.JoiningDate > '2001-08-01';

-- 10. Display all the person's name with the department whose joining date difference with the current date is more than 25 years.
SELECT P.PersonName, D.DepartmentName 
FROM Person P
JOIN Department D ON P.DepartmentID = D.DepartmentID
WHERE DATEDIFF(YEAR, P.JoiningDate, GETDATE()) > 25;

-- 11. Find department wise person counts.
SELECT D.DepartmentName, COUNT(P.PersonID) AS PersonCount
FROM Department D
LEFT JOIN Person P ON D.DepartmentID = P.DepartmentID
GROUP BY D.DepartmentName;

-- 12. Give department wise maximum & minimum salary with department name.
SELECT D.DepartmentName, MAX(P.Salary) AS MaxSalary, MIN(P.Salary) AS MinSalary
FROM Department D
JOIN Person P ON D.DepartmentID = P.DepartmentID
GROUP BY D.DepartmentName;

-- 13. Find city wise total, average, maximum and minimum salary.
SELECT City, 
       SUM(Salary) AS TotalSalary, 
       AVG(Salary) AS AvgSalary, 
       MAX(Salary) AS MaxSalary, 
       MIN(Salary) AS MinSalary
FROM Person
GROUP BY City;

-- 14. Find the average salary of a person who belongs to Ahmedabad city.
SELECT AVG(Salary) AS AvgSalary 
FROM Person 
WHERE City = 'Ahmedabad';

-- 15. Produce Output Like: <PersonName> lives in <City> and works in <DepartmentName> Department. (In single column)
SELECT P.PersonName + ' lives in ' + P.City + ' and works in ' + D.DepartmentName + ' Department.' AS PersonDetails
FROM Person P
JOIN Department D ON P.DepartmentID = D.DepartmentID;


-- Part – B -- 

-- 16. Produce Output Like: <PersonName> earns <Salary> from <DepartmentName> department monthly. (In single column)
SELECT P.PersonName + ' earns ' + CAST(P.Salary AS VARCHAR) + ' from ' + D.DepartmentName + ' department monthly.' AS SalaryDetails
FROM Person P
JOIN Department D ON P.DepartmentID = D.DepartmentID;

-- 17. Find city & department wise total, average & maximum salaries.
SELECT P.City, D.DepartmentName, 
       SUM(P.Salary) AS TotalSalary, 
       AVG(P.Salary) AS AvgSalary, 
       MAX(P.Salary) AS MaxSalary
FROM Person P
JOIN Department D ON P.DepartmentID = D.DepartmentID
GROUP BY P.City, D.DepartmentName;

-- 18. Find all persons who do not belong to any department.
SELECT * 
FROM Person 
WHERE DepartmentID IS NULL;

-- 19. Find all departments whose total salary is exceeding 100000.
SELECT D.DepartmentName, SUM(P.Salary) AS TotalSalary
FROM Department D
JOIN Person P ON D.DepartmentID = P.DepartmentID
GROUP BY D.DepartmentName
HAVING SUM(P.Salary) > 100000;


-- Part – C:

-- 20. List all departments who have no person.
SELECT D.DepartmentName 
FROM Department D
LEFT JOIN Person P ON D.DepartmentID = P.DepartmentID
WHERE P.DepartmentID IS NULL;

-- 21. List out department names in which more than two persons are working.
SELECT D.DepartmentName 
FROM Department D
JOIN Person P ON D.DepartmentID = P.DepartmentID
GROUP BY D.DepartmentName
HAVING COUNT(P.PersonID) > 2;

-- 22. Give a 10% increment in the computer department employee’s salary. (Use Update)
UPDATE Person
SET Salary = Salary * 1.10
WHERE DepartmentID IN (
    SELECT DepartmentID 
    FROM Department 
    WHERE DepartmentName = 'Computer'
);