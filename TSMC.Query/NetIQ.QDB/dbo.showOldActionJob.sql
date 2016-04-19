IF OBJECT_ID ( 'dbo.showOldActionJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[showOldActionJob]
GO





CREATE Procedure [dbo].[showOldActionJob]
WITH ENCRYPTION
AS

SELECT DISTINCT J.JobID, J.ParentJobID
FROM Job J, ActionTmpl A, ActionParentProperty PP, Props P
WHERE A.OwnerJobID = J.JobID 
AND A.ParentActionID is NULL
AND A.ActionID = PP.ActionID
AND (PP.PropID = P.PropID or A.PropID = P.PropID)
and P.ReservedInteger1 IS NULL

IF (@@ERROR <> 0)
BEGIN
	RETURN -1
END
RETURN 0


GO


