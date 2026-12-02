-- ============================================
-- STREAMFLIX SQL ANALYSIS
-- Project 1: SQL for Data Analysts
-- Analyst: Akira Manawer
-- ============================================

-- SECTION A: FOUNDATIONS

-- Q1. All Premium user names

SELECT full_name
FROM users
WHERE plan = 'Premium';

-- Q2. All users whose age is missing

SELECT full_name, age
FROM users
WHERE age IS NULL;

-- Q3. Totl monthly revenue from active users

SELECT SUM(monthly_price) AS total_revenue
FROM users
WHERE is_active = 1;

-- Q4. Average show rating (1 show was excluded because of NULL)

SELECT AVG(rating) AS average_rating
FROM shows;

-- SECTION B: GROUPING AND FILTERING

-- Q5. Number of users on each plam

SELECT plan, COUNT(*) AS total_users
FROM users
GROUP BY plan;

-- Q6. Average rating per genre, highest first

SELECT genre, AVG(rating) AS average_rating
FROM shows
GROUP BY genre
ORDER BY average_rating DESC;

The results showed the average rating for drama is 8.175, documentry is 7.7, thriller is 7.65 and comedy is 6.8.

-- Q7. Genres with more than 2 shows

SELECT genre, COUNT(*) AS total_shows
FROM shows
GROUP BY genre
HAVING COUNT(*) > 2;

-- Q8. Average minutes watched per device

SELECT device, AVG(minutes_watched) AS average_minutes
FROM views
GROUP BY device
ORDER BY average_minutes DESC;

The averages for TV, laptop and mobile are 49.53, 47.64 and 36.14 respectively.This shows people use tvs for longer viewing sessions. 
 
-- SECTION C: JOINS

-- Q9. Each view with the user's name and show's title

SELECT
    u.full_name,
    s.title,
    v.minutes_watched
FROM views v
JOIN users u
    ON v.user_id = u.user_id
JOIN shows s
    ON v.show_id = s.show_id;

-- Q10. Total min watched per genre

SELECT
    s.genre,
    SUM(v.minutes_watched) AS total_minutes
FROM views v
JOIN shows s
    ON v.show_id = s.show_id
GROUP BY s.genre
ORDER BY total_minutes DESC;

The results show the total minnutes for the drama, thriller, documentry and comedy genres are 654, 243, 154, and 88 minutes respectively. Therefore, drama had the most viewing time. 

-- Q11. Most-watched show by number of play

SELECT
    s.title,
    COUNT(v.view_id) AS total_plays
FROM views v
JOIN shows s
    ON v.show_id = s.show_id
GROUP BY s.title
ORDER BY total_plays DESC
LIMIT 1;

-- Q12. Number of views per subscription plan

SELECT
    u.plan,
    COUNT(v.view_id) AS total_views
FROM users u
JOIN views v
    ON u.user_id = v.user_id
GROUP BY u.plan
ORDER BY total_views DESC;

The premium plan had 14 views while the basic plan had 6 views and the standard plan had 5 views. 

-- Q13. Top 3 most-engaged users by total minutes

SELECT
    u.full_name,
    SUM(v.minutes_watched) AS total_minutes
FROM users u
JOIN views v
    ON u.user_id = v.user_id
GROUP BY u.user_id, u.full_name
ORDER BY total_minutes DESC
LIMIT 3;

The top three were Thabo Nkosi with 200 minutes, Naledi Khumalo with 195 minutes and Zinhle Ndlovu with 190 minutes. 

-- Q14. Users who have never watched anything

SELECT
    u.full_name
FROM users u
LEFT JOIN views v
    ON u.user_id = v.user_id
WHERE v.view_id IS NULL;

The three were Kasigo Molefe, Tshepo Maseko and Lebo Sithole. 

-- SECTION D: DEEPER ANALYSIS

-- Q15. Users who pay more than the average monthly price
SELECT
    full_name,
    monthly_price
FROM users
WHERE monthly_price > (
    SELECT AVG(monthly_price)
    FROM users
);

The users that pay above the average price are Thabo Nkosi, Naledi Khumalo, Zinhle Ndlovu and David Mwangi. 

-- Q16. Churn rate by subscription plan

SELECT
    plan,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN is_active = 0 THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        1
    ) AS churn_pct
FROM users
GROUP BY plan;

The churn rate for the premium plan is 0 but for the basic it is 25% and for the standard 75%.

-- Q17. Count users per country, ignoring capitalisation

SELECT
    LOWER(country) AS country_name,
    COUNT(*) AS total_users
FROM users
GROUP BY LOWER(country);

-- Q18. Categorise shows by rating

SELECT
    title,
    rating,
    CASE
        WHEN rating >= 8 THEN 'Highly rated'
        WHEN rating < 8 THEN 'Average'
        ELSE 'Not rated yet'
    END AS rating_category
FROM shows;

