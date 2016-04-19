'### Copyright (c) 1995, 1996, 1997, 1998 NetIQ Corporation.  
'### All rights reserved.
'###
'### NAME: CREATEJOB.VBS
'### DESC: Creates a new job on a specific computer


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


Sub CreateJob(ByVal debugging, ByVal username, ByVal password, ByVal server, ByVal database, ByVal ksName, ByVal targetComputer)   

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
		set KSObject = AppObject.KS						
		KSObject.MoveFirst	
		
		' ### SEEK TO THE RECORD 				
		colIndex = KSObject.Fields.IndexFromName("Name")			
		KSObject.Search colIndex, ksName
		If NOT KSObject.Error then

			Set KSProperties = KSObject.Parse(targetComputer)
						
			newJobID = KSObject.CreateNewJob()
			if KSObject.Error then
				WScript.Echo "ERROR: Cannot create new job"
			else
				WScript.Echo "SUCCESS: Job #" & newJobID & " created on computer: " & targetComputer
			end if			
			
		else
			WScript.Echo "ERROR: Could not locate specified KS!"
		end if		

		' ### LOGOFF OF THE REPOSITORY
		AppObject.Logoff					
		
	else		
		WScript.Echo "ERROR: Connection Failed!"
	end if
					
End Sub


Sub DisplayHelp()
	WScript.Echo ""
	WScript.Echo "NETIQCMD 1.0 Copyright (c) 1995-1998 NetIQ Corporation."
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
	WScript.Echo "* /KSNAME    - Name of the knowledge script which will be run"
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
ksName    = FindArgument("KSNAME")
target    = FindArgument("TARGET")
machine	  = FindArgument("MACHINE")

' ### Accept machine as a replacement parameter for server 
If Len(LTrim(server)) = 0 Then
	server = machine
End If


If WScript.Arguments.Count = 0 then
	Call DisplayHelp
Else
	If Len(LTrim(ksname)) > 0 AND Len(LTrim(target)) > 0 then			
		Call CreateJob(debugFlag, username, password, server, database, ksName, target)		
	Else
		WScript.Echo "ERROR: Must specify both the name of the knowledge script and the target computer"
		WScript.Echo " "

		DisplayHelp
	End If
End if



