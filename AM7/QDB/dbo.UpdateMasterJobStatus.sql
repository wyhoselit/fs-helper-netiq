IF OBJECT_ID ( 'dbo.UpdateMasterJobStatus', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateMasterJobStatus]
GO


CREATE Procedure [dbo].[UpdateMasterJobStatus] (@JobID int) 

WITH ENCRYPTION
As
Begin

Declare @tmpJobList TABLE(depJobID int, Status int )
Declare @TotDep int, @depstatus int



INSERT INTO @tmpJobList 
	Select JobID, Status From dbo.Job Where MasterJobID = @JobID And Status & 0x08000000 = 0x00000000 




IF (0 = (Select Count (*) From @tmpJobList) )
	Return 0 


Delete @tmpJobList where Status & 0x00000010 = 0x00000010 

Select @depstatus =(Status & 0xFFFFF000) From dbo.Job Where JobID = @JobID  

Select @TotDep = Count (DISTINCT Status) From @tmpJobList
IF (1 = @TotDep)
begin
	Set RowCount 1
	Select @depstatus = @depstatus | Status From @tmpJobList 
	Set Rowcount 0
	Goto CallSP
End

IF EXISTS (Select * From @tmpJobList Where Status & 0x00000400 = 0x00000400) 
	Set @depstatus= @depstatus |0x00000400	
  ELSE
  IF EXISTS (Select * From @tmpJobList Where Status & 0x00000200 = 0x00000200) 
	Set @depstatus= @depstatus |0x00000200	
     Else
     IF EXISTS (Select * From @tmpJobList Where Status & 0x00000200 = 0x00000200) 
	Set @depstatus =@depstatus |0x00000600

Select @TotDep = Count (*) From @tmpJobList
IF (0 = @TotDep) 
	Set @depstatus = @depstatus |0x00000010
ELSE
 IF EXISTS (Select * From @tmpJobList Where Status & 0x00000080 = 0x00000080) 
	Set @depstatus = @depstatus | 0x00000080
 ELSE
  IF EXISTS (Select * From @tmpJobList Where Status & 0x00000002 = 0x00000002) 
	Set @depstatus = @depstatus | 0x00000002
  ELSE
     IF EXISTS (Select * From @tmpJobList Where Status & 0x00000008 = 0x00000008) 
	Set @depstatus = @depstatus | 0x00000008
     ELSE
        IF ( (1> (Select count(1) From @tmpJobList Where Status & 0x00000004 = 0x00000004))  
		    And (1> (Select count(1) From @tmpJobList Where Status & 0x00000001 = 0x00000001)) ) 
		Set @depstatus = @depstatus | 0x00000002	

CallSP:
Update dbo.Job Set Status = (Status & 0xFFFFF000)|@depstatus 

			Where JobID = @JobID 



Return 0
End


GO


