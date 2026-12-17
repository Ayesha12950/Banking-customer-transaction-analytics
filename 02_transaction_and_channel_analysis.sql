USE banking_analytics;

-- 1. Overall KPIs
SELECT
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT Customer_ID) AS total_customers,
    ROUND(SUM(Amount), 2) AS total_volume,
    ROUND(AVG(Amount), 2) AS avg_transaction_amount
FROM Banking_Customer_Transaction_Analysis;

-- 2. Volume by Transaction Type (Withdrawal, Deposit, Transfer, Bill Payment, etc.)
SELECT
    Transaction_Type,
    COUNT(*) AS txn_count,
    ROUND(SUM(Amount), 2) AS total_amount,
    ROUND(AVG(Amount), 2) AS avg_amount
FROM Banking_Customer_Transaction_Analysis
GROUP BY Transaction_Type
ORDER BY total_amount DESC;

-- 3. Channel Usage & Failure Rate (ATM, Internet Banking, Mobile App, UPI, Branch)
SELECT
    Channel,
    COUNT(*) AS total_txns,
    SUM(CASE WHEN Transaction_Status = 'Successful' THEN 1 ELSE 0 END) AS successful_txns,
    SUM(CASE WHEN Transaction_Status = 'Failed' THEN 1 ELSE 0 END) AS failed_txns,
    ROUND(
        (SUM(CASE WHEN Transaction_Status = 'Failed' THEN 1 ELSE 0 END) / COUNT(*)) * 100, 2
    ) AS failure_rate_pct
FROM Banking_Customer_Transaction_Analysis
GROUP BY Channel
ORDER BY failure_rate_pct DESC;
