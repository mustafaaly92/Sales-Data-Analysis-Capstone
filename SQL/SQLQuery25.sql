
SELECT
    MIN(discount) AS Min_Discount,
    MAX(discount) AS Max_Discount,
    AVG(discount) AS Average_Discount,
    MIN(discount_in_cash) AS Min_Discount_Cash,
    MAX(discount_in_cash) AS Max_Discount_Cash
FROM dbo.cleaned_AMIT_PROJ_after;
