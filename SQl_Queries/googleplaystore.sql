-- What are the top 10 highest-rated apps?
SELECT app,
       category,
       rating
FROM apps
ORDER BY rating DESC
LIMIT 10;

-- 2. Which categories have the highest average ratings?
SELECT category,
ROUND(AVG(rating)::numeric, 2) AS avg_rating
FROM apps
GROUP BY category;


-- 3. Which apps have the highest number of installs?
SELECT app,
installs
FROM apps
ORDER BY installs DESC
LIMIT 10;

-- 4. Compare Free vs Paid apps by average rating
SELECT 
    CASE
        WHEN COALESCE(type, 'Unknown') = '0' THEN 'Unknown'
        ELSE COALESCE(type, 'Unknown')
    END AS app_type,

    ROUND(AVG(rating)::numeric, 2) AS avg_rating

FROM apps
WHERE rating IS NOT NULL
GROUP BY app_type;


DELETE FROM apps
WHERE category = '1.9';
-- 5. Which categories generate the highest total installs?
SELECT category,
       SUM(installs) AS total_installs
FROM apps
GROUP BY category
ORDER BY total_installs DESC
LIMIT 10;


-- 6. Which apps have more than average reviews?
SELECT app,
       reviews
FROM apps
WHERE reviews >
(
    SELECT AVG(reviews)
    FROM apps
)
ORDER BY reviews DESC;


-- Segment apps based on install
WITH install_segment AS
(
    SELECT app,
           installs,

           CASE
               WHEN installs >= 10000000 THEN 'Highly Popular'
               WHEN installs >= 1000000 THEN 'Popular'
               ELSE 'Normal'
           END AS popularity
    FROM apps
)

SELECT popularity,
       COUNT(*) AS total_apps
FROM install_segment
GROUP BY popularity;


-- 8. Top 3 apps within each category based on installs
WITH ranked_apps AS
(
    SELECT category,
           app,
           installs,

           ROW_NUMBER() OVER
           (
               PARTITION BY category
               ORDER BY installs DESC
           ) AS rank

    FROM apps
)

SELECT *
FROM ranked_apps
WHERE rank <= 3;

-- 9. Which Android versions contain the most apps?
SELECT android_ver,
       COUNT(*) AS total_apps
FROM apps
GROUP BY android_ver
ORDER BY total_apps DESC
LIMIT 10;


-- 10. What is the average app size by category?
SELECT category,ROUND(AVG(size)::numeric,2) AS avg_size
FROM apps
GROUP BY category
ORDER BY avg_size DESC;

-- 11. Which content rating category has the most installs?
SELECT content_rating,
       SUM(installs) AS total_installs
FROM apps
GROUP BY content_rating
ORDER BY total_installs DESC;


-- 12. Which paid apps are the most expensive?
SELECT app,price
FROM apps
WHERE type = 'Paid'
ORDER BY price DESC
LIMIT 10;

-- 13. Compare app ratings by content rating
SELECT content_rating,
       ROUND(AVG(rating)::numer,2) AS avg_rating
FROM apps
GROUP BY content_rating
ORDER BY avg_rating DESC;