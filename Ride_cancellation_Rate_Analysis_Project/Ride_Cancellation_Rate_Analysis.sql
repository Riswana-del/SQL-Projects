--Create Table Trips

CREATE TABLE trips (
    id INT PRIMARY KEY,
    client_id INT,
    driver_id INT,
    city_id INT,
    status VARCHAR(50),
    request_at DATE
);
 --Create Table Users

CREATE TABLE users (
    users_id INT PRIMARY KEY,
    banned VARCHAR(5),
    ROLE VARCHAR(20)
);

--Insert records

INSERT INTO public.trips VALUES
(1, 1, 10, 1, 'completed', '2023-07-12'),
(2, 2, 11, 1, 'cancelled_by_driver', '2023-07-12'),
(3, 3, 12, 6, 'completed', '2023-07-12'),
(4, 4, 13, 6, 'cancelled_by_client', '2023-07-12'),
(5, 1, 10, 1, 'completed', '2023-07-13'),
(6, 2, 11, 6, 'completed', '2023-07-13'),
(7, 3, 12, 6, 'completed', '2023-07-13'),
(8, 2, 12, 12, 'completed', '2023-07-14'),
(9, 3, 10, 12, 'completed', '2023-07-14'),
(10, 4, 13, 12, 'cancelled_by_driver', '2023-07-14');

INSERT INTO public.users VALUES
(1, 'No', 'client'),
(2, 'Yes', 'client'),
(3, 'No', 'client'),
(4, 'No', 'client'),
(10, 'No', 'driver'),
(11, 'No', 'driver'),
(12, 'No', 'driver'),
(13, 'No', 'driver');

SELECT * FROM public.trips
SELECT * FROM public.users

--Calculate the cancellation rate for carpool requests involving users who are not banned.

SELECT
request_at AS DAY,
ROUND(SUM(
CASE
WHEN status IN ('cancelled_by_driver', 'cancelled_by_client')
THEN 1
ELSE 0
END)::NUMERIC / COUNT(*),2) AS cancellation_rate
FROM public.trips t
JOIN public.users u
    ON t.client_id = u.users_id
WHERE u.banned = 'No'
GROUP BY request_at
ORDER BY request_at;