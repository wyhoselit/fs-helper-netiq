'### Copyright (c) 1995-1999 NetIQ Corporation.  
'### All rights reserved.
'###
'### NAME: CLOSEEVENT.VBS
'### DESC: Changes the status of an existing event to closed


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




Sub CloseEvent(ByVal debugging, ByVal username, ByVal password, ByVal server, ByVal database, ByVal eventid)   

	' ### CREATE NETIQOLE OBJECT
	Set AppObject = CreateObject("NETIQOLE.APPMANAGER")

	' ### ATTEMPT TO LOGON ON TO THE REPOSITORY
	WScript.Echo "Connecting to repository..."
	AppObject.Logon server, database, username, password
	If NOT AppObject.Error then

		' ### SETUP ENHANCED DEBUGGING INFORMATION IN THE OBJECT
		If Len(debugging) > 0 then
			AppObject.Debugging = debugging
		End If
					
		' ### REQUEST THE EVENTS RECORDSET OBJECT FROM THE CORE APPOBJECT		
		Set EventObject = AppObject.Events

		If EventObject.Count > 0 then
								
			EventObject.CloseEventEx(eventID)

			If EventObject.Error then
				WScript.Echo "ERROR: Failed to Close Event"
			Else
				WScript.Echo "SUCCESS: Event #" & eventID & " closed!!!"
			End if

		Else
			WScript.Echo "ERROR: Failed to locate event!!!"					
		End if

		' ### LOGOFF OF THE REPOSITORY
		AppObject.Logoff					
	Else		
		WScript.Echo "ERROR: Database Connection Failed!"
	End if
					
End Sub


Sub DisplayHelp()
	WScript.Echo " "
	WScript.Echo "NETIQCMD 1.0 Copyright (c) 1995-1999 NetIQ Corporation."
	WScript.Echo " "	
	WScript.Echo "CLOSEEVENT.VBS"
	WScript.Echo "Changes the state of an existing event to closed"	
	WScript.Echo " "
	WScript.Echo "Usage: "
	WScript.Echo "NETIQCMD CLOSEEVENT.VBS /SERVER=SRV1 /USER=sa /DATABASE=QDB "
	WScript.Echo "                        /EVENTID=5"
	WScript.Echo " "
	WScript.Echo "Valid command-line arguments:"
	WScript.Echo " "
	WScript.Echo "  /USER        - Name of the user attempting to logon to the repository "
	WScript.Echo "                 (DEFAULT=SA)"
	WScript.Echo "  /PASSWORD    - Password required to properly logon to the repository "
	WScript.Echo "                 (DEFAULT=EMPTY)"
	WScript.Echo "  /SERVER      - Name of the server which has a repository "
	WScript.Echo "                 (DEFAULT=LOCAL COMPUTER NAME)"	
	WScript.Echo "  /DATABASE    - Name of the database which is the repository (DEFAULT=QDB)"	
	WScript.Echo "  /DEBUGGING   - If TRUE the script will display descriptive SQL "
	WScript.Echo "                 errors if they occur.  The default is FALSE."	
	WScript.Echo "* /EVENTID     - ID of the event to close."	
	WScript.Echo " "	
	WScript.Echo "NOTE: The * symbol indicates the argument is required."
End Sub


'### Extract the parameters from the command-line
server	  = FindArgument("SERVER")
username  = FindArgument("USER")
database  = FindArgument("DATABASE")
password  = FindArgument("PASSWORD")
eventid   = FindArgument("EVENTID")
debugFlag = FindArgument("DEBUGGING")
machine	  = FindArgument("MACHINE")

' ### Accept machine as a replacement parameter for server 
If Len(LTrim(server)) = 0 Then
	server = machine
End If


If WScript.Arguments.Count = 0 then
	Call DisplayHelp
Else
	If Len(LTrim(EventID)) > 0 then
		If IsNumeric(EventID) then
			Call CloseEvent(debugFlag, username, password, server, database, eventid)		
		Else
			WScript.Echo "ERROR: Event ID is invalid"
		End If
	Else 
		DisplayHelp
	End If

End if



