
SELECT TOP 10
    customer_id,
    COUNT(*) AS Total_Records,
    SUM(quantity) AS Total_Quantity,
    SUM(total_price) AS Total_Sales,
    SUM(discount_in_cash) AS Total_Discount,
    SUM(revenue) AS Total_Revenue

FROM dbo.cleaned_AMIT_PROJ_after

GROUP BY customer_id

ORDER BY Total_Revenue DESC;
