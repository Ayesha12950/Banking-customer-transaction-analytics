# Banking-customer-transaction-analytics
End-to-end Banking Customer &amp; Transaction Analysis using MySQL Workbench.

# Banking Customer & Transaction Analysis using SQL

![MySQL](https://img.shields.io/badge/Database-MySQL-4479A1?style=flat&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-orange?style=flat)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen?style=flat)

An end-to-end SQL analytics project exploring retail banking transactions, digital channel reliability, customer value segmentation, branch city performance, merchant spending categories, and monthly trends using **MySQL Workbench**.

---

## Table of Contents
- [Project Overview](#project-overview)
- [Business Problem & Questions](#business-problem--questions)
- [Dataset Schema](#dataset-schema)
- [Repository Structure](#repository-structure)
- [Key Analytical Highlights](#key-analytical-highlights)
- [Key Business Insights](#key-business-insights)
- [Recommendations](#recommendations)
- [How to Run This Project](#how-to-run-this-project)
- [Tools & SQL Concepts Used](#tools--sql-concepts-used)
- [Author](#author)

---

## Project Overview
Retail banks generate high volumes of daily transaction data across branches, ATMs, and digital platforms. This project transforms raw banking transaction records into actionable business intelligence by evaluating overall transaction KPIs, identifying high-risk failure points across payment channels, segmenting high-value customers, and uncovering monthly and tier-based spending patterns.

---

## Business Problem & Questions
This analysis is designed to answer key operational, customer, and strategic questions:
1. **Data Integrity:** Are there missing values or duplicate `Transaction_ID` records affecting reporting accuracy?
2. **Overall Performance:** What are the total transactions, unique customers, total transaction volume, and average ticket size?
3. **Transaction & Channel Reliability:** Which transaction types drive the most volume, and which channels (ATM, UPI, Mobile App, Internet Banking, Branch) suffer the highest failure rates?
4. **Customer Segmentation:** How does transaction activity vary across account types (Savings, Current, Salary) and age groups? Who are the top 10 highest-value customers?
5. **Branch & Merchant Insights:** Which branch cities generate the highest volume and failure rates? Which merchant categories lead successful spending?
6. **Advanced Trends:** How does transaction volume trend month-over-month? Who are the top 3 customers within each account type? How do failure rates differ across low, medium, and high-value transaction tiers?

---

## Dataset Schema
- **Database:** `banking_analytics`
- **Table:** `Banking_Customer_Transaction_Analysis`

| Column Name | Description |
| :--- | :--- |
| `Transaction_ID` | Unique identifier for each banking transaction |
| `Customer_ID` | Unique identifier for each customer |
| `Customer_Name` | Name of the account holder |
| `Customer_Age` | Age of the customer |
| `City` | Customer's city of residence |
| `Account_Type` | Type of bank account (e.g., Savings, Current, Salary) |
| `Transaction_Date` | Date the transaction occurred |
| `Transaction_Type` | Category of transaction (e.g., Withdrawal, Deposit, Transfer, Bill Payment) |
| `Amount` | Monetary value of the transaction |
| `Channel` | Platform used (e.g., ATM, Internet Banking, Mobile App, UPI, Branch) |
| `Merchant_Category` | Spending category for merchant transactions |
| `Transaction_Status` | Outcome of the transaction (`Successful` / `Failed`) |
| `Branch_City` | City of the bank branch associated with the transaction |

---

## Repository Structure
```text
banking-customer-transaction-analytics/
│
├── 01_data_setup_and_cleaning.sql         # Database setup, row count, null & duplicate checks
├── 02_transaction_and_channel_analysis.sql# Overall KPIs, transaction types, channel failure rates
├── 03_customer_analysis.sql               # Account type breakdown, age groups, top 10 customers
├── 04_branch_and_merchant_analysis.sql    # Branch city volume/failure rates & top merchant categories
├── 05_advanced_analytics.sql              # Monthly trends, CTEs + DENSE_RANK(), value tier analysis
└── README.md                              # Project documentation and findings

