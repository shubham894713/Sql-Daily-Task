CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    PrerequisiteCourseID INT,
    FOREIGN KEY (PrerequisiteCourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Courses (CourseID, CourseName, PrerequisiteCourseID)
VALUES
    (1, 'Intro to Programming', NULL),
    (2, 'Data Structures', 1),
    (3, 'Algorithms', 2),
    (4, 'Databases', 1),
    (5, 'Advanced Databases', 4),
    (6, 'Computer Networks', NULL),
    (7, 'Operating Systems', 2),
    (8, 'Computer Architecture', 1),
    (9, 'Machine Learning', 3),
    (10, 'Artificial Intelligence', 3),
    (11, 'Deep Learning', 9),
    (12, 'Compiler Design', 7),
    (13, 'Cloud Computing', 6),
    (14, 'Cybersecurity Fundamentals', 6),
    (15, 'Blockchain Technology', 14);


select * from courses;

select c.courseid, c.coursename, prereq.coursename as Prerequisite_Course from courses c
left join courses prereq
    on c.prerequisitecourseid = prereq.courseid;
    
-- natural join : natural join works as a cross join
-- cross join is also called cartesian join.
#
-- inner join 

select a.actor_id, a.first_name, fa.film_id from actor as a 
join film_actor as fa where a.actor_id=fa.actor_id;

select a.actor_id, a.first_name, fa.film_id from actor as a 
inner join film_actor as fa where a.actor_id=fa.actor_id;

select a.actor_id, a.first_name, fa.film_id from actor as a 
inner join film_actor as fa  using (actor_id);

select * from film_actor;
select a.first_name, count(fa.film_id) from actor as a 
join film_actor as fa where a.actor_id=fa.actor_id
group by a.first_name;
 
 
 select * from actor;
 select * from film_actor;
 select * from film;
 
select act.actor_id, act.first_name,fa.film_id, film_title from actor as act
join film_actor as factor 
join film
where act.actor_id=fa.actor_id and fa.film_id=film.film_id ;
  


-- get the  city name and ditrict where ditrict do not have the noord keyword 
-- get the total number of cities present in each countries having the population greater than 1.5 lakh
-- get the district name which has more than 2 cities 

-- find the city name the country code and the country name where the country population is greater than 50000
-- get the district and the total population for each country .
-- get the total number of countires presemt in each continent having there indepemndence year is 1920.
-- get the avg surface area the total population avg life expentency and the total number of continent availabel for each region.