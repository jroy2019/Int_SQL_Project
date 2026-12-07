# Sales Analysis Using SQL

## Overview
Analysis of customer behaviour, retention, and lifetime value for an e-commerce company to improve customer retention and maximise revenue.

## Business Questions
1. **Customer Segmentation:** Who are the most valuable customers to target?
2. **Cohort Analysis:** How do different customer groups generate revenue?
3. **Customer Retention:** What percentage of customer are churned every year?
## Analysis Approach

### 1. Customer Segmentation Analysis
- Categorized customers based on total lifetime value (LTV)
- Assigned customers to High, Mid, and Low-value segments
- Calculated key metrics: total revenue, count of customers

Query: [1_customer_segmentation.sql](1_customer_segmentation.sql)

**Visualisation** 
![customer_segmentation](images/1_customer_segmentation_v2.png)

**Key Findings**
- High-value segment (25% of custoemers) drive 66% of revenue ($135.4 M)
- Mid-value segment (50% of customers) drive 32% of revenue ($66.6 M)
- Low-value segment (25% of customers) drive 2% of revenue ($4.3 M)

**Business Insight**
- High-value (66% revenue): Offer premium membership program to 12,372 VIP customer, because losing 1 customer will significantly impact revenue
- Mid-value (32% revenue): Create upgrade paths via personalised promotions.
- Low-value (2% revenue): Design re-engagement campaigns and price-sensitive promotions to increase purchase frequency

### 2. Cohort Analysis
- Tracked revenue and customer counts per cohort 
- Cohorts were group by year of first purchase
- Analysed customer retention at a cohort level

Query: [2_cohort_analysis.sql](/2_cohort_analysis.sql)

**Visualisation** 

![cohort_analysis](/images/2_cohort_analysis.png)

**Key Findings**
- Revenue per customer shows an alarming decreasing trend overtime
    - 2023-2024 cohorts are consistently performing worse than earlier cohorts
    - NOTE: Although net revenue is growing, this is likely due to a wider customer base, which is not reflective of customer value
- Dip average revenue in 2020-2021 cohort likely attributed to global pandemic

**Business Insight**
- Value extracted from customers is decreasing overtime and needs further investigation
-In 2023 and 2024, we saw a drop in number of customer acquired, which is concerning
- With both a lowering LTV and decreasing customer acquisition, the company is face potential revenue decline.

### 3. Customer Retention

Query: [3_retention_analysis.sql](/3_retention_analysis.sql)

**Visualisation** 
![customer_retention_by_cohort](/images/3_customer_retention_by_cohort.png)

**Key Findings**
- Cohort churn stabilises at ~90% after 2-3 years, suggesting a long-term a expected long-term retention percentage
- Retention rates are consistently low (8-10%) across all cohorts, suggesting retention issues are systemic, rather than specific to a given year
- New cohorts (2022-2023) show similar churn trajectories, indicating that without intervention, future retention will be low.

**Business Insight**
- Strengthen early engagement stratergies to target the first 1-2 years with onboarding incentives, loyalty rewards, and personalised offers to improve long-term retention.
- Re-engage high-value churned customers by focusing on targeted win-back campaigns
- Predict and preempt  churn risk by using customer-specific warning indicators to proactively intervene with at-risk users.

## Technical Deatils
- **Database:** PostgreSQL
- **Analysis Tools:** PostgreSQL, DBeaver, PGAdmin
- **Visualisation:** Claude
