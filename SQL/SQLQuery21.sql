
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

SalesComparison AS
(
    SELECT
        Sales_Month,
        Total_Revenue,

        LAG(Total_Revenue) OVER (
            ORDER BY Sales_Month
        ) AS Previous_Month_Revenue

    FROM MonthlySales
)

SELECT
    Sales_Month,
    Total_Revenue,
    Previous_Month_Revenue,

    Total_Revenue - Previous_Month_Revenue
        AS Revenue_Difference,

    CAST(
        (
            (Total_Revenue - Previous_Month_Revenue)
            / NULLIF(Previous_Month_Revenue, 0)
        ) * 100
        AS DECIMAL(10,2)
    ) AS Growth_Percentage

FROM SalesComparison
ORDER BY Sales_Month;
