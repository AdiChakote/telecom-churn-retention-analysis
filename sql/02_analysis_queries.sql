-- 02_analysis_queries.sql
-- Churn analysis. Churn rate excludes new joiners (customer_status = 'Joined').

-- Q1: Overall churn rate, revenue at risk and ARPU
SELECT
    COUNT(*)                                                     AS eligible_customers,
    SUM(churn_flag)                                              AS churned,
    ROUND(100.0 * SUM(churn_flag) / COUNT(*), 1)                 AS churn_rate_pct,
    ROUND(SUM(CASE WHEN churn_flag = 1 THEN monthly_charge END), 0) AS monthly_revenue_at_risk,
    ROUND(AVG(monthly_charge), 2)                                AS arpu
FROM customers
WHERE customer_status IN ('Stayed', 'Churned');

-- Q2: Churn by tenure band
SELECT
    tenure_band,
    COUNT(*)                                                     AS customers,
    SUM(churn_flag)                                              AS churned,
    ROUND(100.0 * SUM(churn_flag) / COUNT(*), 1)                 AS churn_rate_pct,
    ROUND(SUM(CASE WHEN churn_flag = 1 THEN monthly_charge END), 0) AS monthly_revenue_at_risk
FROM customers
WHERE customer_status IN ('Stayed', 'Churned')
GROUP BY tenure_band
ORDER BY tenure_band;

-- Q3: Churn by contract type
SELECT
    contract,
    COUNT(*)                                                     AS customers,
    SUM(churn_flag)                                              AS churned,
    ROUND(100.0 * SUM(churn_flag) / COUNT(*), 1)                 AS churn_rate_pct,
    ROUND(SUM(CASE WHEN churn_flag = 1 THEN monthly_charge END), 0) AS monthly_revenue_at_risk
FROM customers
WHERE customer_status IN ('Stayed', 'Churned')
GROUP BY contract
ORDER BY monthly_revenue_at_risk DESC;

-- Q4: Churn by internet type
SELECT
    internet_type,
    COUNT(*)                                                     AS customers,
    SUM(churn_flag)                                              AS churned,
    ROUND(100.0 * SUM(churn_flag) / COUNT(*), 1)                 AS churn_rate_pct,
    ROUND(SUM(CASE WHEN churn_flag = 1 THEN monthly_charge END), 0) AS monthly_revenue_at_risk
FROM customers
WHERE customer_status IN ('Stayed', 'Churned')
GROUP BY internet_type
ORDER BY monthly_revenue_at_risk DESC;

-- Q5: Churn by payment method
SELECT
    payment_method,
    COUNT(*)                                                     AS customers,
    SUM(churn_flag)                                              AS churned,
    ROUND(100.0 * SUM(churn_flag) / COUNT(*), 1)                 AS churn_rate_pct,
    ROUND(SUM(CASE WHEN churn_flag = 1 THEN monthly_charge END), 0) AS monthly_revenue_at_risk
FROM customers
WHERE customer_status IN ('Stayed', 'Churned')
GROUP BY payment_method
ORDER BY churn_rate_pct DESC;

-- Q6: Do add-on services reduce churn? (internet customers only)
SELECT 'Tech Support' AS add_on, tech_support AS has_add_on,
       COUNT(*) AS customers, SUM(churn_flag) AS churned,
       ROUND(100.0 * SUM(churn_flag) / COUNT(*), 1) AS churn_rate_pct
FROM customers
WHERE customer_status IN ('Stayed', 'Churned') AND internet_service = 'Yes'
GROUP BY tech_support
UNION ALL
SELECT 'Online Security', online_security,
       COUNT(*), SUM(churn_flag), ROUND(100.0 * SUM(churn_flag) / COUNT(*), 1)
FROM customers
WHERE customer_status IN ('Stayed', 'Churned') AND internet_service = 'Yes'
GROUP BY online_security
UNION ALL
SELECT 'Online Backup', online_backup,
       COUNT(*), SUM(churn_flag), ROUND(100.0 * SUM(churn_flag) / COUNT(*), 1)
FROM customers
WHERE customer_status IN ('Stayed', 'Churned') AND internet_service = 'Yes'
GROUP BY online_backup;

-- Q7: Why do customers leave? (by category)
SELECT
    churn_category,
    COUNT(*)                                                     AS churned_customers,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)           AS pct_of_churners,
    ROUND(SUM(monthly_charge), 0)                                AS monthly_revenue_lost
FROM customers
WHERE churn_flag = 1
GROUP BY churn_category
ORDER BY churned_customers DESC;

-- Q8: Top 10 specific churn reasons
SELECT
    churn_reason,
    churn_category,
    COUNT(*)                                                     AS churned_customers,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)           AS pct_of_churners
FROM customers
WHERE churn_flag = 1
GROUP BY churn_reason, churn_category
ORDER BY churned_customers DESC
LIMIT 10;

-- Q9: Churn by offer
SELECT
    offer,
    COUNT(*)                                                     AS customers,
    SUM(churn_flag)                                              AS churned,
    ROUND(100.0 * SUM(churn_flag) / COUNT(*), 1)                 AS churn_rate_pct
FROM customers
WHERE customer_status IN ('Stayed', 'Churned')
GROUP BY offer
ORDER BY churn_rate_pct DESC;

-- Q10: Priority segments (contract x internet type) ranked by revenue at risk
SELECT
    contract,
    internet_type,
    COUNT(*)                                                     AS customers,
    SUM(churn_flag)                                              AS churned,
    ROUND(100.0 * SUM(churn_flag) / COUNT(*), 1)                 AS churn_rate_pct,
    ROUND(SUM(CASE WHEN churn_flag = 1 THEN monthly_charge END), 0) AS monthly_revenue_at_risk,
    ROUND(100.0 * SUM(CASE WHEN churn_flag = 1 THEN monthly_charge END)
          / SUM(SUM(CASE WHEN churn_flag = 1 THEN monthly_charge END)) OVER (), 1) AS pct_of_total_risk
FROM customers
WHERE customer_status IN ('Stayed', 'Churned')
GROUP BY contract, internet_type
ORDER BY monthly_revenue_at_risk DESC
LIMIT 5;