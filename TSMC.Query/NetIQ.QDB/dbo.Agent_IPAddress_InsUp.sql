IF OBJECT_ID ( 'dbo.Agent_IPAddress_InsUp', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Agent_IPAddress_InsUp]
GO


CREATE PROCEDURE dbo.Agent_IPAddress_InsUp
(
	@srvname VARCHAR(128),
	@srvIp   VARCHAR(15)
)
WITH ENCRYPTION
AS
BEGIN 
	DECLARE @objId int, @pidx int, @stime	int

	SET @srvname 	= LTRIM(RTRIM(@srvname))
	SET @srvIp 		= LTRIM(RTRIM(@srvIp))

	
	IF (ISNULL(@srvIp,'') = '')
	BEGIN
	    exec master..nqp_sp_error @pidx
		RAISERROR('Agent_IPAddress_InsUp: IP Address is NULL for Object = %s', 18, -1, @srvname)
		RETURN -1
	END

	EXEC master..nqp_sp_try 'Agent_IPAddress_InsUp', @pidx output, @stime output

	SELECT @objId = ObjID FROM dbo.Object WHERE LTRIM(RTRIM([Name])) = @srvname
	IF (@@ROWCOUNT != 1 OR @@ERROR != 0 )
	BEGIN
	    exec master..nqp_sp_error @pidx
		RAISERROR('Agent_IPAddress_InsUp: could not GET ObjId for Object = %s', 18, -1, @srvname)
		RETURN -1
	END
	
	IF EXISTS (SELECT 1 FROM dbo.Agent_IPAddress  Where Agent_Id = @objId)
	BEGIN
		UPDATE dbo.Agent_IPAddress  SET Agent_IP = @srvIp WHERE Agent_Id = @objId
		IF (@@ERROR <> 0)
		BEGIN
		    exec master..nqp_sp_error @pidx
			RAISERROR('Agent_IPAddress_InsUp: Failed to update IP Address for Object = %s', 18, -1, @srvname)
			RETURN -1
		END
	END
	ELSE
	BEGIN
		INSERT dbo.Agent_IPAddress (Agent_Id, Agent_IP) VALUES (@objId, @srvIp)
		IF (@@ERROR <> 0)
		BEGIN
		    exec master..nqp_sp_error @pidx
			RAISERROR('Agent_IPAddress_InsUp: Failed to insert IP Address for Object = %s', 18, -1, @srvname)
			RETURN -1
		END
	END
	RETURN 0
END


GO


