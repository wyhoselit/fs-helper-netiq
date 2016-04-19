'### Copyright (c) 1995-1999 NetIQ Corporation.  
'### All rights reserved.
'###
'### LISTJOBS.VBS
'### List All Jobs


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


Function UTCToDate(utcTime)	
							
	If len(utcTime) > 0 then	
		dtemp = WScript.UTCtoDate(utcTime)			
		dt = FormatDateTime(dtemp, vbShortDate)
		tm = FormatDateTime(dtemp, vbShortTime)

		retValue = dt + " " + tm	
	Else
		retValue = "0/00 0:00"
	End if

	UTCToDate = retValue
End Function


Sub LISTJOBS(ByVal debugging, ByVal username, ByVal password, ByVal server, ByVal database)   

	' ### CREATE NETIQOLE OBJECT
	Set AppObject = CreateObject("NETIQOLE.APPMANAGER")

	' ### ATTEMPT TO LOGON ON TO THE QDB
	WScript.Echo "Connecting to QDB..."
	AppObject.Logon server, database, username, password
	If NOT AppObject.Error then

		' ### SETUP ENHANCED DEBUGGING INFORMATION IN THE OBJECT
		AppObject.Debugging = debugging
							
		Set JobsObject = AppObject.Jobs
		
		JobsObject.MoveFirst	
		If NOT JobsObject.Error then		
			
				' ### Show all records in MASTER VIEW (View ID=0) - look at Views table
				' for a list of known View IDs
				JobsObject.View = 0		

				' ### Set the job query to show only parent jobs :
				' ### see netiqole_constants.h for definitions
				JobsObject.SetFilter 6, "", ""
				JobsObject.MoveFirst
				
				rowcount = JobsObject.Count				
								
				If rowcount > 0 then
															
					For iy = 1 to rowcount

						WScript.Echo "*** Record# " & iy
						
						colcount = JobsObject.Fields.Count							
						For ix = 0 to colcount - 1
							WScript.Echo JobsObject.Fields.Name(ix) & ":" & JobsObject.GetField(ix)			
						Next

						WScript.Echo ""		
					
						JobsObject.MoveNext
					Next
				End If			
		End If

		' ### LOGOFF OF THE QDB
		AppObject.Logoff					

	Else		
		WScript.Echo "Connection Failed!"
	End if
					
End Sub


Sub DisplayHelp()
	WScript.Echo ""
	WScript.Echo "NETIQCMD 1.0 Copyright (c) 1995-1999 NetIQ Corporation."
	WScript.Echo ""	
	WScript.Echo "Example Usage: "
	WScript.Echo "NETIQCMD LISTJOBS.VBS /SERVER=BRENT /USER=sa /DATABASE=QDB "
	WScript.Echo "                      /DEBUGGING=1"
	WScript.Echo ""
	WScript.Echo "Valid command-line arguments:"
	WScript.Echo ""
	WScript.Echo " /SERVER		- Specifies the name of the machine which has a QDB"
	WScript.Echo " /USER        - Specifies the name of the user attempting to logon to the QDB"
	WScript.Echo " /DATABASE    - Specifies the name of the database which is the QDB"
	WScript.Echo " /DEBUGGING   - 0=OFF 1=ON - If set to 1 the script will display descriptive SQL "
	WScript.Echo "                errors if they occur."
	WScript.Echo " /PASSWORD    - Specifies the password required to properly logon to the QDB"		
	WScript.Echo ""
	WScript.Echo "* - indicates the argument is required."
End Sub


'### Extract the parameters from the command-line
server   = FindArgument("SERVER")
username = FindArgument("USER")
database = FindArgument("DATABASE")
password = FindArgument("PASSWORD")
debugstr = FindArgument("DEBUGGING")

debugFlag = FALSE
If debugstr = "1" then
	debugFlag = TRUE
End If
		
Call ListJobs(debugFlag, username, password, server, database)		




