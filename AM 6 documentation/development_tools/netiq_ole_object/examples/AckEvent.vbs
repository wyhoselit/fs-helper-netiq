'### Copyright (c) 1995-1999 NetIQ Corporation.  
'### All rights reserved.
'###
'### NAME: ACKEVENT.VBS
'### DESC: Acknowledges an existing event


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




Sub AckEvent(ByVal debugging, ByVal username, ByVal password, ByVal Server, ByVal database, ByVal eventid)   

	' ### CREATE NETIQOLE OBJECT
	set AppObject = CreateObject("NETIQOLE.APPMANAGER")

	' ### ATTEMPT TO LOGON ON TO THE NETIQ REPOSITORY
	WScript.Echo "Connecting to Repository..."
	AppObject.Logon Server, database, username, password
	if NOT AppObject.Error then

		' ### SETUP ENHANCED DEBUGGING INFORMATION IN THE OBJECT
		If Len(debugging) > 0 then
			AppObject.Debugging = debugging
		End If
					
		' ### REQUEST THE EVENTS RECORDSET OBJECT FROM THE CORE APPOBJECT		
		set EventObject = AppObject.Events

		if EventObject.Count > 0 then
							
			' ### FOUND THE CORRECT EVENT RECORD - ACK THE EVENT
			EventObject.AckEventEx(eventID)

			if EventObject.Error then
				WScript.Echo "ERROR: Failed to acknowledge event"
			else
				WScript.Echo "SUCCESS: Event " & eventID & " Acknowledged!!!"
			end if
		else
			WScript.Echo "ERROR: Event #" & eventID& " not located"		
		end if

		' ### LOGOFF OF THE REPOSITORY
		AppObject.Logoff					

	else		
		WScript.Echo "ERROR: Database Connection Failed!"
	end if
					
End Sub


Sub DisplayHelp()
	WScript.Echo " "
    WScript.Echo "NETIQCMD 1.0 Copyright (c) 1995-1999 NetIQ Corporation."
	WScript.Echo " "	
	WScript.Echo "ACKEVENT.VBS"
	WScript.Echo "Acknowledges an existing event"	
	WScript.Echo " "
	WScript.Echo "Usage: "	
	WScript.Echo "NETIQCMD ACKEVENT.VBS /SERVER=SRV1 /USER=sa /DATABASE=QDB /EVENTID=5"	
	WScript.Echo " "
	WScript.Echo "Valid command-line arguments:"
	WScript.Echo " "
	WScript.Echo "  /USER        - Name of the user attempting to logon to the repository "
	WScript.Echo "                 (DEFAULT=SA)"
	WScript.Echo "  /PASSWORD    - Password required to properly logon to the repository "
	WScript.Echo "                 (DEFAULT=EMPTY)"
	WScript.Echo "  /SERVER      - Name of the server which has a repository "	
	WScript.Echo "                 (DEFAULT=LOCAL COMPUTER NAME)"
	WScript.Echo "  /DATABASE    - Name of the database which is the NetIQ repository "
	WScript.Echo "                 (DEFAULT=QDB)"	
	WScript.Echo "  /DEBUGGING   - If TRUE the script will display descriptive SQL "
	WScript.Echo "                 errors if they occur.  The default is FALSE."	
	WScript.Echo "* /EVENTID     - Specifies the ID of the event to acknowledge"	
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

	If Len(LTrim(eventID)) > 0 then				

		If IsNumeric(eventID) Then
			Call AckEvent(debugFlag, username, password, server, database, eventid)		
		Else
			WScript.Echo "ERROR: Event ID is invalid"
		End If
	Else
		DisplayHelp
	End if

End if



