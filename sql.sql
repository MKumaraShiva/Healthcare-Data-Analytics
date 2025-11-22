-- ============================================
-- STEP 1: CREATE ROLES AND ASSIGN TO USER
-- ============================================
CREATE ROLE HEALTH_APP_ADMIN;
CREATE ROLE HEALTH_ANALYST;

GRANT ROLE HEALTH_APP_ADMIN TO USER SHIVUKUMARA;
GRANT ROLE HEALTH_ANALYST TO USER SHIVUKUMARA;

-- ============================================
-- STEP 2: GRANT ACCOUNT-LEVEL PERMISSIONS
-- ============================================
GRANT CREATE DATABASE ON ACCOUNT TO ROLE HEALTH_APP_ADMIN;
GRANT CREATE WAREHOUSE ON ACCOUNT TO ROLE HEALTH_APP_ADMIN;

-- ============================================
-- STEP 3: CREATE WAREHOUSE
-- ============================================
USE ROLE HEALTH_APP_ADMIN;

CREATE OR REPLACE WAREHOUSE HEALTH_WH
WITH 
    WAREHOUSE_SIZE = 'XSMALL'
    AUTO_SUSPEND = 60
    AUTO_RESUME = TRUE
    INITIALLY_SUSPENDED = TRUE;

-- ============================================
-- STEP 4: CREATE DATABASE AND SCHEMAS
-- ============================================
CREATE OR REPLACE DATABASE HEALTHCARE_DB;

CREATE OR REPLACE SCHEMA HEALTHCARE_DB.RAW;
CREATE OR REPLACE SCHEMA HEALTHCARE_DB.CLEAN;
CREATE OR REPLACE SCHEMA HEALTHCARE_DB.ANALYTICS;

-- ============================================
-- STEP 5: GRANT PERMISSIONS TO ANALYST ROLE
-- ============================================
GRANT USAGE ON WAREHOUSE HEALTH_WH TO ROLE HEALTH_ANALYST;
GRANT USAGE ON DATABASE HEALTHCARE_DB TO ROLE HEALTH_ANALYST;
GRANT USAGE ON ALL SCHEMAS IN DATABASE HEALTHCARE_DB TO ROLE HEALTH_ANALYST;
GRANT SELECT ON ALL TABLES IN DATABASE HEALTHCARE_DB TO ROLE HEALTH_ANALYST;
GRANT SELECT ON ALL VIEWS IN DATABASE HEALTHCARE_DB TO ROLE HEALTH_ANALYST;
GRANT SELECT ON FUTURE TABLES IN DATABASE HEALTHCARE_DB TO ROLE HEALTH_ANALYST;
GRANT SELECT ON FUTURE VIEWS IN DATABASE HEALTHCARE_DB TO ROLE HEALTH_ANALYST;

-- ============================================
-- STEP 6: CREATE RAW TABLE FOR DATA INGESTION
-- ============================================
USE DATABASE HEALTHCARE_DB;
USE SCHEMA RAW;
USE WAREHOUSE HEALTH_WH;

CREATE OR REPLACE TABLE PATIENT_DATA_RAW (
    PATIENT_ID VARCHAR(50),
    NAME VARCHAR(200),
    DOB VARCHAR(50),
    GENDER VARCHAR(20),
    DIAGNOSIS VARCHAR(500)
);

-- ============================================
-- STEP 7: INSERT SAMPLE HEALTHCARE DATA
-- ============================================

INSERT INTO PATIENT_DATA_RAW (PATIENT_ID, NAME, DOB, GENDER, DIAGNOSIS) VALUES
('P001', 'John Smith', '1985-03-15', 'Male', 'Type 2 Diabetes'),
('P002', 'Sarah Johnson', '1990-07-22', 'Female', 'Hypertension'),
('P003', 'Michael Brown', '1978-11-30', 'Male', 'Asthma'),
('P004', 'Emily Davis', '1995-02-14', 'Female', 'Migraine'),
('P005', 'David Wilson', '1982-09-08', 'Male', 'Type 2 Diabetes'),
('P006', 'Jennifer Garcia', '1988-05-19', 'Female', 'Anxiety Disorder'),
('P007', 'Robert Martinez', '1975-12-03', 'Male', 'Hypertension'),
('P008', 'Lisa Anderson', '1992-08-27', 'Female', 'Depression'),
('P009', 'William Taylor', '1980-04-11', 'Male', 'Chronic Back Pain'),
('P010', 'Mary Thomas', '1987-10-05', 'Female', 'Type 2 Diabetes'),
('P011', 'James Rodriguez', '1993-01-18', 'Male', 'Allergic Rhinitis'),
('P012', 'Patricia Lee', '1989-06-25', 'Female', 'Hypothyroidism'),
('P013', 'Christopher White', '1976-03-09', 'Male', 'Hypertension'),
('P014', 'Linda Harris', '1991-11-14', 'Female', 'GERD'),
('P015', 'Daniel Clark', '1984-07-30', 'Male', 'Sleep Apnea'),
('P016', 'Barbara Lewis', '1979-02-21', 'Female', 'Osteoarthritis'),
('P017', 'Matthew Walker', '1986-09-16', 'Male', 'Type 2 Diabetes'),
('P018', 'Nancy Hall', '1994-04-07', 'Female', 'Asthma'),
('P019', 'Joseph Allen', '1981-12-12', 'Male', 'Hypertension'),
('P020', 'Susan Young', '1990-08-03', 'Female', 'Fibromyalgia'),
('P021', 'Thomas King', '1977-05-28', 'Male', 'Coronary Artery Disease'),
('P022', 'Karen Wright', '1988-01-09', 'Female', 'Irritable Bowel Syndrome'),
('P023', 'Charles Lopez', '1983-10-22', 'Male', 'Type 2 Diabetes'),
('P024', 'Betty Hill', '1992-03-17', 'Female', 'Anxiety Disorder'),
('P025', 'Richard Scott', '1974-11-06', 'Male', 'Chronic Kidney Disease'),
('P026', 'Margaret Green', '1989-07-14', 'Female', 'Polycystic Ovary Syndrome'),
('P027', 'Steven Adams', '1985-02-28', 'Male', 'Hypertension'),
('P028', 'Dorothy Baker', '1991-09-11', 'Female', 'Migraine'),
('P029', 'Paul Gonzalez', '1980-06-04', 'Male', 'Hyperlipidemia'),
('P030', 'Sandra Nelson', '1987-12-19', 'Female', 'Type 2 Diabetes'),
('P031', 'Mark Carter', '1978-08-08', 'Male', 'Asthma'),
('P032', 'Carol Mitchell', '1993-04-26', 'Female', 'Depression'),
('P033', 'Donald Perez', '1982-01-13', 'Male', 'Hypertension'),
('P034', 'Ashley Roberts', '1990-10-30', 'Female', 'Endometriosis'),
('P035', 'George Turner', '1976-05-17', 'Male', 'Type 2 Diabetes'),
('P036', 'Michelle Phillips', '1988-11-23', 'Female', 'Hypothyroidism'),
('P037', 'Kenneth Campbell', '1984-07-01', 'Male', 'Sleep Apnea'),
('P038', 'Kimberly Parker', '1992-02-08', 'Female', 'Anxiety Disorder'),
('P039', 'Edward Evans', '1979-09-25', 'Male', 'COPD'),
('P040', 'Deborah Edwards', '1986-04-20', 'Female', 'Rheumatoid Arthritis'),
('P041', 'Brian Collins', '1981-12-15', 'Male', 'Hypertension'),
('P042', 'Donna Stewart', '1994-08-02', 'Female', 'Migraine'),
('P043', 'Ronald Morris', '1975-03-11', 'Male', 'Type 2 Diabetes'),
('P044', 'Laura Rogers', '1989-10-28', 'Female', 'Asthma'),
('P045', 'Kevin Reed', '1983-06-14', 'Male', 'Gout'),
('P046', 'Helen Cook', '1991-01-07', 'Female', 'Celiac Disease'),
('P047', 'Jason Morgan', '1977-11-19', 'Male', 'Hypertension'),
('P048', 'Sharon Bell', '1988-07-26', 'Female', 'Depression'),
('P049', 'Jeffrey Murphy', '1985-02-10', 'Male', 'Type 2 Diabetes'),
('P050', 'Cynthia Bailey', '1992-09-05', 'Female', 'Lupus');

-- ============================================
-- STEP 8: CREATE CLEANED TABLE
-- ============================================
USE SCHEMA CLEAN;

CREATE OR REPLACE TABLE PATIENT_DATA AS
SELECT
    PATIENT_ID,
    UPPER(TRIM(NAME)) AS NAME,
    TRY_TO_DATE(DOB, 'YYYY-MM-DD') AS DOB,
    UPPER(TRIM(GENDER)) AS GENDER,
    UPPER(TRIM(DIAGNOSIS)) AS DIAGNOSIS
FROM HEALTHCARE_DB.RAW.PATIENT_DATA_RAW
WHERE PATIENT_ID IS NOT NULL;

-- ============================================
-- STEP 9: CREATE ANALYTICS VIEWS
-- ============================================
USE SCHEMA ANALYTICS;

CREATE OR REPLACE VIEW DIAGNOSIS_SUMMARY AS
SELECT
    DIAGNOSIS,
    COUNT(*) AS PATIENT_COUNT,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS PERCENTAGE
FROM HEALTHCARE_DB.CLEAN.PATIENT_DATA
WHERE DIAGNOSIS IS NOT NULL
GROUP BY DIAGNOSIS
ORDER BY PATIENT_COUNT DESC;

-- Age distribution view
CREATE OR REPLACE VIEW PATIENT_AGE_STATS AS
SELECT
    GENDER,
    COUNT(*) AS PATIENT_COUNT,
    ROUND(AVG(DATEDIFF(YEAR, DOB, CURRENT_DATE())), 1) AS AVG_AGE,
    MIN(DATEDIFF(YEAR, DOB, CURRENT_DATE())) AS MIN_AGE,
    MAX(DATEDIFF(YEAR, DOB, CURRENT_DATE())) AS MAX_AGE
FROM HEALTHCARE_DB.CLEAN.PATIENT_DATA
WHERE DOB IS NOT NULL
GROUP BY GENDER;

-- Gender distribution view
CREATE OR REPLACE VIEW GENDER_DISTRIBUTION AS
SELECT
    GENDER,
    COUNT(*) AS PATIENT_COUNT,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS PERCENTAGE
FROM HEALTHCARE_DB.CLEAN.PATIENT_DATA
WHERE GENDER IS NOT NULL
GROUP BY GENDER;

-- ============================================
-- STEP 10: VERIFICATION QUERIES
-- ============================================

-- Check raw data
SELECT 'RAW TABLE' AS SOURCE, COUNT(*) AS TOTAL_RECORDS
FROM HEALTHCARE_DB.RAW.PATIENT_DATA_RAW;

-- Check cleaned data
SELECT 'CLEAN TABLE' AS SOURCE, 
       COUNT(*) AS TOTAL_RECORDS, 
       COUNT(DISTINCT DIAGNOSIS) AS UNIQUE_DIAGNOSES
FROM HEALTHCARE_DB.CLEAN.PATIENT_DATA;

-- View diagnosis summary
SELECT * FROM HEALTHCARE_DB.ANALYTICS.DIAGNOSIS_SUMMARY;

-- View age statistics
SELECT * FROM HEALTHCARE_DB.ANALYTICS.PATIENT_AGE_STATS;

-- View gender distribution
SELECT * FROM HEALTHCARE_DB.ANALYTICS.GENDER_DISTRIBUTION;

-- Sample data check
SELECT * FROM HEALTHCARE_DB.CLEAN.PATIENT_DATA LIMIT 10;
