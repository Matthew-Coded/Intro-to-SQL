

SELECT * FROM users
WHERE username LIKE '%john%';

SELECT username, created_at FROM users
WHERE created_at BETWEEN '2023-02-01' AND '2023-02-28';

SELECT * from users
ORDER BY username;