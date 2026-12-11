--Create Table 

CREATE TABLE Emails (
    id INT PRIMARY KEY,
    NAME VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(15)
);

--Insert records

INSERT INTO public.emails (id, NAME, email, phone)
VALUES
(1, 'Rahul', 'rahul@example.com', '9839473902'),
(2, 'Rohit', 'rohit@example.com', '9883782971'),
(3, 'Suresh', 'rahul@example.com', '7654321098'),
(4, 'Manish', 'manish@example.com', '8927394619'),
(5, 'Amit', 'amit@example.com', '9399303840'),
(6, 'Rahul', 'rahul@example.com', '9737466147');

SELECT * FROM public.emails;

--Find duplicate emails

SELECT email, COUNT(*) AS duplicate_count
FROM public.emails
GROUP BY email
HAVING COUNT(*) > 1;

--Delete the Duplicate Records

DELETE FROM public.emails e1
USING Emails e2
WHERE e1.email = e2.email
  AND e1.id > e2.id;
  
--Display the final result

SELECT *
FROM Emails
ORDER BY id;


