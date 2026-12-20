
WITH MonthlySales AS
(
    SELECT
        DATEFROMPARTS(
            YEAR(order_date),
            MONTH(order_date),
            1
        ) AS Sales_Month,

        SUM(revenue) AS Total_Revenue

    FROM dbo.cleaned_AMIT_PROJ_after

    GROUP BY
        YEAR(order_date),
        MONTH(order_date)
),

SalesGrowth AS
(
    SELECT
        Sales_Month,
        Total_Revenue,

        LAG(Total_Revenue) OVER (
            ORDER BY Sales_Month
        ) AS Previous_Revenue

    FROM MonthlySales
),

GrowthCalculation AS
(
    SELECT
        Sales_Month,
        Total_Revenue,
        Previous_Revenue,

        CAST(
            (Total_Revenue - Previous_Revenue)
            / NULLIF(Previous_Revenue, 0) * 100
            AS DECIMAL(10,2)
        ) AS Growth_Percentage

    FROM SalesGrowth
)

SELECT TOP 5 *
FROM GrowthCalculation
WHERE Previous_Revenue IS NOT NULL
ORDER BY Growth_Percentage DESC;
