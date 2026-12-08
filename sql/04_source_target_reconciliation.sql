-- ============================================
-- Project: Retail Sales Performance Analysis
-- Purpose: Source-to-Target Reconciliation
-- ============================================

USE DATABASE RETAIL_DB;
USE SCHEMA RAW;


-- 1. Create source view

CREATE OR REPLACE VIEW RETAIL_DB.RAW.SALES_SOURCE_VW AS
SELECT
    $1::DATE AS SALE_DATE,
    $2::VARCHAR AS PRODUCT,
    $3::VARCHAR AS REGION,
    $4::INTEGER AS QUANTITY,
    $5::NUMBER(10,2) AS UNIT_PRICE,
    $6::NUMBER(12,2) AS TOTAL_SALES
FROM @RETAIL_DB.RAW.RETAIL_S3_STAGE_V2/sales.csv;


-- TEST 1: Source-to-Target Record Count
-- Expected Result: Both counts should match

SELECT
    'SOURCE' AS DATA_LOCATION,
    COUNT(*) AS RECORD_COUNT
FROM RETAIL_DB.RAW.SALES_SOURCE_VW

UNION ALL

SELECT
    'TARGET' AS DATA_LOCATION,
    COUNT(*) AS RECORD_COUNT
FROM RETAIL_DB.RAW.SALES_RAW;


-- TEST 2: Source MINUS Target
-- Expected Result: 0 rows

SELECT * FROM RETAIL_DB.RAW.SALES_SOURCE_VW
MINUS
SELECT * FROM RETAIL_DB.RAW.SALES_RAW;


-- TEST 3: Target MINUS Source
-- Expected Result: 0 rows

SELECT * FROM RETAIL_DB.RAW.SALES_RAW
MINUS
SELECT * FROM RETAIL_DB.RAW.SALES_SOURCE_VW;


-- TEST 4: Source Duplicate Validation
-- Expected Result: 0 rows

SELECT
    SALE_DATE,
    PRODUCT,
    REGION,
    QUANTITY,
    UNIT_PRICE,
    TOTAL_SALES,
    COUNT(*) AS DUPLICATE_COUNT
FROM RETAIL_DB.RAW.SALES_SOURCE_VW
GROUP BY
    SALE_DATE,
    PRODUCT,
    REGION,
    QUANTITY,
    UNIT_PRICE,
    TOTAL_SALES
HAVING COUNT(*) > 1;