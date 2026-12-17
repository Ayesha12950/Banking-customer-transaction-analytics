USE banking_analytics;

-- 1. Monthly Transaction Trend (Volume & Transaction Count)
SELECT
    LEFT(Transaction_Date, 7) AS txn_month,
    COUNT(*) AS total_txns,
    ROUND(SUM(Amount), 2) AS total_volume,
    ROUND(AVG(Amount), 2) AS avg_amount
FROM Banking_Customer_Transaction_Analysis
GROUP BY txn_month
ORDER BY txn_month;

-- 2. Rank Top Customers Within Each Account Type (Window Function)
WITH customer_totals AS (
    SELECT
        Account_Type,
        Customer_ID,
        Customer_Name,
        ROUND(SUM(Amount), 2) AS total_volume
    FROM Banking_Customer_Transaction_Analysis
    WHERE Transaction_Status = 'Successful'
    GROUP BY Account_Type, Customer_ID, Customer_Name
),
ranked_customers AS (
    SELECT
        *,
        DENSE_RANK() OVER (PARTITION BY Account_Type ORDER BY total_volume DESC) AS rank_in_account
    FROM customer_totals
)
SELECT *
FROM ranked_customers
WHERE rank_in_account <= 3
ORDER BY Account_Type, rank_in_account;

-- 3. High-Value vs. Standard Transaction Breakdown
SELECT
    CASE
        WHEN Amount >= 40000 THEN 'High Value (>= 40,000)'
        WHEN Amount BETWEEN 15000 AND 39999.99 THEN 'Medium Value (15,000 - 39,999)'
        ELSE 'Low Value (< 15,000)'
    END AS amount_tier,
    COUNT(*) AS txn_count,
    ROUND(SUM(Amount), 2) AS total_volume,
    ROUND(
        (SUM(CASE WHEN Transaction_Status = 'Failed' THEN 1 ELSE 0 END) / COUNT(*)) * 100, 2
    ) AS failure_rate_pct
FROM Banking_Customer_Transaction_Analysis
GROUP BY amount_tier
ORDER BY total_volume DESC;
