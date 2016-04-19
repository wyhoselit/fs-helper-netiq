IF OBJECT_ID ( 'dbo.InitSsp', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[InitSsp]
GO


CREATE PROCEDURE [dbo].[InitSsp]
WITH ENCRYPTION
AS
DELETE dbo.Ssp   
INSERT Ssp(rightid,storedprocedure) VALUES(1001,'uiChangeJobStatusEx')
INSERT Ssp(rightid,storedprocedure) VALUES(1001,'uiChangeJobStatusBatch')
INSERT Ssp(rightid,storedprocedure) VALUES(1001,'uiChangeJobStatus')
INSERT Ssp(rightid,storedprocedure) VALUES(1002,'UpdateJobInfo')
INSERT Ssp(rightid,storedprocedure) VALUES(1003,'DeleteJobEx')
INSERT Ssp(rightid,storedprocedure) VALUES(1003,'DeleteJob')
INSERT Ssp(rightid,storedprocedure) VALUES(1003,'DeleteJobBatch')
INSERT Ssp(rightid,storedprocedure) VALUES(1003,'ForceDeleteJob')
INSERT Ssp(rightid,storedprocedure) VALUES(2001,'CreateJobObject')
INSERT Ssp(rightid,storedprocedure) VALUES(2001,'CreateJobHistory')
INSERT Ssp(rightid,storedprocedure) VALUES(2001,'CreateParentJob')
INSERT Ssp(rightid,storedprocedure) VALUES(2001,'CreateParentJobScript')
INSERT Ssp(rightid,storedprocedure) VALUES(2001,'CreatePropID')
INSERT Ssp(rightid,storedprocedure) VALUES(2001,'CreateVirtualJob')
INSERT Ssp(rightid,storedprocedure) VALUES(2001,'CreateActionChild')
INSERT Ssp(rightid,storedprocedure) VALUES(2001,'CreateActionFromJobBag')
INSERT Ssp(rightid,storedprocedure) VALUES(2001,'CreateActionHistory')
INSERT Ssp(rightid,storedprocedure) VALUES(2001,'CreateActionParentChild')
INSERT Ssp(rightid,storedprocedure) VALUES(2001,'Del_tmpJobObj')
INSERT Ssp(rightid,storedprocedure) VALUES(3001,'UpdateEventStatus')
INSERT Ssp(rightid,storedprocedure) VALUES(3002,'UpdateEventComment')
INSERT Ssp(rightid,storedprocedure) VALUES(3003,'DeleteEvent')
INSERT Ssp(rightid,storedprocedure) VALUES(3003,'DeleteEventBatch')
INSERT Ssp(rightid,storedprocedure) VALUES(3003,'DeleteEventEx')
INSERT Ssp(rightid,storedprocedure) VALUES(5003,'UpdateDataHeaderVal')
INSERT Ssp(rightid,storedprocedure) VALUES(5005,'DeleteData')
INSERT Ssp(rightid,storedprocedure) VALUES(5005,'DeleteDataHeader')
INSERT Ssp(rightid,storedprocedure) VALUES(5005,'DeleteDataHeaderBatch')
INSERT Ssp(rightid,storedprocedure) VALUES(5005,'DeleteDataHeaderEx')
INSERT Ssp(rightid,storedprocedure) VALUES(6001,'CreateKS')

INSERT Ssp(rightid,storedprocedure) VALUES(6001,'CreateKSBag')  
INSERT Ssp(rightid,storedprocedure) VALUES(6001,'CreateKSScript')
INSERT Ssp(rightid,storedprocedure) VALUES(6001,'CreateKSStringDef')
INSERT Ssp(rightid,storedprocedure) VALUES(6001,'CreateKS_ObjectType')
INSERT Ssp(rightid,storedprocedure) VALUES(6001,'CreateUpdateUmbrellaKS')
INSERT Ssp(rightid,storedprocedure) VALUES(6001,'CreateKSLib_KS')
INSERT Ssp(rightid,storedprocedure) VALUES(6001,'DeleteKSByName')
INSERT Ssp(rightid,storedprocedure) VALUES(6003,'DeleteKS')
INSERT Ssp(rightid,storedprocedure) VALUES(6004,'CopyKS')
INSERT Ssp(rightid,storedprocedure) VALUES(7001,'CreateServer')
INSERT Ssp(rightid,storedprocedure) VALUES(7001,'CreateMachine')
INSERT Ssp(rightid,storedprocedure) VALUES(7001,'AddServersToView')
INSERT Ssp(rightid,storedprocedure) VALUES(7001,'FindServerInView')
INSERT Ssp(rightid,storedprocedure) VALUES(7002,'DelServersFromView')
INSERT Ssp(rightid,storedprocedure) VALUES(7002,'ForceDeleteMachine')
INSERT Ssp(rightid,storedprocedure) VALUES(7002,'ForceDeleteMachineByName')
INSERT Ssp(rightid,storedprocedure) VALUES(7003,'CreateServerGroup')
INSERT Ssp(rightid,storedprocedure) VALUES(7005,'DeleteServerGroup')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'CreateRole')

INSERT Ssp(rightid,storedprocedure) VALUES(8000,'SetRoleKSCategory')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'DeleteRoleKSCategory')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'CreateUser')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'CreateExRight')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'CreateExRightBatch')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'DeleteExRight')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'DeleteRole')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'DeleteRoleRight')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'DeleteRoleRightByRoleID')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'DeleteRoleView')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'DeleteRoleViewByRoleID')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'DeleteUser')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'GrantRevokeBasicSelect') 
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'GrantRevokeBasicExecute')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'GrantRevokeBasicPermission')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'GrantRevokeRightsBatch')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'GrantRevokeBasicRights')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'GrantRevokeRight')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'SetRoleRight')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'UpdateRole')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'UpdateRoleRight')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'UpdateRoleRightEx')
INSERT Ssp(rightid,storedprocedure) VALUES(8000,'UpdateUser')
INSERT Ssp(rightid,storedprocedure) VALUES(12001,'CreateCustomView')
INSERT Ssp(rightid,storedprocedure) VALUES(12001,'SetRoleView')
INSERT Ssp(rightid,storedprocedure) VALUES(12001,'AddServersToView')
INSERT Ssp(rightid,storedprocedure) VALUES(12001,'CreateServerGroup')
INSERT Ssp(rightid,storedprocedure) VALUES(12002,'DeleteView')
INSERT Ssp(rightid,storedprocedure) VALUES(12003,'ChangeCustomViewName')
INSERT Ssp(rightid,storedprocedure) VALUES(15001,'DeleteLicenseTables')

EXEC dbo.GrantAllToAdminRole



GO


