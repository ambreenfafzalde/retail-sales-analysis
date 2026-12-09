from snowpark_connection import get_snowpark_session
from snowflake.snowpark.functions import col, month, year, sum

def load_sales_data(session):
    return session.table("RETAIL_DB.RAW.SALES_RAW")

def transform_sales_data(df):
    df = df.with_column("MONTH", month(col("SALE_DATE")))
    df = df.with_column("YEAR", year(col("SALE_DATE")))
    return df

def calculate_product_sales(df):
    product_sales = df.group_by("PRODUCT").agg(
        sum("TOTAL_SALES").alias("REVENUE")
    )

    product_sales = product_sales.sort(
        col("REVENUE").desc()
    )

    return product_sales

def calculate_regional_sales(df):
    regional_sales = df.group_by("REGION").agg(
        sum("TOTAL_SALES").alias("REVENUE")
    )

    regional_sales = regional_sales.sort(
        col("REVENUE").desc()
    )

    return regional_sales

def calculate_monthly_sales(df):
    monthly_sales = df.group_by("YEAR", "MONTH").agg(
        sum("TOTAL_SALES").alias("REVENUE")
    )

    monthly_sales = monthly_sales.sort("YEAR", "MONTH")

    return monthly_sales

def calculate_units_revenue(df):
    units_revenue = df.group_by("PRODUCT").agg(
        sum("QUANTITY").alias("UNITS_SOLD"),
        sum("TOTAL_SALES").alias("REVENUE")
    )

    return units_revenue

def calculate_aov(df):
    aov = df.agg(
        (sum("TOTAL_SALES") / sum("QUANTITY")).alias("AOV")
    )

    return aov

def save_transformed_data(df):
    df.write.mode("overwrite").save_as_table(
        "RETAIL_DB.RAW.SALES_TRANSFORMED"
    )

    print("Transformed data saved successfully!")

    
session = None

try:
    session = get_snowpark_session()

    df = load_sales_data(session)
    df = transform_sales_data(df)

    product_sales = calculate_product_sales(df)
    regional_sales = calculate_regional_sales(df)
    monthly_sales = calculate_monthly_sales(df)
    units_revenue = calculate_units_revenue(df)
    aov = calculate_aov(df)

    save_transformed_data(df)

    print("Pipeline completed successfully!")

except Exception as e:
    print(f"Pipeline failed: {e}")
    raise

finally:
    if session is not None:
        session.close()