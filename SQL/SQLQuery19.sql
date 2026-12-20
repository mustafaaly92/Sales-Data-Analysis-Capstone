
SELECT
    MIN(order_date) AS First_Order_Date,
    MAX(order_date) AS Last_Order_Date,
    COUNT(DISTINCT YEAR(order_date) * 100
        + MONTH(order_date)) AS Total_Months
FROM dbo.cleaned_AMIT_PROJ_after;
