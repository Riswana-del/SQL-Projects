--Create Table

CREATE TABLE ads(
ad_id INT PRIMARY KEY,
ad_views INT,
ad_clicks INT,
ad_cost NUMERIC(10,2)
);

SELECT * FROM public.ads

--Insert Data

INSERT INTO public.ads VALUES
(1,1000,50,20.5),
(2,800,30,15.2),
(3,1200,80,25.7),
(4,600,20,10.9),
(5,1500,120,40.3);

SELECT * FROM public.ads

--Calculate CTR

SELECT ad_id,
ROUND((ad_clicks * 100 / ad_views),1) || '%' AS CTR,
ad_views, ad_clicks, ad_cost 
FROM public.ads
ORDER BY (ad_clicks * 100.0 / ad_views) DESC;

