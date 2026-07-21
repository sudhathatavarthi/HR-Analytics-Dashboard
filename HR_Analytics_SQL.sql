USE hr_analytics;

-- Total Employees
SELECT COUNT(*) AS Total_Employees
FROM employees;

-- View Complete Dataset
SELECT *
FROM employees;

-- Employees by Department
SELECT Department,
COUNT(*) AS Total_Employees
FROM employees
GROUP BY Department;

-- Attrition Count
SELECT Attrition,
COUNT(*) AS Employees
FROM employees
GROUP BY Attrition;

-- Attrition Rate
SELECT
ROUND(
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)
*100.0/COUNT(*),2) AS Attrition_Rate
FROM employees;

-- Overtime vs Attrition
SELECT OverTime,
Attrition,
COUNT(*) AS Employees
FROM employees
GROUP BY OverTime, Attrition;

-- Average Salary by Department
SELECT Department,
ROUND(AVG(MonthlyIncome),2) AS Avg_Salary
FROM employees
GROUP BY Department;

-- Job Satisfaction
SELECT JobSatisfaction,
COUNT(*) AS Employees
FROM employees
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;