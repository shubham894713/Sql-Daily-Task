USE sakila;

SELECT *
FROM actor
WHERE first_name LIKE '%a';
 -- len function gives you the size in bytes 
 -- char_length: number of character  
-- concat_ws: concat with seprator
-- SELECT 
--     first_name,
--     SUBSTR(first_name, 3) AS substring_from_3,
--     last_name,
--     CONCAT('Mr. ', first_name, ' ', last_name) AS full_name_with_title,
--     CONCAT_WS('_', 'Mr', first_name, last_name) AS full_name_with_underscores
-- FROM actor;

select first_name, substr( first_name,2,3) from actor;

--  
-- select first_name, locate("E", first_name ) from actor;
select first_name, locate("E", first_name,5 ) from actor;
-- 
select first_name, instr("E", first_name ) from actor;

-- 
 select first_name, locate("E", first_name,5 ),replace(first_name,"E", "-") from actor;
 
--
select char_length(trim('  hey  ') ); 
-- 
SELECT TRIM(LEADING FROM '   hey');

-- scalerfunction: apply on 1 row => return 1 row
-- multiple row function: apply on multiple columns and return  1 ore more rows as output
-- Aggregate function: function, perform calcutltion over the rows 
-- min max sum count 


select * from payment;

select count(amount),sum(amount),avg(amount) from payment;

select count(amount),sum(amount),avg(amount) from payment;

select * from payment where customer_id=1;

select count(amount),sum(amount),avg(amount) from payment where customer_id=1;

select count(amount) as totaltransaction,
sum(amount),avg(amount)as avgamount from payment 
		where customer_id=1;

-- group by: collection of similar values

SELECT 
    customer_id, 
    COUNT(amount) AS total_payments, 
    SUM(amount) AS total_amount, 
    MAX(amount) AS max_payment, 
    MIN(amount) AS min_payment
FROM payment
GROUP BY customer_id;

-- get the total of numbers customer serve staff id 1
select * from customer;
select * from payment;
select sum(amount) AS total_amount
from payment
where staff_id = 1;

-- get the total amt and avg amt spend by customer id 5.
select * from customer;
select sum(amount) as total_amount, avg(amount) as avg_amount
from payment
where customer_id = 5;

  
-- get the total amt spend and maximum amt spend in the month of may.

select sum(amount) as total_amount,max(amount) as max_amount from payment
where month(payment_date) = 5;

-- get the number of transaction and the avg transaction amount done for each month 

select monthname(payment_date) as month_name,count(*) as total_transactions, avg(amount) as avg_transaction_amount from payment
group by month(payment_date), monthname(payment_date);

--  learning assignment

-- what is sql and its features.
-- what is dbms  and what is rdbms.
-- revise:date functions.

# round ,truncate, mod ,pwr (numeric function)

select 10.5 , round(10.4),round(10.46,1) , round(42.58,-1), round(46.58,-1);

select round(46.58, -2);

# truncate
select truncate(76.35,1), round(76.35,1),round(76.3,1) ;

# mod
select truncate(76.35,1), round(76.35,1),round(76.3,1) , mod(13,3), pow(2,3),
floor(5.9999),ceil(2.001);

-- string function, number functions
#
-- date function : get the data from the date
select curdate(),curdate(),current_timestamp(),now();
-- adddate(col,3) 
select now(), adddate( now(),20),adddate(now(),interval 2 hour);
-- month, week 
select now(), weekofyear(now());

# important jo yaad karne  hai 
-- adddate , year , now(), month , extract, date_format, datediff
select now(), extract(hour from now());

select now(),date_format(now(),'Year is %Y Month is %M');

-- where clause, operator like , in, between
-- and or not 
-- function, string function, number, date(scaler function)
#
-- aggregate function  (multi-row functions), max,min,avg,sum

use sakila;

select count(amount) from payment where amount=2.99;
select count(amount) from payment where amount=0.99;

select amount, count(amount),count(payment_id) from payment group by amount;

select staff_id, sum(amount) as total_payment from payment group by staff_id;

select * from payment;

select customer_id, sum(amount) as total_payment from payment group by customer_id;

select customer_id ,sum(amount) from payment where customer_id >3 group by customer_id;

select customer_id , sum(amount) from payment where sum(amount)> 100 group by customer_id;

# Having

select customer_id ,sum(amount) from payment group by customer_id 
having sum(amount)>100;

 -- I need to get that particular customer and amount spend in the month of june where the total payment exceeds amount 50. 
 select 
    customer_id, 
    sum(amount) as total_payment
from payment
where month(payment_date) = 6
group by customer_id
having sum(amount) > 50;

 
 -- multi group by
 
 select customer_id, amount, count(amount) from  payment group by customer_id, amount;
 
 select * from payment;
 
 #har customer har month kitna spend kiya 
 
 select customer_id, month(payment_date),  sum(amount) from payment group by month(payment_date)

 -- get the avg amount spended in each month by the staff
 
 
 -- d/f b/w where and having clause
 -- distinct vs group by
 -- what is sql and  type of sql language 
 
 -- test upto group by 
 
 