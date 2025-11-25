-- You are commenting

-- Querying our database means describe what we want

------------------- SELECT ---------------------
-- The SELECT statement, starts all queries
-- The FROM statement, describes what table we are searching
-- Semi-colon ends the query

-- get all users
SELECT * FROM users;

-- specifying columns to select
-- when selecting multiple columns separate columns with ','
SELECT username, created_at FROM users;

-- select just the captions from posts
SELECT caption FROM posts;

-- ----------------- THE WHERE CLAUSE ---------------

-- Where serves as a filter

-- Find the user with id 1
SELECT *
FROM users
WHERE id = 1;

-- Find the post with id 33
SELECT *
FROM posts
WHERE id = 33;

-------------- Comparison Operators --------------

-- Greater than: >
-- Greater than or equal: >=
-- Less than: <
-- Less than or equal: <=
-- Equal to: = (Literal equal)
-- Not equal: !=


-- Find all posts captions with location coords above 40
SELECT caption, location FROM posts
WHERE location > 40;

-- BETWEEN allows us to set a range for our values to fall between
-- BETWEEN is inclusive meaning the number that defines the range will be included in the query
SELECT caption, location FROM posts
WHERE location BETWEEN 35 AND 38;

-- This range is exclusive range meaning the numbers defined are not included
SELECT caption, location FROM posts
WHERE location > 35 AND location < 38;

----------------- Date Comparison -----------------

-- try to make a habit of using single quotes strings

SELECT username FROM users
WHERE created_at BETWEEN '2023-01-01' AND '2023-01-31';

-- find all user's created in the last week of April 2023
SELECT username, created_at FROM users
WHERE created_at BETWEEN '2023-04-23' AND '2023-04-30';

-- find all users created before 2023
SELECT username, created_at FROM users
WHERE created_at < '2023-01-01';

-- Find all users who's name starts with m or after m in alphabet

SELECT username from users
WHERE username >= 'm';

-- NULL handling (need to check IS or IS NOT NULL)

SELECT * FROM posts
WHERE location IS NOT NULL;


-- ------------- Pattern Matching ---------------

-- %: Any char, and any amount of characters (ex: 'A%', Says start with 'A' and any characters can follow)
-- _: Any char, a single item (ex: 'A_', says starts with a and any single letter after)


-- Find users with usernames that start with 'a'
SELECT * FROM users
WHERE username LIKE 'a%';

-- FInd all users with a username that end in 'son'
SELECT * FROM users
WHERE username LIKE '%son';

-- Find a post with a caption that has 'coffee' anywhere in that caption

SELECT * FROM posts
WHERE caption LIKE '%coffee%';

-- Find all usernames that are 12 letters and ends with s

SELECT * FROM users
WHERE username LIKE '___________s'; 


SELECT * FROM users
WHERE username LIKE 'b___j%'; 

-- Find all the usernames where the first name is a four character name and starts with e

SELECT * FROM users
WHERE username LIKE 'e___%';

---------------- Escaping wildcard char --------------

-- \ in front of a wildcard, removes its powers, and selects for the literal character
-- '90\%' pattern is 90%

SELECT caption from posts
WHERE caption like '%|_%' ESCAPE '|';

-- find users who's last name starts with 'd'
SELECT username FROM users
WHERE username LIKE '%\_d%' ESCAPE '\';

--------------- ORDER BY ---------------
-- Defaults to alphabetical order

-- Can use DESC, to sort in reverse order

SELECT * FROM users
ORDER BY username DESC;


---------------- Aggregate Functions -------------

-- COUNT() return how many of somthing
-- SUM() return the sum of numbers 
-- AVG() Returns the average of numbers
-- MIN() returns the smalled number
-- MAX() Return the largest number

-- GROUP BY: When you have an aggregate function in your select statement
-- and another column, you need to tell SQL how you're grouping the data

-- Count all users
SELECT COUNT(*) FROM users;

-- Return user_id and how many posts they made
SELECT user_id, COUNT(*) FROM POSTS
GROUP BY user_id;

-- Return how many comments each user made
SELECT user_id as id, COUNT(*) as total_comments FROM comments
GROUP BY user_id
ORDER BY COUNT(*) DESC
LIMIT 10;


--------------- STRING FUNCTIONS -----------------

-- UPPER
-- LOWER
-- LENGTH

SELECT UPPER(username) as upper_username FROM users;

-- Find all username and their length

SELECT username, LENGTH(username) as 'username length'
FROM users;

SELECT username, LENGTH(username) AS username_length FROM users ORDER BY username_length DESC, username;

-- Find each user's individual average comment length
SELECT user_id, ROUND(AVG(LENGTH(comment)), 2) AS avg_comment_length
FROM comments
GROUP BY user_id
ORDER BY avg_comment_length DESC;


---------------- HAVING CLAUSE ------------------

-- Allows us to filter, using aggregates

-- Find all posts with more than 2 reactions

SELECT post_id, COUNT(*) as reaction_count
FROM reactions
GROUP BY post_id
HAVING COUNT(*) > 2;


-- Find users who have left 6 or more comments

SELECT user_id, count(*) as comment_count
FROM comments
GROUP BY user_id
HAVING count(*) >= 6;