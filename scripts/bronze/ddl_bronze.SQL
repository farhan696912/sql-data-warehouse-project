/*
===============================================================================
Script: Create Bronze Layer CRM Tables
===============================================================================

Script Purpose:
    This script creates the required CRM tables in the Bronze schema of the
    Data Warehouse.

    It first checks whether each table already exists. If it does, the
    existing table is dropped and recreated with the specified column names
    and data types.

    The following tables are created:
        - bronze.crm_cust_info
        - bronze.crm_prd_info
        - bronze.crm_sales_details

Usage:
    Execute this script after creating the DataWarehouse database and the
    Bronze schema.

Warning:
    Running this script will DROP existing tables before recreating them.
    All existing data stored in these tables will be permanently deleted.

===============================================================================
*/


IF OBJECT_ID ('bronze.crm_cust_info', 'U') IS NOT NULL
   DROP TABLE bronze.crm_cust_info;
CREATE TABLE bronze.crm_cust_info(
	cst_id INT,
	cst_key NVARCHAR(50),
	cst_firstname NVARCHAR(50),
	cst_lastname NVARCHAR(50),
	cst_marital_status NVARCHAR(50),
	cst_gndr NVARCHAR(50),
	cst_create_date DATE
);


IF OBJECT_ID ('bronze.crm_prd_info', 'U') IS NOT NULL
   DROP TABLE bronze.crm_prd_info;
CREATE TABLE bronze.crm_prd_info(
	prd_id INT,
	prd_key NVARCHAR(50),
	prd_nm NVARCHAR(50),
	prd_cost INT,
	prd_line NVARCHAR(50),
	prd_start_dt DATETIME,
	prd_end_dt DATETIME
);


IF OBJECT_ID ('bronze.crm_sales_details', 'U') IS NOT NULL
   DROP TABLE bronze.crm_sales_details;
CREATE TABLE bronze.crm_sales_details (
	sls_ord_num NVARCHAR(50),
	sls_prd_key NVARCHAR(50),
	sls_cust_id INT,
	sls_order_dt INT,
	sls_ship_dt INT,
	sls_due_dt INT,
	sls_sales INT,
	sls_quantity INT,
	sls_price INT
);
