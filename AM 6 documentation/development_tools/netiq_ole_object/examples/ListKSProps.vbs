'### Copyright (c) 1995-1999 NetIQ Corporation.  
'### All rights reserved.
'###
'### NAME: LISTJOBPROPS.VBS
'### DESC: List all properties of a specified KS


' TODO - Current Bugs - cannot see 31 days and last day of month in monthly scheduling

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

	Set ArgsObject = WScript.Arguments		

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



Sub DisplayRunOnceScheduling(ByVal KSProperties)

	ScheduleMode = "Run Once" 
	WScript.Echo "Schedule Mode: " & KSProperties.ScheduleMode
	WScript.Echo "Schedule Mode: " & ScheduleMode

	If KSProperties.StartNow Then
 	     WScript.Echo "StartNow: " & KSProperties.StartNow
	Else		
	     startDateStr = KSProperties.TranslateFromNetIQDate(KSProperties.StartDate)
	     WScript.Echo "Start Date: " & startDateStr

	     startTimeStr = KSProperties.TranslateFromNetIQTime(KSProperties.StartTime)	     
	     WScript.Echo "Start Time: " & startTimeStr
	End If	
	
End Sub



Sub DisplayIntervalScheduling(ByVal KSProperties)
	ScheduleMode = "Interval Scheduling"
	WScript.Echo "Schedule Mode: " & KSProperties.ScheduleMode
	WScript.Echo "Schedule Mode: " & ScheduleMode
	
	Dim IntervalUnits
	IntervalUnits = "<UNKNOWN>"
	Select Case KSProperties.IntervalUnit
		Case INTERVAL_SECONDS
			IntervalUnitString = "Seconds"
		Case INTERVAL_MINUTES
			IntervalUnitString = "Minutes"
		Case INTERVAL_HOURS
			IntervalUnitString = "Hours"
	End Select	
	WScript.Echo "Every " & KSProperties.EveryNTimes & " " & IntervalUnitString

	' ### Display Start Time Information
	If KSProperties.StartNow Then
 	     WScript.Echo "StartNow: " & KSProperties.StartNow
	Else		
	     startDateStr = KSProperties.TranslateFromNetIQDate(KSProperties.StartDate)
	     WScript.Echo "Start Date: " & startDateStr

	     startTimeStr = KSProperties.TranslateFromNetIQTime(KSProperties.StartTime)	     
	     WScript.Echo "Start Time: " & startTimeStr
	End If	
	
	' ### Display Stop Time Information
	If KSProperties.StopType = STOP_TIME_NEVER Then
		Wscript.Echo "End Date: End Never"
	ElseIf KSProperties.StopType = STOP_TIME_ON Then
		WScript.Echo "End Date: " & KSProperties.TranslateFromNetIQDate(KSProperties.EndDate)
		WScript.Echo "End Time: " & KSProperties.TranslateFromNetIQTime(KSProperties.EndTime)
	ElseIf KSProperties.StopType = STOP_TIME_ITERATION Then
		WScript.Echo "End Date: Iteration"
	Else
		WScript.Echo "End Date: <Unknown>"
	End If	
End Sub


Sub DisplayXTimesScheduling(ByVal KSProperties)
	
	ScheduleMode = "XTimes Scheduling"
	WScript.Echo "Schedule Mode: " & KSProperties.ScheduleMode
	WScript.Echo "Schedule Mode: " & ScheduleMode

	Dim IntervalUnits
	IntervalUnits = "<UNKNOWN>"
	Select Case KSProperties.IntervalUnit
		Case INTERVAL_SECONDS
			IntervalUnitString = "Seconds"
		Case INTERVAL_MINUTES
			IntervalUnitString = "Minutes"
		Case INTERVAL_HOURS
			IntervalUnitString = "Hours"
	End Select	
	
	WScript.Echo "Every " & KSProperties.EveryNTimes & " " & IntervalUnitString
	WScript.Echo "End After: " & KSProperties.Iteration & " Times"

	' ### Display Start Time Information
	If KSProperties.StartNow Then
 	     WScript.Echo "StartNow: " & KSProperties.StartNow
	Else		
	     startDateStr = KSProperties.TranslateFromNetIQDate(KSProperties.StartDate)
	     WScript.Echo "Start Date: " & startDateStr

	     startTimeStr = KSProperties.TranslateFromNetIQTime(KSProperties.StartTime)	     
	     WScript.Echo "Start Time: " & startTimeStr
	End If				
End Sub



Sub DisplayDailyScheduling(ByVal KSProperties)
	ScheduleMode = "Daily Scheduling"
	WScript.Echo "Schedule Mode: " & KSProperties.ScheduleMode
	WScript.Echo "Schedule Mode: " & ScheduleMode
	
	Dim IntervalUnits
	IntervalUnits = "<UNKNOWN>"	
	WScript.Echo "Every " & KSProperties.EveryNDays & " Days"

	' ### Display Start Time Information		
	If KSProperties.StartNow Then
 	     WScript.Echo "StartNow: " & KSProperties.StartNow
	Else		
	     startDateStr = KSProperties.TranslateFromNetIQDate(KSProperties.StartDate)
	     WScript.Echo "Start Date: " & startDateStr
	End If	

	' ### Display Stop Time Information
	If KSProperties.StopType = STOP_TIME_NEVER Then
		Wscript.Echo "End Date: End Never"
	ElseIf KSProperties.StopType = STOP_TIME_ON Then
		WScript.Echo "End Date: " & KSProperties.TranslateFromNetIQDate(KSProperties.EndDate)
	ElseIf KSProperties.StopType = STOP_TIME_ITERATION Then
		WScript.Echo "End Date: Iteration"
	Else
		WScript.Echo "End Date: <Unknown>"
	End If	

	' ### Display Daily Frequency Information
	If KSProperties.DailyFrequency = DAILY_FREQ_ONCE Then
		WScript.Echo "Daily Frequency: Once"
		WScript.Echo "Daily Frequency Start At: " & KSProperties.TranslateFromNetIQTime(KSProperties.StartTime)
	Else		
		WScript.Echo "Every: " & KSProperties.EveryNTimes & " intervals"
		
		WScript.Echo "Daily Frequency Start At: " & KSProperties.TranslateFromNetIQTime(KSProperties.StartTime)
		WScript.Echo "Daily Frequency End At  : " & KSProperties.TranslateFromNetIQTime(KSProperties.EndTime)
	End If

End Sub


Sub DisplayWeeklyScheduling(ByVal KSProperties)
	ScheduleMode = "Weekly Scheduling"
	WScript.Echo "Schedule Mode: " & KSProperties.ScheduleMode
	WScript.Echo "Schedule Mode: " & ScheduleMode
	
	Dim IntervalUnits
	IntervalUnits = "<UNKNOWN>"	
	WScript.Echo "Every " & KSProperties.EveryNWeeks & " Weeks"

	For DayOfWeek = 0 to 6
		retval = ((2^DayOfWeek ) AND KSProperties.EveryNDays())
		If retVal Then
			Select Case DayOfWeek
				Case 0
					dayStr = "Sunday"
				Case 1
					DayStr = "Monday"
				Case 2
					DayStr = "Tuesday"
				Case 3
					DayStr = "Wednesday"
				Case 4
					DayStr = "Thursday"
				Case 5
					DayStr = "Friday"
				Case 6
					DayStr = "Saturday"
			End Select

			If DayOfWeek = 0 Then	
				strDaysStr = strDaysStr & DayStr
			Else
				strDaysStr = strDaysStr & "," & DayStr
			End If
		End If
	Next
	WScript.Echo "Selected Days of Week : " & strDaysStr

	' ### Display Start Time Information
	If KSProperties.StartNow Then
 	     WScript.Echo "StartNow: " & KSProperties.StartNow
	Else		
	     startDateStr = KSProperties.TranslateFromNetIQDate(KSProperties.StartDate)
	     WScript.Echo "Start Date: " & startDateStr
	End If	

	' ### Display End Time Information
	If KSProperties.StopType = STOP_TIME_NEVER Then
		Wscript.Echo "End Date: End Never"
	ElseIf KSProperties.StopType = STOP_TIME_ON Then
		WScript.Echo "End Date: " & KSProperties.TranslateFromNetIQDate(KSProperties.EndDate)
	ElseIf KSProperties.StopType = STOP_TIME_ITERATION Then
		WScript.Echo "End Date: Iteration"
	Else
		WScript.Echo "End Date: <Unknown>"
	End If	

	' ### Display Frequency Information	
	If KSProperties.DailyFrequency = DAILY_FREQ_ONCE Then
		WScript.Echo "Daily Frequency: Once"
		WScript.Echo "Daily Frequency Start At: " & KSProperties.TranslateFromNetIQTime(KSProperties.StartTime)
	Else				
		WScript.Echo "Every: " & KSProperties.EveryNTimes & " intervals"
		
		WScript.Echo "Daily Frequency Start At: " & KSProperties.TranslateFromNetIQTime(KSProperties.StartTime)
		WScript.Echo "Daily Frequency End At  : " & KSProperties.TranslateFromNetIQTime(KSProperties.EndTime)
	End If

End Sub



Sub DisplayMonthlyScheduling(ByVal KSProperties)
	ScheduleMode = "Monthly Scheduling"
	WScript.Echo "Schedule Mode: " & KSProperties.ScheduleMode
	WScript.Echo "Schedule Mode: " & ScheduleMode

	' ### Display Start Time Information
	If KSProperties.StartNow Then
 	     WScript.Echo "StartNow: " & KSProperties.StartNow
	Else		
	     startDateStr = KSProperties.TranslateFromNetIQDate(KSProperties.StartDate)
	     WScript.Echo "Start Date: " & startDateStr
	End If

	' ### Display End Time Information
	If KSProperties.StopType = STOP_TIME_NEVER Then
		Wscript.Echo "End Date: End Never"
	ElseIf KSProperties.StopType = STOP_TIME_ON Then
		WScript.Echo "End Date: " & KSProperties.TranslateFromNetIQDate(KSProperties.EndDate)
	ElseIf KSProperties.StopType = STOP_TIME_ITERATION Then
		WScript.Echo "End Date: Iteration"
	Else
		WScript.Echo "End Date: <Unknown>"
	End If	

	' ### Display Frequency Information
	If KSProperties.DailyFrequency = DAILY_FREQ_ONCE Then
		WScript.Echo "Daily Frequency: Once"
		WScript.Echo "Daily Frequency Start At: " & KSProperties.TranslateFromNetIQTime(KSProperties.StartTime)
	Else	
		WScript.Echo "Every: " & KSProperties.EveryNTimes & " intervals"

		WScript.Echo "Daily Frequency Start At: " & KSProperties.TranslateFromNetIQTime(KSProperties.StartTime)
		WScript.Echo "Daily Frequency End At  : " & KSProperties.TranslateFromNetIQTime(KSProperties.EndTime)
	End If	

	' ### Which day(s) of month is selected
	If KSProperties.MonthlyUnit = MONTHLY_SUB_DAY then
		WScript.Echo "Monthly Sub Day"

		' TODO - this is a bug - the for/next loop should really count
		' to 31 days not 30 - but this will cause an overflow
		For DayOfMonth = 1 to 30					
			retval = ((2^DayOfMonth ) AND KSProperties.EveryNDays())
			If retVal Then
				If DayOfMonth = 1 Then
					strDaysStr = strDaysStr & DayOfMonth
				Else
					strDaysStr = strDaysStr & "," & DayOfMonth
				End If
			End If
		Next

		WScript.Echo "Days Of Month: " & strDaysStr
	End If

	' ### Which weekends of month are selected
	If KSProperties.MonthlyUnit = MONTHLY_SUB_WEEKEND then
		WScript.Echo "Monthly Sub Weekend"		
		For EnumX = 0 to 4				
			retval = ((2^EnumX ) AND KSProperties.RelativeInterval)
			If retVal Then
				DayStr = ""
				Select Case EnumX
					Case 0
						dayStr = "First Weekend"
					Case 1
						DayStr = "Second Weekend"
					Case 2
						DayStr = "Third Weekend"
					Case 3
						DayStr = "Fourth Weekend"
					Case 4
						DayStr = "Last Weekend"
				End Select
				
				If Len(strDaysStr) > 0 Then
					strDaysStr = strDaysStr & "," & dayStr
				Else
					strDaysStr = strDaysStr & dayStr
				End If

			End If
		Next
		WScript.Echo "Selected weekends: " & strDaysStr

	End If

	' ### Which weekday 1st, 2nd, 3rd, etc.
	If KSProperties.MonthlyUnit = MONTHLY_SUB_WEEKDAY then
		WScript.Echo "Monthly Sub Weekday"

		For EnumX = 0 to 5				
			retval = ((2^EnumX ) AND KSProperties.RelativeInterval)
			If retVal Then
				DayStr = ""
				Select Case EnumX
					Case 0
						dayStr = "First Weekday"
					Case 1
						DayStr = "Second Weekday"
					Case 2
						DayStr = "Third Weekday"
					Case 3
						DayStr = "Fourth Weekday"
					Case 4
						DayStr = "Last Weekday"
				End Select
	
				If Len(strDaysStr) > 0 Then
					strDaysStr = strDaysStr & "," & dayStr
				Else
					strDaysStr = strDaysStr & dayStr
				End If
			End If
		Next
		WScript.Echo "Selected weekdays: " & strDaysStr
	End If	

	' ### Handle Each day of the week
	bContinue = FALSE
	Select Case KSProperties.MonthlyUnit
		Case MONTHLY_SUB_MONDAY
			strDayOfWeek = "Monday"
			bContinue = TRUE
		Case MONTHLY_SUB_TUESDAY
			strDayOfWeek = "Tuesday"
			bContinue = TRUE
		Case MONTHLY_SUB_WEDNESDAY
			strDayOfWeek = "Wednesday"
			bContinue = TRUE
		Case MONTHLY_SUB_THURSDAY
			strDayOfWeek = "Thursday"
			bContinue = TRUE
		Case MONTHLY_SUB_FRIDAY
			strDayOfWeek = "Friday"
			bContinue = TRUE
		Case MONTHLY_SUB_SATURDAY
			strDayOfWeek = "Saturday"
			bContinue = TRUE
		Case MONTHLY_SUB_SUNDAY
			strDayOfWeek = "Sunday"
			bContinue = TRUE
	End Select

	If bContinue Then
		For EnumX = 0 to 5				
			retval = ((2^EnumX ) AND KSProperties.RelativeInterval)
			If retVal Then
				DayStr = ""
				Select Case EnumX
					Case 0
						dayStr = "First " & strDayOfWeek
					Case 1
						DayStr = "Second " & strDayOfWeek
					Case 2
						DayStr = "Third " & strDayOfWeek
					Case 3
						DayStr = "Fourth " & strDayOfWeek
					Case 4
						DayStr = "Last " & strDayOfWeek
				End Select
	
				If Len(strDaysStr) > 0 Then
					strDaysStr = strDaysStr & "," & dayStr
				Else
					strDaysStr = strDaysStr & dayStr
				End If
			End If
		Next
		WScript.Echo "Selected weekdays: " & strDaysStr
	End If
	
End Sub


Sub DisplaySchedulingInfo(ByVal KSProperties)

	WScript.Echo " "
	WScript.Echo "//============================="
	WScript.Echo "// Scheduling Information"
	WScript.Echo "//============================="

	Dim ScheduleMode
	ScheduleMode = "<UNKNOWN>"
	Select Case KSProperties.ScheduleMode
		Case SCHEDULE_RUNONCE			
			DisplayRunOnceScheduling(KSProperties)
		Case SCHEDULE_INTERVAL			
			DisplayIntervalScheduling(KSProperties)
		Case SCHEDULE_XTIMES	
			DisplayXTimesScheduling(KSProperties)
		Case SCHEDULE_DAILY			
			DisplayDailyScheduling(KSProperties)
		Case SCHEDULE_WEEKLY	
			DisplayWeeklyScheduling(KSProperties)
		Case SCHEDULE_MONTHLY			
			DisplayMonthlyScheduling(KSProperties)
	End Select	
	
End Sub


Sub DisplayParameterInfo(ByVal KSProperties)

	WScript.Echo " "
	WScript.Echo "//==============================="
	WScript.Echo "// Parameters"			
	WScript.Echo "//==============================="
		
	Set KSParameters = KSProperties.Parameters
	WScript.Echo "Description=" & KSParameters.Description
	WScript.Echo " "
		
	parmCount = KSParameters.Count
	For i = 0 to parmCount - 1
		WScript.Echo "Name:" & KSParameters.Name(i) 
		WScript.Echo "Message:" & KSParameters.Message(i)
		WScript.Echo "Value:" & KSParameters.Value(i)
		WScript.Echo "Units:" & KSParameters.Units(i)	
		WScript.Echo "LegalCharacters:" & KSParameters.LegalCharacters(i)		
		WScript.Echo "MaxSize:" & KSParameters.MaxSize(i)
		WScript.Echo "MinValue:" & KSParameters.MinValue(i)
		WScript.Echo "MaxValue:" & KSParameters.MaxValue(i)	

		Dim typeString
		If KSParameters.Type(i) = PARMTYPE_STRING then
			typeString = "String"
		End if

		If KSParameters.Type(i) = PARMTYPE_HEX then
			typeString = "Hex"
		End if

		If KSParameters.Type(i) = PARMTYPE_NUMBER then
			typeString = "Number"
		End if

		If KSParameters.Type(i) = PARMTYPE_UNDEFINED then
			typeString = "Undefined"
		End if

		WScript.Echo "Type: " & typeString				
		WScript.Echo "Password:" & KSParameters.IsPassword(i)
		WScript.Echo " "				
	Next		
End Sub


Sub DisplayActionInfo(ByVal KSProperties)

	WScript.Echo " "
	WScript.Echo "//================================"
	WScript.Echo "// Actions"
	WScript.Echo "//================================"			

	Set KSActions = KSProperties.Actions
	WScript.Echo "Description=" & KSActions.Description
	WScript.Echo " "
	actionCount = KSActions.Count
	For i = 0 to actionCount - 1
		WScript.Echo KSActions.Name(i) & ", " & KSActions.Message(i) & ", " & KSActions.Value(i) & ", MCLocalAction=" & KSActions.IsMCLocalAction(i)

		' ### Display all parameters for each action item		
		Set KSActionParameters = KSActions.Parameters(i)
		
		parmCount = KSActionParameters.Count
		If parmCount > 0 then
			WScript.Echo " "
			WScript.Echo "Parameters for Action:"
			WScript.Echo " "
		End If

		For p1 = 0 to parmCount - 1
			WScript.Echo "Name:" & KSActionParameters.Name(p1) 
			WScript.Echo "Message:" & KSActionParameters.Message(p1)
			WScript.Echo "Value:" & KSActionParameters.Value(p1)
			WScript.Echo "Units:" & KSActionParameters.Units(p1)	
			WScript.Echo "LegalCharacters:" & KSActionParameters.LegalCharacters(p1)
			WScript.Echo "Delimeter:" & KSActionParameters.Delimiter(p1)
			WScript.Echo "MaxSize:" & KSActionParameters.MaxSize(p1)
			WScript.Echo "MinValue:" & KSActionParameters.MinValue(p1)
			WScript.Echo "MaxValue:" & KSActionParameters.MaxValue(p1)	
			WScript.Echo " "
		Next				
	Next		
End Sub


Sub DisplayMatchingInfo(ByVal KSProperties)
	WScript.Echo " "
	WScript.Echo "//======================================= "
	WScript.Echo "// Matching Object Information"
	WScript.Echo "//======================================="

	Set KSMatching = KSProperties.Matching
	matchingCount = KSMatching.Count
	For i = 0 to matchingCount - 1
		WScript.Echo "ObjectName:" & KSMatching.GetObjectName(i)
		WScript.Echo "ObjectID: " & KSMatching.GetObjectID(i)
		WScript.Echo "Selected:" & KSMatching.SelectionState(i)								
	Next
End Sub


Sub ListJobProps(ByVal debugging, ByVal username, ByVal password, ByVal machine, ByVal database, ByVal ksName, ByVal targetMachine)   

	' ### CREATE NETIQOLE OBJECT
	set AppObject = CreateObject("NETIQOLE.APPMANAGER")

	' ### ATTEMPT TO LOGON ON TO THE QDB
	WScript.Echo "Connecting to QDB..."
	AppObject.Logon machine, database, username, password
	If NOT AppObject.Error then

		' ### SETUP ENHANCED DEBUGGING INFORMATION IN THE OBJECT
		If Len(debugging) > 0 then
			AppObject.Debugging = debugging					
		End If

		' ### REQUEST THE KS OBJECT FROM THE CORE APPOBJECT		
		Set KSObject = AppObject.KS						
		KSObject.MoveFirst	
		
		' ### SEEK TO THE RECORD 				
		WScript.Echo "Searching for " & ksName
		colIndex = KSObject.Fields.IndexFromName("Name")			
		KSObject.Search colIndex, ksName
		If NOT KSObject.Error then

			Set KSProperties = KSObject.Parse(targetMachine)
			If Not KSObject.Error Then
				DisplaySchedulingInfo(KSProperties)
				DisplayParameterInfo(KSProperties)
				DisplayActionInfo(KSProperties)
				DisplayMatchingInfo(KSProperties)
								
				' ### Miscellaneous Job Properties
				WScript.Echo "Collapsing Interval: " & KSProperties.CollapsingInterval
				WScript.Echo "Event Occurrences: " & KSProperties.EventOccurrences										
			End If									
						
		Else
			WScript.Echo "ERROR: Could not locate specified KS!"
		End If		

		' ### LOGOFF OF THE QDB
		AppObject.Logoff							
	Else		
		WScript.Echo "ERROR: Connection Failed!"
	End If
					
End Sub


Sub DisplayHelp()
	WScript.Echo ""
	WScript.Echo "NETIQCMD 1.0 Copyright (c) 1995-1999 NetIQ Corporation."
	WScript.Echo ""	
	WScript.Echo "LISTJOBPROPS.VBS"
	WScript.Echo "List all properties of a KS"
	WScript.Echo ""
	WScript.Echo "Example Usage: "
	WScript.Echo "NETIQCMD LISTJOBPROPS.VBS /SERVER=BRENT /USER=sa /DATABASE=QDB "	
	WScript.Echo "                          /KSNAME=NT_CPURESOURCE /TARGET=STARGATE"                
	WScript.Echo ""
	WScript.Echo "Valid command-line arguments:"
	WScript.Echo " "
	WScript.Echo "  /USER      - Name of the user attempting to logon to the QDB (DEFAULT=SA)"
	WScript.Echo "  /PASSWORD  - Password required to properly logon to the QDB "
	WScript.Echo "               (DEFAULT=<EMPTY>"
	WScript.Echo "  /SERVER    - Name of the machine which has a QDB <DEFAULT=<LOCALCOMPUTER>"	
	WScript.Echo "  /DATABASE  - Name of the database which is the QDB <DEFAULT=QDB>"	
	WScript.Echo "  /DEBUGGING - If TRUE the script will display descriptive "
	WScript.Echo "               SQL errors if they occur.  The default is FALSE."	
	WScript.Echo "* /KSNAME    - Name of the knowledge script which will be run"
	WScript.Echo "  /TARGET    - Name of the machine that the knowledge script will be "
	WScript.Echo "               executed on."
	WScript.Echo ""
	WScript.Echo "NOTE: The * symbol indicates the argument is required."
End Sub


'### Extract the parameters from the command-line
server    = FindArgument("SERVER")
username  = FindArgument("USER")
database  = FindArgument("DATABASE")
password  = FindArgument("PASSWORD")
debugFlag = FindArgument("DEBUGGING")
ksName    = FindArgument("KSNAME")
target    = FindArgument("TARGET")

If WScript.Arguments.Count = 0 then
	Call DisplayHelp
Else
	If Len(LTrim(ksname)) > 0 then			
		Call ListJobProps(debugFlag, username, password, server, database, ksName, target)		
	Else
		DisplayHelp
	End If
End if



