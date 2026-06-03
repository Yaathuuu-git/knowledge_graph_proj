USE EmployeeKG;
GO

DROP TABLE IF EXISTS WorksIn;
DROP TABLE IF EXISTS AssignedTo;
DROP TABLE IF EXISTS ReportsTo;

DROP TABLE IF EXISTS Employee;
DROP TABLE IF EXISTS Department;
DROP TABLE IF EXISTS Manager;
DROP TABLE IF EXISTS Project;
GO

CREATE TABLE Employee
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100)
) AS NODE;
GO

CREATE TABLE Department
(
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
) AS NODE;
GO

CREATE TABLE Manager
(
    ManagerID INT PRIMARY KEY,
    ManagerName VARCHAR(100)
) AS NODE;
GO

CREATE TABLE Project
(
    ProjectID INT PRIMARY KEY,
    ProjectName VARCHAR(100)
) AS NODE;
GO

CREATE TABLE WorksIn AS EDGE;
GO

CREATE TABLE AssignedTo AS EDGE;
GO

CREATE TABLE ReportsTo AS EDGE;
GO

INSERT INTO Employee
VALUES
(1, 'Saravanan'),
(2, 'Yaathav'),
(3, 'Pranav'),
(4, 'Sash'),
(5, 'Arun'),
(6, 'Vignesh'),
(7, 'Karthik'),
(8, 'Priya'),
(9, 'Nisha'),
(10, 'Rahul');

--------------------------------------------------
-- DEPARTMENTS
--------------------------------------------------

INSERT INTO Department
VALUES
(101, 'IT'),
(102, 'HR'),
(103, 'Finance'),
(104, 'Marketing'),
(105, 'Sales'),
(106, 'Operations'),
(107, 'Research');

--------------------------------------------------
-- MANAGERS
--------------------------------------------------

INSERT INTO Manager
VALUES
(201, 'Kumar'),
(202, 'Swetha'),
(203, 'Anand'),
(204, 'Meena'),
(205, 'Ravi'),
(206, 'Divya');

--------------------------------------------------
-- PROJECTS
--------------------------------------------------

INSERT INTO Project
VALUES
(301, 'ERP'),
(302, 'Nature'),
(303, 'Payroll'),
(304, 'CRM'),
(305, 'Analytics'),
(306, 'E-Commerce'),
(307, 'AI Assistant'),
(308, 'Cloud Migration');

--------------------------------------------------
-- WORKS IN RELATIONSHIPS
--------------------------------------------------

INSERT INTO WorksIn ($from_id,$to_id)
SELECT e.$node_id,d.$node_id
FROM Employee e, Department d
WHERE e.EmployeeID=1
AND d.DepartmentID=101;

INSERT INTO WorksIn ($from_id,$to_id)
SELECT e.$node_id,d.$node_id
FROM Employee e, Department d
WHERE e.EmployeeID=2
AND d.DepartmentID=102;

INSERT INTO WorksIn ($from_id,$to_id)
SELECT e.$node_id,d.$node_id
FROM Employee e, Department d
WHERE e.EmployeeID=3
AND d.DepartmentID=103;

INSERT INTO WorksIn ($from_id,$to_id)
SELECT e.$node_id,d.$node_id
FROM Employee e, Department d
WHERE e.EmployeeID=4
AND d.DepartmentID=101;

INSERT INTO WorksIn ($from_id,$to_id)
SELECT e.$node_id,d.$node_id
FROM Employee e, Department d
WHERE e.EmployeeID=5
AND d.DepartmentID=104;

INSERT INTO WorksIn ($from_id,$to_id)
SELECT e.$node_id,d.$node_id
FROM Employee e, Department d
WHERE e.EmployeeID=6
AND d.DepartmentID=105;

INSERT INTO WorksIn ($from_id,$to_id)
SELECT e.$node_id,d.$node_id
FROM Employee e, Department d
WHERE e.EmployeeID=7
AND d.DepartmentID=106;

INSERT INTO WorksIn ($from_id,$to_id)
SELECT e.$node_id,d.$node_id
FROM Employee e, Department d
WHERE e.EmployeeID=8
AND d.DepartmentID=107;

INSERT INTO WorksIn ($from_id,$to_id)
SELECT e.$node_id,d.$node_id
FROM Employee e, Department d
WHERE e.EmployeeID=9
AND d.DepartmentID=104;

INSERT INTO WorksIn ($from_id,$to_id)
SELECT e.$node_id,d.$node_id
FROM Employee e, Department d
WHERE e.EmployeeID=10
AND d.DepartmentID=105;

--------------------------------------------------
-- ASSIGNED TO RELATIONSHIPS
--------------------------------------------------

INSERT INTO AssignedTo ($from_id,$to_id)
SELECT e.$node_id,p.$node_id
FROM Employee e, Project p
WHERE e.EmployeeID=1
AND p.ProjectID=301;

INSERT INTO AssignedTo ($from_id,$to_id)
SELECT e.$node_id,p.$node_id
FROM Employee e, Project p
WHERE e.EmployeeID=2
AND p.ProjectID=302;

INSERT INTO AssignedTo ($from_id,$to_id)
SELECT e.$node_id,p.$node_id
FROM Employee e, Project p
WHERE e.EmployeeID=3
AND p.ProjectID=303;

INSERT INTO AssignedTo ($from_id,$to_id)
SELECT e.$node_id,p.$node_id
FROM Employee e, Project p
WHERE e.EmployeeID=4
AND p.ProjectID=301;

INSERT INTO AssignedTo ($from_id,$to_id)
SELECT e.$node_id,p.$node_id
FROM Employee e, Project p
WHERE e.EmployeeID=5
AND p.ProjectID=304;

INSERT INTO AssignedTo ($from_id,$to_id)
SELECT e.$node_id,p.$node_id
FROM Employee e, Project p
WHERE e.EmployeeID=6
AND p.ProjectID=305;

INSERT INTO AssignedTo ($from_id,$to_id)
SELECT e.$node_id,p.$node_id
FROM Employee e, Project p
WHERE e.EmployeeID=7
AND p.ProjectID=306;

INSERT INTO AssignedTo ($from_id,$to_id)
SELECT e.$node_id,p.$node_id
FROM Employee e, Project p
WHERE e.EmployeeID=8
AND p.ProjectID=307;

INSERT INTO AssignedTo ($from_id,$to_id)
SELECT e.$node_id,p.$node_id
FROM Employee e, Project p
WHERE e.EmployeeID=9
AND p.ProjectID=308;

INSERT INTO AssignedTo ($from_id,$to_id)
SELECT e.$node_id,p.$node_id
FROM Employee e, Project p
WHERE e.EmployeeID=10
AND p.ProjectID=304;

--------------------------------------------------
-- REPORTS TO RELATIONSHIPS
--------------------------------------------------

INSERT INTO ReportsTo ($from_id,$to_id)
SELECT e.$node_id,m.$node_id
FROM Employee e, Manager m
WHERE e.EmployeeID=1
AND m.ManagerID=201;

INSERT INTO ReportsTo ($from_id,$to_id)
SELECT e.$node_id,m.$node_id
FROM Employee e, Manager m
WHERE e.EmployeeID=2
AND m.ManagerID=202;

INSERT INTO ReportsTo ($from_id,$to_id)
SELECT e.$node_id,m.$node_id
FROM Employee e, Manager m
WHERE e.EmployeeID=3
AND m.ManagerID=201;

INSERT INTO ReportsTo ($from_id,$to_id)
SELECT e.$node_id,m.$node_id
FROM Employee e, Manager m
WHERE e.EmployeeID=4
AND m.ManagerID=202;

INSERT INTO ReportsTo ($from_id,$to_id)
SELECT e.$node_id,m.$node_id
FROM Employee e, Manager m
WHERE e.EmployeeID=5
AND m.ManagerID=203;

INSERT INTO ReportsTo ($from_id,$to_id)
SELECT e.$node_id,m.$node_id
FROM Employee e, Manager m
WHERE e.EmployeeID=6
AND m.ManagerID=204;

INSERT INTO ReportsTo ($from_id,$to_id)
SELECT e.$node_id,m.$node_id
FROM Employee e, Manager m
WHERE e.EmployeeID=7
AND m.ManagerID=205;

INSERT INTO ReportsTo ($from_id,$to_id)
SELECT e.$node_id,m.$node_id
FROM Employee e, Manager m
WHERE e.EmployeeID=8
AND m.ManagerID=206;

INSERT INTO ReportsTo ($from_id,$to_id)
SELECT e.$node_id,m.$node_id
FROM Employee e, Manager m
WHERE e.EmployeeID=9
AND m.ManagerID=203;

INSERT INTO ReportsTo ($from_id,$to_id)
SELECT e.$node_id,m.$node_id
FROM Employee e, Manager m
WHERE e.EmployeeID=10
AND m.ManagerID=204;

--------------------------------------------------
-- COMPLETE KNOWLEDGE GRAPH QUERY
--------------------------------------------------

SELECT
    e.EmployeeName,
    d.DepartmentName,
    p.ProjectName,
    m.ManagerName
FROM Employee e,
     WorksIn w,
     Department d,
     AssignedTo a,
     Project p,
     ReportsTo r,
     Manager m
WHERE MATCH(
    e-(w)->d
    AND e-(a)->p
    AND e-(r)->m
);

--------------------------------------------------
-- DEPARTMENT GRAPH
--------------------------------------------------

SELECT
    e.EmployeeName,
    d.DepartmentName
FROM Employee e,
     WorksIn w,
     Department d
WHERE MATCH(e-(w)->d);

--------------------------------------------------
-- PROJECT GRAPH
--------------------------------------------------

SELECT
    e.EmployeeName,
    p.ProjectName
FROM Employee e,
     AssignedTo a,
     Project p
WHERE MATCH(e-(a)->p);

--------------------------------------------------
-- MANAGER GRAPH
--------------------------------------------------

SELECT
    e.EmployeeName,
    m.ManagerName
FROM Employee e,
     ReportsTo r,
     Manager m
WHERE MATCH(e-(r)->m);