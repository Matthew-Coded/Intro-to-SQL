-- Task 1: Basic Aggregations
-- Count the total number of posts in the database.

SELECT COUNT(*) AS post_count FROM posts;

-- Task 2: GROUP BY
-- Count how many comments each post has received.

SELECT post_id, COUNT(*) FROM comments
GROUP BY post_id;

SELECT post_id, COUNT(*) AS comment_count
FROM comments
GROUP BY post_id
ORDER BY comment_count;

-- Task 3: HAVING Clause
-- Find all users who have created more than 1 post.

SELECT user_id, count(*) FROM posts
GROUP BY user_id
HAVING count(*) >= 1;