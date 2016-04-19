'### Copyright (c) 1995-1999 NetIQ Corporation.  
'### All rights reserved.
'###
'### NAME: ADDMACHINE.VBS
'### DESC: Adds a new machine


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




Sub AddMachine(ByVal debugging, ByVal username, ByVal password, ByVal machine, ByVal database, ByVal newMachine)   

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
		
		MachObject.AddServer newMachine, 1
		If MachObject.Error then
			WScript.Echo "ERROR: Could not add machine"
		Else
			WScript.Echo "SUCCESS: Machine added successfully"
		End If

		' ### LOGOFF OF THE QDB
		AppObject.Logoff					

	Else		
		WScript.Echo "ERROR: Database Connection Failed!"
	End if
					
End Sub


' ### Add machines from a list (a specified textfile)
Sub AddMachineList(ByVal debugging, ByVal username, ByVal password, ByVal machine, ByVal database, ByVal machList)   

	Dim TextStream
	Dim File
	
	' ### CREATE NETIQOLE OBJECT
	Set AppObject = CreateObject("NETIQOLE.APPMANAGER")

	' ### ATTEMPT TO LOGON ON TO THE QDB
	WScript.Echo "Connecting to QDB..."
	AppObject.Logon machine, database, username, password
	If NOT AppObject.Error then

		' ### SETUP ENHANCED DEBUGGING INFORMATION IN THE OBJECT
		If Len(debugging) > 0 then
			AppObject.Debugging = debugging
		End If
							
		' ### GET THE MACHINES OBJECT
		Set MachObject = AppObject.Machines
		
		strFileName = machList
		Set FileObject = CreateObject("Scripting.FileSystemObject")	

		Set TextStream = FileObject.OpenTextFile(strFileName, 1)
		Do 	While Not TextStream.AtEndOfStream
			machName = TextStream.ReadLine 
			If Len(LTrim(machName)) > 0 Then
				MachObject.AddServer machName, 1
				If MachObject.Error then
					WScript.Echo "ERROR: Could not add machine: " & machName
				Else
					WScript.Echo "SUCCESS: Machine: " & machName & " added successfully!"
				End If
			End If
		Loop

		TextStream.Close	
	End If

	' ### LOGOFF OF THE QDB
	AppObject.Logoff					

End Sub


Sub DisplayHelp()
	WScript.Echo " "
	WScript.Echo "NETIQCMD 1.0 Copyright (c) 1995-1999 NetIQ Corporation."
	WScript.Echo " "	
	WScript.Echo "ADDMACHINE.VBS"
	WScript.Echo "Adds a machine under the root of MASTER view"
	WScript.Echo " "
	WScript.Echo "Usage: "
	WScript.Echo "NETIQCMD ADDMACHINE.VBS /SERVER=SRV1 /USER=sa /DATABASE=QDB "
	WScript.Echo "						  /NEWMACHINE=YODA"
	WScript.Echo " "
	WScript.Echo "or"
	WScript.Echo " "
	WScript.Echo "NETIQCMD ADDMACHINE.VBS /SERVER=SRV1 /USER=sa /DATABASE=QDB "
	WScript.Echo "						  /MACHLIST=c:\complist.txt"
	WScript.Echo " "
	WScript.Echo "Valid command-line arguments:"
	WScript.Echo " "
	WScript.Echo "  /USER        - Name of the user attempting to logon to the QDB (DEFAULT=SA)"
	WScript.Echo "  /PASSWORD    - Password required to properly logon to the QDB "
	WScript.Echo "                 (DEFAULT=<EMPTY>"
	WScript.Echo "  /SERVER		 - Name of the machine which has a QDB <DEFAULT=<LOCALCOMPUTER>"	
	WScript.Echo "  /DATABASE    - Name of the database which is the QDB <DEFAULT=QDB>"	
	WScript.Echo "  /DEBUGGING   - If set to TRUE the script will display descriptive SQL "
	WScript.Echo "                 errors if they occur. The default is FALSE."	
	WScript.Echo "  /NEWMACHINE  - Name of the machine to be added."	
	WScript.Echo "  /MACHLIST    - Indicates the path to a data file containing a list of "
	WScript.Echo "                 machines - only required if you would like to add a lot"
	WScript.Echo "                 of machines at once by specifying a text file."
	WScript.Echo " "
	WScript.Echo "NOTE: The * symbol indicates the argument is required."
End Sub


'### Extract the parameters from the command-line
server		= FindArgument("SERVER")
username	= FindArgument("USER")
database	= FindArgument("DATABASE")
password	= FindArgument("PASSWORD")
debugFlag	= FindArgument("DEBUGGING")
newmachine  = FindArgument("NEWMACHINE")
machList	= FindArgument("MACHLIST")

If WScript.Arguments.Count = 0 then
	Call DisplayHelp
Else
	If Len(LTrim(newMachine)) > 0 then						
		Call AddMachine(debugFlag, username, password, server, database, newMachine)
	Else
		If Len(LTrim(machList)) > 0 then
			Call AddMachineList(debugFlag, username, password, server, database, machList)			
		Else
			DisplayHelp
		End If
	End If
End if



