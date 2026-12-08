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