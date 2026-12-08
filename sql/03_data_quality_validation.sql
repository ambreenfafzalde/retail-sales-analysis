-- ============================================
-- Project: Retail Sales Performance Analysis
-- Purpose: Data Quality Validation
-- ============================================

USE DATABASE RETAIL_DB;
USE SCHEMA RAW;

-- TEST 1: NULL Validation
-- Expected Result: All counts should be 0

SELECT
    COUNT(*) - COUNT(SALE_DATE) AS NULL_SALE_DATE,
    COUNT(*) - COUNT(PRODUCT) AS NULL_PRODUCT,
    COUNT(*) - COUNT(REGION) AS NULL_REGION,
    COUNT(*) - COUNT(QUANTITY) AS NULL_QUANTITY,
    COUNT(*) - COUNT(UNIT_PRICE) AS NULL_UNIT_PRICE,
    COUNT(*) - COUNT(TOTAL_SALES) AS NULL_TOTAL_SALES
FROM RETAIL_DB.RAW.SALES_RAW;


-- TEST 2: Duplicate Validation
-- Expected Result: 0 rows

SELECT
    SALE_DATE,
    PRODUCT,
    REGION,
    QUANTITY,
    UNIT_PRICE,
    TOTAL_SALES,
    COUNT(*) AS DUPLICATE_COUNT
FROM RETAIL_DB.RAW.SALES_RAW
GROUP BY
    SALE_DATE,
    PRODUCT,
    REGION,
    QUANTITY,
    UNIT_PRICE,
    TOTAL_SALES
HAVING COUNT(*) > 1;


-- TEST 3: Invalid Quantity Validation
-- Expected Result: 0 rows

SELECT *
FROM RETAIL_DB.RAW.SALES_RAW
WHERE QUANTITY <= 0;


-- TEST 4: Invalid Unit Price Validation
-- Expected Result: 0 rows

SELECT *
FROM RETAIL_DB.RAW.SALES_RAW
WHERE UNIT_PRICE <= 0;


-- TEST 5: Total Sales Calculation Validation
-- Expected Result: 0 rows

SELECT
    SALE_DATE,
    PRODUCT,
    QUANTITY,
    UNIT_PRICE,
    TOTAL_SALES,
    ROUND(QUANTITY * UNIT_PRICE, 2) AS EXPECTED_TOTAL_SALES
FROM RETAIL_DB.RAW.SALES_RAW
WHERE TOTAL_SALES <> ROUND(QUANTITY * UNIT_PRICE, 2);