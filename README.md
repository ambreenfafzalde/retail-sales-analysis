# Retail Sales Performance Analysis

## Initial Data Quality Assessment

| Validation | Findings | Required Action |
|---|---|---|
| Total records | 100 | No action required |
| Missing values | 0 | No action required  |
| Duplicate records | 0 | No action required |
| Invalid dates | 0 | No action required |
| Negative quantities | 0 | No action required |
| Invalid prices | 0 | No action required |
| Missing derived columns | 0 | No action required |
| Date Column Format | String | Convert to DATE in Snowpark |

## Data Storage

- Cloud Provider: AWS
- Storage Service: Amazon S3
- Region: us-east-1
- Bucket: retail-sales-analysis-raw-2026
- Source File: raw/sales.csv
- File Format: CSV
- Total Records: 100
- Storage Layer: Raw


# Snow Flake credentials
ambreenafzal
Thisismysnowflakepassword12


- Bucket: retail-sales-analysis-raw
- Source File: raw/sales.csv


## Python ETL Test Automation

Implemented basic ETL test automation using Python
and the Snowflake Python Connector.

### Automated Validations

- Source-to-target record count validation
- NULL value validation
- Duplicate record validation

### Automation Features

- Reusable validation function
- Dynamic source record count
- Expected vs. actual result comparison
- Automated PASS/FAIL status
- Database connection cleanup
- Environment variables for connection configuration

### Python Files

| File | Description |
|---|---|
| snowflake_connection.py | Establishes Snowflake connection |
| test_connection.py | Tests database connectivity |
| etl_validation.py | Executes automated ETL tests |

### Execute Automated Tests

Run the following command from the project root:

`python python_automation/etl_validation.py`


## Project Architecture

AWS S3 → Snowflake Raw Table → Snowpark Transformation
→ Snowflake Transformed Table → Streamlit Dashboard

## Technology Stack

| Technology | Purpose |
|---|---|
| AWS S3 | Source data storage |
| Snowflake | Data storage and processing |
| SQL | Data validation and reconciliation |
| Python | ETL automation and exception handling |
| Snowpark | Data transformation and aggregation |
| Streamlit | Data visualization |
| GitHub | Version control |

## Business Findings

- Total revenue: $52,725.07
- Total units sold: 1,010
- Average revenue per unit: $52.20
- Highest-performing product: Product C
- Highest-performing region: North
- Product C generated 44.3% of total revenue.

## Dashboard Screenshots

### Sales Overview

![Dashboard Overview](screenshots/dashboard_overview.png)

### Regional and Monthly Sales

![Regional and Monthly Sales](screenshots/regional_monthly_sales.png)

### Units Sold vs Revenue

![Units Sold vs Revenue](screenshots/units_vs_revenue.png)

## Conclusion

Successfully developed an end-to-end retail sales
data pipeline using AWS S3, Snowflake, Python,
Snowpark and Streamlit.

Performed data quality testing, source-to-target
reconciliation, data transformation and business
metric calculations.