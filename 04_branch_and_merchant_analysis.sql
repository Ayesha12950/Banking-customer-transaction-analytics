USE banking_analytics;

-- 1. Top Cities by Transaction Volume & Failure Rate
SELECT
    Branch_City,
    COUNT(*) AS total_txns,
    ROUND(SUM(Amount), 2) AS total_volume,
    ROUND(
        (SUM(CASE WHEN Transaction_Status = 'Failed' THEN 1 ELSE 0 END) / COUNT(*)) * 100, 2
    ) AS failure_rate_pct
FROM Banking_Customer_Transaction_Analysis
GROUP BY Branch_City
ORDER BY total_volume DESC;

-- 2. Top Merchant Categories (Successful transactions only)
SELECT
    Merchant_Category,
    COUNT(*) AS txn_count,
    ROUND(SUM(Amount), 2) AS total_volume
FROM Banking_Customer_Transaction_Analysis
WHERE Transaction_Status = 'Successful'
GROUP BY Merchant_Category
ORDER BY total_volume DESC;
