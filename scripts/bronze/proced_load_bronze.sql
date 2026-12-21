/*
===============================================================================
Stored Procedure: bronze.load_bronze
===============================================================================

Script Purpose:
    This stored procedure loads raw data from CSV source files into the
    Bronze Layer of the Data Warehouse.

    It performs a full data refresh by truncating the existing Bronze tables
    and bulk inserting fresh data from the CRM and ERP source systems.

    The procedure also tracks and displays the execution time for each table
    load, along with the total batch execution time.

Tables Loaded:

    CRM Source System:
        - bronze.crm_cust_info
        - bronze.crm_prd_info
        - bronze.crm_sales_details

    ERP Source System:
        - bronze.erp_cust_az12
        - bronze.erp_loc_a101
        - bronze.erp_px_cat_g1v2

Execution Steps:
    1. Start the Bronze Layer loading process.
    2. Truncate existing data from each Bronze table.
    3. Bulk insert fresh data from the corresponding CSV files.
    4. Calculate and display individual table load durations.
    5. Calculate and display the total batch execution duration.
    6. Handle errors using the TRY...CATCH block.

Execution:
    EXECUTE bronze.load_bronze;

Warning:
    - This procedure uses TRUNCATE TABLE before loading new data.
      All existing records in the target tables will be removed.
    - Ensure that all source CSV files exist at the specified file paths.
    - SQL Server must have permission to access the source files.
    - Update the file paths according to your local environment.
    - If an error occurs during execution, the CATCH block displays
      the error details.

===============================================================================
*/


CREATE OR ALTER PROCEDURE bronze.load_bronze AS 
BEGIN 
    DECLARE @start_time DATETIME, @end_time DATETIME;
    DECLARE @batch_start_time DATETIME, @batch_end_time DATETIME;

    BEGIN TRY
        SET @batch_start_time = GETDATE();

        PRINT '==================================================';
        PRINT 'Loading Bronze Layer';
        PRINT '==================================================';

        PRINT '--------------------------------------------------';
        PRINT 'Loading CRM Tables';
        PRINT '--------------------------------------------------';

        SET @start_time = GETDATE();
        PRINT'>> Truncating Table: bronze.crm_cust_info <<';
        TRUNCATE TABLE bronze.crm_cust_info
        PRINT'>> Inserting Data Into: bronze.crm_cust_info <<';
        BULK INSERT bronze.crm_cust_info
        FROM 'C:\Users\farhan\Downloads\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds'
        PRINT '>> --------------'

        SET @start_time = GETDATE();
        PRINT'>> Truncating Table: bronze.crm_prd_info <<';
        TRUNCATE TABLE bronze.crm_prd_info
        PRINT'>> Inserting Data Into: bronze.crm_prd_info <<';
        BULK INSERT bronze.crm_prd_info
        FROM 'C:\Users\farhan\Downloads\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds'
        PRINT '>> --------------'

        SET @start_time = GETDATE();
        PRINT'>> Truncating Table: bronze.crm_sales_details <<';
        TRUNCATE TABLE bronze.crm_sales_details
        PRINT'>> Inserting Data Into: bronze.crm_sales_details <<';
        BULK INSERT bronze.crm_sales_details
        FROM 'C:\Users\farhan\Downloads\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds'
        PRINT '>> --------------'

        PRINT '--------------------------------------------------';
        PRINT 'Loading ERP Tables';
        PRINT '--------------------------------------------------';

        SET @start_time = GETDATE();
        PRINT'>> Truncating Table: bronze.erp_cust_az12 <<';
        TRUNCATE TABLE bronze.erp_cust_az12
        PRINT'>> Inserting Data Into: bronze.erp_cust_az12 <<';
        BULK INSERT bronze.erp_cust_az12
        FROM 'C:\Users\farhan\Downloads\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds'
        PRINT '>> --------------'

        SET @start_time = GETDATE();
        PRINT'>> Truncating Table: bronze.erp_loc_a101 <<';
        TRUNCATE TABLE bronze.erp_loc_a101
        PRINT'>> Inserting Data Into: bronze.erp_loc_a101 <<';
        BULK INSERT bronze.erp_loc_a101
        FROM 'C:\Users\farhan\Downloads\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds'
        PRINT '>> --------------'

        SET @start_time = GETDATE();
        PRINT'>> Truncating Table: bronze.erp_px_cat_g1v2 <<';
        TRUNCATE TABLE bronze.erp_px_cat_g1v2
        PRINT'>> Inserting Data Into: bronze.erp_px_cat_g1v2 <<';
        BULK INSERT bronze.erp_px_cat_g1v2
        FROM 'C:\Users\farhan\Downloads\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds'
        PRINT '>> --------------'

        SET @batch_end_time = GETDATE();

        PRINT '==================================================';
        PRINT 'Loading Bronze Layer is Completed';
        PRINT 'Total Load Duration: ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
        PRINT '==================================================';

    END TRY
    BEGIN CATCH
        PRINT '=================================================';
        PRINT 'ERROR OCCURED DURING THE LOADING OF BRONZE LAYER'
        PRINT 'ERROR MESSAGE' + ERROR_MESSAGE();
        PRINT 'ERROR MESSAGE' + CAST (ERROR_NUMBER() AS NVARCHAR);
        PRINT 'ERROR MESSAGE' + CAST (ERROR_STATE() AS NVARCHAR);
        PRINT '=================================================';
    END CATCH
END


EXECUTE bronze.load_bronze
