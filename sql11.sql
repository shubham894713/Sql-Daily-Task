use world;
select * from city;
select * from country;

-- get the  city name and ditrict where ditrict do not have the noord keyword  

select name, district from city
where district not like '%noord%';

-- get the total number of cities present in each countries having the population greater than 1.5 lakh

select countrycode, count(name) from table where population>150000 group by countrycode

-- get the district name which has more than 2 cities 
SELECT district, COUNT(city) AS total_cities
FROM city
GROUP BY district
HAVING COUNT(city) > 2;



-- find the city name the country code and the country name where the country population is greater than 50000
select ci.name, 
       co.code, 
       co.name 
from city ci
join country co 
    on ci.CountryCode = co.Code
where co.Population > 50000;

-- get the district and the total population for each country .

SELECT co.Name,
       ci.District,
       sum(ci.Population) as totalpopulation
from city ci
join country co 
    on ci.CountryCode = co.code
group by co.name, ci.District
order by co.name, ci.District;

-- get the total number of countires present in each continent having there indepemndence year is 1920.
 select continent ,count(*) as totalcountries
 from country
 where indepyear = 1920
 group by continent;
 
 -- get the avg surface area the total population avg life expentency and the total number of continent available for each region. 
select region, 
       avg(surfacearea) as avg_surfacearea,
       sum(population) as total_population,
       avg(lifeexpectancy) as avg_lifeexpectancy,
       count(*) as total_countries
from country
group by region;

 -- focus on self join and outer join and left join 
 
 
 -- General function(FLOW CONTROL FUNCTION)
 
--  select code, name ,if (name="Aruba","terror country","hello") indepyear from country;
  
--  select code, name ,if (name="Aruba","terror country",if(name="Angola","Terrorirst","Tourism")) ,indepyear from country;
   
   -- CASE
			#when condition then expression
            #when conditon then express2
            #else expression
		#end
 
 
  select code, name,
	case 
		when name="Aruba" then "terror country"
        when name ="Angola" then "terrorist"
        else "Tourism"
        end as "status"
        from country;
			
 -- Question. Agar apki country ka naam A se start hoga 
  -- let start with S 
  -- else country with another name using case
  
  select 
    name as country_name,
    case 
        when name like 'A%' then ' A'
        when name like 'S%' then ' S'
        else 'Other'
    end as country_category
from country;

 
 select name,indepyear,ifnull(indepyear,0)  from country;
 select count(indepyear),count(ifnull(indepyear,0)) from country;
 -- nullif: NULLIF(expr1,expr2)

-- Returns NULL if expr1 = expr2 is true, otherwise returns expr1. This is the same as CASE WHEN expr1 = expr2 THEN NULL ELSE expr1 END.

-- The return value has the same type as the first argument.

select name, continent, nullif(length(name), length(continent)) from country;

select * from country;

select name,population,
	case 
		when population>200000 then "Developed country"
        when population>100000 then "Devloping country"
    else "Under Develped"
    end as "countryStatus"
	from country;

--  Subquery
use world;
select * from city;
select name,population from city where name="Kabul";
 
 select name,population from city where population>1780000;
 
 -- subquery how to use it 
   select name,population from city where population>(select population from city where name="Batna");

  select name,population from city where population>(select population from city where name="Amsterdam");
 
 -- now get the name of city where the district is same as of the district for city is amsterdam
 select district from city where name="Amsterdam";
 select name,district from city where district ="Noord-Holland";
 
  select name,district from city where district=( select district from city where name="Amsterdam");
 
 # country table
 -- get the country code and the country name where the continent matches with the continent of the country albania
 -- get the continent the name of the country where the life expentency matches with the life expentency if the country with trhe cook island
 -- get the country code and the continent an gnp value for the countries where the region does nto match wtih the region of the country name is benin
 #QUE-1 get the country code and the country name where the continent matches with the continent of the country albania
select * from country;
select code, name from country;

select code, name from country
where continent = (
    select continent
    from country
    where name = 'Albania'
);

#QUE-2 -- get the continent the name of the country where the life expentency matches with the life expentency if the country with trhe cook island
select continent, name
from country
where lifeexpectancy = (
    select lifeexpectancy
    from country
    where name = 'Cook Islands'
);

#QUE--3 get the country code and the continent an gnp value for the countries where the region does nto match wtih the region of the country name is benin
select code, continent, gnp from country
where region <> (
    select region
    from country
    where name = 'Benin'
);

-- nested query/subquery
-- single row subquery

-- multi row subquery 
 -- I need to get the country name and the population for all the countries available in the continent name as europe
 #(multi row subquery mai > , < ,<=,>= nhi lag skta  )
--  select name ,population ,continet from country where name_const()
 
 select name,continent from country where continent="Europe";
 
 -- multi row subquery()
select name,population,continent from country
 where name in (select name from country continent="Europe");
 
-- I need to get the country name and the country code where the life expentency match with the life expentency of the country code as bahamas 

select code, name from country
where lifeexpectancy = (
    select lifeexpectancy
    from country
    where name = 'bahamas'
);

use sakila;
 -- find the payment id the customer name and the amount where the amount is same  as of the payment id 
 
 select amount from payment where payment_id=5;
 select payment_id , customer_id, amount from payment
 where amount =(select amount from payment where payment_id=5);


 select payment_id , customer_id, amount from payment
 where amount in (select amount from payment where payment_id=2 or payment_id=3);
 
 
 select payment_id , customer_id, amount from payment
 where amount =any (select amount from payment where payment_id=2 or payment_id=3);
 
 
  # >any: The minimum value of subquery
 select payment_id , customer_id, amount from payment
 where amount >any (select amount from payment where payment_id=2 or payment_id=3);
 
 
   # <any: The minimum value of subquery
 select payment_id , customer_id, amount from payment
 where amount <any (select amount from payment where payment_id=2 or payment_id=3);
 
 
   # <=any: The minimum value of subquery
 select payment_id , customer_id, amount from payment
 where amount <=any (select amount from payment where payment_id=2 or payment_id=3);
 
 
   # =any: The minimum value of subquery
 select payment_id , customer_id, amount from payment
 where amount =any (select amount from payment where payment_id=2 or payment_id=3);
 
   # >all: The minimum value of subquery
 select payment_id , customer_id, amount from payment
 where amount >all (select amount from payment where payment_id=2 or payment_id=3);
 
    # <all: The minimum value of subquery
 select payment_id , customer_id, amount from payment
 where amount <all (select amount from payment where payment_id=2 or payment_id=3);
 
 -- use world;
--  select * from world.country
 -- get the name of the country whose population is greaterr than the population among the continent name is north america.
 
 select Name from country where Population > all (
  select Population from countrywhere Continent = 'North America');
  
  -- get the country code the name of the country whose life expentrncy is same as for the country europe
 select code, name from country
where lifeexpectancy = (select lifeexpectancy from country where continent = 'Europe'
);
  -- get the name and the continent for the countries who have got there independence near by the independence year of the country from asia 
select name, continent from country
where indepyear in (select indepyear from country where continent = 'Asia');
-- 

select continent,count(*) from world.country
where indepyear >any (select indepyear from world.country where continent = 'Asia')
and continent!="asia"
group by continent;

select * from world.country order by name;

select * from world.country order by region , surfacearea;

select * from world.country order by region desc , surfacearea asc;


select name, population ,(select population from world.country where name="Anguilla")
from world.country;

-- correlated queries padna hai(check vedio) 
-- DQL(80% QUESTION INTERVIEW MAI QUESTION YHI SE AENGE )
