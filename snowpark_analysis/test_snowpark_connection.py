from snowpark_connection import get_snowpark_session

try:
    session = get_snowpark_session()

    print("Snowpark connection successful!")

    session.close()

except Exception as e:
    print("Connection failed:", e)