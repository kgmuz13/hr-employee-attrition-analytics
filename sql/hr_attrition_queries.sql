-- HR attrition KPI queries
-- Dataset: Kaggle IBM HR Analytics Attrition (pavansubhasht/ibm-hr-analytics-attrition-dataset)
-- Load the CSV into a table named hr_attrition first.

-- 1. Overall attrition rate
SELECT COUNT(*) AS total_employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM hr_attrition;

-- 2. Attrition by department
SELECT Department, COUNT(*) AS employees,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM hr_attrition GROUP BY Department ORDER BY attrition_rate_pct DESC;

-- 3. Attrition by job role
SELECT JobRole, COUNT(*) AS employees,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM hr_attrition GROUP BY JobRole ORDER BY attrition_rate_pct DESC;

-- 4. Attrition by overtime
SELECT OverTime, COUNT(*) AS employees,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM hr_attrition GROUP BY OverTime ORDER BY attrition_rate_pct DESC;

-- 5. Left vs stayed profile
SELECT Attrition, COUNT(*) AS employees,
       ROUND(AVG(MonthlyIncome), 2) AS avg_monthly_income,
       ROUND(AVG(YearsAtCompany), 1) AS avg_years_at_company,
       ROUND(AVG(Age), 1) AS avg_age
FROM hr_attrition GROUP BY Attrition;
