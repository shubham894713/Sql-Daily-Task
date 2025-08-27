-- Table--1
 
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);

-- Create Students table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Age INT,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);


INSERT INTO Departments (DepartmentID, DepartmentName)
VALUES
    (1, 'Computer Science'),
    (2, 'Mathematics'),
    (3, 'Physics');
   
   
   
INSERT INTO Students (StudentID, StudentName, Age, DepartmentID)
VALUES
    (101, 'Alice', 20, 1),
    (102, 'Bob', 21, 2),
    (103, 'Charlie', 22, 1),
    (104, 'Diana', 23, 3),
    (105, 'Evan', 20, NULL); -- Evan has no department assigned
   
select * from Students;
select * from Departments;

select s.studentid, s.studentname,  d.departmentname
from students as s join departments as d
  where s.departmentid = d.departmentid;
  
-- Create table
create table employees81 (
    eid int primary key, 
    ename varchar(20), 
    manager_id int
);

-- Insert values
insert into employees81 values
(10, 'yash', null),
(11, 'aman', 12),
(12, 'naina', 10),
(13, 'happy singh', 11);

-- View data
select * from employees81;

-- Self join to get employee with their manager
select 
    e.eid as Employee_ID,
    e.ename as Employee_Name,
    mgr.ename as Manager_Name
from employees81 e
join employees81 mgr
    on e.manager_id = mgr.eid;

-- select e.id,e.name,e.managerid,mgr.ename from employee as e join employee as mgr where e.managerid=mgr.eid; 