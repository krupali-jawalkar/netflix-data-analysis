--Business Problems and Solutions

SELECT * FROM Netflix

------------------------------------------------------------------------------------------------

--1. Count the Number of Movies vs TV Shows

SELECT Count(*),
type
FROM Netflix
GROUP BY type

------------------------------------------------------------------------------------------------

-- 2. Find the Most Common Rating for Movies and TV Shows

SELECT type,
rating
From
(
	SELECT  
	type,
	rating,
	count(*)AS total_count,
	RANK() OVER(PARTITION BY type ORDER BY COUNT(*) DESC) AS RANKING 
	FROM Netflix
	GROUP BY type, rating 
-- Order by type
) AS T1

WHERE RANKING = 1

-- RANK() : It ranks ratings inside each type based on their count.
-- PARTITION BY "type"
-- This means: Ranking happens separately for Movies and TV Shows
-- ORDER BY COUNT(*) DESC
-- Ranking is based on highest count first.

------------------------------------------------------------------------------------------------

-- 3. List All Movies Released in a Specific Year (e.g., 2020)

SELECT * FROM Netflix
WHERE release_year = 2020
AND type = 'Movie'

------------------------------------------------------------------------------------------------

-- 4. Find the Top 5 Countries with the Most Content on Netflix

SELECT TOP 5 value AS country,
COUNT(*) as total_content
FROM Netflix
CROSS APPLY STRING_SPLIT(country, ',')
-- WHERE country IS NOT NULL
GROUP BY value
ORDER BY total_content DESC

SELECT value as new_country
FROM Netflix
CROSS APPLY STRING_SPLIT(country, ',')

------------------------------------------------------------------------------------------------

-- 5. Identify the Longest Movie

SELECT * FROM Netflix
WHERE 
type = 'Movie'
AND
duration = (SELECT MAX(duration) FROM Netflix )

------------------------------------------------------------------------------------------------

-- 6. Find Content Added in the Last 5 Years

SELECT * FROM Netflix
WHERE CAST(date_added as Date) >= DATEADD(Year, -5, GETDATE())

------------------------------------------------------------------------------------------------

-- 7. Find All Movies/TV Shows by Director 'Rajiv Chilaka'

SELECT * FROM Netflix
where director LIKE '%Rajiv Chilaka%'
--AND type = 'TV Show'

------------------------------------------------------------------------------------------------

-- 8. List All TV Shows with More Than 5 Seasons

SELECT * FROM Netflix
WHERE type = 'TV Show'
AND CAST(LEFT(duration, CHARINDEX(' ' , duration) - 1) AS INT) > 5;

-- CHARINDEX(' ', duration) : Finds the position of the space.
-- LEFT(duration, CHARINDEX(' ', duration) - 1) : Extracts text before the space
-- CAST(... AS INT) : Converts the extracted value into a number.

------------------------------------------------------------------------------------------------

-- 9. Count the Number of Content Items in Each Genre

SELECT value as new_genre
FROM Netflix
CROSS APPLY STRING_SPLIT(listed_in, ',')

SELECT value as new_genre,
COUNT(*) as num_of_content
FROM Netflix
CROSS APPLY STRING_SPLIT(listed_in, ',')
GROUP BY value
ORDER BY num_of_content DESC

------------------------------------------------------------------------------------------------

-- 10.Find each year and the average numbers of content release in India on netflix.

SELECT country, 
COUNT(*) ,
AVG(release_year)
FROM Netflix
WHERE country = 'India'
GROUP BY country


SELECT TOP 5
    country,
    release_year,
    COUNT(show_id) AS total_release,
    ROUND(
        COUNT(show_id) * 100.0 /
        (SELECT COUNT(show_id) FROM netflix WHERE country = 'India'),
        1
    ) AS avg_release
FROM netflix
WHERE country = 'India'
GROUP BY country, release_year
ORDER BY avg_release DESC;

------------------------------------------------------------------------------------------------

--11. List All Movies that are Documentaries

SELECT * FROM Netflix
WHERE listed_in like '%Documentaries%'
-- WHERE listed_in = 'Documentaries'

------------------------------------------------------------------------------------------------

--12. Find All Content Without a Director

    SELECT  * FROM Netflix
    WHERE director IS NULL


------------------------------------------------------------------------------------------------

--13. Find How Many Movies Actor 'Salman Khan' Appeared in the Last 10 Years

SELECT  * FROM Netflix
WHERE cast like '%Salman%'
AND
release_year > YEAR(GETDATE()) - 10;

------------------------------------------------------------------------------------------------

--14. Find the Top 10 Actors Who Have Appeared in the Highest Number of Movies Produced in India

SELECT * FROM Netflix
WHERE country = 'India'

------------------------------------------------------------------------------------------------

--15. Categorize Content Based on the Presence of 'Kill' and 'Violence' Keywords

SELECT * FROM Netflix
where description LIKE '%Kill%' OR description LIKE  '%Violence%'