IF OBJECT_ID ( 'dbo.fnListAllMachineType', 'TF' ) IS NOT NULL
DROP FUNCTION [dbo].[fnListAllMachineType]
GO





CREATE FUNCTION [dbo].[fnListAllMachineType](@type int =0)
RETURNS @MachType TABLE (machtype int, TypeID int, TypeName varchar(30))
WITH ENCRYPTION
AS 
BEGIN
 IF (@type =0 	OR @type =1 )
 Begin
	 INSERT INTO @MachType Values (0, 2, 'NT_MachineFolder')
	 INSERT INTO @MachType Values (1, 16, 'UNIX_MachineFolder')
 End
 IF (@type =0 	OR @type =2 )
 Begin
	 INSERT INTO @MachType Values (2, 17, 'NT_VIR_MachineFolder')
	 INSERT INTO @MachType Values (3, 18, 'UNIX_VIR_MachineFolder')
 End
 IF (@type =3 )
 Begin
	 INSERT INTO @MachType Values (0, 2, 'NT_MachineFolder')
	 INSERT INTO @MachType Values (2, 17, 'NT_VIR_MachineFolder')
 End

 IF (@type =4 )
 Begin
	 INSERT INTO @MachType Values (1, 16, 'UNIX_MachineFolder')
	 INSERT INTO @MachType Values (3, 18, 'UNIX_VIR_MachineFolder')
 End
 Return 
END


GO


