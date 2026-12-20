select
	region,
	count(*) as total_records,
	count(distinct customer_id) as total_customers,
	sum(quantity) as total_quantity,
	sum(total_price) as total_sales,
	sum(discount_in_cash) as total_discount,
	sum(revenue) as total_revenue

from dbo.cleaned_AMIT_PROJ_after
group by region
order by total_revenue desc;
