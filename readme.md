# Teradata to Snowflake Migration (Practice Project)

## Overview
A hands-on project that migrates three tables (customers, products
and orders) from Teradata to Snowflake using AWS S3.

## Tools
Teradata, BTEQ, TPT, AWS S3, AWS IAM, Snowflake

## Flow
Teradata -> TPT export (CSV) -> AWS S3 -> Snowflake

## Steps
1. Created the tables in Teradata and loaded test data
2. Exported the tables to CSV files using TPT
3. Uploaded the files to S3
4. Created an IAM policy and role for S3 access
5. Created a Snowflake storage integration and updated the trust policy
6. Created the tables, file format and external stage
7. Loaded the data with COPY INTO
8. Validated the data in both systems

## Validation results
| Check                        | Teradata     | Snowflake    |
|------------------------------|--------------|--------------|
| Customers row count          | 3,653        | 3,653        |
| Products row count           | 50           | 50           |
| Orders row count             | 36,530       | 36,530       |
| Total order amount           | 9,490,780.00 | 9,490,780.00 |
| Distinct customers in orders | 3,650        | 3,650        |
| Null emails                  | 0            | 0            |
| Sum of customer IDs          | 6,674,031    | 6,674,031    |

Order dates (2015-01-01 to 2024-12-31), status-wise counts and
totals, and sample rows also matched.

## Access control and cost
- Role-based access with analyst and engineer roles
- Email masking policy for analyst access
- Resource monitor on the migration warehouse

## Repository structure
| Folder       | Contents                                  |
|--------------|-------------------------------------------|
| teradata/    | Table creation, test data and TPT scripts |
| aws/         | IAM and trust policies (placeholders)     |
| snowflake/   | Setup, load, validation and access scripts |
| sample_data/ | Sample CSV rows                           |

## Run order (Snowflake)
1. storage_integration.sql
2. tables_stage.sql
3. copy_into.sql
4. validation.sql
5. rbac_masking_monitor.sql

## Challenge and fix
I had not worked much with TPT, so writing the export script was
difficult at first. I learned how the producer operator, consumer
operator and schema fit together, got help from colleagues where
I was stuck, and then completed the CSV export.

## Note
This is a personal practice project using made-up data.
Account details and credentials are replaced with placeholders.
