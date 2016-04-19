'### Copyright (c) 1995-1999 NetIQ Corporation.  
'### All rights reserved.
'###
'### NAME: CREATENTCPURESOURCE.VBS
'### DESC: This is a demonstration of how to use the NETIQOLE APIs to fully
'###       configure a job.  It demonstrates how to change scheduling, parameters,
'###       actions, & matching object information.  


'==========================================
' KS Parameter Types
'==========================================
const PARMTYPE_STRING			= 0
const PARMTYPE_HEX			    = 1
const PARMTYPE_NUMBER			= 2
const PARMTYPE_UNDEFINED		= 3

'===========================================
' Scheduling Types
'===========================================
const TYPE_ONE_TIME			    = 1
const TYPE_ON_DEMAND			= 2
const TYPE_RECURRING_DAILY		= 4
const TYPE_RECURRING_WEEKLY		= 8
const TYPE_RECURRING_MONTHLY1	= 16
const TYPE_RECURRING_MONTHLY2	= 32
const TYPE_AUTO_START			= 64
const TYPE_INTERVAL_ITERATION	= 128


'==============================================
' Scheduling Constants
'==============================================
const SUBTYPE_ONCE		    = 1
const SUBTYPE_EVERY_SECOND	= 2
const SUBTYPE_EVERY_MINUTE	= 4
const SUBTYPE_EVERY_HOUR	= 8

Const SCHEDULE_RUNONCE	= 0
Const SCHEDULE_INTERVAL = 1
Const SCHEDULE_XTIMES	= 2
Const SCHEDULE_DAILY	= 3
Const SCHEDULE_WEEKLY	= 4
Const SCHEDULE_MONTHLY	= 5

Const INTERVAL_SECONDS  = 0
Const INTERVAL_MINUTES  = 1
Const INTERVAL_HOURS	= 2
Const DAILY_FREQ_ONCE   = 0
Const DAILY_FREQ_EVERY  = 1

Const STOP_TIME_NEVER     = 0
Const STOP_TIME_ON        = 1
Const STOP_TIME_ITERATION = 2

Const MONTHLY_SUB_SUNDAY	= 0
Const MONTHLY_SUB_MONDAY	= 1
Const MONTHLY_SUB_TUESDAY	= 2
Const MONTHLY_SUB_WEDNESDAY	= 3
Const MONTHLY_SUB_THURSDAY	= 4
Const MONTHLY_SUB_FRIDAY	= 5
Const MONTHLY_SUB_SATURDAY	= 6
Const MONTHLY_SUB_DAY		= 7
Const MONTHLY_SUB_WEEKDAY	= 8
Const MONTHLY_SUB_WEEKEND	= 9

Const MONTHLY_WEEK_1ST	= 1
Const MONTHLY_WEEK_2ND	= 2
Const MONTHLY_WEEK_3RD	= 4
Const MONTHLY_WEEK_4TH	= 8
Const MONTHLY_WEEK_LAST	= 16

' Scheduling validation error codes
Const SUCCESS_SCHEDULE				= 0
Const ERROR_SCHEDULE_WEEKLY_NEED_DAY		= 1000
Const ERROR_SCHEDULE_MONTHLY_NEED_DAY		= 1001
Const ERROR_SCHEDULE_MONTHLY_NEED_WEEK		= 1002
Const ERROR_SCHEDULE_STARTDATE_ET_CURDATE	= 1003
Const ERROR_SCHEDULE_STARTTIME_ET_CURTIME	= 1004
Const ERROR_SCHEDULE_STARTDATE_LT_STOPDATE	= 1005
Const ERROR_SCHEDULE_STARTTIME_LE_STOPTIME	= 1006
Const ERROR_SCHEDULE_DAILY_STARTDATE_EQ_STOPDATE = 1007
Const ERROR_SCHEDULE_DAILY_STARTTIME_EQ_STOPTIME = 1008

Const STOP_NEVER_DATE = 99991231
Const STOP_NEVER_TIME = 235959
Const TIME_MIDNIGHT  = 240000

Const WEEKLY_SUNDAY	= 1
Const WEEKLY_MONDAY	= 2
Const WEEKLY_TUESDAY	= 4
Const WEEKLY_WEDNESDAY	= 8 
Const WEEKLY_THURSDAY	= 16
Const WEEKLY_FRIDAY	= 32
Const WEEKLY_SATURDAY	= 64

Const NEVER_ITERATIONS = 2147483647

Const MONTHLY_DAY_LAST = 1
Const MONTHLY_DAY_1 = 2
Const MONTHLY_DAY_2 = 4
Const MONTHLY_DAY_3 = 8
Const MONTHLY_DAY_4 = 16
Const MONTHLY_DAY_5 = 32
Const MONTHLY_DAY_6 = 64
Const MONTHLY_DAY_7 = 128
Const MONTHLY_DAY_8 = 256
Const MONTHLY_DAY_9 = 512
Const MONTHLY_DAY_10 = 1024
Const MONTHLY_DAY_11 = 2048
Const MONTHLY_DAY_12 = 4096
Const MONTHLY_DAY_13 = 8192
Const MONTHLY_DAY_14 = 16384
Const MONTHLY_DAY_15 = 32768
Const MONTHLY_DAY_16 = 65536
Const MONTHLY_DAY_17 = 131072
Const MONTHLY_DAY_18 = 262144
Const MONTHLY_DAY_19 = 524288
Const MONTHLY_DAY_20 = 1048576
Const MONTHLY_DAY_21 = 2097152
Const MONTHLY_DAY_22 = 4194304
Const MONTHLY_DAY_23 = 8388608
Const MONTHLY_DAY_24 = 16777216
Const MONTHLY_DAY_25 = 33554432
Const MONTHLY_DAY_26 = 67108864
Const MONTHLY_DAY_27 = 134217728
Const MONTHLY_DAY_28 = 268435456
Const MONTHLY_DAY_29 = 536870912
Const MONTHLY_DAY_30 = 1073741824
Const MONTHLY_DAY_31 = 2147483648


Function FindArgument(ByVal arg)
	
	dim retVal
	retVal = ""

	set ArgsObject = WScript.Arguments		

	for i = 0 to ArgsObject.Count - 1

		strVal = ArgsObject.Item(i)
		
		if (Left(strVal, 1) = "/") or (Left(strVal, 1) = "-") then
			position = InStr(1, strVal, "=")
			if position > 0 then				
				subString = mid(strVal, 2, position - 2)				
				if UCase(subString) = UCase(arg) then					
					retVal = mid(strVal, position+1, len(strVal))										
				end if
			end if
		end if
	next 
	
	FindArgument = retVal

End Function


' ### The Parameters object allows you to modify the default parameters as a 
' ### job is created with.  It essentially provides the same functionality as 
' ### using the Values tab in the Operator Console.
Function SetParameter(ByVal KSParameters, ByVal ParmName, ByVal newValue)
		
	retCode = FALSE
		
	' ### Its always safest to make sure there are parameters present
	' ### before accessing the parameters array
	parmCount = KSParameters.Count
	If parmCount > 0 Then					
		nParameterIndex = KSParameters.SearchByName(ParmName)
		If nParameterIndex > - 1 Then
			KSParameters.Value(nParameterIndex) = CStr(newValue)			
			retCode = TRUE
		End If
	End If	

	SetParameter = retCode

End Function


Function GetSelectedObjects(ByVal KSMatching)
	selectedObjectsNum = 0
	matchingCount = KSMatching.Count
	
	If matchingCount > 0 Then
		For i = 0 to matchingCount - 1
			
			If KSMatching.SelectionState(i) = TRUE Then
				selectedObjectsNum = selectedObjectsNum + 1
			End If			
		Next
	End If

	GetSelectedObjects = selectedObjectsNum
End Function



' ### The Matching Object allows you to pick which discovered objects this 
' ### job will run against.  It essentially provides the same functionality as 
' ### using the Objects tab in the Operator Console.
Function SetMatching(ByVal KSMatching, ByVal ObjectName, ByVal bSelectState)
		
	retCode = FALSE
	matchingCount = KSMatching.Count

	If matchingCount > 0 Then
		For i = 0 to matchingCount - 1
			
			objNameStr = KSMatching.GetObjectName(i)			

			If objNameStr = ObjectName Then
				retCode = TRUE					
				KSMatching.SelectionState(i) = bSelectState
			End If		
		Next
	End If

	SetMatching = retCode

End Function


' ### The Actions object allows you to decide which action KS to associate
' ### with this job.  It also allows you to set the parameters for the 
' ### action KS.
Function SetActionKS(ByVal KSActions, ByVal strActionKS, ByVal bIsMCLocalAction)
	retCode = FALSE
	actionCount = KSActions.Count
	If actionCount > 0 Then
		KSActions.Value(0) = strActionKS
		KSActions.IsMCLocalAction 0, bIsMCLocalAction
		retCode = TRUE
	End If

	SetActionKS = retCode	
End Function



Sub SetRunOnceScheduling(ByVal KSProperties)
	bStartNow = FALSE
	startDate = KSProperties.TranslateToNetIQDate(1999,11,13)
	startTime = KSProperties.TranslateToNetIQTime(13,30,00)
	KSProperties.SetRunOnceScheduling bStartNow, startDate, startTime 
End Sub


Sub SetRegularIntervalScheduling(ByVal KSProperties)
	bStartNow = FALSE
	startDate = KSProperties.TranslateToNetIQDate(1999,11,13)
	startTime = KSProperties.TranslateToNetIQTime(13,30,00)

	stopType = STOP_TIME_NEVER ' Set to STOP_TIME_ON if you want a specific end date & time
	endtDate = KSProperties.TranslateToNetIQDate(1999,11,15)
	endTime = KSProperties.TranslateToNetIQTime(13,45,00)

	everyXInterval = 5
	intervalUnit   = INTERVAL_MINUTES  

	Iteration = 0

	KSProperties.SetIntervalScheduling bStartNow, stopType, intervalUnit, everyXInterval, StartDate, StartTime, endDate, endTime, Iteration

End Sub


Sub SetXNumTimesScheduling(ByVal KSProperties)
	bStartNow = FALSE
	startDate = KSProperties.TranslateToNetIQDate(1999,11,13)
	startTime = KSProperties.TranslateToNetIQTime(13,30,00)

	stopType = STOP_TIME_ITERATION 

	everyXInterval = 5
	intervalUnit   = INTERVAL_MINUTES  

	Iteration = 7

	KSProperties.SetXTimesScheduling bStartNow, stopType, intervalUnit, everyXInterval, startDate, startTime, 0,  0, Iteration

End Sub


Sub SetDailyScheduling(ByVal KSProperties)

	bStartNow = TRUE	
	everyXDays = 2

	startDate = KSProperties.TranslateToNetIQDate(1999,11,13)

	stopType = STOP_TIME_ON
	endDate = KSProperties.TranslateToNetIQDate(1999,11,15)

	' ### How to set up Stop Time Never
	'stopType = STOP_TIME_NEVER 
	'endDate = STOP_NEVER_DATE 

	'dailyFreq = DAILY_FREQ_ONCE
	dailyFreq = DAILY_FREQ_EVERY  
 	everyXFreq = 3
	dailyFreqUnit = INTERVAL_SECONDS

	startTime = KSProperties.TranslateToNetIQTime(13,30,00)
	endTime = KSProperties.TranslateToNetIQTime(13,45,00)
	
	KSProperties.SetDailyScheduling bStartNow, stopType, dailyFreq, dailyFreqUnit, everyXDays, everyXFreq, startdate, enddate, Starttime, Endtime

End Sub


Sub SetWeeklyScheduling(ByVal KSProperties)

	bStartNow = FALSE
	
	' ### How to set up Stop Time Never
	'stopType = STOP_TIME_NEVER 
	'endDate = STOP_NEVER_DATE 

	stopType = STOP_TIME_ON
	startDate = KSProperties.TranslateToNetIQDate(1999,11,13)
	endDate = KSProperties.TranslateToNetIQDate(1999,11,15)
	
	everyXFreq = 8
	
	'dailyFreq = DAILY_FREQ_ONCE
	dailyFreq = DAILY_FREQ_EVERY  
	dailyFreqUnit = INTERVAL_SECONDS
	everyXFreqUnit = 4

	weekDaysBits = WEEKLY_MONDAY + WEEKLY_TUESDAY + WEEKLY_FRIDAY

	startTime = KSProperties.TranslateToNetIQTime(11,30,00)
	endTime = KSProperties.TranslateToNetIQTime(11,45,00)

	KSProperties.SetWeeklyScheduling bStartNow, stopType, dailyFreq, dailyFreqUnit, weekDaysBits,  EveryXFreq, everyXFreqUnit, StartDate, EndDate, startTime, EndTime 

End Sub


' ### Demonstrates how to setup specific days of the months
Sub SetMonthlyScheduling1(ByVal KSProperties)

	bStartNow = FALSE
	
	' ### How to set up Stop Time Never
	'stopType = STOP_TIME_NEVER 
	'endDate = STOP_NEVER_DATE 

	stopType = STOP_TIME_ON		
	startDate = KSProperties.TranslateToNetIQDate(1999,11,13)
	endDate = KSProperties.TranslateToNetIQDate(1999,11,15)
		
	everyXMonths = 2	
	
	'dailyFreq = DAILY_FREQ_ONCE
	dailyFreq = DAILY_FREQ_EVERY  

	' ### Setup the daily frequency section
	everyXFreq = 8
	dailyFreqUnit = INTERVAL_SECONDS

	monthDaysBits = CLng(MONTHLY_DAY_13 + MONTHLY_DAY_15 + MONTHLY_DAY_19 + MONTHLY+DAY_31)
	'monthWeeks = MONTHLY_WEEK_2ND + MONTHLY_WEEK_4TH
	monthlyUnit = MONTHLY_SUB_DAY	

	startTime = KSProperties.TranslateToNetIQTime(11,30,00)
	endTime = KSProperties.TranslateToNetIQTime(11,45,00)

	KSProperties.SetMonthlyScheduling bStartNow, stopType, MonthlyUnit, dailyFreq, dailyFreqUnit, monthDaysBits, monthWeeks, everyXMonths, everyXFreq, startDate, endDate, startTime, EndTime 
	KSProperties.StopType = stopType

End Sub


' ### Demonstrates how to setup specific weekends of the month
Sub SetMonthlyScheduling2(ByVal KSProperties)

	bStartNow = FALSE
	
	' ### How to set up Stop Time Never
	'stopType = STOP_TIME_NEVER 
	'endDate = STOP_NEVER_DATE 

	stopType = STOP_TIME_ON
	startDate = KSProperties.TranslateToNetIQDate(1999,11,13)
	endDate = KSProperties.TranslateToNetIQDate(1999,11,15)
	
	everyXMonths = 2
	
	'dailyFreq = DAILY_FREQ_ONCE
	dailyFreq = DAILY_FREQ_EVERY  

	' ### Setup the daily frequency section
	everyXFreq = 8
	dailyFreqUnit = INTERVAL_SECONDS
	
	monthWeeks = MONTHLY_WEEK_2ND + MONTHLY_WEEK_4TH
	monthlyUnit = MONTHLY_SUB_WEEKDAY	

	startTime = KSProperties.TranslateToNetIQTime(11,30,00)
	endTime = KSProperties.TranslateToNetIQTime(11,45,00)

	KSProperties.SetMonthlyScheduling bStartNow, stopType, MonthlyUnit, dailyFreq, dailyFreqUnit, monthDaysBits, monthWeeks, everyXMonths, everyXFreq, startDate, endDate, startTime, EndTime 

End Sub



Function ValidateScheduling(ByVal KSProperties)
	retCode = FALSE

	validateCode = KSProperties.ValidateScheduleTime 

	Select Case validateCode
		Case SUCCESS_SCHEDULE
			retCode = TRUE
		Case ERROR_SCHEDULE_WEEKLY_NEED_DAY	
		Case ERROR_SCHEDULE_MONTHLY_NEED_DAY
		Case ERROR_SCHEDULE_MONTHLY_NEED_WEEK		
		Case ERROR_SCHEDULE_STARTDATE_ET_CURDATE	
		Case ERROR_SCHEDULE_STARTTIME_ET_CURTIME	
		Case ERROR_SCHEDULE_STARTDATE_LT_STOPDATE	
		Case ERROR_SCHEDULE_STARTTIME_LE_STOPTIME	
		Case ERROR_SCHEDULE_DAILY_STARTDATE_EQ_STOPDATE 
		Case ERROR_SCHEDULE_DAILY_STARTTIME_EQ_STOPTIME 
			retCode = FALSE
	End Select
	
	ValidateScheduling = retCode
End Function


			
Sub CreateJob(ByVal debugging, ByVal username, ByVal password, ByVal server, ByVal database, ByVal targetComputer)   

	' ### Set the name of the KS we are going to start
	ksName = "NT_CPUResource"

	' ### CREATE NETIQOLE OBJECT
	set AppObject = CreateObject("NETIQOLE.APPMANAGER")

	' ### ATTEMPT TO LOGON ON TO THE REPOSITORY
	WScript.Echo "Connecting to repository..."
	AppObject.Logon server, database, username, password
	if NOT AppObject.Error then

		' ### SETUP ENHANCED DEBUGGING INFORMATION IN THE OBJECT
		If Len(debugging) > 0 then
			AppObject.Debugging = debugging					
		End If

		' ### REQUEST THE KS OBJECT FROM THE CORE APPOBJECT		
		Set KSObject = AppObject.KS						
		KSObject.MoveFirst	
		
		' ### SEEK TO THE CORRECT KS
		colIndex = KSObject.Fields.IndexFromName("Name")			
		KSObject.Search colIndex, ksName
		If NOT KSObject.Error then

			Set KSProperties = KSObject.Parse(targetComputer)

			' ### Various examples of setting up different
			' ### scheduling types - simply uncomment the the
			' ### function you are interested in trying
			SetRunOnceScheduling KSProperties
			'SetRegularIntervalScheduling KSProperties
			'SetXNumTimesScheduling KSProperties
			'SetDailyScheduling KSProperties
			'SetWeeklyScheduling KSProperties
			'SetMonthlyScheduling1 KSProperties
			'SetMonthlyScheduling2 KSProperties
			
			' ### Select which objects to run KS against - they are all selected
			' ### by default but you can choose not to run a KS against a particular
			' ### object such as a database or CPU
			Set KSMatching = KSProperties.Matching
			retCode = SetMatching(KSMatching, "CPU", TRUE)
			
			' ### Set up some KS parameters
			Set KSParameters = KSProperties.Parameters
			retCode = SetParameter(KSParameters, "DO_EVENT", "y")
			retCode = SetParameter(KSParameters, "DO_DATA", "n")
			retCode = SetParameter(KSParameters, "TH_UTIL", "28")
			retCode = SetParameter(KSParameters, "Severity", "3")

			' ### Set up an Action KS
			Set KSActions = KSProperties.Actions
			retCode = SetActionKS(KSActions, "Action_RunSql", FALSE )
			If retCode Then
				' ### We set the action KS - now get the parameters for this 
				' ### action KS and modify them.
				Set KSActionParameters = KSActions.Parameters(0)
				retCode = SetParameter(KSActionParameters, "SqlCmd", "select * from Job")	
			End If
			
			' ### Before committing changes - it is good to verify a few things
			selectedObjects = GetSelectedObjects(KSMatching)			
			If selectedObjects > 0 Then

				If ValidateScheduling(KSProperties) Then

					' ### Commit the changes					
					newJobID = KSObject.CreateNewJob()
					If KSObject.Error then
						WScript.Echo "ERROR: Cannot create new job"
					Else
						WScript.Echo "SUCCESS: Job #" & newJobID & " created on computer: " & targetComputer
					End if			
				Else
					WScript.Echo "ERROR: There is a problem with the scheduling"
				End If
			Else
				WScript.Echo "ERROR: There are no selected objects to run this KS against"
			End If
			
		Else
			WScript.Echo "ERROR: Could not locate specified KS!"
		End if		

		' ### LOGOFF OF THE REPOSITORY
		AppObject.Logoff					
		
	Else		
		WScript.Echo "ERROR: Connection Failed!"
	End if
					
End Sub


Sub DisplayHelp()
	WScript.Echo ""
	WScript.Echo "NETIQCMD 1.0 Copyright (c) 1995-1999 NetIQ Corporation."
	WScript.Echo ""	
	WScript.Echo "CREATEJOB.VBS"
	WScript.Echo "Creates a new job on a specific computer"
	WScript.Echo ""
	WScript.Echo "Example Usage: "
	WScript.Echo "NETIQCMD CREATEJOB.VBS /SERVER=BRENT /USER=sa /DATABASE=QDB "	
	WScript.Echo ""
	WScript.Echo "Valid command-line arguments:"
	WScript.Echo " "
	WScript.Echo "  /USER      - Name of the user attempting to logon to the repository "
	WScript.Echo "               (DEFAULT=SA)"
	WScript.Echo "  /PASSWORD  - Password required to properly logon to the repository "
	WScript.Echo "               (DEFAULT=EMPTY)"
	WScript.Echo "  /SERVER    - Name of the server which has a repository "
	WScript.Echo "               (DEFAULT=LOCAL COMPUTER NAME)"	
	WScript.Echo "  /DATABASE  - Name of the database which is the repository (DEFAULT=QDB)"	
	WScript.Echo "  /DEBUGGING - If TRUE the script will display descriptive "
	WScript.Echo "               SQL errors if they occur.  The default is FALSE."	
	WScript.Echo "* /TARGET    - Name of the computer that the knowledge script will be "
	WScript.Echo "               executed on."
	WScript.Echo ""
	WScript.Echo "NOTE: The * symbol indicates the argument is required."
End Sub


'### Extract the parameters from the command-line
server	  = FindArgument("SERVER")
username  = FindArgument("USER")
database  = FindArgument("DATABASE")
password  = FindArgument("PASSWORD")
debugFlag = FindArgument("DEBUGGING")
target    = FindArgument("TARGET")
machine	  = FindArgument("MACHINE")

' ### Accept machine as a replacement parameter for server 
If Len(LTrim(server)) = 0 Then
	server = machine
End If


If WScript.Arguments.Count = 0 then
	Call DisplayHelp
Else
	If Len(LTrim(ksname)) > 0 or Len(LTrim(target)) > 0 then			
		Call CreateJob(debugFlag, username, password, server, database, target)		
	Else
		DisplayHelp
	End If
End if



