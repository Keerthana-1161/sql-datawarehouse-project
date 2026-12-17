CREATE OR ALTER PROCEDURE bronze.load_bronze as 
BEGIN
	DECLARE @start_time DATETIME ,@end_time DATETIME
	PRINT'====================='
	PRINT 'Loading Bronze Layer'
	PRINT'====================='

	PRINT'====================='
	PRINT 'Loading CRM Tables'
	PRINT'====================='

	set @start_time = GETDATE()
	PRINT '>> Truncating table: bronze.crm_cust_info'
	truncate table bronze.crm_cust_info

	
	SET DATEFORMAT DMY;

	BULK INSERT bronze.crm_cust_info
	FROM 'C:\Users\keert\Downloads\Datawarehous\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	);
	set @end_time = GETDATE()
	print '>>Load Duration:'+ cast(Datediff(second,@start_time,@end_time)As NVARCHAR)+'seconds';
	print'-------------------------------'

	set @start_time = GETDATE()
	PRINT '>> Truncating table:  bronze.crm_prd_info'
	truncate table  bronze.crm_prd_info
	

	BULK INSERT bronze.crm_prd_info
	FROM 'C:\Users\keert\Downloads\Datawarehous\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	);
	set @end_time = GETDATE()
	print '>>Load Duration:'+ cast(Datediff(second,@start_time,@end_time)As NVARCHAR)+'seconds';
	print'-------------------------------'

	set @start_time = GETDATE()
	PRINT '>> Truncating table: bronze.crm_sales_details'
	truncate table bronze.crm_sales_details

	BULK INSERT bronze.crm_sales_details
	FROM 'C:\Users\keert\Downloads\Datawarehous\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	);
	set @end_time = GETDATE()
	print '>>Load Duration:'+ cast(Datediff(second,@start_time,@end_time)As NVARCHAR)+'seconds';
	print'-------------------------------'

	PRINT'====================='
	PRINT 'Loading ERP Tables'
	PRINT'====================='
	set @start_time = GETDATE()
	PRINT '>> Truncating table: bronze.erp_cust_az12'

	truncate table bronze.erp_cust_az12

	BULK INSERT bronze.erp_cust_az12
	FROM 'C:\Users\keert\Downloads\Datawarehous\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\cust_az12.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	);
	set @end_time = GETDATE()
	print '>>Load Duration:'+ cast(Datediff(second,@start_time,@end_time)As NVARCHAR)+'seconds';
	print'-------------------------------'
	set @start_time = GETDATE()
	PRINT '>> Truncating table: bronze.erp_LOC_A101'
	truncate table bronze.erp_LOC_A101

	BULK INSERT bronze.erp_LOC_A101
	FROM 'C:\Users\keert\Downloads\Datawarehous\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	);
	set @end_time = GETDATE()
	print '>>Load Duration:'+ cast(Datediff(second,@start_time,@end_time)As NVARCHAR)+'seconds';
	print'-------------------------------'
	set @start_time = GETDATE()
	PRINT '>> Truncating table: bronze.erp_PX_CAT_G1V2'
	truncate table bronze.erp_PX_CAT_G1V2

	BULK INSERT bronze.erp_PX_CAT_G1V2
	FROM 'C:\Users\keert\Downloads\Datawarehous\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	);
	set @end_time = GETDATE()
	print '>>Load Duration:'+ cast(Datediff(second,@start_time,@end_time)As NVARCHAR)+'seconds';
	print'-------------------------------'
END
