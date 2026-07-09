select * from [dbo].[zomato_cleaned]

select count(*) from [dbo].[zomato_cleaned]

select round(avg(rate),2) from  [dbo].[zomato_cleaned]

select ROUND(avg(approx_costfor_two_people),2) from [dbo].[zomato_cleaned]


select top 10 avg( rate) as avg_rate , name  from [dbo].[zomato_cleaned]
group by name
order by avg_rate desc

select top 10 count(name) as no_of_resturant,  location   from zomato_cleaned 
group by location
order by no_of_resturant desc

select rest_type , count(name) as resturent_count from zomato_cleaned 
group by rest_type
order by resturent_count desc

select rest_type , avg(rate) as rate from zomato_cleaned 
group by rest_type
order by rate desc

select location , avg(rate) as rate from zomato_cleaned 
group by location
order by rate desc

SELECT
    online_order,
    ROUND(AVG(rate),2) AS Avg_Rating,
    COUNT(*) AS Total_Restaurants
FROM zomato_cleaned
GROUP BY online_order;

SELECT
    book_table,
    ROUND(AVG(rate),2) AS Avg_Rating,
    COUNT(*) AS Total_Restaurants
FROM zomato_cleaned
GROUP BY book_table;

select ROUND(avg(approx_costfor_two_people),2)as cost , location from [dbo].[zomato_cleaned]
group by location
order by cost desc

select name , sum(votes) as total_vote from [dbo].[zomato_cleaned]
group by name
having sum(votes) > 1000
order by total_vote desc

SELECT
    name,
    votes,
    rate
FROM zomato_cleaned
WHERE votes > 1000
ORDER BY votes DESC;

SELECT
CASE
    WHEN approx_costfor_two_people < 500 THEN 'Budget'
    WHEN approx_costfor_two_people BETWEEN 500 AND 1000 THEN 'Mid Range'
    ELSE 'Premium'
END AS Cost_Category,

COUNT(*) AS Restaurants

FROM zomato_cleaned

GROUP BY
CASE
    WHEN approx_costfor_two_people < 500 THEN 'Budget'
    WHEN approx_costfor_two_people BETWEEN 500 AND 1000 THEN 'Mid Range'
    ELSE 'Premium'
END;

SELECT TOP 10
    cuisines,
    COUNT(*) AS Total
FROM zomato_cleaned
GROUP BY cuisines
ORDER BY Total DESC;