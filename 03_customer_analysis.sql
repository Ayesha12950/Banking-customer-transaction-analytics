USE banking_analytics;

-- 1. Account Type Breakdown (Savings, Current, Salary)
SELECT
    Account_Type,
    COUNT(DISTINCT Customer_ID) AS unique_customers,
    COUNT(*) AS total_txns,
    ROUND(SUM(Amount), 2) AS total_volume
FROM Banking_Customer_Transaction_Analysis
GROUP BY Account_Type
ORDER BY total_volume DESC;

-- 2. Customer Age Group Analysis
SELECT
    CASE
        WHEN Customer_Age < 25 THEN 'Under 25'
        WHEN Customer_Age BETWEEN 25 AND 40 THEN '25-40'
        WHEN Customer_Age BETWEEN 41 AND 60 THEN '41-60'
        ELSE '60+'
    END AS age_group,
    COUNT(DISTINCT Customer_ID) AS customers,
    COUNT(*) AS total_txns,
    ROUND(SUM(Amount), 2) AS total_volume
FROM Banking_Customer_Transaction_Analysis
GROUP BY age_group
ORDER BY total_volume DESC;

-- 3. Top 10 Highest-Value Customers (Successful transactions only)
SELECT
    Customer_ID,
    Customer_Name,
    Account_Type,
    City,
    COUNT(*) AS successful_txns,
    ROUND(SUM(Amount), 2) AS total_volume
FROM Banking_Customer_Transaction_Analysis
WHERE Transaction_Status = 'Successful'
GROUP BY Customer_ID, Customer_Name, Account_Type, City
ORDER BY total_volume DESC
LIMIT 10;
