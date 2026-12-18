/*
===============================================================================
    Script: Create DataWarehouse Database and Schemas
===============================================================================

    Purpose:
        This script checks whether the 'DataWarehouse' database exists.
        If it does not exist, the database is created.
        It then creates three schemas inside the database:
            1. bronze - Stores raw data from source systems.
            2. silver - Stores cleaned and transformed data.
            3. gold   - Stores business-ready data for analytics and reporting.

    Warning:
        This script checks only for the existence of the database, NOT the
        schemas. If the database already exists and the schemas have already
        been created, executing this script again will result in errors.

===============================================================================
*/

-- Check if the database exists; if not, create it.
IF NOT EXISTS (
    SELECT 1
    FROM sys.databases
    WHERE name = 'DataWarehouse'
)
BEGIN
    CREATE DATABASE DataWarehouse;
END;
GO

-- Switch to the DataWarehouse database.
USE DataWarehouse;
GO

-- Create Bronze schema.
CREATE SCHEMA bronze;
GO

-- Create Silver schema.
CREATE SCHEMA silver;
GO

-- Create Gold schema.
CREATE SCHEMA gold;
GO
