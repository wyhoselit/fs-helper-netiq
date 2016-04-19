IF OBJECT_ID ( 'dbo.DataSourceRemoval_CCMP_Cleanup', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DataSourceRemoval_CCMP_Cleanup]
GO


CREATE PROCEDURE [dbo].[DataSourceRemoval_CCMP_Cleanup]
WITH ENCRYPTION
AS
	DECLARE @objid int,@rc int
	DECLARE @virtualksid int
	
	DECLARE mpcursor CURSOR FOR SELECT ObjID, VirtualKSID FROM dbo.CC_OCMPToDelete
	OPEN mpcursor

	FETCH NEXT FROM mpcursor INTO @objid, @virtualksid
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		IF EXISTS (SELECT 1 FROM dbo.MonitoringPolicy
			WHERE ObjID = @objid AND VirtualKSID = @virtualksid)
		BEGIN
			EXEC @rc = dbo.DeleteMonitoringPolicy @objid, @virtualksid
			
			
			IF (@rc <> 0 OR @@ERROR <> 0)
			BEGIN
				RAISERROR('DataSourceRemoval_CCMP_Cleanup: Failed to dbo.DeleteMonitoringPolicy @objid(%d), @ksbagid(%d).',
				10,-1, @objid, @virtualksid)
				GOTO cont_upholdccmp
			END
		END

		DELETE FROM dbo.CC_OCMPToDelete WHERE ObjID = @objid AND VirtualKSID = @virtualksid
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('DataSourceRemoval_CCMP_Cleanup: Failed to DELETE FROM dbo.CC_OCMPToDelete @objid(%d), @ksbagid(%d).',
			10,-1, @objid, @virtualksid)
			GOTO cont_upholdccmp
		END

		cont_upholdccmp:
		FETCH NEXT FROM mpcursor INTO @objid, @virtualksid
	END
	
	DEALLOCATE mpcursor

	RETURN 0




GO


