-- use sakila;
-- show tables;
-- -- select count(address_id),count(address2) from address;
-- select * from address;
-- select count(address_id),count(address2),count(*) from address;

-- select * from address;

-- drop table product;
-- drop table orders;


create table product(id int, pname varchar(20), amount int);
insert into product values(10,"laptop",199),(11,"TV",200),(12, "watch",300);

create table orders(id int, pname varchar(20), productid int);
insert into product values(888,"jaipur",10),(889,"Pune",11),(890, "himachal",15),(891, "J&K",300);

select * from product;
select * from orders;

-- select col1 , col2 ..... from table join table2 condition

-- inner join
-- SELECT prod.id, prod.pname, prod.amount, ord.productid, ord.oid, ord.location FROM product AS prod 
-- JOIN orders AS ord ON prod.id = ord.productid;


-- select ord.oid, ord.location, ord.productid from orders as ord;

use sakila;
-- film table has film_id ( primary key)
select * from film;
select * from film_actor;
select * from actor;
select count(film_id),count(distinct film_id) from film_actor;

desc film;
desc film_actor;

select f.film_id, f.title, f.release_year from film as f
join film_actor as fa
where f.film_id = fa.film_id;


select * from actor;

