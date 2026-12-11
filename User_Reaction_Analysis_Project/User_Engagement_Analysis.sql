--Create Table Posts

CREATE TABLE posts(
post_id INT PRIMARY KEY,
post_content VARCHAR(300),
post_date TIMESTAMP
);

--Create the UserReactions Table

CREATE TABLE user_reactions(
reaction_id INT PRIMARY KEY,
user_id INT,
post_id INT,
reaction_type VARCHAR(50),
reaction_date TIMESTAMP,
FOREIGN KEY (post_id) REFERENCES posts(post_id)
);

--Insert posts records

INSERT INTO public.posts VALUES 
(1, 'Lorem ipsum dolor sit amet', '2023-08-25 10:00:00'),
(2, 'Exploring the beauty of nature', '2023-08-26 15:30:00'),
(3, 'Unveiling the latest tech trends', '2023-08-27 12:00:00'),
(4, 'Journey into the world of literature', '2023-08-28 09:45:00'),
(5, 'Capturing the essence of city life', '2023-08-29 16:20:00');

SELECT * FROM public.posts;

--Insert user_reactios records

INSERT INTO public.user_reactions VALUES
(1, 101, 1, 'like',    '2023-08-25 10:15:00'),
(2, 102, 1, 'comment', '2023-08-25 11:30:00'),
(3, 103, 1, 'share',   '2023-08-26 12:45:00'),
(4, 101, 2, 'like',    '2023-08-26 15:45:00'),
(5, 102, 2, 'comment', '2023-08-27 09:20:00'),
(6, 104, 2, 'like',    '2023-08-27 10:00:00'),
(7, 105, 3, 'comment', '2023-08-27 14:30:00'),
(8, 101, 3, 'like',    '2023-08-28 08:15:00'),
(9, 103, 4, 'like',    '2023-08-28 10:30:00'),
(10, 105, 4, 'share',  '2023-08-29 11:15:00'),
(11, 104, 5, 'like',   '2023-08-29 16:30:00'),
(12, 101, 5, 'comment','2023-08-30 09:45:00');

SELECT * FROM user_reactions;

--Retrieve the comprehensive count of likes, comments, and shares garnered by a specific post identified by its unique post ID

SELECT 
p.post_id, 
p.post_content,
SUM(CASE WHEN reaction_type = 'like' THEN 1 ELSE 0 END) AS like_count,
SUM(CASE WHEN reaction_type = 'comment' THEN 1 ELSE 0 END ) AS comment_count,
SUM(CASE WHEN reaction_type = 'share' THEN 1 ELSE 0 END) AS share_count
FROM posts p
JOIN user_reactions ur
ON p.post_id = ur.post_id
WHERE p.post_id = 2
GROUP BY p.post_id, p.post_content;

--Calculate the mean number of reactions, encompassing likes, comments, and shares per distinct user within a designated

SELECT
    DATE(reaction_date) AS reaction_day,
    COUNT(DISTINCT user_id) AS distinct_users,
    COUNT(*) AS total_reactions,
    ROUND(
        COUNT(*)::NUMERIC / COUNT(DISTINCT user_id),
        4
    ) AS avg_reactions_per_user
FROM public.user_reactions  
GROUP BY DATE(reaction_date)
ORDER BY reaction_day;

--Identify the three most engaging posts, measured by the aggregate sum of reactions, within the preceding week

SELECT
    p.post_id,
    p.post_content,
    COUNT(reaction_id) AS total_reactions
FROM public.posts p
JOIN public.user_reactions u
    ON p.post_id = u.post_id
GROUP BY p.post_id, p.post_content
ORDER BY total_reactions DESC, p.post_id
LIMIT 3;




















