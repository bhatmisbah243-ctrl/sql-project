
CREATE DATABASE IF NOT EXISTS customer_churn_project;
USE customer_churn_project;

DROP TABLE IF EXISTS customer_churn;

CREATE TABLE customer_churn (
CustomerID INT PRIMARY KEY,
Gender VARCHAR(10),
SeniorCitizen TINYINT,
Partner VARCHAR(3),
Dependents VARCHAR(3),
Tenure INT,
InternetService VARCHAR(20),
Contract VARCHAR(30),
PaymentMethod VARCHAR(40),
MonthlyCharges DECIMAL(8,2),
TotalCharges DECIMAL(10,2),
Churn VARCHAR(3)
);

INSERT INTO customer_churn VALUES
(1001,'Male',0,'Yes','No',12,'Fiber optic','Month-to-month','Electronic check',70.35,844.20,'Yes'),
(1002,'Female',0,'No','No',24,'DSL','One year','Credit card',55.20,1324.80,'No'),
(1003,'Male',1,'No','No',3,'Fiber optic','Month-to-month','Electronic check',89.50,268.50,'Yes'),
(1004,'Female',0,'Yes','Yes',48,'DSL','Two year','Bank transfer',45.00,2160.00,'No'),
(1005,'Male',0,'Yes','Yes',60,'No','Two year','Mailed check',25.00,1500.00,'No'),
(1006,'Female',1,'No','No',8,'Fiber optic','Month-to-month','Electronic check',95.30,762.40,'Yes'),
(1007,'Male',0,'Yes','No',36,'DSL','One year','Credit card',60.10,2163.60,'No'),
(1008,'Female',0,'No','Yes',18,'Fiber optic','Month-to-month','Bank transfer',80.00,1440.00,'Yes'),
(1009,'Male',0,'Yes','Yes',72,'DSL','Two year','Credit card',50.00,3600.00,'No'),
(1010,'Female',1,'No','No',5,'Fiber optic','Month-to-month','Electronic check',99.99,499.95,'Yes');

-- KPI Queries
SELECT COUNT(*) AS Total_Customers FROM customer_churn;
SELECT COUNT(*) AS Churned_Customers FROM customer_churn WHERE Churn='Yes';
SELECT ROUND(100*SUM(Churn='Yes')/COUNT(*),2) AS Churn_Rate FROM customer_churn;
SELECT ROUND(AVG(MonthlyCharges),2) AS Avg_Monthly_Charge FROM customer_churn;

-- Business Queries
SELECT Gender,COUNT(*) Customers FROM customer_churn GROUP BY Gender;
SELECT Contract,COUNT(*) Churned FROM customer_churn WHERE Churn='Yes' GROUP BY Contract;
SELECT InternetService,COUNT(*) Customers FROM customer_churn GROUP BY InternetService;
SELECT PaymentMethod,COUNT(*) Customers FROM customer_churn GROUP BY PaymentMethod;
SELECT CustomerID,MonthlyCharges,
RANK() OVER(ORDER BY MonthlyCharges DESC) AS Charge_Rank
FROM customer_churn;

WITH tenure_groups AS (
SELECT *,
CASE
WHEN Tenure<=12 THEN '0-1 Year'
WHEN Tenure<=24 THEN '1-2 Years'
WHEN Tenure<=48 THEN '2-4 Years'
ELSE '4+ Years'
END AS Tenure_Group
FROM customer_churn
)
SELECT Tenure_Group,COUNT(*) Customers
FROM tenure_groups
GROUP BY Tenure_Group;

CREATE OR REPLACE VIEW churn_summary AS
SELECT Contract,
COUNT(*) Total_Customers,
SUM(Churn='Yes') Churned
FROM customer_churn
GROUP BY Contract;
