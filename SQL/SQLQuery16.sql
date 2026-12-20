select
	product_category,
	count(*) as total_records,
	sum(quantity) as total_quantity,
	sum(total_price) as total_sales,
	sum(discount_in_cash) as total_discount,
	sum(revenue) as total_revenue

From dbo.cleaned_AMIT_PROJ_after
GROUP BY product_category
ORDER BY total_revenue DESC;