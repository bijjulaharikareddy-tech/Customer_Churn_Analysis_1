
USE customer_churn_analysis;
SHOW TABLES;
SELECT COUNT(*) AS total_customers FROM customer_churn_cleaned;
SELECT `Churn Label`, COUNT(*) AS total_customers FROM customer_churn_cleaned GROUP BY `Churn Label`;
SELECT ROUND(SUM(CASE WHEN `Churn Label`='Yes' THEN 1 ELSE 0 END) *100.0/COUNT(*),2) AS churn_rate_percentage FROM customer_churn_cleaned;
SELECT ROUND(SUM(CASE WHEN `Churn Label`='No' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS retention_rate_percentage FROM customer_churn_cleaned;
SELECT Gender, COUNT(*) AS total_customers, SUM(CASE WHEN `Churn Label`='Yes' THEN 1 ELSE 0 END) AS churned_customers, ROUND(SUM(CASE WHEN `Churn Label`='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS Churn_percentage FROM customer_churn_cleaned GROUP BY Gender;
SELECT Contract, COUNT(*) AS total_customers, SUM(CASE WHEN `Churn Label`='Yes' THEN 1 ELSE 0 END) AS churned_customers, ROUND(SUM(CASE WHEN `Churn Label`='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS Churn_percentage FROM customer_churn_cleaned GROUP BY Contract ORDER BY churn_percentage DESC;
SELECT CASE WHEN `Tenure Months`<=12 THEN '0-12 Months' WHEN `Tenure Months`<= 24 THEN '13-24 Months' WHEN `Tenure Months`<=48 THEN '25-48 Months' ELSE '49-72 Months' END AS tenure_group, COUNT(*) AS total_customers, SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END) AS churned_customers, ROUND(SUM( CASE WHEN `Churn Label`= 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) ,2 ) AS churn_rate FROM customer_churn_cleaned GROUP BY tenure_group ORDER BY MIN(`Tenure Months`);
SELECT `Payment Method`, COUNT(*) AS total_customers, SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END) AS churned_customers FROM customer_churn_cleaned GROUP BY `Payment Method` ORDER BY churned_customers DESC;
SELECT `Internet Service`, COUNT(*) AS total_customers, SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END) AS churned_customers FROM customer_churn_cleaned GROUP BY `Internet Service`;
SELECT `Churn Reason`,COUNT(*) AS total_customers FROM customer_churn_cleaned WHERE `Churn Label`='Yes' GROUP BY `Churn Reason` ORDER BY total_customers DESC;
SELECT `Churn Label`, ROUND(AVG(`Monthly Charges`),2) AS average_monnthly_charges FROM customer_churn_cleaned GROUP BY `CHURN Label`;

