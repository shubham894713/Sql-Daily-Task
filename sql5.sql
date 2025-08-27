-- select * from customer;
-- select payment from 

-- select * from t1
-- union 
-- select * from t2;

-- SELECT * FROM t1
-- UNION ALL
-- SELECT * FROM t2;

-- Full-Join

-- SELECT * FROM t1
-- left join t2 on t1.id= t2.id
-- union 
-- SELECT * FROM t1
-- right join t2 on t1.id=t2.id;
-- subquery
 
use sakila;
-- sub query
-- select * from employees;
-- select * from employees where manager_id in (select manager_id from employees where manager_id=1);
-- select employee_name from employees where manager_id=2;

-- select * from customer;
-- select * from customer where store_id=(select distinct store_id from customer where store_id=1);
-- select distinct store_id from customer where store_id=1;

-- select * from film;
-- select max(rental_rate) from film;
 -- select title,rental_rate from film where rental_rate = (select max(rental_rate) from film);

-- select * from payment;
-- select avg(amount) from payment;
-- select * from payment where amount > (select avg(amount) from payment);

-- find the film whose length is equal to minimum film length.
-- SELECT *FROM film;
-- SELECT *FROM film WHERE length = (SELECT MIN(length) FROM film);

-- find the customer who has made the maximum total payment;
-- select *
-- from customer
-- where customer_id  = (
--     select customer_id
--     from payment
--     group by customer_id
--     order by sum(amount) desc
--     limit 1
-- );

-- (format)select outer_col from (select innercol or all(*) from tbn where colname conditon value) as namefortable;
-- select amount from (select * from payment where amount > 10) as t1;
-- use sakila;

-- 1) find the second highest salary from employee table using subquery 
-- select max(salary) as second_highest_salary
-- from employee
-- where salary < (
--     select max(salary)
--     from employee
-- );
-- select * from employees;
--  select max(manager_id) from employees where manager_id <(select max(manager_id) from employees);

-- 2 list the titles of all films and the names of the actors who acted in them
-- select f.title, a.first_name, a.last_name
-- from film f
-- inner join film_actor fa on f.film_id = fa.film_id
-- inner join actor a on fa.actor_id = a.actor_id;

-- 3 find the names of customers and the titles of the films they rented
-- select c.first_name, c.last_name, f.title
-- from customer c
-- inner join rental r on c.customer_id = r.customer_id
-- inner join inventory i on r.inventory_id = i.inventory_id
-- inner join film f on i.film_id = f.film_id;

-- 4) show the names of stores and the cities they are located in 

-- select s.store_id, ci.city
-- from store s
-- join address a on s.address_id = a.address_id
-- join city ci on a.city_id = ci.city_id;

-- 5) find the names of staff members and the stores they work at

-- select st.first_name, st.last_name, st.store_id
-- from staff st;


-- 6) list all customers along with the total number of rentals they have made

-- select c.first_name, c.last_name, count(r.rental_id) as total_rentals
-- from customer c
-- left join rental r on c.customer_id = r.customer_id
-- group by c.customer_id, c.first_name, c.last_name;

--   find the sum off quantity per region
--  select * from sales;
 use sakila;
--  select region, sum(quantity) as total_quantity from sales group by region;

-- find highest region name based on quantity 
-- select region
-- from sales
-- group by region
-- having sum(quantity) = (
--     select max(total_quantity)
--     from (
--         select sum(quantity) as total_quantity
--         from sales
--         group by region
--     ) as t
-- );

-- find second highest region bsed on quantity 
-- select region
-- from sales
-- group by region
-- having sum(quantity) = (
--     select max(total_quantity)
--     from (
--         select sum(quantity) as total_quantity
--         from sales
--         group by region
--         having sum(quantity) < (
--             select max(total_quantity)
--             from (
--                 select sum(quantity) as total_quantity
--                 from sales
--                 group by region
--             ) as t1
--         )
--     ) as t2
-- );













 