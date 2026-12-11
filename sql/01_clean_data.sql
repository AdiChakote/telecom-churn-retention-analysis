DROP TABLE IF EXISTS customers;

CREATE TABLE customers AS
SELECT
    "Customer ID"                                   AS customer_id,
    "Gender"                                        AS gender,
    CAST("Age" AS INTEGER)                          AS age,
    "Married"                                       AS married,
    CAST("Number of Dependents" AS INTEGER)         AS dependents,
    "City"                                          AS city,
    CAST("Number of Referrals" AS INTEGER)          AS referrals,
    CAST("Tenure in Months" AS INTEGER)             AS tenure_months,
    "Offer"                                         AS offer,
    "Phone Service"                                 AS phone_service,
    "Multiple Lines"                                AS multiple_lines,
    "Internet Service"                              AS internet_service,
    COALESCE(NULLIF(TRIM("Internet Type"), ''), 'No Internet') AS internet_type,
    "Online Security"                               AS online_security,
    "Online Backup"                                 AS online_backup,
    "Device Protection Plan"                        AS device_protection,
    "Premium Tech Support"                          AS tech_support,
    "Streaming TV"                                  AS streaming_tv,
    "Streaming Movies"                              AS streaming_movies,
    "Streaming Music"                               AS streaming_music,
    "Unlimited Data"                                AS unlimited_data,
    "Contract"                                      AS contract,
    "Paperless Billing"                             AS paperless_billing,
    "Payment Method"                                AS payment_method,

    CASE WHEN CAST("Monthly Charge" AS REAL) < 0 THEN NULL
         ELSE CAST("Monthly Charge" AS REAL) END    AS monthly_charge,
    CASE WHEN CAST("Monthly Charge" AS REAL) < 0 THEN 1 ELSE 0 END AS charge_issue_flag,

    CAST("Total Charges" AS REAL)                   AS total_charges,
    CAST("Total Refunds" AS REAL)                   AS total_refunds,
    CAST("Total Revenue" AS REAL)                   AS total_revenue,
    "Customer Status"                               AS customer_status,
    NULLIF(TRIM("Churn Category"), '')              AS churn_category,
    NULLIF(TRIM("Churn Reason"), '')                AS churn_reason,

    -- Derived columns
    CASE WHEN "Customer Status" = 'Churned' THEN 1 ELSE 0 END AS churn_flag,
    CASE WHEN CAST("Tenure in Months" AS INTEGER) <= 6  THEN '1. 0-6 months'
         WHEN CAST("Tenure in Months" AS INTEGER) <= 12 THEN '2. 7-12 months'
         WHEN CAST("Tenure in Months" AS INTEGER) <= 24 THEN '3. 13-24 months'
         ELSE '4. 25+ months' END                   AS tenure_band
FROM customers_raw;