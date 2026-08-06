SELECT
ROUND(
    SUM((CASE
        WHEN Cuisine = 'American' THEN price
        ELSE 0
    END))*100/SUM(price)
    ,2) AS American_Revenue
from
Orders;