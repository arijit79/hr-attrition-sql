-- HR Attrition analysis (MySQL-compatible SQL; verified on SQLite)
-- Table: employees (see data/hr_attrition.csv)

-- 01_attrition_rate
SELECT ROUND(100.0*SUM(attrition='Yes')/COUNT(*),1) AS attrition_rate_pct, COUNT(*) AS employees FROM employees;

-- 02_by_department
SELECT department, COUNT(*) AS employees, ROUND(100.0*SUM(attrition='Yes')/COUNT(*),1) AS attrition_pct FROM employees GROUP BY department ORDER BY attrition_pct DESC;

-- 03_overtime_effect
SELECT overtime, COUNT(*) AS employees, ROUND(100.0*SUM(attrition='Yes')/COUNT(*),1) AS attrition_pct FROM employees GROUP BY overtime;

-- 04_income_band
SELECT CASE WHEN monthly_income<4000 THEN 'Under 4k' WHEN monthly_income<8000 THEN '4k-8k' ELSE '8k+' END AS income_band, COUNT(*) AS employees, ROUND(100.0*SUM(attrition='Yes')/COUNT(*),1) AS attrition_pct FROM employees GROUP BY income_band ORDER BY attrition_pct DESC;

-- 05_early_tenure
SELECT CASE WHEN years_at_company<2 THEN 'Under 2 years' ELSE '2+ years' END AS tenure, COUNT(*) AS employees, ROUND(100.0*SUM(attrition='Yes')/COUNT(*),1) AS attrition_pct FROM employees GROUP BY tenure;

-- 06_role_rank
SELECT job_role, COUNT(*) AS employees, ROUND(100.0*SUM(attrition='Yes')/COUNT(*),1) AS attrition_pct, RANK() OVER (ORDER BY 100.0*SUM(attrition='Yes')/COUNT(*) DESC) AS risk_rank FROM employees GROUP BY job_role;

