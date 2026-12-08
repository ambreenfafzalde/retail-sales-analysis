-- ============================================
-- Project: Retail Sales Performance Analysis
-- Purpose: Data Ingestion from AWS S3
-- ============================================

USE DATABASE RETAIL_DB;
USE SCHEMA RAW;

-- 1. Verify source file availability
LIST @RETAIL_DB.RAW.RETAIL_S3_STAGE_V2;

-- 2. Preview source data
SELECT *
FROM @RETAIL_DB.RAW.RETAIL_S3_STAGE_V2/sales.csv
LIMIT 10;

-- 3. Load source data into target table
COPY INTO RETAIL_DB.RAW.SALES_RAW
FROM @RETAIL_DB.RAW.RETAIL_S3_STAGE_V2
FILES = ('sales.csv')
ON_ERROR = 'ABORT_STATEMENT';

-- 4. Verify loaded data
SELECT *
FROM RETAIL_DB.RAW.SALES_RAW
LIMIT 10;

-- 5. Verify target record count
SELECT COUNT(*) AS TARGET_RECORD_COUNT
FROM RETAIL_DB.RAW.SALES_RAW;