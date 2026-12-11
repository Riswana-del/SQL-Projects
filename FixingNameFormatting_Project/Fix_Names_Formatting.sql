--Create Table

CREATE TABLE NAMES(
NAME VARCHAR(100)
);

--Insert Records

INSERT INTO public.names VALUES
('rAVI kUMAR'),
('priya sharma'),
('amit PATEL'),
('NEHA gupta');

SELECT * FROM public.names

--In PostgreSQL, there's a built-in function called INITCAP()to fix the capitalization.

SELECT INITCAP('rAVI kUMAR');

SELECT NAME,
INITCAP(NAME) AS corrected_name
FROM NAMES;

--Update the Table

UPDATE NAMES 
SET NAME = INITCAP(NAME);

SELECT * FROM NAMES;
