use employeekg;
go

drop table if exists employee;
drop table if exists department;
drop table if exists manager;
drop table if exists project;

drop table if exists worksin;
drop table if exists assignedto;
drop table if exists reportsto;

create table employee
(
    employeeid int primary key,
    employeename varchar(100)
) as node;

create table department
(
    departmentid int primary key,
    departmentname varchar(100)
) as node;

create table manager
(
    managerid int primary key,
    managername varchar(100)
) as node;

create table project
(
    projectid int primary key,
    projectname varchar(100)
) as node;

create table worksin as edge;

create table assignedto as edge;

create table reportsto as edge;

insert into employee
values
(1, 'Saravanan'),
(2, 'Yaathav'),
(3, 'Pranav'),
(4, 'Sash');

insert into department
values
(101, 'IT'),
(102, 'HR'),
(103, 'Finance');

insert into manager
values
(201, 'Kumar'),
(202, 'Swetha');

insert into project
values
(301, 'ERP'),
(302, 'Nature'),
(303, 'Payroll');

insert into worksin
(
    $from_id,
    $to_id
)
select
    e.$node_id,
    d.$node_id
from employee e, department d
where e.employeeid = 1
and d.departmentid = 101;

insert into assignedto
(
    $from_id,
    $to_id
)
select
    e.$node_id,
    p.$node_id
from employee e, project p
where e.employeeid = 1
and p.projectid = 301;

insert into reportsto
(
    $from_id,
    $to_id
)
select
    e.$node_id,
    m.$node_id
from employee e, manager m
where e.employeeid = 1
and m.managerid = 201;

INSERT INTO WorksIn ($from_id,$to_id)
SELECT
e.$node_id,
d.$node_id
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
