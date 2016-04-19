IF OBJECT_ID ( 'dbo.FetchActionHistory', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchActionHistory]
GO


CREATE PROCEDURE [dbo].[FetchActionHistory]
        @ownerjobid int
WITH ENCRYPTION
AS
  SET NOCOUNT ON
  DECLARE @stime int, @pidx int
  exec master..nqp_sp_try 'FetchActionHistory', @pidx output, @stime output

  SELECT OwnerJobID, ActionIdx, EventID, KSName, LogTime, Operation, ModificationTime, MachineName
	FROM dbo.ActionHistory (NOLOCK)
	WHERE ActionID IN (SELECT ActionID FROM dbo.ActionTmpl WHERE OwnerJobID = @ownerjobid)
	ORDER BY ModificationTime  

  exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


