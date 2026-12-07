WITH last_purchases AS (
	SELECT
		customerkey,
		MAX(fullname) AS fullname,
		MAX(first_purchase_date) AS first_purchase_date,
		MAX(orderdate) AS last_order_date,
		MAX(cohort_year) AS cohort_year
	FROM
		cohort_analysis
	GROUP BY
		customerkey
)

,
churn_analysis AS (
	SELECT
		customerkey,
		cohort_year,
		CASE
			WHEN last_order_date >= (
				SELECT
					MAX(orderdate)
				FROM
					sales
			) - INTERVAL '6 months' THEN 'active'
			ELSE 'churned'
		END 
	AS customer_status
	FROM
		last_purchases
	WHERE
		first_purchase_date <= (
			SELECT
				MAX(orderdate)
			FROM
				sales
		) - INTERVAL '6 months'
)
	
SELECT
	customer_status,
	cohort_year,
	COUNT(DISTINCT customerkey) AS num_customers,
	100 * ROUND(COUNT(DISTINCT customerkey) / SUM(COUNT(DISTINCT customerkey)) OVER(PARTITION BY cohort_year), 2) AS perc_customers -- run after aggregation
FROM 
	churn_analysis
GROUP BY 
	customer_status,
	cohort_year