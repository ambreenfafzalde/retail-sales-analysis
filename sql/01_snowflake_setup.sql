-- ============================================
-- Project: Retail Sales Performance Analysis
-- Purpose: Snowflake Environment Setup
-- ============================================

-- 1. Create database
CREATE DATABASE IF NOT EXISTS RETAIL_DB;

-- 2. Create schema
CREATE SCHEMA IF NOT EXISTS RETAIL_DB.RAW;

-- 3. Set database and schema context
USE DATABASE RETAIL_DB;
USE SCHEMA RAW;

-- 4. Create CSV file format
CREATE FILE FORMAT IF NOT EXISTS MY_CSV_FORMAT
    TYPE = 'CSV'
    FIELD_DELIMITER = ','
    SKIP_HEADER = 1;

-- 5. Create external stage
CREATE STAGE IF NOT EXISTS RETAIL_S3_STAGE_V2
    URL = 's3://retail-sales-analysis-raw-2026/raw/'
    STORAGE_INTEGRATION = RETAIL_S3_INTEGRATION_V2
    FILE_FORMAT = MY_CSV_FORMAT;

-- 6. Create raw sales table
CREATE TABLE IF NOT EXISTS SALES_RAW (
    SALE_DATE DATE,
    PRODUCT VARCHAR(100),
    REGION VARCHAR(50),
    QUANTITY INTEGER,
    UNIT_PRICE NUMBER(10,2),
    TOTAL_SALES NUMBER(12,2)
);

-- 7. Verify stage connectivity
LIST @RETAIL_S3_STAGE_V2;

-- 8. Verify table structure
DESC TABLE SALES_RAW;