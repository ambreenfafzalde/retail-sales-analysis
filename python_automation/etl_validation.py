from snowflake_connection import get_snowflake_connection


def validate_test(cursor, test_name, query, expected_result):

    cursor.execute(query)

    actual_result = cursor.fetchone()[0]

    if actual_result == expected_result:
        status = "PASS"
    else:
        status = "FAIL"

    print(f"Test Name: {test_name}")
    print(f"Expected Result: {expected_result}")
    print(f"Actual Result: {actual_result}")
    print(f"Status: {status}")
    print("-" * 50)

    return status


connection = get_snowflake_connection()
cursor = connection.cursor()

try:
    # NULL Validation
    null_query = """
        SELECT COUNT(*)
        FROM RETAIL_DB.RAW.SALES_RAW
        WHERE SALE_DATE IS NULL
           OR PRODUCT IS NULL
           OR REGION IS NULL
           OR QUANTITY IS NULL
           OR UNIT_PRICE IS NULL
           OR TOTAL_SALES IS NULL
    """

    validate_test(
        cursor,
        "NULL Validation",
        null_query,
        0
    )
    # Retrieve source record count
    source_query = """
        SELECT COUNT(*)
        FROM RETAIL_DB.RAW.SALES_SOURCE_VW
    """

    cursor.execute(source_query)

    source_count = cursor.fetchone()[0]

    # Define target record count query
    target_query = """
        SELECT COUNT(*)
        FROM RETAIL_DB.RAW.SALES_RAW
    """

    # Execute automated validation
    validate_test(
        cursor,
        "Source-to-Target Record Count Validation",
        target_query,
        source_count
    )

        # Duplicate Validation
    duplicate_query = """
        SELECT COUNT(*)
        FROM (
            SELECT SALE_DATE, PRODUCT, REGION,
                   QUANTITY, UNIT_PRICE, TOTAL_SALES
            FROM RETAIL_DB.RAW.SALES_RAW
            GROUP BY SALE_DATE, PRODUCT, REGION,
                     QUANTITY, UNIT_PRICE, TOTAL_SALES
            HAVING COUNT(*) > 1
        ) AS duplicates
    """

    validate_test(
        cursor,
        "Duplicate Validation",
        duplicate_query,
        0
    )

finally:
    cursor.close()
    connection.close()