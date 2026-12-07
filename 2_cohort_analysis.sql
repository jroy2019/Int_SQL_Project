SELECT 
	cohort_year,
	COUNT(DISTINCT(customerkey)) AS total_unique_customers,
	SUM(total_net_revenue) AS cohort_total_revenue,
	SUM(total_net_revenue) / COUNT(DISTINCT(customerkey)) AS avg_customer_revenue
FROM 	
	cohort_analysis
WHERE 
	orderdate = first_purchase_date 
GROUP BY 
	cohort_year
ORDER BY 
	cohort_year;
