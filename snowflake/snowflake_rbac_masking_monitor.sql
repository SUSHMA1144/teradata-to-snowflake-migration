USE ROLE SECURITYADMIN;
CREATE ROLE IF NOT EXISTS sf_analyst;
CREATE ROLE IF NOT EXISTS sf_engineer;
GRANT ROLE sf_analyst TO ROLE sf_engineer;
GRANT ROLE sf_engineer TO ROLE SYSADMIN;
GRANT ROLE sf_analyst TO USER SUSHMA;

-- Privileges
GRANT USAGE ON WAREHOUSE migration_wh TO ROLE sf_analyst;
GRANT USAGE ON DATABASE retail_sf TO ROLE sf_analyst;
GRANT USAGE ON SCHEMA retail_sf.core TO ROLE sf_analyst;
GRANT SELECT ON ALL TABLES IN SCHEMA retail_sf.core TO ROLE sf_analyst;
GRANT SELECT ON FUTURE TABLES IN SCHEMA retail_sf.core TO ROLE sf_analyst;
GRANT INSERT, UPDATE, DELETE, TRUNCATE ON ALL TABLES
  IN SCHEMA retail_sf.core TO ROLE sf_engineer;
GRANT INSERT, UPDATE, DELETE, TRUNCATE ON FUTURE TABLES
  IN SCHEMA retail_sf.core TO ROLE sf_engineer;

-- Resource monitor
USE ROLE ACCOUNTADMIN;
CREATE OR REPLACE RESOURCE MONITOR migration_rm WITH CREDIT_QUOTA = 5
  TRIGGERS ON 80 PERCENT DO NOTIFY
           ON 100 PERCENT DO SUSPEND;
ALTER WAREHOUSE migration_wh SET RESOURCE_MONITOR = migration_rm;

-- Masking policy
CREATE MASKING POLICY IF NOT EXISTS retail_sf.core.email_mask
AS (val STRING) RETURNS STRING ->
  CASE
    WHEN CURRENT_ROLE() IN ('SF_ENGINEER', 'SYSADMIN', 'ACCOUNTADMIN') THEN val
    ELSE REGEXP_REPLACE(val, '.+@', '*****@')
  END;
ALTER TABLE retail_sf.core.customers MODIFY COLUMN email
  SET MASKING POLICY retail_sf.core.email_mask;

-- Test: masked
USE ROLE sf_analyst;
USE WAREHOUSE migration_wh;
SELECT email FROM retail_sf.core.customers LIMIT 5;

-- Test: full value
USE ROLE SYSADMIN;
SELECT email FROM retail_sf.core.customers LIMIT 5;