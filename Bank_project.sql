
-- Credit and Debit Card Dataset

CREATE DATABASE  bank_db;
use bank_db;

CREATE TABLE bank_data (
    customer_id        VARCHAR(50),
    customer_name      VARCHAR(100),
    account_number     BIGINT,
    transaction_date   VARCHAR(30),      
    transaction_type   VARCHAR(10),
    amount             DECIMAL(12,2),
    balance            DECIMAL(12,2),
    description        VARCHAR(100),
    branch             VARCHAR(50),
    transaction_method VARCHAR(30),
    currency           VARCHAR(10),
    bank_name          VARCHAR(60),
    high_risk_flag     VARCHAR(20),
    suspicious_flag    VARCHAR(20)
);

SELECT count(*) AS TOTAL_ROWS FROM bank_data;

SET SQL_SAFE_UPDATES = 0;
UPDATE bank_data
SET txn_date = STR_TO_DATE(transaction_date, '%d-%m-%Y %H:%i');
SET SQL_SAFE_UPDATES = 1;

SELECT MIN(txn_date), MAX(txn_date) FROM bank_data;

-- Total Credit Amount

SELECT ROUND(SUM(amount)/10000000, 2) AS total_credit_amount
FROM bank_data
WHERE transaction_type = 'Credit';

-- Total Debit Amount
SELECT ROUND(SUM(amount)/10000000, 2) AS total_debit_amount
FROM bank_data
WHERE transaction_type = 'Debit';

#  Credit to Debit Ratio
SELECT ROUND(
         SUM(CASE WHEN transaction_type = 'Credit' THEN amount END) /
         SUM(CASE WHEN transaction_type = 'Debit'  THEN amount END), 4
       ) AS credit_to_debit_ratio
FROM bank_data;

#  Net Transaction Amount
SELECT ROUND(
         SUM(CASE WHEN transaction_type = 'Credit' THEN amount ELSE 0 END) -
         SUM(CASE WHEN transaction_type = 'Debit'  THEN amount ELSE 0 END), 2
       ) AS Net_transaction_amount
FROM bank_data;

--  Account Activity Ratio
SELECT ROUND(COUNT(*) / SUM(balance), 6) AS overall_activity_ratio
FROM bank_data;

--  Transactions per Day / Week / Month
SELECT
  ROUND(COUNT(*) / COUNT(DISTINCT DATE(txn_date)), 2)AS avg_per_day,
  ROUND(COUNT(*) / COUNT(DISTINCT YEARWEEK(txn_date, 1)), 2)AS avg_per_week,
  ROUND(COUNT(*) / COUNT(DISTINCT DATE_FORMAT(txn_date,'%Y-%m')), 2) AS avg_per_month
FROM bank_data;

-- Total Transaction Amount by Branch
SELECT branch,
       ROUND(SUM(amount), 2) AS total_transaction_amount,
       COUNT(*) AS txn_count
FROM bank_data
GROUP BY branch
ORDER BY total_transaction_amount DESC;

-- Transaction Volume by Bank
SELECT bank_name,
       ROUND(SUM(amount), 2) AS total_transaction_amount,
       COUNT(*) AS txn_count
FROM bank_data
GROUP BY bank_name
ORDER BY total_transaction_amount DESC;

-- Transaction Method Distribution
SELECT transaction_method,
       COUNT(*) AS txn_count,
       CONCAT(ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2), '%') AS pct_of_total
FROM bank_data
GROUP BY transaction_method
ORDER BY txn_count DESC;

-- Branch Transaction Growth (month-over-month %)
WITH monthly AS (
    SELECT branch,
           DATE_FORMAT(txn_date, '%Y-%m') AS txn_month,
           SUM(amount)                    AS total_amount
    FROM bank_data
    WHERE txn_date < '2024-12-01'
    GROUP BY branch, DATE_FORMAT(txn_date, '%Y-%m')
)
SELECT branch,
       ROUND((MAX(CASE WHEN txn_month = '2024-11' THEN total_amount END)
            - MAX(CASE WHEN txn_month = '2024-01' THEN total_amount END))
            / MAX(CASE WHEN txn_month = '2024-01' THEN total_amount END) * 100, 2)
         AS growth_jan_to_nov_pct
FROM monthly
GROUP BY branch
ORDER BY growth_jan_to_nov_pct DESC;

-- High-Risk Transaction Flag
SELECT high_risk_flag, COUNT(*) AS txn_count, ROUND(SUM(amount),2) AS total_amount
FROM bank_data
GROUP BY high_risk_flag;

-- Suspicious Transaction Frequency
SELECT COUNT(*) AS suspicious_txn_count
FROM bank_data
WHERE suspicious_flag = 'Review';

