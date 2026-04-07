CREATE DATABASE HEALTHCARE_DATA;
GO
USE HEALTHCARE_DATA;
GO
SELECT TOP 10 *
FROM dbo.healthcare_raw;
GO

SELECT COUNT(*) AS Total_Records
FROM dbo.healthcare_raw;

-- Column names, data types, and maximum character lengths for the healthcare_raw table

SELECT
	COLUMN_NAME,
	DATA_TYPE,
	CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'healthcare_raw'

-- Checking for missing values in each column of the healthcare_raw table

SELECT
    SUM(CASE WHEN "Name" IS NULL THEN 1 ELSE 0 END) AS missing_name,
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS missing_age,
    SUM(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) AS missing_gender,
    SUM(CASE WHEN Blood_Type IS NULL THEN 1 ELSE 0 END) AS missing_blood_type,
    SUM(CASE WHEN Medical_Condition IS NULL THEN 1 ELSE 0 END) AS missing_medical_condition,
    SUM(CASE WHEN Date_of_Admission IS NULL THEN 1 ELSE 0 END) AS missing_admission_date,
    SUM(CASE WHEN Doctor IS NULL THEN 1 ELSE 0 END) AS missing_doctor,
    SUM(CASE WHEN Hospital IS NULL THEN 1 ELSE 0 END) AS missing_hospital,
    SUM(CASE WHEN Insurance_Provider IS NULL THEN 1 ELSE 0 END) AS missing_insurance,
    SUM(CASE WHEN Billing_Amount IS NULL THEN 1 ELSE 0 END) AS missing_billing_amount,
    SUM(CASE WHEN Room_Number IS NULL THEN 1 ELSE 0 END) AS missing_room_number,
    SUM(CASE WHEN Admission_Type IS NULL THEN 1 ELSE 0 END) AS missing_admission_type,
    SUM(CASE WHEN Discharge_Date IS NULL THEN 1 ELSE 0 END) AS missing_discharge_date,
    SUM(CASE WHEN Medication IS NULL THEN 1 ELSE 0 END) AS missing_medication,
    SUM(CASE WHEN Test_Results IS NULL THEN 1 ELSE 0 END) AS missing_test_results
FROM dbo.healthcare_raw;

SELECT
    SUM(CASE WHEN LTRIM(RTRIM(Gender)) = '' THEN 1 ELSE 0 END) AS blank_gender,
    SUM(CASE WHEN LTRIM(RTRIM(Medical_Condition)) = '' THEN 1 ELSE 0 END) AS blank_medical_condition,
    SUM(CASE WHEN LTRIM(RTRIM(Admission_Type)) = '' THEN 1 ELSE 0 END) AS blank_admission_type
FROM dbo.healthcare_raw;

-- Checking for duplicate records in the healthcare_raw table
SELECT
    Name,
    Age,
    Gender,
    Blood_Type,
    Medical_Condition,
    Date_of_Admission,
    Doctor,
    Hospital,
    Insurance_Provider,
    Billing_Amount,
    Room_Number,
    Admission_Type,
    Discharge_Date,
    Medication,
    Test_Results,
    COUNT(*) AS duplicate_count
FROM dbo.healthcare_raw
GROUP BY
    Name,
    Age,
    Gender,
    Blood_Type,
    Medical_Condition,
    Date_of_Admission,
    Doctor,
    Hospital,
    Insurance_Provider,
    Billing_Amount,
    Room_Number,
    Admission_Type,
    Discharge_Date,
    Medication,
    Test_Results
HAVING COUNT(*) > 1;
-- There are 534 duplicate records in the healthcare_raw table.

-- Checking for category values for consistency
-- Gender
SELECT DISTINCT Gender
FROM dbo.healthcare_raw
ORDER BY Gender;
-- Admission_Type
SELECT DISTINCT Admission_Type
FROM dbo.healthcare_raw
ORDER BY Admission_Type;
-- Medical_Condition
SELECT DISTINCT Medical_Condition
FROM dbo.healthcare_raw
ORDER BY Medical_Condition;
-- Test_Results
SELECT DISTINCT Test_Results
FROM dbo.healthcare_raw
ORDER BY Test_Results;
-- Blood_Type
SELECT DISTINCT Blood_Type
FROM dbo.healthcare_raw
ORDER BY Blood_Type;

-- Check Numeric ranges and check for abnormal values
-- AGE
SELECT
    MIN(TRY_CAST(Age AS INT)) AS min_age,
    MAX(TRY_CAST(Age AS INT)) AS max_age
FROM dbo.healthcare_raw;

SELECT *
FROM dbo.healthcare_raw
WHERE TRY_CAST(Age AS INT) IS NULL
   OR TRY_CAST(Age AS INT) < 0
   OR TRY_CAST(Age AS INT) > 120;
-- Billing_Amount
SELECT
    MIN(TRY_CAST(Billing_Amount AS DECIMAL(12,2))) AS min_billing_amount,
    MAX(TRY_CAST(Billing_Amount AS DECIMAL(12,2))) AS max_billing_amount
FROM dbo.healthcare_raw;

SELECT *
FROM dbo.healthcare_raw
WHERE TRY_CAST(Billing_Amount AS DECIMAL(12,2)) IS NULL;

-- Minimum age is 13 and maximum age is 89 in our dataset. There are no records with abnormal age values.
-- Minimum billing amount is £-2,008.49 and maximum billing amount is £52,764.28 in our dataset. There are no records with abnormal billing amount values.

-- Check for date formats and check for invalid dates
SELECT TOP 20
    Date_of_Admission,
    TRY_CAST(Date_of_Admission AS DATE) AS parsed_admission_date,
    Discharge_Date,
    TRY_CAST(Discharge_Date AS DATE) AS parsed_discharge_date
FROM dbo.healthcare_raw;
SELECT *
FROM dbo.healthcare_raw
WHERE TRY_CAST(Date_of_Admission AS DATE) IS NULL
   OR TRY_CAST(Discharge_Date AS DATE) IS NULL;
SELECT *
FROM dbo.healthcare_raw
WHERE TRY_CAST(Discharge_Date AS DATE) < TRY_CAST(Date_of_Admission AS DATE);

-- All dates are in valid date format and there are no records with invalid dates. There are no records where discharge date is before admission date.

-- Create clened healthcare table with appropriate data types and constraints

WITH deduped AS (
    SELECT
        LTRIM(RTRIM(Name)) AS name,
        TRY_CAST(Age AS INT) AS age,
        LTRIM(RTRIM(Gender)) AS gender,
        LTRIM(RTRIM(Blood_Type)) AS blood_type,
        LTRIM(RTRIM(Medical_Condition)) AS medical_condition,
        TRY_CAST(Date_of_Admission AS DATE) AS admission_date,
        LTRIM(RTRIM(Doctor)) AS doctor,
        LTRIM(RTRIM(Hospital)) AS hospital,
        LTRIM(RTRIM(Insurance_Provider)) AS insurance_provider,
        TRY_CAST(Billing_Amount AS DECIMAL(12,2)) AS billing_amount,
        TRY_CAST(Room_Number AS INT) AS room_number,
        LTRIM(RTRIM(Admission_Type)) AS admission_type,
        TRY_CAST(Discharge_Date AS DATE) AS discharge_date,
        LTRIM(RTRIM(Medication)) AS medication,
        LTRIM(RTRIM(Test_Results)) AS test_results,
        ROW_NUMBER() OVER (
            PARTITION BY
                LTRIM(RTRIM(Name)),
                TRY_CAST(Age AS INT),
                LTRIM(RTRIM(Gender)),
                LTRIM(RTRIM(Blood_Type)),
                LTRIM(RTRIM(Medical_Condition)),
                TRY_CAST(Date_of_Admission AS DATE),
                LTRIM(RTRIM(Doctor)),
                LTRIM(RTRIM(Hospital)),
                LTRIM(RTRIM(Insurance_Provider)),
                TRY_CAST(Billing_Amount AS DECIMAL(12,2)),
                TRY_CAST(Room_Number AS INT),
                LTRIM(RTRIM(Admission_Type)),
                TRY_CAST(Discharge_Date AS DATE),
                LTRIM(RTRIM(Medication)),
                LTRIM(RTRIM(Test_Results))
            ORDER BY (SELECT NULL)
        ) AS rn
    FROM dbo.healthcare_raw
)
SELECT
    name,
    age,
    gender,
    blood_type,
    medical_condition,
    admission_date,
    doctor,
    hospital,
    insurance_provider,
    billing_amount,
    room_number,
    admission_type,
    discharge_date,
    medication,
    test_results
INTO dbo.healthcare_clean
FROM deduped
WHERE rn = 1;
GO
-- Standerdize Categories Admission_Type and Gender
-- Admission_Type
UPDATE dbo.healthcare_clean
SET admission_type = CASE
    WHEN LOWER(admission_type) IN ('emergency', 'er') THEN 'Emergency'
    WHEN LOWER(admission_type) = 'urgent' THEN 'Urgent'
    WHEN LOWER(admission_type) = 'elective' THEN 'Elective'
    ELSE admission_type
END;
-- Gender
UPDATE dbo.healthcare_clean
SET gender = CASE
    WHEN LOWER(gender) IN ('m', 'male') THEN 'Male'
    WHEN LOWER(gender) IN ('f', 'female') THEN 'Female'
    ELSE gender
END;
-- Name
UPDATE dbo.healthcare_clean
SET name = 
    (
    SELECT STRING_AGG(
        CONCAT(
            UPPER(LEFT(value, 1)),
            LOWER(SUBSTRING(value, 2, LEN(value)))
        ), ' '
    )
    FROM STRING_SPLIT(LTRIM(RTRIM(Name)), ' ')
);


SELECT name FROM dbo.healthcare_clean;

-- Recheck dulicates after standardization
SELECT
    name,
    age,
    gender,
    blood_type,
    medical_condition,
    admission_date,
    doctor,
    hospital,
    insurance_provider,
    billing_amount,
    room_number,
    admission_type,
    discharge_date,
    medication,
    test_results,
    COUNT(*) AS duplicate_count
FROM dbo.healthcare_clean
GROUP BY
    name,
    age,
    gender,
    blood_type,
    medical_condition,
    admission_date,
    doctor,
    hospital,
    insurance_provider,
    billing_amount,
    room_number,
    admission_type,
    discharge_date,
    medication,
    test_results
HAVING COUNT(*) > 1;
-- There are no duplicate records in the healthcare_clean table after standardization.

--- Create a new Feature table with derived features for analysis and modeling
SELECT
    age,
    gender,
    blood_type,
    medical_condition,
    insurance_provider,
    admission_type,
    medication,
    test_results,
    doctor,
    hospital,
    room_number,
    billing_amount,
    admission_date,
    discharge_date,
    DATEDIFF(DAY, admission_date, discharge_date) AS los,
    MONTH(admission_date) AS admission_month,
    DATENAME(WEEKDAY, admission_date) AS admission_weekday,
    CASE
        WHEN DATENAME(WEEKDAY, admission_date) IN ('Saturday', 'Sunday') THEN 1
        ELSE 0
    END AS is_weekend_admission,
    CASE
        WHEN DATEDIFF(DAY, admission_date, discharge_date) > 23 THEN 1
        ELSE 0
    END AS prolonged_los
INTO dbo.healthcare_features
FROM dbo.healthcare_clean;
--- los is code for Length of Stay, calculated as the number of days between admission and discharge.
--- Check the new features created in the healthcare_features table
SELECT TOP 10 *
FROM dbo.healthcare_features;

-- Correct the column name 'is_weekend_admission' to 'weekend_admission' for better readability and consistency with other column names.
EXEC sp_rename 'dbo.healthcare_features.is_weekend_admission', 'weekend_admission', 'COLUMN';

ALTER TABLE dbo.healthcare_features
ALTER COLUMN admission_month NVARCHAR(20);

-- Update the admission_month column to store the month name instead of the month number for better interpretability.
UPDATE dbo.healthcare_features
SET admission_month = DATENAME(MONTH, admission_date);

-- Check the range for Length of Stay (los) feature
SELECT
    MIN(los) AS min_los,
    MAX(los) AS max_los,
    AVG(CAST(los AS FLOAT)) AS avg_los
FROM dbo.healthcare_features;

-- Understanding the distribution of the prolonged length of stay (prolonged_los) feature
SELECT
    prolonged_los,
    COUNT(*) AS total_cases,
    CAST(100.0 * COUNT(*) / SUM(COUNT(*)) OVER () AS DECIMAL(5,2)) AS pct_of_total
FROM dbo.healthcare_features
GROUP BY prolonged_los;
-- There are 12780 cases (23.25%) with prolonged length of stay (los > 23 days) and 42,186 cases (76.75%) with non-prolonged length of stay (los <= 23 days) in our dataset.