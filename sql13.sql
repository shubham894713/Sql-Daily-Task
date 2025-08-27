-- Table creation(DQL) DML

use sakila;
-- object -- int float double , string [varchar, char]

create table studentaccess(id int, sname varchar(10));

insert into studentaccess values(9,'abc');
insert into studentAccess (id,name) values(19,'abc');-- method 2 use as always 
select * from studentaccess;


-- problem

insert into studentAccess values(11);

-- solution

insert into studentAccess(id) values(22);
insert into studentAccess(sname) values('yash');
select * from studentAccess;  

-- drop table studentAccess;
-- create table studentAccess( id int, sname varchar(10));

-- dml (update)

update studentAccess set sname='raj';-- (complete rows mai affect krega)
update studentAccess set sname='Abhishek' where id=22; -- (particular table mai change krna hai)

select * from studentAccess;


create table studentAccess(id int, sname varchar(10)); -- ddl
insert into studentAccess(id,sname) values (21,'aman');
insert into studentAccess(id,sname) values (23,'naina');

select * from studentAccess;

delete from studentAccess;

delete from studentAccess where id between 20 and 22;

-- Merge 
--  MERGE statement is a Data Manipulation Language (DML) command that allows for the conditional insertion, updating, or deletion of rows

-- merge  into table using referencetable 
-- when condition then statement (insert/update/delete) 

truncate table studnetaccess;
select * from studentaccess;  -- drop table + recreate

create table test18(id tinyint);
insert into test18 values(10);
insert into test18 values(-128);
insert into test18 values(-129); -- tiny int stores 1 byte (size is smaller 1 byte -128 to 127) 

select * from tiny18;



create table test18(id tinyint unsigned); -- all number positive (255) 
insert into test18 values(10);
insert into test18 values(-128);


-- small int(4 byte), medium int(8), big int()

-- | Data type         | Storage | Range (SIGNED)                                          | Range (UNSIGNED)                |
-- | ----------------- | ------- | ------------------------------------------------------- | ------------------------------- |
-- | **TINYINT**       | 1 byte  | -128 to 127                                             | 0 to 255                        |
-- | **SMALLINT**      | 2 bytes | -32,768 to 32,767                                       | 0 to 65,535                     |
-- | **MEDIUMINT**     | 3 bytes | -8,388,608 to 8,388,607                                 | 0 to 16,777,215                 |
-- | **INT / INTEGER** | 4 bytes | -2,147,483,648 to 2,147,483,647                         | 0 to 4,294,967,295              |
-- | **BIGINT**        | 8 bytes | -9,223,372,036,854,775,808 to 9,223,372,036,854,775,807 | 0 to 18,446,744,073,709,551,615 |

-- ddl statement with constraints 

use sakila;
create table test1(id int, salary int);
-- create table test1(id int, salary int not null);
insert into test1 value(10,900);
insert into test1 value(11,null);
insert into test1 value(null,1881);

select * from test1;

-- Default constraints  
create table test2(id int default 0, salary int not null);
insert into test2 value(10,900);
insert into test2(salary) value(1881);

select * from test2;

-- unique constraints
 create table test3(id int, salary int default 100 unique);
insert into test3 values(10,900);
insert into test3 values(11,900);  --  error here
insert into test3 (id) value(199999991);

insert into test3(id) values(20012);
select * from test3;

-- primary constraints 

create table test4(id int primary key, salary int);
insert into test4 values(10,900);
insert into test4 values(10,90012);  -- error here 
insert into test3(id) values(null); -- error  

-- Foreign Key 

create table courses1(course_id int, cname varchar(20));
insert into courses1 values(10,'DSA'),(11,'python');
select * from courses;


create table studentinfo (sid int primary key, sname varchar(20),
courseid int,
 foreign key (course_id) references courses(course_id));

insert into studentinfo values(1,'tushar',10);
insert into studentinfo values(2,'aman',11);
insert into studentinfo values(3,'amann',13);


select * from studentinfo;

-- 2  table column ke combinatin ko ek primary key or ek aise table bna usme foreign key ho

drop table if exists order_details;
drop table if exists orders;

-- 1st Table: orders
create table orders (
    order_id int not null,
    product_id int not null,
    quantity int,
    primary key (order_id, product_id)   -- primary key
);

-- 2nd Table: order_details
create table order_details (
    order_id int not null,
    product_id int not null,
    price decimal(10,2),
    foreign key (order_id, product_id) references orders(order_id, product_id)
);





