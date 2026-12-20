select
	Year(order_date) as sales_year,
	Month(order_date) as sales_month,
	count(*) as total_records,
	sum(quantity) as total_quantity,
	sum(total_price) as total_sales,
	sum(discount_in_cash) as total_discount,
	sum(revenue) as total_revenue

from dbo.cleaned_AMIT_PROJ_after

group by
		year(order_date),
		month(order_date)

order by
		sales_year,
		sales_month;