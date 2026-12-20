
SELECT
    CASE
        WHEN discount <= 0.10
            THEN 'Low Discount'

        WHEN discount <= 0.30
            THEN 'Medium Discount'

        ELSE 'High Discount'
    END AS Discount_Level,

    COUNT(*) AS Total_Records,

    AVG(discount) AS Average_Discount,

    SUM(total_price) AS Total_Sales,

    SUM(discount_in_cash) AS Total_Discount_Cash,

    SUM(revenue) AS Total_Revenue,

    AVG(revenue) AS Average_Revenue

FROM dbo.cleaned_AMIT_PROJ_after

GROUP BY
    CASE
        WHEN discount <= 0.10
            THEN 'Low Discount'
        WHEN discount <= 0.30
            THEN 'Medium Discount'
        ELSE 'High Discount'
    END

ORDER BY Total_Revenue DESC;
