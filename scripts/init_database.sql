/*
======================================================
Create Database and Schemas
======================================================
Purpose:
  Script checks for a "DataWarehouse" database. If it exists, that database is dropped and is recreated.
  Otherwise, the database is created normally. Schemas are then created within the database, for "bronze",
  "silver", and "gold".

WARNING:
  Be aware the the script will drop the "DataWarehouse" database if it currently exists. All data stored 
  within will be lost. Ensure all data within the existing database is backed up before running the script
  as is.
*/

USE master;
GO

-- Drops and recreates the "DataWarehouse" database 
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
  ALTER DATABASE DataWarehouse SET SINGLE USER WITH ROLLBACK IMMEDIATE;
  DROP DATABASE DataWarehouse
END;
GO

-- Creates the datawarehouse  
CREATE DATABASE DataWarehouse;
GO
 
USE DataWarehouse;
GO

-- Creates the Schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
