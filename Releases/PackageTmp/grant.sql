Create Login [IIS APPPOOL\NetIQWebApp] FROM WINDOWS
GO
USE QDB
GO
CREATE USER [IIS APPPOOL\NetIQWebApp] FOR LOGIN [IIS APPPOOL\NetIQWebApp]
GO
EXEC sp_addrolemember 'db_datareader', 'IIS APPPOOL\NetIQWebApp'
GO
EXEC sp_addrolemember 'db_datawriter','IIS APPPOOL\NetIQWebApp'