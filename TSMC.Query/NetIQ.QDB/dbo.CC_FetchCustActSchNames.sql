IF OBJECT_ID ( 'dbo.CC_FetchCustActSchNames', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_FetchCustActSchNames]
GO


CREATE PROCEDURE [dbo].[CC_FetchCustActSchNames]
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_FetchCustActSchNames', @pidx output, @stime output
SELECT name FROM dbo.CustomActionSchedule ORDER BY id
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


