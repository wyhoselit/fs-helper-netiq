IF OBJECT_ID ( 'dbo.MetaD_CreateMProperty', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_CreateMProperty]
GO




CREATE PROCEDURE [dbo].[MetaD_CreateMProperty] @name nvarchar(40),
			@desc nvarchar(200) = N'',@entitytype nvarchar(100),
			@valuetype nvarchar(100),@IsSystem int = 0,@IsHidden int = 0,
			@IsToBeSynced int = 1,@IsGUIDEntityID int = 0,@validation nvarchar(2500) = ''
WITH ENCRYPTION
AS
BEGIN
DECLARE @stime int, @pidx int
DECLARE @entityid int
DECLARE @id int 
DECLARE @valueid int
DECLARE @status int,@propid uniqueidentifier,@pret int

SET NOCOUNT ON
EXEC master..nqp_sp_try 'MetaD_CreateMProperty', @pidx output, @stime output


SELECT @entityid = dbo.MetaD_fnGetEntityID(@entitytype)
IF (@@ERROR <> 0 OR @entityid IS NULL)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('MetaD_CreateMProperty: failed to get entity id for entity type %s', 18, -1, @entitytype)
	RETURN -1
END


SELECT @valueid = dbo.MetaD_fnGetValueID(@valuetype)
IF (@@ERROR <> 0 OR @valueid IS NULL)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('MetaD_CreateMProperty: failed to get value id for value type %s', 18, -1, @valuetype)
	RETURN -2
END

SET @status = 0
SELECT @status = dbo.MetaD_fnGetStatusFromOption(@IsSystem,@IsHidden,
							@IsToBeSynced,@IsGUIDEntityID)
SELECT @propid = NEWID()							
EXEC @pret = dbo.MetaD_CreateMPropertyWithID @propid,@name,@desc,@entityid,@valueid,@status,@validation 
IF (@pret <> 0)
BEGIN
	RAISERROR('MetaD_CreateMProperty: Failed to create property',18,-1)
	EXEC master..nqp_sp_error @pidx
	RETURN @pret
END
exec master..nqp_sp_done @pidx
RETURN @pret
END


GO


