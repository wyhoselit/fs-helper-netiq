DECLARE @MachineTree TABLE 
(
	ObjId int,
	ObjName nvarchar(max),
	ParentObjid int,
	ParentObjName nvarchar(max),
	MachineId int,
	LevelOf int
)
insert into @MachineTree
exec ForeshowMachineTree 
/*
163
456
3199
3504
*/

select * from  @MachineTree 
select * from  @MachineTree 
	where 
	not ( ParentObjName = 'AppManager Proxy Events' or 
		ObjName  = 'AppManager Proxy Events'
	)
	and MachineId is not null

select TotalMachine = count(*) from  @MachineTree 
	where 
	not ( ParentObjName = 'AppManager Proxy Events' or 
		ObjName  = 'AppManager Proxy Events'
	)
	and MachineId is not null
	
	/*
			SET @severityText = 'Severe'
	ELSE IF (@severity <= @max2)
		SET @severityText = 'Warning'
	ELSE IF (@severity <= @max3)
		SET @severityText = 'Informational'
	ELSE
		SET @severityText = 'Diagnostic''
		*/