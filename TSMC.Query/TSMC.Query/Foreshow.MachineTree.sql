-- ================================================
-- Template generated from Template Explorer using:
-- Create Procedure (New Menu).SQL
--
-- Use the Specify Values for Template Parameters 
-- command (Ctrl-Shift-M) to fill in the parameter 
-- values below.
--
-- This block of comments will not be included in
-- the definition of the procedure.
-- ================================================
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Slowhand>
-- Create date: <2012/06/27>
-- Description:	<Get Machine Obj Tree>
-- =============================================
CREATE PROCEDURE ForeshowMachineTree
	-- Add the parameters for the stored procedure here
	@Root_id int = null
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
--get all

PRINT '@Root_id='+COALESCE(''''+@Root_id+'''','null')

;With MachineTree AS
(
	select 
		vh.objid,objName = dbo.GetNameFromObjID(vh.objid), vh.parentObjid,parentobjName = dbo.GetNameFromObjID(vh.parentObjid) 
		,MachineID = dbo.MetaD_fnGetMachineIDFromObjID(vh.objid) , 1 AS LevelOf
			FROM ViewHierarchy vh
				left outer join ViewHierarchy vvh on vh.parentobjid = vh.objid
				where vh.viewid=0 and
				( vh.objid = @Root_id OR (@Root_id is null and vh.parentobjid is null))
				and (dbo.MetaD_fnGetMachineIDFromObjID(vh.objid) = vh.objid or 
				 dbo.MetaD_fnGetMachineIDFromObjID(vh.objid) is NULL )
				
	UNION ALL
		select 
			s.objid,objName = dbo.GetNameFromObjID(s.objid), s.parentObjid,parentobjName = dbo.GetNameFromObjID(s.parentObjid)
			
			, MachineID = dbo.MetaD_fnGetMachineIDFromObjID(s.ObjID),  t.LevelOf+1
			FROM MachineTree t
				Inner Join ViewHierarchy s ON t.ObjID = s.ParentObjID and s.viewid=0
			WHERE
			 (s.ParentObjID = @Root_ID OR @Root_id IS NULL OR t.LevelOf >1)
			and (dbo.MetaD_fnGetMachineIDFromObjID(s.ObjID) = s.ObjID or 
				 dbo.MetaD_fnGetMachineIDFromObjID(s.ObjID) is NULL )
			-- and dbo.GetNameFromObjID(s.objid) <> 'AppManager Proxy Events'
)
select * from MachineTree




END
GO
