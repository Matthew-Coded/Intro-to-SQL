


-- Question 1

SELECT COUNT(*) AS num_travel_bio
FROM users
WHERE bio LIKE '%travel'

-- Using "SELECT" to start the query
-- Using "COUNT" to find the total number
-- Using "AS" to give the name "num_travel_bio"
-- Using "FROM" to tell to look in users
-- Using "WHERE" to filter results
-- Using "bio LIKE '%travel%'" to find bios that contain the word "travel"
;


-- Question 2

SELECT COUNT(*) AS may_1_10_2023_posts
FROM posts
WHERE created_at >= '2023-05-01' AND created_at <= '2023-05-10'

-- Using "SELECT" to start the query
-- Using "COUNT" to find total of how many 
-- Using "AS" to give the name "may_1-10_2023_posts"
-- Using "FROM" to tell to look in posts
-- Using "WHERE" to filter results
-- Using created_at to give a time frame
-- Using ">=", "<=" to set the time parameters I want to grab from
;


-- Question 3

SELECT user_id, COUNT(*) AS comment_count
FROM comments
GROUP BY user_id
ORDER BY comment_count DESC
LIMIT 1

-- Using "SELECT" to start the query
-- Using "user_id" to tell what user made the comments
-- Using "COUNT" to count how many comments the users make
-- Using "AS" to give the name comment_count
-- Using "FROM" to tell to look in comments
-- Using "GROUP BY" to group them by user_id
-- Using "ORDER BY" to order the data by comment count
-- Using "DESC" to sort data from greatest to least
-- Using "LIMIT 1" to only keep data of the first listed
;


-- Question 4

SELECT COUNT(*) AS usernames_ending_er
FROM users
WHERE username LIKE '%er'

-- Using "SELECT" to start the query
-- Using "COUNT" to total how many usernames match
-- Using "AS" to give the name "usernames_ending_er"
-- Using "FROM" to tell to look in users
-- Using "WHERE" to filter results
-- Using "username LIKE '%er'" to find usernames ending with "er"
;


-- Question 5

SELECT post_id, COUNT(*) AS comment_count
FROM comments
GROUP BY post_id
ORDER BY comment_count DESC
LIMIT 1

-- Using "SELECT" to start the query
-- Using "post_id" to tell what post the comments belong to
-- Using "COUNT" to count how many comments each post has
-- Using "AS" to give the name "comment_count"
-- Using "FROM" to tell to look in comments
-- Using "GROUP BY" to group comments by post
-- Using "ORDER BY" to order by comment count
-- Using "DESC" to change order to greatest to least
-- Using "LIMIT 1" to only keep data of the first listed
;


-- Questin 6

SELECT COUNT(DISTINCT user_id) AS different_users_posting
FROM posts

-- Using "SELECT" to start the query
-- Using "COUNT" to total how many users
-- Using "DISTINCT" to find diiferent usernames
-- Using "AS" to give the name "diiferent_users_posting"
-- Using "FROM" to tell to look in posts
;


-- Question 7

SELECT followed_id AS user_id, COUNT(*) AS follower_count
FROM following
GROUP BY followed_id
ORDER BY follower_count DESC
LIMIT 1

-- Using "SELECT" to start the query
-- Using "followed_id" to find the user who is being followed
-- Using "AS" to give the name "user_id" to "followed_id"
-- Using "COUNT" to count how many followers each user has
-- Using the second "AS" to renames the output of the COUNT(*) to "follower_count"
-- Using "FROM" to tell to look in follows
-- Using "GROUP BY" to group by the person being followed
-- Using "ORDER BY" to sort by number of followers
-- Using "DESC" to change order to greatest to least
-- Using "LIMIT 1" to only keep data of the most followed
;


-- Question 8

SELECT COUNT(*) AS feb_john_users
FROM users
WHERE created_at >= '2023-02-01' AND created_at <= '2023-02-28'
    AND username LIKE '%john%'

-- Using "SELECT" to start the query
-- Using "COUNT" to count how many
-- Using "AS" to give the name "feb_john_users"
-- Using "FROM" to tell to look in users
-- Using "WHERE" to filter by date and username
-- Using ">= '2023-02-01'", "<= '2023-02-28'" to set the time parameters I want to grab from
-- Using "username LIKE '%john%'" to find usernames containing 'john'
;


-- Question 9

SELECT COUNT(*) AS mar_users
FROM users
WHERE created_at >= '2023-03-01' AND created_at <= '2023-03-31'
    AND username LIKE '%mar%'

-- Using "SELECT" to begin the query
-- Using "COUNT" to count how many
-- Using "AS" to give the name "mar_users"
-- Using "FROM" to tell to look in users
-- Using "WHERE" to filter by date
-- Using ">= '2023-03-01'", "<= '2023-03-31'" to set the time parameters I want to grab from
-- Using "username LIKE '%mar%'" to find usernames containing 'mar'
;


-- Question 10

SELECT post_id, COUNT(*) AS reaction_count
FROM reactions
GROUP BY post_id
ORDER BY reaction_count DESC
LIMIT 1

-- Using "SELECT" to start the query
-- Using "post_id" to find the post that has reactions
-- Using "COUNT" to count how many reactions per post
-- Using "AS" to give the name reaction_count
-- Using "FROM" to tell to look in reactions
-- Using "GROUP BY" to group reactions by post
-- Using "ORDER BY" to sort by number of reactions
-- Using "DESC" to change order to greatest to least
-- Using "LIMIT 1" to only keep data of the most reactions
;