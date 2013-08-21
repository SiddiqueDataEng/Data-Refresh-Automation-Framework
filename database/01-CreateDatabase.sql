/*
 * Data Refresh Automation Framework
 * Project #82 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: SSIS
 * Created: 2014
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'RefreshETL')
BEGIN
    ALTER DATABASE RefreshETL SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE RefreshETL;
END
GO

CREATE DATABASE RefreshETL
ON PRIMARY
(
    NAME = 'RefreshETL_Data',
    FILENAME = 'C:\SQLData\RefreshETL_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'RefreshETL_Log',
    FILENAME = 'C:\SQLData\RefreshETL_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE RefreshETL SET RECOVERY SIMPLE;
ALTER DATABASE RefreshETL SET AUTO_UPDATE_STATISTICS ON;
GO

USE RefreshETL;
GO

PRINT 'Database RefreshETL created successfully';
PRINT 'Project: Data Refresh Automation Framework';
PRINT 'Description: Periodic refresh cycle automation';
GO
