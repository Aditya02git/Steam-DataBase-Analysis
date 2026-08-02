-- Create Table --

DROP TABLE IF EXISTS steam_games;
CREATE TABLE steam_games (
    appid              INTEGER PRIMARY KEY,
    name               VARCHAR(150),
    release_date       VARCHAR(10),
    english             INTEGER,
    developer           VARCHAR(255),
    publisher           VARCHAR(150),
    platforms           VARCHAR(30),
    required_age        INTEGER,
    categories           VARCHAR(300),
    genres               VARCHAR(255),
    steamspy_tags        VARCHAR(100),
    achievements          INTEGER,
    positive_ratings      INTEGER,
    negative_ratings      INTEGER,
    average_playtime      INTEGER,
    median_playtime       INTEGER,
    owners                 VARCHAR(25),
    price                   DECIMAL(6,2)
);


SELECT * FROM steam_games
LIMIT 10;

SELECT COUNT(*) FROM steam_games;

-- Data Cleaning --

SELECT * FROM steam_games
WHERE 
appid IS NULL 
OR
name IS NULL 
OR
release_date IS NULL 
OR
english IS NULL 
OR
developer IS NULL 
OR
publisher IS NULL 
OR
platforms IS NULL 
OR
required_age IS NULL 
OR
categories IS NULL 
OR
genres IS NULL 
OR
steamspy_tags IS NULL 
OR
achievements IS NULL 
OR
positive_ratings IS NULL 
OR
negative_ratings IS NULL 
OR
average_playtime IS NULL 
OR
median_playtime IS NULL 
OR
owners IS NULL 
OR
price IS NULL;


-- Delete Null Rows --

-- since there is not any null value-> No Deletion

-- Data Exploration --

--how many games we have?

SELECT COUNT(*) as name FROM steam_games;

-- how many developers we have ?

SELECT COUNT(developer) FROM steam_games;

-- how many unique customer we have ?

SELECT COUNT(DISTINCT developer) FROM steam_games;

-- how many unique publishers we have ?

SELECT COUNT(DISTINCT publisher) FROM steam_games;

--how many genres we have?

SELECT COUNT(DISTINCT genres) FROM steam_games;


--DATA ANALYSIS & BUSINESS KEY PROBLEMS & ANSWERS

--1. List the 10 highest-priced games, showing name, developer, and price.

SELECT name, developer, price
FROM steam_games
ORDER BY price DESC
LIMIT 10;

--2. How many games were released each year?

SELECT SUBSTR(release_date, 1, 4) AS release_year, COUNT(*) AS game_count
FROM steam_games
GROUP BY release_year
ORDER BY release_year DESC;

--3. Find all free-to-play games published by "Valve".

SELECT name, release_date
FROM steam_games
WHERE price = 0 AND publisher = 'Valve';

--4. What's the average price of games, broken out by whether they support English or not?

SELECT english, ROUND(AVG(price), 2) AS avg_price, COUNT(*) AS n
FROM steam_games
GROUP BY english;

--5. Compute a "positivity ratio" (positive / (positive+negative)) for each game and find the top 10 most positively-reviewed games with at least 1,000 total ratings.

SELECT
    name,
    positive_ratings,
    negative_ratings,
    ROUND(1.0 * positive_ratings / (positive_ratings + negative_ratings), 4) AS positivity_ratio
FROM steam_games
WHERE (positive_ratings + negative_ratings) >= 1000
ORDER BY positivity_ratio DESC
LIMIT 10;

--6. Which developers have released more than 20 games? List developer and game count, sorted descending.

SELECT developer, COUNT(*) AS games_released
FROM steam_games
GROUP BY developer
HAVING COUNT(*) > 20
ORDER BY games_released DESC;

--7.Bucket games into price tiers (Free / Budget <$5 / Mid $5-20 / Premium >$20) and count games + average positive_ratings per tier.

SELECT
    CASE
        WHEN price = 0 THEN 'Free'
        WHEN price < 5 THEN 'Budget'
        WHEN price <= 20 THEN 'Mid'
        ELSE 'Premium'
    END AS price_tier,
    COUNT(*) AS game_count,
    ROUND(AVG(positive_ratings), 1) AS avg_positive_ratings
FROM steam_games
GROUP BY price_tier
ORDER BY avg_positive_ratings DESC;

--8. Which platform combination (platforms field) is most common, and what's the average price for each?

SELECT platforms, COUNT(*) AS n, ROUND(AVG(price), 2) AS avg_price
FROM steam_games
GROUP BY platforms
ORDER BY n DESC;

--9. Find every game tagged with the "Indie" genre AND the "Co-op" category.

SELECT name, genres, categories
FROM steam_games
WHERE genres LIKE '%Indie%' AND categories LIKE '%Co-op%';

--10. Rank games within each publisher by positive_ratings (highest first) and return each publisher's #1 game — i.e. their "flagship" title. Only include publishers with 5+ games.

WITH ranked AS (
    SELECT
        name,
        publisher,
        positive_ratings,
        COUNT(*) OVER (PARTITION BY publisher) AS publisher_game_count,
        RANK() OVER (PARTITION BY publisher ORDER BY positive_ratings DESC) AS rnk
    FROM steam_games
)
SELECT publisher, name AS flagship_title, positive_ratings
FROM ranked
WHERE rnk = 1 AND publisher_game_count >= 5
ORDER BY positive_ratings DESC
LIMIT 20;


	