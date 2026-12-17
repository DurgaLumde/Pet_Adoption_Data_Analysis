-- Pet Adoption Data Analysis Using SQL --

/*Objective :
The main objective of this project is to analyze pet adoption data using SQL and extract useful insights
about *pets, adoption fees, shelters, applications, and adoption patterns*.
The project focuses on using different SQL concepts such as
*WHERE, aggregate functions, GROUP BY, ORDER BY, HAVING, JOINs, subqueries,and window functions*.*/

create database pet_adoptions;
use pet_adoptions;
select * from pet_adoption_data;
select * from pet_adoption_related_dataset;




-- KPI --
#1. Total Pets: 2007.
#2. Adopted Pets: 929.
#3. Adoption Rate: 46.3%.
#4. Total Applications: 15,153.
#5. Average Adoption Fee: 249.14.

-- Basic Queries --
#Q1.Display All pets that are Dogs and Weight more than 10kg .
select PetID , Breed , weightkg 
from pet_adoption_data
where PetType = 'DOg'
and weightkg >10 ;

#Q2. Find pets whose adoptionfee is between 100 and 300 , and display then from Highest to lowest fee.
select PetID , PetType , Breed , AdoptionFee
from pet_adoption_data
where AdoptionFee between 100 and 300 
order by AdoptionFee desc;

#Q3. Find the total, average, minimum and maximum adoption fee.
select 
sum(AdoptionFee) as total_adoption_fee,
AVG(AdoptionFee) as average_adoption_fee,
max(AdoptionFee) as maximum_adoption_fee,
min(AdoptionFee) as minimun_adoption_fee
from pet_adoption_data;

#Q4.Count the number of pets for each PetType.
select PetType , count(*) As total_pets 
from pet_adoption_data
group by PetType 
order by total_pets desc ;

#Q5.Find all pets that are vaccinated, healthy and have a high adoption likelihood. Concepts.
select PetId , PetType , Breed , Vaccinated , HealthCondition, AdoptionLikelihood
from pet_adoption_data
where Vaccinated = 1 
and HealthCondition = 0 
and AdoptionLikelihood = 1 ;



