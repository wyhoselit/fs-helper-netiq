'### Copyright (c) 1995-1999 NetIQ Corporation.  
'### All rights reserved.
'###
'### NAME: ADDSERVERGROUP.VBS
'### DESC: Adds a new group


Function FindArgument(ByVal arg)
	
	Dim retVal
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




Sub AddServerGroup(ByVal debugging, ByVal username, ByVal password, ByVal machine, ByVal database, ByVal groupName, ByVal parentObjID)   

	' ### CREATE NETIQOLE OBJECT
	set AppObject = CreateObject("NETIQOLE.APPMANAGER")

	' ### ATTEMPT TO LOGON ON TO THE QDB
	WScript.Echo "Connecting to QDB..."
	AppObject.Logon machine, database, username, password
	if NOT AppObject.Error then

		' ### SETUP ENHANCED DEBUGGING INFORMATION IN THE OBJECT
		If Len(debugging) > 0 then
			AppObject.Debugging = debugging
		End If
							
		Set MachObject = AppObject.Machines
		MachObject.MoveFirst
		
		WScript.Echo groupName
		WScript.Echo parentObjID

		groupObjID = MachObject.CreateServerGroup( groupName, parentObjID )
		If MachObject.Error then
			WScript.Echo "ERROR: Could not add group"
		Else
			WScript.Echo "SUCCESS: Group added successfully - object ID = " & groupObjID
		End If

		' ### LOGOFF OF THE QDB
		AppObject.Logoff					

	Else		
		WScript.Echo "ERROR: Database Connection Failed!"
	End if
					
End Sub


Sub DisplayHelp()
	WScript.Echo " "
	WScript.Echo "NETIQCMD 1.0 Copyright (c) 1995-1999 NetIQ Corporation."
	WScript.Echo " "	
	WScript.Echo "ADDMACHINE.VBS"
	WScript.Echo "Changes the state of an existing job to running"
	WScript.Echo " "
	WScript.Echo "Usage: "
	WScript.Echo "NETIQCMD ADDSERVERGROUP.VBS /SERVER=SRV1 /USER=sa /DATABASE=QDB "
	WScript.Echo "                      "
	WScript.Echo " "
	WScript.Echo "Valid command-line arguments:"
	WScript.Echo " "
	WScript.Echo "  /USER        - Name of the user attempting to logon to the QDB (DEFAULT=SA)"
	WScript.Echo "  /PASSWORD    - Password required to properly logon to the QDB "
	WScript.Echo "                 (DEFAULT=<EMPTY>"
	WScript.Echo "  /SERVER      - Name of the server which has a QDB <DEFAULT=<LOCALCOMPUTER>"	
	WScript.Echo "  /DATABASE    - Name of the database which is the QDB <DEFAULT=QDB>"	
	WScript.Echo "  /DEBUGGING   - If set to TRUE the script will display descriptive SQL "
	WScript.Echo "                 errors if they occur. The default is FALSE."	
	WScript.Echo "  /GROUPNAME   - Name of group to be added"	
	WSCript.Echo "  /PARENTOBJID - ID of parent object group will be added under"
	WScript.Echo " "
	WScript.Echo "NOTE: The * symbol indicates the argument is required."
End Sub


'### Extract the parameters from the command-line
server    = FindArgument("SERVER")
username  = FindArgument("USER")
database  = FindArgument("DATABASE")
password  = FindArgument("PASSWORD")
debugFlag = FindArgument("DEBUGGING")
GROUPNAME = FindArgument("GROUPNAME")
PARENTOBJID = FindArgument("PARENTOBJID")

If WScript.Arguments.Count = 0 then
	Call DisplayHelp
Else				
	Call AddServerGroup(debugFlag, username, password, machine, database, groupName, parentObjID)
End if



