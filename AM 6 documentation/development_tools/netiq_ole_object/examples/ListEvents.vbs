'### Copyright (c) 1995-1999 NetIQ Corporation.  
'### All rights reserved.
'###
'### NAME: LISTEVENTS.VBS
'### DESC: Lists the events based on specific criteria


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




Sub ListEvents(ByVal debugging, ByVal username, ByVal password, ByVal machine, ByVal database, ByVal eventid, ByVal machName, ByVal sevLevel)   

	' ### CREATE NETIQOLE OBJECT
	Set AppObject = CreateObject("NETIQOLE.APPMANAGER")

	' ### ATTEMPT TO LOGON ON TO THE QDB
	WScript.Echo "Connecting to QDB..."
	AppObject.Logon machine, database, username, password
	If NOT AppObject.Error then

		' ### SETUP ENHANCED DEBUGGING INFORMATION IN THE OBJECT
		AppObject.Debugging = debugging
					
		' ### REQUEST THE EVENTS RECORDSET OBJECT FROM THE CORE APPOBJECT		
		Set EventObject = AppObject.Events				

		' ### DETERMINE THE TYPE OF FILTER REQUESTED

		' ### None specified - show all events
		If Len(machName) > 0 and len(sevLevel) > 0 then					
			EventObject.SetFilter 3, "", ""
		End if

		' ### By Machine
		If Len(machName) > 0 and len(sevLevel) = 0 then						
			EventObject.SetFilter 4, machName, ""
		End if

		' ### By Severity
		If Len(machName) = 0 and len(sevLevel) > 0 then						
			EventObject.SetFilter 5, sevLevel, ""
		End if

		rowCount = EventObject.Count		

		' ### Always check the rowcount that come back from a filter
		' ### it is unsafe to use objects otherwise
		If rowCount > 0 Then	
			EventObject.MoveFirst		

			' ### Get Field Index IDs
			jobIDIndex = EventObject.Fields.IndexFromName("JobID")			
			eventIDIndex = EventObject.Fields.IndexFromName("EventID")			
			machineObjIDIndex = EventObject.Fields.IndexFromName("MachineObjID")			
			EventMsgIndex = EventObject.Fields.IndexFromName("EventMsg")			
			StatusIndex = EventObject.Fields.IndexFromName("StatusEx")	' Text representation of status
			MachineNameIndex = EventObject.Fields.IndexFromName("MachineName")			
			SeverityIndex = EventObject.Fields.IndexFromName("Severity")			

			WScript.Echo " "

			For index = 1 to rowCount
										
				WScript.Echo "JobID        : " & EventObject.GetField(jobIDIndex) 
				WScript.Echo "EventID      : " & EventObject.GetField(eventIDIndex) 
				WScript.Echo "MachineObjID : " & EventObject.GetField(machineObjIDIndex) 
				WScript.Echo "Event Message: " & EventObject.GetField(EventMsgIndex) 
				WScript.Echo "Status       : " & EventObject.GetField(StatusIndex) 
				WScript.Echo "Machine Name : " & EventObject.GetField(MachineNameIndex) 
				WScript.Echo "Severity     : " & EventObject.GetField(SeverityIndex)
				WScript.Echo " "
										
				EventObject.MoveNext
			Next
		End If

		' ### LOGOFF OF THE QDB
		AppObject.Logoff					

	Else		
		WScript.Echo "Connection Failed!"
	End if
					
End Sub


Sub DisplayHelp()
	WScript.Echo " "
	WScript.Echo "NETIQCMD 1.0 Copyright (c) 1995-1999 NetIQ Corporation."
	WScript.Echo " "	
	WScript.Echo "LISTEVENT.VBS"
	WScript.Echo "Lists the events based on specific criteria"
	WScript.Echo " "
	WScript.Echo "Usage: "
	WScript.Echo "NETIQCMD LISTEVENTS.VBS /MACHINE=SRV1 /USER=sa /DATABASE=QDB "
	WScript.Echo " "
	WScript.Echo "Valid command-line arguments:"
	WScript.Echo " "
	WScript.Echo " /SERVER		- Specifies the name of the machine which has a QDB"
	WScript.Echo " /USER        - Specifies the name of the user attempting to logon to the QDB"
	WScript.Echo " /DATABASE    - Specifies the name of the database which is the QDB"
	WScript.Echo " /DEBUGGING   - 0=OFF 1=ON - If set the script will display descriptive SQL "
	WScript.Echo "                 errors if they occur."
	WScript.Echo " /PASSWORD    - Specifies the password required to properly logon to the QDB"	
	WScript.Echo " /SHOWALL		- Show all parent events"
	WScript.Echo " /BYMACHINE   - Specifies the name of a machine to list events for"
	WScript.Echo " /BYSEVERITY  - Specifies the severity level of events you wish to locate.  This"
	WScript.Echo "                features will find all events with a severity less than the one "
	WScript.Echo "                you specify.  For example if you would like to find all events" 
	WScript.Echo "                5 or less you should specify /byseverity=6"
	WScript.Echo " "
	WScript.Echo "NOTE: The * symbol indicates the argument is required."
End Sub


'### EXTRACT THE PARAMETERS FROM THE COMMAND-LINE
server	   = FindArgument("SERVER")
username   = FindArgument("USER")
database   = FindArgument("DATABASE")
password   = FindArgument("PASSWORD")
debugstr   = FindArgument("DEBUGGING")
byMachine  = FindArgument("BYMACHINE")
bySevLevel = FindArgument("BYSEVERITY")
ShowAll    = FindArgument("SHOWALL")

If (len(byMachine) = 0) and (len(bySevLevel) = 0) and (len(ShowAll) = 0) then
	Call DisplayHelp
Else
	debugFlag = FALSE
	If debugstr = "1" then
		debugFlag = TRUE
	End if
		
	Call ListEvents(debugFlag, username, password, server, database, eventid, byMachine, bySevLevel)	
End if



