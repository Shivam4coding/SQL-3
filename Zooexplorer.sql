/*
1) Add the activity details.
   a) Mention the topic as "SQL Aggregate Functions".
   b) Mention the activity name as "Zoo Explorer".

2) Create the zoo animal table.
   a) Use `CREATE TABLE IF NOT EXISTS` to create the table safely.
   b) Add columns for animal ID, name, species, age, and weight.
   c) Use `PRIMARY KEY` for unique animal IDs.
   d) Use `NOT NULL` to require important values.

3) Insert animal records.
   a) Add sample animals such as Lion, Tiger, Elephant, and Panda.
   b) Store each animal’s species, age, and weight.

4) Display all zoo animals.
   a) Use `SELECT *` to view every row and column in the table.

5) Use `DISTINCT`.
   a) Display species values including repeats.
   b) Use `SELECT DISTINCT` to show each species only once.
   c) Use `COUNT(DISTINCT species)` to count unique species.

6) Use `COUNT()`.
   a) Count the total number of animals.
   b) Use `WHERE age_years > 5` to count older animals.

7) Use `SUM()` and `AVG()`.
   a) Use `SUM(weight_kg)` to find the total animal weight.
   b) Use `AVG(age_years)` to find the average animal age.

8) Combine aggregate functions.
   a) Count all animals and unique species.
   b) Find total weight and average age.
   c) Display all summary values in one result.
*/

CREATE TABLE IF NOT EXISTS zoo_animals (
      animal_id INT PRIMARY KEY,
      name TEXT NOT NULL,
      species TEXT NOT NULL,
      age_years INT NOT NULL,
      weight_kg REAL NOT NULL);


INSERT INTO zoo_animals VALUES
(1, 'Lion', 'Big Cat', 5, 190),
(2, 'Tiger', 'Big Cat', 3, 220),
(3, 'Elephant', 'Pachyderm', 12, 4500),
(4, 'Giraffe', 'Ungulate', 7, 800),
(5, 'Penguin', 'Bird', 2, 5.5),
(6, 'Panda', 'Bear', 6, 99.5),
(7, 'Cheetah', 'Big Cat', 4, 55.5),
(8, 'Rhino', 'Pachyderm', 9, 23000.9);

select * from zoo_animals;

------select species from zoo_animals-------

select species from zoo_animals;

-----Select distinct species from zoo_animals-------

select distinct species from zoo_animals;

-----Count distinct species from zoo_animals-------

select count(distinct species) as unique_species_count from zoo_animals;

-----Count total animals from zoo_animals-------

select count (animal_id) as total_animals from zoo_animals;

-----Count animals older than 5 years from zoo_animals-------


select count(animal_id) as older_than_5_years from zoo_animals where age_years > 5;

-----Sum of weight from zoo_animals-------

select sum(weight_kg) as total_weight from zoo_animals;

-----Average age from zoo_animals-------

select avg(age_years) as average_years from zoo_animals;

-----Combine aggregate functions from zoo_animals-------

select count(animal_id) as total_animals,
         count(distinct species) as unique_species,
         sum(weight_kg) as total_weight,
         avg(age_years) as average_age from zoo_animals;

