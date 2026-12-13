
-- STEP 1: Create the Marine Observation Table

CREATE TABLE IF NOT EXISTS marine_observation (
    observation_id INT PRIMARY KEY,
    animal_name TEXT NOT NULL,
    animal_group TEXT NOT NULL,
    habitat TEXT NOT NULL,
    depth_m REAL NOT NULL,
    estimated_weight_kg REAL NOT NULL
);


-- Insert 8 Sample Marine Life Records

INSERT INTO marine_observation VALUES
(1, 'Blue Whale', 'Mammal', 'Open Ocean', 100, 120000),
(2, 'Great White Shark', 'Fish', 'Coastal Waters', 30, 1100),
(3, 'Green Sea Turtle', 'Reptile', 'Coral Reef', 15, 180),
(4, 'Bottlenose Dolphin', 'Mammal', 'Open Ocean', 20, 300),
(5, 'Clownfish', 'Fish', 'Coral Reef', 8, 0.25),
(6, 'Giant Manta Ray', 'Fish', 'Open Ocean', 35, 1200),
(7, 'Giant Pacific Octopus', 'Mollusc', 'Seafloor', 25, 15),
(8, 'Emperor Penguin', 'Bird', 'Polar Ocean', 50, 30);


-- STEP 2: Explore the Table

SELECT * FROM marine_observation;


-- STEP 3: Find Unique Animal Groups

SELECT DISTINCT animal_group
FROM marine_observation;

-- Count Unique Animal Groups

SELECT COUNT(DISTINCT animal_group) AS unique_animal_groups
FROM marine_observation;


-- STEP 4: Count Marine Observations

-- Count All Observations

SELECT COUNT(observation_id) AS total_observations
FROM marine_observation;

-- Count Open Ocean Observations

SELECT COUNT(observation_id) AS open_ocean_observations
FROM marine_observation
WHERE habitat = 'Open Ocean';


-- STEP 5: Calculate Total Weight and Average Depth

-- Calculate Total Estimated Weight

SELECT SUM(estimated_weight_kg) AS total_weight_kg
FROM marine_observation;

-- Calculate Average Observation Depth

SELECT AVG(depth_m) AS average_depth_m
FROM marine_observation;


-- STEP 6: Combine Aggregate Functions

SELECT
    COUNT(observation_id) AS total_observations,
    COUNT(DISTINCT animal_group) AS unique_animal_groups,
    SUM(estimated_weight_kg) AS total_weight_kg,
    AVG(depth_m) AS average_depth_m
FROM marine_observation;


-- STEP 7: Run and Explore

-- Example: Add a New Marine Animal

INSERT INTO marine_observation VALUES
(9, 'Hammerhead Shark', 'Fish', 'Open Ocean', 60, 230);

-- Display Updated Records

SELECT * FROM marine_observation;

-- Run Aggregate Queries Again

SELECT
    COUNT(observation_id) AS total_observations,
    COUNT(DISTINCT animal_group) AS unique_animal_groups,
    SUM(estimated_weight_kg) AS total_weight_kg,
    AVG(depth_m) AS average_depth_m
FROM marine_observation;
