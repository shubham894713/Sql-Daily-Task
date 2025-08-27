-- Joins 

create table t1(id int);
insert into t1(id) values(1),(2),(3),(4),(5);
create table t2(id int);
insert into t2(id) values(1),(2),(1),(3),(4);

insert into t2(id) values(null);

select * from t1;
select * from t2;

-- select col1,col2 form left table 
-- inner join right_table on lefttable.colname= righttable,colname

-- select * from t1  
-- inner join t2 on t1.id=t2.id;
use sakila;
select * from customer;
select * from payment;

SELECT a.first_name, b.amount,c.address
FROM customer a
INNER JOIN payment b ON a.customer_id = b.customer_id
INNER JOIN address c ON a.address_id = c.address_id;

-- Task -29-07-25

-- list all film with their language name get all staff members with their store name display all inventory item with film title

-- list all address wtih their city name 

-- list all tilm with their actor and language 

-- display staff detail with store address city and country 

select * from customer;

SELECT f.film_id, f.title, l.name 
FROM film f
JOIN language l ON f.language_id = l.language_id;

SELECT s.staff_id, s.first_name, s.last_name, st.store_id
FROM staff s
JOIN store st ON s.store_id = st.store_id;

SELECT s.staff_id, s.first_name, s.last_name, st.store_id, a.address
FROM staff s
JOIN store st ON s.store_id = st.store_id
JOIN address a ON st.address_id = a.address_id;

SELECT i.inventory_id, f.title
FROM inventory i
JOIN film f ON i.film_id = f.film_id;


SELECT s.staff_id, s.first_name, s.last_name, a.address, c.city, co.country
FROM staff s
JOIN store st ON s.store_id = st.store_id
JOIN address a ON st.address_id = a.address_id
JOIN city c ON a.city_id = c.city_id
JOIN country co ON c.country_id = co.country_id;

-- left join


select * from t2;
select * from t1
left join t2 on t1.id = t2.id;
delete from t1 where id = null;

 -- Right join 
 insert into t2(id) 
 select * from t1
 right join t2 on t1.id=t2.id;
 
 
 -- task 
 
 SELECT 
    c.first_name, 
    c.last_name, 
    p.amount, 
    r.rental_id
FROM customer c
LEFT JOIN payment p ON c.customer_id = p.customer_id
LEFT JOIN rental r ON p.rental_id = r.rental_id;

-- Task 30-07-25
-- List all customers with rental and payment details, including customers with no rentals.
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    r.rental_id,
    r.rental_date,
    p.payment_id,
    p.amount,
    p.payment_date
FROM customer c
LEFT JOIN rental r ON c.customer_id = r.customer_id
LEFT JOIN payment p ON r.rental_id = p.rental_id;


-- Find all films, then join them with inventory items and their rental details. Display films even if they have no inventory or rentals.
SELECT 
    f.film_id,
    f.title,
    i.inventory_id,
    r.rental_id,
    r.rental_date
FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
LEFT JOIN rental r ON i.inventory_id = r.inventory_id;

-- Display customers, their rental count, and total payment amount.
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT r.rental_id) AS rental_count,
    SUM(p.amount) AS total_payment
FROM customer c
LEFT JOIN rental r ON c.customer_id = r.customer_id
LEFT JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- List all staff members with their payment amounts. Display all payments even if the staff record is missing.
SELECT 
    p.payment_id,
    p.amount,
    p.payment_date,
    s.staff_id,
    s.first_name,
    s.last_name
FROM payment p
LEFT JOIN staff s ON p.staff_id = s.staff_id;

-- cross join
 select count(t1.id) from t1
 cross join t2;
 
select * from t1;
select * from t2;

-- Task 
-- dispaly all possible actors and languages using cross join

SELECT 
    a.actor_id,
    a.first_name,
    a.last_name,
    l.language_id,
    l.name
FROM actor a
CROSS JOIN language l;

-- Self Join

SELECT * FROM employees;
select e1.employee_name,e2.employees_name as manager from employees e1
left join  employees e2 on e1.employee_id=e2.manager_id;

