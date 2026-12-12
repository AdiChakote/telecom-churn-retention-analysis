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