IF OBJECT_ID ( 'dbo.CreateConnectorMachine', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateConnectorMachine]
GO


CREATE PROCEDURE [dbo].[CreateConnectorMachine]
            @machineobjid int output,
            @machinename varchar(128 ),
            @viewgroupname varchar(128) = NULL,
            @timezone int = NULL,
            @daylight int = NULL,
            @activetimezone int = NULL,
            @machtype int = 0,       
            @string1 varchar(128),
            @string2 varchar(128),
            @string3 varchar(128),
            @string4 varchar(128),
            @string5 varchar(128),
            @string6 varchar(128),
            @string7 varchar(128),
            @string8 varchar(128)
WITH ENCRYPTION
AS

SET NOCOUNT ON
DECLARE @masterviewid int, @masterobjid int, @viewgroupobjid int, @rc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CreateConnectorMachine', @pidx output, @stime output
 
IF (@viewgroupname IS NOT NULL)
BEGIN  
            SET @masterviewid = NULL
            SET @masterobjid = NULL
            SELECT @masterviewid = A.ViewID , @masterobjid = B.ObjID
                        FROM dbo.Views A (NOLOCK), dbo.ViewHierarchy B (NOLOCK)
                        WHERE A.Name = 'Master'
                        AND A.ViewID = B.ViewID
                        AND B.ParentObjID IS NULL  
                        AND B.Status&0x08000000 = 0
            IF (@masterviewid IS NULL) OR (@@ROWCOUNT<>1) OR (@masterobjid IS NULL)
            BEGIN
                        exec master..nqp_sp_error @pidx
                        RAISERROR('CreateConnectorMachine: Master view does not exist.  Please run the netiqms process', 18, -1)
                        RETURN -1
            END
            SET @viewgroupobjid = NULL
            SELECT @viewgroupobjid = A.ObjID
                        FROM dbo.Object A (NOLOCK), dbo.ViewHierarchy B (NOLOCK), dbo.ObjectType C (NOLOCK)
                        WHERE B.ViewID = @masterviewid
                        AND A.ObjID = B.ObjID
                        AND A.Name = @viewgroupname
                        AND A.TypeID = C.TypeID
                        AND C.Name = 'NT_GenericFolder'
                        AND B.ParentObjID = @masterobjid
                        AND A.Status&0x08000000 = 0
                        AND B.Status&0x08000000 = 0
            IF (@@ERROR<>0)
            BEGIN
                        exec master..nqp_sp_error @pidx
                        RAISERROR('CreateConnectorMachine: Error while querying for @viewgroupobjid', 18, -1)
                        RETURN -1
            END
            IF (@viewgroupobjid IS NULL)
            BEGIN  
                        EXEC @rc = dbo.CreateServerGroup @masterviewid, @viewgroupobjid output, @viewgroupname, @masterobjid, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL
                        IF (@@ERROR<>0) OR (@rc<>0) OR (@viewgroupobjid IS NULL)
                        BEGIN
                                    exec master..nqp_sp_error @pidx
                                    RAISERROR('CreateConnectorMachine: Error while creating servergroup', 18, -1)
                                    RETURN -1
                        END
            END
END
 
BEGIN TRANSACTION CreateConnectorMachine
SAVE TRANSACTION CreateConnectorMachine
EXEC @rc = dbo.CreateMachine @machineobjid output, @machinename, @timezone, @daylight, @activetimezone, 0 , @machtype
IF (@@ERROR<>0) OR (@rc <> 0)
BEGIN
            ROLLBACK TRANSACTION CreateConnectorMachine
            COMMIT TRANSACTION CreateConnectorMachine
            exec master..nqp_sp_error @pidx
            RAISERROR('CreateConnectorMachine: Execution of CreateMachine failed for Machinename = %s', 18, -1, @machinename)
            RETURN -1
END
UPDATE Object
            SET      String1 = @string1,
                        String2 = @string2,
                        String3 = @string3,
                        String4 = @string4,
                        String5 = @string5,
                        String6 = @string6,
                        String7 = @string7,
                        String8 = @string8
            WHERE ObjID = @machineobjid
IF (@@ERROR<>0) 
BEGIN
            ROLLBACK TRANSACTION CreateConnectorMachine
            COMMIT TRANSACTION CreateConnectorMachine
            exec master..nqp_sp_error @pidx
            RAISERROR('CreateConnectorMachine: failed to update the String1-8 info for Machinename = %s', 18, -1, @machinename)
            RETURN -1
END
 
IF (@viewgroupname IS NOT NULL)
BEGIN
            EXEC @rc = dbo.UpdateViewHierarchy @masterviewid, @machineobjid, @viewgroupobjid
            IF (@@ERROR<>0) OR (@rc<>0) OR (@rc IS NULL)
            BEGIN
                        ROLLBACK TRANSACTION CreateConnectorMachine
                        COMMIT TRANSACTION CreateConnectorMachine
                        exec master..nqp_sp_error @pidx
                        RAISERROR('CreateConnectorMachine: failed to update viewhierarchy for machine %s',18,-1,@machinename)
                        RETURN -1
            END
END
 
IF NOT EXISTS (SELECT 1 FROM dbo.MCVersLang WHERE MCMachineObjID = @machineobjid) 
            UPDATE dbo.Object
                        SET Status = 0x04000000  
                        WHERE ObjID = @machineobjid
IF (@@ERROR<>0)
BEGIN
            ROLLBACK TRANSACTION CreateConnectorMachine
            COMMIT TRANSACTION CreateConnectorMachine
            exec master..nqp_sp_error @pidx
            RAISERROR('CreateConnectorMachine: Update of status failed for Machinename = %s', 18, -1, @machinename)
            RETURN -1
END
COMMIT TRANSACTION CreateConnectorMachine 
exec master..nqp_sp_done @pidx, @stime  
RETURN 0


GO


