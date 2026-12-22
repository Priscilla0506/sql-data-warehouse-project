/*
===============================
Create Database and Schemas 
===============================
Script Purpose:
 This Script creates a new database names 'DataWarehouse' after checking if it already exists.
 If the database exists, it is dropped and recreated. Additionally, the script sets up three schemas
within the database : 'bronze' ,'silver' and 'gold'.

WARNING:
Running this script will drop the entire 'DataWarehouse' database if it exists.
All data in the database will be permanently deleted.Proceed with caution
and ensure you have proper backups before running this script.
*/


use master;
CREATE DATABASE DataWarehouse;

--Drop & recreate 'DataWarehouse' database--
if exists (select 1 from sys.databases where name='DataWarehouse')
begin
   alter database DataWarehouse set singl_user with rollback immediate;
   drop database
end
go
     
use DataWarehouse;
go

  --Create Schema--
create schema bronze;
go
  
create schema silver;
go
create schema gold;
go


