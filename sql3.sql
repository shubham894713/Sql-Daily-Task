-- order by

SELECT * FROM customer
-- ORDER BY address_id DESC;



ORDER BY address_id ASC;
select* from payment order by amount asc;

-- group by

select * from payment;
-- select staff_id, sum(amount) from payment
-- group by staff_id

-- select store_id from customer -- note:-- cannot use regular entry with group by
-- group by store_id;

-- select distinct store_id from customer;

-- group by se phele where use hoha or group by use hone k baad Having clause use hoga 

-- Having   clause 

select store_id , avg (address_id) from customer
group by store_id
having store_id>1;-- use all operators in having clause


select store_id , avg (address_id) from customer
where address_id>241
group by store_id
having store_id>1;


-- 
-- select * from customer;
-- select product_name , avg(quantity) as average from sales
-- group by product_name;













