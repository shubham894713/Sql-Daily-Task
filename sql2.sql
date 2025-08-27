-- 25-07-25
select now();
select curdate();
select sysdate();
select time('2025-07-25 10:51:28'); -- year month date hours min  sec time
select extract(year from now());
select extract(month from now());
select year(now());
select monthname(now());
select dayname(now());
select week(now());
select weekofyear(now());
select weekday(now());
select quarter(now());
select dayofyear(now());
select dayofweek(now());

-- artmatic on expression

select date_add(now(),interval 10 day);
select date_add(now(),interval 10 month);
SELECT DATEDIFF('2025-07-25', '2025-07-01');
SELECT TIMEDIFF('14:00:00', '12:30:00');
SELECT STR_TO_DATE('25-07-2025', '%d-%m-%Y');
SELECT DATE_FORMAT(NOW(), '%d-%m-%Y');
SELECT LAST_DAY(CURDATE());
select makedate(2025,30);
select maketime(10,5,6);


-- if else likee function




select * from customer;
select * from payment;
select max(amount) from payment;
select min(amount) from payment;
select avg(amount) from payment;
SELECT amount, IF(amount > 4.2, 'higher', 'lower') as category FROM payment;  -- if(condition,value1, value2)
select amount, 
case
 when amount  < 3.0 then 'lower'
 when amount  >=3.0 and amount <=5.0 then 'medium'
 else 'higher'
end as filter
from payment;
-- 
select amount, 
case
 when amount  < 3.0 then 'lower'
 when amount  >=3.0 and amount <=5.0 then 'medium'
end as filter
from payment;



