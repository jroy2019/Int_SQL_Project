WITH customer_ltv AS (	
	SELECT
		customerkey,
		fullname,
		SUM(total_net_revenue) AS total_ltv
	FROM 
		cohort_analysis
	GROUP BY
		customerkey,
		fullname
			
), percentiles AS (
	SELECT 
		PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY total_ltv) AS ltv_25th_percentile,
		PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY total_ltv) AS ltv_75th_percentile
	FROM 
		customer_ltv
		
), customer_segments AS (
	SELECT
		c.*,
		CASE 
			WHEN total_ltv < p.ltv_25th_percentile THEN '1- Low Value'
			WHEN total_ltv > p.ltv_75th_percentile THEN '3- High Value'
			ELSE '2- Mid Value' END AS customer_value
	FROM 
		customer_ltv c
	CROSS JOIN percentiles p

)

SELECT 	
	customer_value,
	SUM(total_ltv) AS total_ltv,
	COUNT(customerkey),
	SUM(total_ltv) / COUNT(customerkey) AS avg_ltv
FROM 
	customer_segments 
GROUP BY
	customer_value

