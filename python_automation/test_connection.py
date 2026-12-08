from snowflake_connection import get_snowflake_connection

try:
    connection = get_snowflake_connection()

    print("PASS: Successfully connected to Snowflake")

except Exception as e:
    print("FAIL: Snowflake connection failed")
    print(f"Error: {e}")

finally:
    if "connection" in locals():
        connection.close()
        print("Snowflake connection closed")