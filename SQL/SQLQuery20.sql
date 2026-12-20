
SELECT
    YEAR(order_date) AS Sales_Year,
    MONTH(order_date) AS Sales_Month,
    SUM(revenue) AS Total_Revenue
FROM dbo.cleaned_AMIT_PROJ_after
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY Total_Revenue desc;
