IF OBJECT_ID ( 'dbo.ParameterOverrides_itr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[ParameterOverrides_itr]
GO


CREATE TRIGGER [dbo].[ParameterOverrides_itr] ON dbo.ParameterOverrides 
WITH ENCRYPTION
FOR INSERT
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @stime int, @pidx int
exec master..nqp_iutrig_try 'ParameterOverrides', @pidx output, @stime output
UPDATE dbo.ParameterOverrides
	SET ismsaction = dbo.MPex_fnIsMSAction(actionkp,entityid)
WHERE
overrideid in (SELECT overrideid FROM inserted WHERE
			entitytype = dbo.MPex_fnGetEntityType(N'Job') AND actionkp != '')
exec master..nqp_iutrig_done @pidx, @stime


GO


