use bank;
-- first lets see what is in this dataset
select * from bank;

-- Let’s understand the bank dataset using SQL queries with Aggregation, Window functions, and OLAP operations.
-- Customers with high balance
SELECT age, job, balance
FROM bank
WHERE balance > 10000;

-- High-balance customers who made a deposit
SELECT age, job, balance
FROM bank
WHERE balance > 10000 AND deposit = 'yes'
ORDER BY balance DESC;

-- Loan vs deposit relationship
SELECT loan, deposit, COUNT(*) AS customers
FROM bank
GROUP BY loan, deposit
ORDER BY loan, deposit;

-- Loan + Housing loan vs deposit relationship
SELECT loan, housing, deposit, COUNT(*) AS customers
FROM bank
GROUP BY loan, housing, deposit;

-- Call duration stats for deposit outcome
SELECT deposit,
       AVG(duration) AS avg_call_duration,
       MAX(duration) AS longest_call,
       MIN(duration) AS shortest_call
FROM bank
GROUP BY deposit;

--Distribution of customers by education and marital status
SELECT education, marital, COUNT(*) AS customer_count
FROM bank
GROUP BY education, marital
ORDER BY education, customer_count DESC;

--Rank customers by balance within each job
SELECT month, sno, duration,
       SUM(duration) OVER (PARTITION BY month ORDER BY sno) AS running_total_duration
FROM bank;

-- Find top 5 highest balance customers
SELECT sno, job, balance
FROM (
    SELECT sno, job, balance,
           ROW_NUMBER() OVER (ORDER BY balance DESC) AS rn
    FROM bank
) t
WHERE rn <= 5;

-- Average campaign contacts and previous contacts per education level
SELECT education, AVG(campaign) AS avg_campaign, AVG(previous) AS avg_previous
FROM bank
GROUP BY education;

-- Count of deposits by job and education
SELECT job, education, COUNT(*) AS deposit_count
FROM bank
WHERE deposit = 'yes'
GROUP BY ROLLUP (job, education);

-- Deposits by job, marital, and education
SELECT job, marital, education, COUNT(*) AS deposit_count
FROM bank
WHERE deposit = 'yes'
GROUP BY CUBE (job, marital, education);

-- Find change in campaign count compared to previous row
SELECT sno, campaign,
       LAG(campaign, 1, 0) OVER (ORDER BY sno) AS previous_campaign,
       campaign - LAG(campaign, 1, 0) OVER (ORDER BY sno) AS campaign_diff
FROM bank;

