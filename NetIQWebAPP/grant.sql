Create Login [IIS APPPOOL\DefaultAppPool] FROM WINDOWS
GO
USE QDB
GO
CREATE USER [IIS APPPOOL\DefaultAppPool] FOR LOGIN [IIS APPPOOL\DefaultAppPool]
GO
EXEC sp_addrolemember 'db_datareader', 'DefaultAppPool'
GO
EXEC sp_addrolemember 'db_datawriter','DefaultAppPool'
GO
USE TSMCDB
GO
CREATE USER [IIS APPPOOL\DefaultAppPool] FOR LOGIN [IIS APPPOOL\DefaultAppPool]
GO
EXEC sp_addrolemember 'db_datareader', 'DefaultAppPool'
GO
EXEC sp_addrolemember 'db_datawriter','DefaultAppPool'
