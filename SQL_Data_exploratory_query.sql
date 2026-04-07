-- ANALYTIC  Queries: Healthcare Data Analysis
-- Average LOS by Medical Condition
SELECT
    medical_condition,
    COUNT(*) AS cases,
    AVG(CAST(los AS FLOAT)) AS avg_los,
    ROUND(100.0 * AVG(CAST(prolonged_los AS FLOAT)), 2) AS prolonged_rate_pct
FROM dbo.healthcare_features
GROUP BY medical_condition
ORDER BY avg_los DESC;

-- Average LOS by Admission Type
SELECT
    admission_type,
    COUNT(*) AS cases,
    AVG(CAST(los AS FLOAT)) AS avg_los,
    ROUND(100.0 * AVG(CAST(prolonged_los AS FLOAT)), 2) AS prolonged_rate_pct
FROM dbo.healthcare_features
GROUP BY admission_type
ORDER BY prolonged_rate_pct DESC;

-- Average LOS by Gender
SELECT
    gender,
    COUNT(*) AS cases,
    AVG(CAST(los AS FLOAT)) AS avg_los,
    ROUND(100.0 * AVG(CAST(prolonged_los AS FLOAT)), 2) AS prolonged_rate_pct
FROM dbo.healthcare_features
GROUP BY gender
ORDER BY avg_los DESC;

-- Monthly Admission Trends
SELECT
    admission_month,
    COUNT(*) AS admissions,
    AVG(CAST(los AS FLOAT)) AS avg_los,
    ROUND(100.0 * AVG(CAST(prolonged_los AS FLOAT)), 2) AS prolonged_rate_pct
FROM dbo.healthcare_features
GROUP BY admission_month
ORDER BY admission_month;

-- Test Results and LOS
SELECT
    test_results,
    COUNT(*) AS cases,
    AVG(CAST(los AS FLOAT)) AS avg_los,
    ROUND(100.0 * AVG(CAST(prolonged_los AS FLOAT)), 2) AS prolonged_rate_pct
FROM dbo.healthcare_features
GROUP BY test_results
ORDER BY prolonged_rate_pct DESC;
-- create a view for healthcare dashboard
CREATE VIEW dbo.healthcare_dashboard AS
SELECT
    *,
    CASE
        WHEN age < 30 THEN 'Under 30'
        WHEN age BETWEEN 30 AND 49 THEN '30-49'
        WHEN age BETWEEN 50 AND 69 THEN '50-69'
        ELSE '70+'
    END AS age_group
FROM dbo.healthcare_features;

SELECT
    age_group,
    gender,
    COUNT(*) AS cases,
    AVG(CAST(los AS FLOAT)) AS avg_los,
    AVG(CAST(prolonged_los AS FLOAT)) AS prolonged_rate
FROM dbo.healthcare_dashboard
GROUP BY age_group, gender
ORDER BY age_group, gender;