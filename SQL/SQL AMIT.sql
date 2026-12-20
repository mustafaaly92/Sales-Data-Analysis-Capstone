
SELECT
    COUNT(*) AS Total_Transactions,

    COUNT(DISTINCT customer_id)
        AS Total_Customers,

    SUM(quantity)
        AS Total_Quantity,

    SUM(total_price)
        AS Total_Sales,

    SUM(discount_in_cash)
        AS Total_Discount,

    SUM(revenue)
        AS Total_Revenue,

    AVG(revenue)
        AS Average_Revenue,

    AVG(discount) * 100
        AS Average_Discount_Percentage

FROM dbo.cleaned_AMIT_PROJ_after;
