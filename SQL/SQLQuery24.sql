
WITH CustomerSummary AS
(
    SELECT
        customer_id,
        COUNT(*) AS Total_Records,
        SUM(quantity) AS Total_Quantity,
        SUM(total_price) AS Total_Sales,
        SUM(discount_in_cash) AS Total_Discount,
        SUM(revenue) AS Total_Revenue

    FROM dbo.cleaned_AMIT_PROJ_after

    GROUP BY customer_id
),

CustomerRanking AS
(
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY Total_Revenue DESC
        ) AS Revenue_Rank,

        DENSE_RANK() OVER (
            ORDER BY Total_Quantity DESC
        ) AS Quantity_Rank

    FROM CustomerSummary
)

SELECT TOP 10 *
FROM CustomerRanking
ORDER BY Revenue_Rank;
