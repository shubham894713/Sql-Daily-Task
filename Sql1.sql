show tables;
use sakila;
-- selelct col1,col2 from tbn (table name);

describe customer;
select customer_id, first_name,email from customer;
select * from customer;

-- arthmatic operators -- + - * / // % **

select 12+4 as result ;
-- select 12//3 as div1; -- it is not allowed
SELECT 12 - 4 AS subtraction;
SELECT 12 * 4 AS subtraction;
SELECT 12 / 4 AS subtraction;

SELECT customer_id + 1 AS new_customer_id, first_name, email FROM customer;
-- logical operator and or not 

SELECT * FROM customer where customer_id=1;
SELECT * FROM customer;


SELECT * FROM customer where store_id=1 and active=0;
SELECT * FROM customer where store_id=1 and active=0;
SELECT * FROM customer where not store_id=2;
SELECT * FROM customer where not (store_id=2 or store_id=1);

show tables;
SELECT * FROM film_actor;
SELECT * FROM film_actor where film_id=3 or film_id=47;

SELECT * FROM film_actor where actor_id=1 and film_id=23;
