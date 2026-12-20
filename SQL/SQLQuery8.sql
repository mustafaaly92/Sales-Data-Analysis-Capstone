
USE Amit_proj;
GO

SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT customer_id) AS Total_Customers,
    SUM(quantity) AS Total_Quantity,
    SUM(total_price) AS Total_Sales,
    SUM(discount_in_cash) AS Total_Discount,
    SUM(revenue) AS Total_Revenue,
    AVG(revenue) AS Average_Revenue
FROM dbo.cleaned_AMIT_PROJ_after;
