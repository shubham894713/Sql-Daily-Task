SELECT * FROM sakila.address;

-- relational operator--

select * from sakila.address
where city_id=300;

select * from sakila.address
where city_id>300;

select * from sakila.address
where city_id=300;

select * from sakila.address
where address_id<2;

select *from sakila.address
where city_id<=300; 

select * from sakila.address 
where city_id>=300;

select * from sakila.address
where address_id !=300;

-- between operatoor -------------------

select * from sakila.address
where city_id between 5 and 20;

-- in operator--

select 5 in (1,2,3,4,5) as re;

select * from sakila.address
where city_id in (5,6);

select * from sakila.address
where 20 in (address_id);

-- not in ---------------------------------

select * from sakila.address where address_id not in (select address_id from sakila.address where address_id !=1);


select * from customer where 20 in (address_id);

select * from customer where customer_id not between 20 and 30;

select * from customer where customer_id between 20 and 30;

select * from customer where customer_id in (5,10,20,15);

select * from customer where customer_id not in (5,10,20,15);

--       like operator ------


select * from customer where first_name like '%a%a%a%';
select * from customer;

-- String functions date time case function

-- Limit 

select * from customer
limit 5;

-- offset
select * from customer
limit 3 offset 5;

-- String Function
-- select concat('Shubham' , 'Maheshwari') as name;
--  select concat(first_name ,' ' , Last_name) as full_name from customer;
--  
-- Select lower(first_name) as name from customer;

select substr('shubham',2,5) as filter;
select left('shubham',3) as filter;
select right('shubham',3) as filter;

select * from customer;

select first_name from customer where first_name like 'a__';
-- select right(first_name, 2) from customer where first_name  like '%a%'

-- select locate('A', first_name),first_name from customer;
select substr(first_name,locate('A', first_name)+1,2) as filter from customer;


-- Assignment Question
-- find the customer with second highest address id 
SELECT * FROM customer WHERE address_id = (SELECT MAX(address_id) FROM customer WHERE address_id < (SELECT MAX(address_id) FROM customer));
-- find the top three customer on the basis of address id 

select * from customer
limit 3;
-- SELECT * FROM customer ORDER BY address_id DESC LIMIT 3;


-- 25/07/2025-- 
select now() as current_date;






